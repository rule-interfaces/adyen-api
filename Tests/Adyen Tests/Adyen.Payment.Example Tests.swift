import Adyen_Payment
import Testing

@Suite struct `Adyen.Payment.Example Tests` {}

extension `Adyen.Payment.Example Tests` {
    @Test
    func `the examples of Payment are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Payment.API.AdjustAuthorisation.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","modificationAmount":{"currency":"USD","value":1700},"originalReference":"COPY_PSP_REFERENCE_FROM_AUTHORISE_RESPONSE","reference":"YourModificationReference"}"##
            ),
            "Payment|post-adjustAuthorisation-adjustAuthorisation"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.ModificationResult.self,
                ##"{"pspReference":"851617892360718D","response":"[adjustAuthorisation-received]"}"##
            ),
            "Payment|post-adjustAuthorisation-adjustAuthorisation-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise.RequestValues.CallAsFunction.self,
                ##"{"accountInfo":{"accountCreationDate":"2019-01-17T13:42:40+01:00"},"amount":{"currency":"USD","value":1500},"billingAddress":{"city":"New York","country":"US","houseNumberOrName":"37C","postalCode":"10039","stateOrProvince":"NY","street":"Redwood Block"},"browserInfo":{"acceptHeader":"text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8","colorDepth":24,"javaEnabled":false,"language":"en","screenHeight":723,"screenWidth":1536,"timeZoneOffset":0,"userAgent":"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/70.0.3538.110 Safari/537.36"},"card":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4917610000000000"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_REFERENCE_NUMBER","shopperEmail":"s.hopper@test.com","shopperIP":"192.0.2.1","threeDS2RequestData":{"deviceChannel":"browser","notificationURL":"https://www.example.com/YOUR_3DS_NOTIFICATION_URL"}}"##
            ),
            "Payment|post-authorise-authorise-3d-secure-2"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1500},"browserInfo":{"acceptHeader":"text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8","colorDepth":24,"javaEnabled":false,"language":"en","screenHeight":723,"screenWidth":1536,"timeZoneOffset":0,"userAgent":"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/70.0.3538.110 Safari/537.36"},"card":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"5212345678901234"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_REFERENCE"}"##
            ),
            "Payment|post-authorise-authorise-3dsecure"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1500},"card":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4111111111111111"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_REFERENCE"}"##
            ),
            "Payment|post-authorise-authorise-card"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":2000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","recurring":{"contract":"RECURRING"},"reference":"YOUR_REFERENCE","selectedRecurringDetailReference":"LATEST","shopperEmail":"s.hopper@test.com","shopperIP":"61.294.12.12","shopperInteraction":"ContAuth","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Payment|post-authorise-authorise-recurringcontauth"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":2000},"card":{"cvc":"737"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","recurring":{"contract":"ONECLICK"},"reference":"YOUR_REFERENCE","selectedRecurringDetailReference":"LATEST","shopperEmail":"s.hopper@test.com","shopperIP":"61.294.12.12","shopperInteraction":"Ecommerce","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Payment|post-authorise-authorise-recurringoneclick"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":2000},"card":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4111111111111111"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","recurring":{"contract":"RECURRING"},"reference":"YOUR_REFERENCE","shopperEmail":"s.hopper@test.com","shopperIP":"61.294.12.12","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Payment|post-authorise-authorise-recurringstore"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":6200},"card":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4111111111111111"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_ORDER_NUMBER","splits":[{"account":"151272963","amount":{"value":6000},"description":"Porcelain Doll: Eliza (20cm)","reference":"6124145","type":"MarketPlace"},{"amount":{"value":200},"reference":"6124146","type":"Commission"}]}"##
            ),
            "Payment|post-authorise-authorise-split"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise3d.RequestValues.CallAsFunction.self,
                ##"{"md":"31h..........vOXek7w","merchantAccount":"YOUR_MERCHANT_ACCOUNT","paResponse":"eNqtmF........wGVA4Ch","shopperIP":"61.294.12.12"}"##
            ),
            "Payment|post-authorise3d-authorise3d"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Authorise3ds2.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_ORDER_NUMBER","threeDS2RequestData":{"deviceChannel":"app","threeDSCompInd":"Y"},"threeDS2Token":"— - BINARY DATA - -"}"##
            ),
            "Payment|post-authorise3ds2-authorise3ds2"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Cancel.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","originalReference":"COPY_PSP_REFERENCE_FROM_AUTHORISE_RESPONSE","reference":"YourModificationReference"}"##
            ),
            "Payment|post-cancel-cancel"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.CancelOrRefund.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","originalReference":"COPY_PSP_REFERENCE_FROM_AUTHORISE_RESPONSE","reference":"YourModificationReference"}"##
            ),
            "Payment|post-cancelOrRefund-cancelOrRefund"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.ModificationResult.self,
                ##"{"pspReference":"851617892359708H","response":"[cancelOrRefund-received]"}"##
            ),
            "Payment|post-cancelOrRefund-cancelOrRefund-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Capture.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","modificationAmount":{"currency":"EUR","value":500},"originalReference":"COPY_PSP_REFERENCE_FROM_AUTHORISE_RESPONSE","reference":"YOUR_REFERENCE"}"##
            ),
            "Payment|post-capture-capture"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.ModificationResult.self,
                ##"{"pspReference":"861617892359057J","response":"[capture-received]"}"##
            ),
            "Payment|post-capture-capture-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Donate.RequestValues.CallAsFunction.self,
                ##"{"donationAccount":"AdyenGivingDemo","merchantAccount":"YOUR_MERCHANT_ACCOUNT","modificationAmount":{"currency":"EUR","value":500},"originalReference":"COPY_PSP_REFERENCE_FROM_AUTHORISE_RESPONSE","reference":"YOUR_DONATION_REFERENCE"}"##
            ),
            "Payment|post-donate-donate"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.GetAuthenticationResult.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","pspReference":"9935272408535455"}"##
            ),
            "Payment|post-getAuthenticationResult-getAuthenticationResult"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Refund.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","modificationAmount":{"currency":"EUR","value":500},"originalReference":"COPY_PSP_REFERENCE_FROM_AUTHORISE_RESPONSE","reference":"YOUR_REFERENCE"}"##
            ),
            "Payment|post-refund-refund"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.ModificationResult.self,
                ##"{"pspReference":"861617892360059B","response":"[refund-received]"}"##
            ),
            "Payment|post-refund-refund-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.Retrieve3ds2Result.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","pspReference":"9935272408535455"}"##
            ),
            "Payment|post-retrieve3ds2Result-retrieve3ds2Result"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.TechnicalCancel.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","originalMerchantReference":"YOUR_MERCHANT_REFERENCE","reference":"YOUR_MODIFICATION_REFERENCE"}"##
            ),
            "Payment|post-technicalCancel-technicalCancel"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.ModificationResult.self,
                ##"{"pspReference":"881617892361436J","response":"[technical-cancel-received]"}"##
            ),
            "Payment|post-technicalCancel-technicalCancel-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.VoidPendingRefund.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","originalReference":"9914748988390044"}"##
            ),
            "Payment|post-voidPendingRefund-voidpendingrefund-pspreference"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.API.VoidPendingRefund.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","tenderReference":"5Iw8001176969533005","uniqueTerminalId":"VX820-123456789"}"##
            ),
            "Payment|post-voidPendingRefund-voidpendingrefund-tenderreference"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.ModificationResult.self,
                ##"{"pspReference":"861617892360062F","response":"[voidPendingRefund-received]"}"##
            ),
            "Payment|post-voidPendingRefund-voidpendingrefund-pspreference-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Payment.ModificationResult.self,
                ##"{"pspReference":"881617892360409G","response":"[voidPendingRefund-received]"}"##
            ),
            "Payment|post-voidPendingRefund-voidpendingrefund-tenderreference-200"
        )
    }
}
