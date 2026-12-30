import Adyen_Webhooks_Relayed_Authorisation
import Testing

@Suite struct `Adyen.Webhooks.Relayed.Authorisation.Example Tests` {}

extension `Adyen.Webhooks.Relayed.Authorisation.Example Tests` {
    @Test
    func `the examples of Webhooks.Relayed.Authorisation are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Relayed.Authorisation.RelayedAuthorisationRequest.self,
                ##"{"accountHolder":{"description":"Account holder description","id":"AH123ABCDEFGHIJKLMN456789"},"amount":{"currency":"EUR","value":-2700},"authCode":"123456","authorisationDecision":{"reasonCode":"APPROVED","status":"Authorised","statusCode":"APPROVED"},"authorisationType":"finalAuthorisation","balanceAccount":{"description":"Balance Account Description","id":"BA123ABCDEFGHIJKLMN456789"},"balanceMutations":[{"balanceAfter":{"currency":"EUR","value":221163},"balanceBefore":{"currency":"EUR","value":221190},"currency":"EUR","mutationAmount":{"currency":"EUR","value":-2700},"type":"AuthorisedOutgoing"}],"balancePlatform":"TestBalancePlatform","entryMode":"contactless","environment":"test","id":"2ABCBA13456ABCDE","merchantData":{"acquirerId":"012345","mcc":"5813","merchantId":"000123450000123","nameLocation":{"city":"Amsterdam","country":"NLD","name":"Tea Shop NLD","rawData":"TeaShop_NLD"},"postalCode":"3333AB"},"originalAmount":{"currency":"EUR","value":-2700},"paymentInstrument":{"balanceAccountId":"BA123ABCDEFGHIJKLMN456789","card":{"authentication":{"email":"john.doe@provider.com"},"bin":"555555","brand":"mc","brandVariant":"mc_debit_bpd","cardholderName":"John Doe","expiration":{"month":"09","year":"2027"},"formFactor":"virtual","lastFour":"0000","number":"12345ABCDE"},"description":"PaymentInstrument Description","id":"PI123ABCDEFGHIJKLMN456789","issuingCountryCode":"NL","paymentInstrumentGroupId":"PG3123ABCDEFGHIJKLMN456789","reference":"123456789","status":"active","type":"card"},"processingType":"token","reference":"ABCDEFGHIJ","schemeUniqueTransactionId":"ABCDEFU2B1305","transactionRulesResult":{"allHardBlockRulesPassed":true,"score":80},"type":"balancePlatform.authorisation.relayed","validationResult":[{"result":"valid","type":"TransactionValidation"},{"result":"valid","type":"PaymentInstrumentExpirationCheck"},{"result":"valid","type":"BalanceCheck"},{"result":"valid","type":"Screening"},{"result":"valid","type":"RealBalanceAvailable"},{"result":"notValidated","type":"MITAllowedMerchant"},{"result":"valid","type":"PaymentInstrumentFound"},{"result":"valid","type":"TransactionRules"},{"result":"valid","type":"AccountLookup"},{"result":"valid","type":"PaymentInstrumentActive"},{"result":"valid","type":"CardholderAuthentication"},{"result":"valid","type":"PaymentInstrument"},{"result":"valid","type":"CardAuthentication"},{"result":"valid","type":"PartyScreening"},{"result":"valid","type":"InputExpiryDateCheck"}]}"##
            ),
            "Webhooks.Relayed.Authorisation|post-balancePlatform.authorisation.relayed-balancePlatform.authorisation.relayed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Relayed.Authorisation.RelayedAuthorisationResponse.self,
                ##"{"authorisationDecision":{"status":"Authorised"},"metadata":{"customId":"your-own-custom-field-12345"},"reference":"myBalancePlatformPayment_12345"}"##
            ),
            "Webhooks.Relayed.Authorisation|WebhookAck"
        )
    }
}
