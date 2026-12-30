import Adyen_Open_Banking
import Testing

@Suite struct `Adyen.Open.Banking.Example Tests` {}

extension `Adyen.Open.Banking.Example Tests` {
    @Test
    func `the examples of Open.Banking are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Open.Banking.AccountVerificationReportResponse.self,
                ##"{"accounts":[{"accountId":"XvNzLGMpl3fBevllWEwks3jvBvPy88sbkypkP","accountName":"Plaid Gold Standard 0% Interest Checking","accountNumber":"1111222233330000","accountType":"CURRENT","bankName":"Wells Fargo","currency":"USD","identifiers":{"ach":{"accountNumber":"1111222233330000","routingNumber":"011401533"}},"parties":[{"identity":{"fullLegalName":"Jane Doe","name":"Jane Doe"},"role":"HOLDER"}]},{"accountId":"XvNzLGMpl3fBevllWEwks3jvBvPy88sbkypkP","accountName":"Plaid Gold Standard 0% Interest Checking","accountNumber":"3333222211110000","accountType":"CURRENT","bankName":"Bank of America","currency":"USD","identifiers":{"ach":{"accountNumber":"3333222211110000","routingNumber":"033587521"}},"parties":[{"identity":{"fullLegalName":"Jane Doe","name":"Jane Doe"},"role":"HOLDER"}]}],"country":"US","id":"nJwJE68h6vlSEnk"}"##
            ),
            "Open.Banking|Account verification report (ACH)"
        )
        #expect(
            try Example.keeps(
                Adyen.Open.Banking.AccountVerificationReportResponse.self,
                ##"{"accounts":[{"accountId":"lkumovjdFQFy6JhbSaWTa8sCH79fzJJnFMKpkSST09ism2lCMlsnSEsrjx6XNr4u_kxhSg==","accountName":"Savings Account","accountNumber":"37458052","accountType":"UNKNOWN","bankName":"Banking Sandbox Data Holder","currency":"AUD","identifiers":{"bsb":{"accountNumber":"37458052","bsbCode":"413574"}},"parties":[{"identity":{"fullLegalName":"Peter Sherman","name":"Peter"},"role":"HOLDER"}]}],"country":"AU","id":"lkumovjdFQFy6JhbSaWTa8sCH79fzJJnFMKpkSST09ism2lCMlsnSEsrjx6XNr4u_kxhSg=="}"##
            ),
            "Open.Banking|Account verification report (BSB)"
        )
        #expect(
            try Example.keeps(
                Adyen.Open.Banking.AccountVerificationReportResponse.self,
                ##"{"accounts":[{"accountId":"th7681t6j876930300478t246534j8fi","accountName":"Checking Account 1","accountNumber":"111122220000","accountType":"CURRENT","bankName":"Plaid Demo Bank","currency":"CAD","identifiers":{"eft":{"accountNumber":"111122220000","branch":"01533","institution":"114"}},"parties":[{"identity":{"fullLegalName":"Jessie Dean","name":"Jessie Dean"},"role":"HOLDER"}]}],"country":"CA","id":"69ee9452ef824fe092f1417f37535755"}"##
            ),
            "Open.Banking|Account verification report (EFT)"
        )
        #expect(
            try Example.keeps(
                Adyen.Open.Banking.AccountVerificationReportResponse.self,
                ##"{"accounts":[{"accountId":"ed5080e4f485430290475d246534c8fd","accountName":"Checking Account 1","accountNumber":"ES1376230223254275408743","accountType":"CURRENT","bankName":"Tink Demo Bank","currency":"EUR","identifiers":{"iban":{"bban":"76230223254275408743","bic":"BIC001","iban":"ES1376230223254275408743"}},"parties":[{"identity":{"fullLegalName":"Alberta Bobbeth Charleson","name":"Alberta Bobbeth Charleson"},"role":"HOLDER"}]}],"country":"ES","id":"69ee9452ef824fe092f1417f37535755"}"##
            ),
            "Open.Banking|Account verification report (IBAN)"
        )
        #expect(
            try Example.keeps(
                Adyen.Open.Banking.API.AccountVerification.Routes.Request.Create.self,
                ##"{"country":"NL","locale":"en-US","redirectUrl":"https://merchanturl.example.org/redirect/url","state":"11a1e60a-18b0-4dda-9258-e0ae29e1e2a3"}"##
            ),
            "Open.Banking|Account verification routes request"
        )
        #expect(
            try Example.keeps(
                Adyen.Open.Banking.AccountVerificationRoutesResponse.self,
                ##"{"routes":[{"link":"https://obgateway.adyen.com/obgateway/provider/outgoing/tink/redirect/13ec4802-c987-4f8c-8909-9a75ff567256","provider":{"logoURL":"https://obgateway.adyen.com/obgateway/static/provider/images/tink-logo.svg","name":"Tink"}}]}"##
            ),
            "Open.Banking|Account verification routes response"
        )
    }
}
