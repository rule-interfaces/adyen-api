import Adyen_POS_Mobile
import Testing

@Suite struct `Adyen.POS.Mobile.Example Tests` {}

extension `Adyen.POS.Mobile.Example Tests` {
    @Test
    func `the examples of POS.Mobile are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.POS.Mobile.API.Sessions.Request.Create.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","setupToken":"SETUP_TOKEN","store":"YOUR_STORE_ID"}"##
            ),
            "POS.Mobile|post-sessions-createAuthSession"
        )
        #expect(
            try Example.keeps(
                Adyen.POS.Mobile.CreateSessionResponse.self,
                ##"{"id":"APP_SESSION_ID","installationId":"INSTALLATION_ID","merchantAccount":"YOUR_MERCHANT_ACCOUNT","sdkData":"SDK_DATA_BLOB","store":"YOUR_STORE_ID"}"##
            ),
            "POS.Mobile|post-sessions-generic-201"
        )
    }
}
