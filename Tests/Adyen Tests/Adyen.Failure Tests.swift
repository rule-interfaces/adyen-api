import Adyen
import Adyen_Checkout
import Adyen_Cloud_Device
import Adyen_Transfers
import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Testing

@Suite struct `Adyen.Failure Tests` {}

extension `Adyen.Failure Tests` {
    static let number = "4111111111111111"

    static let card = Adyen.Checkout.CardDetails(cvc: "737", expiryMonth: "03", expiryYear: "2030", holderName: "John Smith", number: number, type: .scheme)

    static func reply(_ status: IETF.RFC.`9110`.Status, _ body: Swift::String) -> HTTP.Router.Response {
        HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
    }

    static func shown(_ value: some Any) -> Swift::String {
        var dumped = ""
        dump(value, to: &dumped)
        return "\(value) \(Swift::String(reflecting: value)) \(dumped)"
    }

    @Test
    func `a card number stands in no description or dump of a payment`() {
        let request = Adyen.Checkout.API.Payments.Request.Create(
            amount: .init(currency: "EUR", value: 1000),
            merchantAccount: "Merchant",
            paymentMethod: .cardDetails(Self.card),
            reference: "order 1",
            returnUrl: "https://shop.example/return"
        )
        let shown = Self.shown(request) + Self.shown(Adyen.Checkout.API.Call.payments(.create(.init(.init(), request))))

        #expect(!shown.contains(Self.number))
        #expect(!shown.contains("737"))
        #expect(shown.contains("hidden"))
        #expect(shown.contains("order 1"))
    }

    @Test
    func `the key stands in no description`() {
        #expect(!Self.shown(Adyen.Key(rawValue: "the-key")).contains("the-key"))
    }

    @Test
    func `a card number that Adyen quotes stands in no error`() async {
        let body = #"{"status":422,"errorCode":"101","message":"Invalid card number 4111 1111 1111 1111, or 4111111111111111","errorType":"validation","pspReference":"8515131751004933"}"#
        let checkout = Adyen.Checkout.Path(Adyen.Checkout.API(sending: { _ in Self.reply(.unprocessableContent, body) }))
        let failure = await #expect(throws: Adyen.Failure.self) {
            _ = try await checkout.payment("993617895204576J").capture(amount: .init(currency: "EUR", value: 1000), merchantAccount: "Merchant")
        }

        #expect(
            failure
                == .refused(.unprocessableContent, code: "101", reason: "Invalid card number hidden, or hidden", reference: "8515131751004933", challenge: nil)
        )
    }

    @Test(
        arguments: [
            (
                #"{"type":"https://docs.adyen.com/errors/forbidden","errorCode":"00_403","title":"Forbidden","detail":"Not enough permissions","requestId":"id-1","status":403}"#, "00_403",
                "Not enough permissions", "id-1"
            ),
            (#"{"title":"Forbidden","status":403}"#, nil, "Forbidden", nil),
            ("Bad Gateway", nil, nil, nil),
        ] as [(Swift::String, Swift::String?, Swift::String?, Swift::String?)]
    )
    func `a refusal gives Adyen's code, words and reference`(body: Swift::String, code: Swift::String?, reason: Swift::String?, reference: Swift::String?) async {
        let transfers = Adyen.Transfers.Path(Adyen.Transfers.API(sending: { _ in Self.reply(.forbidden, body) }))

        await #expect(throws: Adyen.Failure.refused(.forbidden, code: code, reason: reason, reference: reference, challenge: nil)) {
            _ = try await transfers.transfer("id").get()
        }
    }

    @Test
    func `a refusal that asks for strong authentication gives its challenge`() async throws {
        let challenge = #"SCA realm="Transfer" auth-param1="abc""#
        let field = try IETF.RFC.`9110`.Field(name: .wwwAuthenticate, value: .init(challenge))
        let transfers = Adyen.Transfers.Path(
            Adyen.Transfers.API(sending: { _ in HTTP.Router.Response(status: .unauthorized, headers: [field], content: []) })
        )

        await #expect(throws: Adyen.Failure.refused(.unauthorized, code: nil, reason: nil, reference: nil, challenge: challenge)) {
            _ = try await transfers.transfer("id").get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Adyen.Failure.refused(.unauthorized, code: "00_401", reason: "no", reference: "id-1", challenge: "SCA")
        var response = HTTP.Router.Response(status: .ok)
        try Adyen.Failure.refusal.serialize(failure, into: &response)

        #expect(try Adyen.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a message to a terminal is sent whole, and a queued one is answered in plain text`() async throws {
        let device = Adyen.Cloud.Device.Path(
            Adyen.Cloud.Device.API(sending: { request in
                let sent = Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                guard request.target.reference == "/v1/merchants/Merchant/devices/V400m-1/async", sent.contains(#""SaleToPOIRequest":{"#),
                    sent.contains(#""POIID":"V400m-1""#)
                else { return HTTP.Router.Response(status: .notFound) }
                return Self.reply(.ok, "ok")
            })
        )
        let header = Adyen.Cloud.Device.MessageHeader(
            messageClass: .service,
            messageCategory: .diagnosis,
            messageType: .request,
            saleId: "POS-1",
            poiid: "V400m-1"
        )

        #expect(try await device.merchant("Merchant").device("V400m-1").async(saleToPoiRequest: .init(.init(messageHeader: header))) == "ok")
    }
}
