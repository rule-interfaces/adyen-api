import Adyen_Soft_POS
import Testing

@Suite struct `Adyen.Soft.POS.Example Tests` {}

extension `Adyen.Soft.POS.Example Tests` {
    @Test
    func `the examples of Soft.POS are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Soft.POS.API.Auth.Certificate.Request.Create.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","setupToken":"SETUP_TOKEN","store":"YOUR_STORE_REFERENCE"}"##
            ),
            "Soft.POS|authentication-session-request"
        )
        #expect(
            try Example.keeps(
                Adyen.Soft.POS.CertificateLoadingResponse.self,
                ##"{"id":"APP_SESSION_ID","installationId":"INSTALLATION_ID","merchantAccount":"YOUR_MERCHANT_ACCOUNT","sdkData":"SDK_DATA_BLOB","store":"YOUR_STORE_REFERENCE"}"##
            ),
            "Soft.POS|authentication-session-status-201"
        )
    }
}
