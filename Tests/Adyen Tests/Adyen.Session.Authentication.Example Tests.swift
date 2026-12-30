import Adyen_Session_Authentication
import Testing

@Suite struct `Adyen.Session.Authentication.Example Tests` {}

extension `Adyen.Session.Authentication.Example Tests` {
    @Test
    func `the examples of Session.Authentication are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Session.Authentication.API.Sessions.Request.Create.self,
                ##"{"allowOrigin":"https://www.your-website.com","policy":{"resources":[{"legalEntityId":"LE00000000000000000000001","type":"legalEntity"}],"roles":["createTransferInstrumentComponent","manageTransferInstrumentComponent"]},"product":"onboarding"}"##
            ),
            "Session.Authentication|create-session-onboarding"
        )
        #expect(
            try Example.keeps(
                Adyen.Session.Authentication.API.Sessions.Request.Create.self,
                ##"{"allowOrigin":"https://www.your-website.com","policy":{"resources":[{"accountHolderId":"AH00000000000000000000001","type":"accountHolder"}],"roles":["Transactions Overview Component: View","Payouts Overview Component: View"]},"product":"platform"}"##
            ),
            "Session.Authentication|create-session-platform"
        )
        #expect(
            try Example.keeps(
                Adyen.Session.Authentication.AuthenticationSessionResponse.self,
                ##"{"id":"11a1e60a-18b0-4dda-9258-e0ae29e1e2a3","token":"eyJraWQiOiJwbGF0Zm9ybWNvbGRlciI..."}"##
            ),
            "Session.Authentication|create-session-onboarding"
        )
    }
}
