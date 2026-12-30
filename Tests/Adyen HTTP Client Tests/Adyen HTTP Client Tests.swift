#if HTTPClient
    import Adyen_Checkout
    import Adyen_HTTP_Client
    import Adyen_POS_Mobile
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import JSON
    import Synchronization
    import Testing

    @Suite struct `Adyen HTTP Client Tests` {}

    extension `Adyen HTTP Client Tests` {
        private static func sent(_ call: (HTTP.Client) async throws -> Void) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            try await call(network)
            return try #require(asked.withLock { $0.first })
        }

        private static func pay(in environment: Adyen.Environment) async throws -> HTTP.Router.Request {
            try await sent { network in
                let client = try Adyen.client(at: Adyen.origin(of: Adyen.Checkout.host, in: environment), key: "the-key", over: network)
                await #expect(throws: Adyen.Failure.self) {
                    _ = try await Adyen.Checkout.Path(Adyen.Checkout.API(over: client)).payments.create(
                        amount: .init(currency: "EUR", value: 1000),
                        merchantAccount: "Merchant",
                        paymentMethod: .cardDetails(.init(cvc: "737", expiryMonth: "03", expiryYear: "2030", number: "4111111111111111", type: .scheme)),
                        reference: "order 1",
                        returnUrl: "https://shop.example/return",
                        idempotencyKey: "once"
                    )
                }
            }
        }

        @Test
        func `the client sends a whole payment with the key`() async throws {
            let request = try await Self.pay(in: .test)

            #expect(request.method == .post)
            #expect(request.target.reference == "https://checkout-test.adyen.com/v72/payments")
            #expect(request.headers[.init(unchecked: "X-API-Key")].map(\.text) == ["the-key"])
            #expect(request.headers[.init(unchecked: "Idempotency-Key")].map(\.text) == ["once"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                try JSON.parse(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)).serialize(keys: .sorted)
                    == #"{"amount":{"currency":"EUR","value":1000},"merchantAccount":"Merchant","paymentMethod":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","number":"4111111111111111","type":"scheme"},"reference":"order 1","returnUrl":"https://shop.example/return"}"#
            )
        }

        @Test
        func `a live payment goes to the merchant's own host, below checkout`() async throws {
            let request = try await Self.pay(in: .live(prefix: "1797a841fbb37ca7-AdyenDemo"))

            #expect(request.target.reference == "https://1797a841fbb37ca7-AdyenDemo-checkout-live.adyenpayments.com/checkout/v72/payments")
            #expect(request.headers[.init(unchecked: "X-API-Key")].map(\.text) == ["the-key"])
        }

        @Test
        func `a live address of POS Mobile names checkout once`() async throws {
            let request = try await Self.sent { network in
                let client = try Adyen.client(at: Adyen.origin(of: Adyen.POS.Mobile.host, in: .live(prefix: "p")), key: "the-key", over: network)
                await #expect(throws: Adyen.Failure.self) {
                    _ = try await Adyen.POS.Mobile.API(over: client).sessions.create(.init(merchantAccount: "Merchant", setupToken: "token"))
                }
            }

            #expect(request.target.reference == "https://p-checkout-live.adyenpayments.com/checkout/possdk/v68/sessions")
        }

        @Test(
            arguments: [
                (.payment, .live(prefix: "p"), "https://p-pal-live.adyenpayments.com"),
                (.payment, .test, "https://pal-test.adyen.com"),
                (.device, .live(prefix: "p", region: .australia), "https://device-api-live-au.adyen.com"),
                (.device, .live(prefix: "p"), "https://device-api-live.adyen.com"),
                (.management, .live(prefix: "p", region: .unitedStates), "https://management-live.adyen.com"),
                (.authentication, .test, "https://test.adyen.com"),
                (.authentication, .live(prefix: "p"), "https://authe-live.adyen.com"),
            ] as [(Adyen.Host, Adyen.Environment, Swift::String)]
        )
        func `each host has its address in test and live`(host: Adyen.Host, environment: Adyen.Environment, address: Swift::String) throws {
            #expect(try Adyen.origin(of: host, in: environment).description == address)
        }
    }
#endif
