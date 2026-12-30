import Adyen_Management
import Adyen_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Adyen.API.Laws Tests` {}

extension `Adyen.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Adyen.Management.API.Call = .me(.get(.init()))
        let calls: Set<Adyen.Management.API.Call> = [call]
        let api = Adyen.Management.API(sending: { request in
            guard request.target.reference == "/v3/me" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(
                status: .ok,
                headers: [],
                content: #"{"id":"S1","username":"ws@Company.Test","clientKey":"test_key","allowedIpAddresses":[],"roles":[],"active":true,"companyName":"Test"}"#
                    .utf8.map(Byte.init(bitPattern:))
            )
        })

        #expect(calls.contains(call))
        #expect(try Adyen.Management.API.router.request(for: call).target.reference == "/v3/me")
        #expect(try Adyen.Management.API.Laws.reads(call))
        #expect(try await Adyen.Management.Path(api).me.get().id == "S1")
    }
}
