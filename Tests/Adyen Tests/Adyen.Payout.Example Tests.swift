import Adyen_Payout
import Testing

@Suite struct `Adyen.Payout.Example Tests` {}

extension `Adyen.Payout.Example Tests` {
    @Test
    func `the examples of Payout are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Payout.API.ConfirmThirdParty.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","originalReference":"9913140798220028"}"##
            ),
            "Payout|post-confirmThirdParty-confirmThirdParty"
        )
        #expect(
            try Example.keeps(
                Adyen.Payout.ModifyResponse.self,
                ##"{"pspReference":"991617894325358C","response":"[payout-confirm-received]"}"##
            ),
            "Payout|post-confirmThirdParty-confirmThirdParty-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Payout.API.DeclineThirdParty.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","originalReference":"9913140798220028"}"##
            ),
            "Payout|post-declineThirdParty-declineThirdParty"
        )
        #expect(
            try Example.keeps(
                Adyen.Payout.ModifyResponse.self,
                ##"{"pspReference":"991617894325360J","response":"[payout-decline-received]"}"##
            ),
            "Payout|post-declineThirdParty-declineThirdParty-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Payout.API.Payout.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"USD","value":2500},"billingAddress":{"city":"Beverly Hills","country":"US","houseNumberOrName":"121","postalCode":"90210","stateOrProvince":"CA","street":"Brannan Street"},"card":{"expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4111111111111111"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"P9999999999999999","shopperName":{"firstName":"John","lastName":"Smith"}}"##
            ),
            "Payout|post-payout-payout-b2c"
        )
        #expect(
            try Example.keeps(
                Adyen.Payout.API.Payout.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"USD","value":2500},"billingAddress":{"city":"Beverly Hills","country":"US","houseNumberOrName":"121","postalCode":"90210","stateOrProvince":"CA","street":"Brannan Street"},"card":{"expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4111111111111111"},"fundSource":{"additionalData":{"fundingSource":"DEBIT"},"billingAddress":{"city":"Beverly Hills","country":"US","houseNumberOrName":"121","postalCode":"90210","stateOrProvince":"CA","street":"Brannan Street"},"card":{"expiryMonth":"03","expiryYear":"2030","holderName":"Payer Name","number":"4400000000000008"},"shopperName":{"firstName":"Payer","lastName":"Name"}},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"P9999999999999999","shopperName":{"firstName":"John","lastName":"Smith"}}"##
            ),
            "Payout|post-payout-payout-p2p"
        )
        #expect(
            try Example.keeps(
                Adyen.Payout.StoreDetailResponse.self,
                ##"{"pspReference":"991617894326362D","recurringDetailReference":"9916178936754752","resultCode":"Success"}"##
            ),
            "Payout|post-storeDetail-storeDetail-200"
        )
    }
}
