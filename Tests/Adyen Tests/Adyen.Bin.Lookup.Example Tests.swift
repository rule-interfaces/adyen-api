import Adyen_Bin_Lookup
import Testing

@Suite struct `Adyen.Bin.Lookup.Example Tests` {}

extension `Adyen.Bin.Lookup.Example Tests` {
    @Test
    func `the examples of Bin.Lookup are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Bin.Lookup.API.Get3dsAvailability.RequestValues.CallAsFunction.self,
                ##"{"cardNumber":"4111111111111111","merchantAccount":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Bin.Lookup|post-get3dsAvailability-get3dsAvailability"
        )
        #expect(
            try Example.keeps(
                Adyen.Bin.Lookup.ThreeDSAvailabilityResponse.self,
                ##"{"threeDS1Supported":true,"threeDS2CardRangeDetails":[],"threeDS2supported":false}"##
            ),
            "Bin.Lookup|post-get3dsAvailability-get3dsAvailability-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Bin.Lookup.API.GetCostEstimate.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1234},"assumptions":{"assume3DSecureAuthenticated":true,"assumeLevel3Data":true},"cardNumber":"5101180000000007","merchantAccount":"YOUR_MERCHANT_ACCOUNT","merchantDetails":{"countryCode":"NL","enrolledIn3DSecure":true,"mcc":"7411"},"shopperInteraction":"Ecommerce"}"##
            ),
            "Bin.Lookup|post-getCostEstimate-getCostEstimate"
        )
        #expect(
            try Example.keeps(
                Adyen.Bin.Lookup.API.GetCostEstimate.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1234},"assumptions":{"assume3DSecureAuthenticated":true,"assumeLevel3Data":true},"encryptedCardNumber":"test_5101180000000007","merchantAccount":"YOUR_MERCHANT_ACCOUNT","merchantDetails":{"countryCode":"NL","enrolledIn3DSecure":true,"mcc":"7411"},"shopperInteraction":"Ecommerce"}"##
            ),
            "Bin.Lookup|post-getCostEstimate-getCostEstimateEncryptedCard"
        )
        #expect(
            try Example.keeps(
                Adyen.Bin.Lookup.API.GetCostEstimate.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1234},"cardNumber":"5101180000000007","merchantAccount":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Bin.Lookup|post-getCostEstimate-getCostEstimateMinimal"
        )
        #expect(
            try Example.keeps(
                Adyen.Bin.Lookup.API.GetCostEstimate.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1234},"assumptions":{"assume3DSecureAuthenticated":true,"assumeLevel3Data":true},"cardNumber":"5101180000000007","merchantAccount":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Bin.Lookup|post-getCostEstimate-getCostEstimateMinimal3DS"
        )
        #expect(
            try Example.keeps(
                Adyen.Bin.Lookup.API.GetCostEstimate.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1234},"assumptions":{"assume3DSecureAuthenticated":true,"assumeLevel3Data":true},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","merchantDetails":{"countryCode":"NL","enrolledIn3DSecure":true,"mcc":"7411"},"selectedRecurringDetailReference":"1234567890123456","shopperInteraction":"Ecommerce","shopperReference":"123456"}"##
            ),
            "Bin.Lookup|post-getCostEstimate-getCostEstimateRecurringContract"
        )
        #expect(
            try Example.keeps(
                Adyen.Bin.Lookup.CostEstimateResponse.self,
                ##"{"costEstimateAmount":{"currency":"EUR","value":12},"resultCode":"Success"}"##
            ),
            "Bin.Lookup|post-getCostEstimate-getCostEstimate-200"
        )
    }
}
