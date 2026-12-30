import Adyen_A2A
import Testing

@Suite struct `Adyen.A2A.Example Tests` {}

extension `Adyen.A2A.Example Tests` {
    @Test
    func `the examples of A2A are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.A2A.API.Ideal.Profile.AuthLink.Request.Create.self,
                ##"{"accountHolderId":"AH00000000000000000000000"}"##
            ),
            "A2A|Manage iDEAL profile request"
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.IdealAuthLinkResponse.self,
                ##"{"redirectUrl":{"href":"https://ideal.auth/someUrl"}}"##
            ),
            "A2A|Manage iDEAL profile response"
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.API.Ideal.Profile.Authenticate.RequestValues.CallAsFunction.self,
                ##"{"accountHolderId":"AH00000000000000000000000","payload":"https://ideal.auth/somePayload"}"##
            ),
            "A2A|Authenticate iDEAL profile request"
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.IdealAuthenticateResponse.self,
                ##"{"redirectUrl":{"href":"https://ideal.auth/someUrl"}}"##
            ),
            "A2A|Authenticate iDEAL profile response"
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.API.Ideal.Profile.Register.RequestValues.CallAsFunction.self,
                ##"{"accountHolderId":"AH00000000000000000000000","paymentInstrumentIds":["PI00000000000000000000000","PI11111111111111111111111"]}"##
            ),
            "A2A|Register iDEAL profile request"
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.ProfileRegistrationResponse.self,
                ##"{"redirectUrl":{"href":"https://ideal.auth/someUrl"}}"##
            ),
            "A2A|Register iDEAL profile response"
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.API.Payments.Cancel.RequestValues.CallAsFunction.self,
                ##"{"token":"TOKEN_PLACEHOLDER"}"##
            ),
            "A2A|Cancel payment request."
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.CancelPaymentResponse.self,
                ##"{"links":{"cancel":{"href":"https://cancelUrl.com"}}}"##
            ),
            "A2A|Cancel payment response."
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.API.Payments.Confirm.RequestValues.CallAsFunction.self,
                ##"{"balanceAccountId":"BA00000000000000000000000","token":"TOKEN_PLACEHOLDER"}"##
            ),
            "A2A|Confirm payment request."
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.ConfirmPaymentResponse.self,
                ##"{"links":{"success":{"href":"https://successUrl.com"}}}"##
            ),
            "A2A|Confirm payment response."
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.API.Payments.Details.Request.Create.self,
                ##"{"method":"ideal","payload":"https://ext.tx.ideal.nl/2/AXE4R72TLPRCRN6Y4FDZX7MZHJQ?sig=BGBCQEIIA2F3CF7KR2SVLSJEDUJABL62V7TI4Y2LJPJIJBZEP6HXCHXPQCLTAEIB2FNUD3COVRNIT27TT7NFKYD5UJCUY4NMPS4NUCTKA6KIBHSRXWI","source":"redirect"}"##
            ),
            "A2A|Retrieve payment details request - iDEAL"
        )
        #expect(
            try Example.keeps(
                Adyen.A2A.PaymentDetailsResponse.self,
                ##"{"details":{"amount":{"currency":"EUR","value":200},"counterparty":{"accountHolder":{"fullName":"Test company"},"accountIdentification":{"iban":"NL29ADYX0000000000","type":"iban"}},"description":"MyStoreDemo-Donation-1754056596388","expiresAt":"2025-08-01T14:16:42.887Z"},"token":"TOKEN_PLACEHOLDER"}"##
            ),
            "A2A|Retrieve payment details response."
        )
    }
}
