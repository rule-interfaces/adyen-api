import Adyen_Recurring
import Testing

@Suite struct `Adyen.Recurring.Example Tests` {}

extension `Adyen.Recurring.Example Tests` {
    @Test
    func `the examples of Recurring are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Recurring.API.Disable.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","recurringDetailReference":"8314442372419167","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Recurring|post-disable-disableARecurringContract"
        )
        #expect(
            try Example.keeps(
                Adyen.Recurring.API.ListRecurringDetails.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","recurring":{"contract":"RECURRING"},"shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Recurring|post-listRecurringDetails-listAllRecurringDetails"
        )
        #expect(
            try Example.keeps(
                Adyen.Recurring.API.NotifyShopper.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"INR","value":1000},"billingDate":"2021-03-16","displayedReference":"exampleDisplayedReference","merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"Example reference","shopperReference":"YOUR_SHOPPER_REFERENCE","storedPaymentMethodId":"8415995487234100"}"##
            ),
            "Recurring|post-notifyShopper-notifyShopperOfUpcomingRecurringPayment"
        )
        #expect(
            try Example.keeps(
                Adyen.Recurring.NotifyShopperResult.self,
                ##"{"displayedReference":"exampleDisplayedReference","message":"Request Processed Successfully","pspReference":"M5N7TQ4TG5PFWR50","reference":"Example reference","resultCode":"Success","shopperNotificationReference":"9915003646742627","storedPaymentMethodId":"8415995487234100"}"##
            ),
            "Recurring|post-notifyShopper-notifyShopperOfUpcomingRecurringPayment-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Recurring.API.ScheduleAccountUpdater.RequestValues.CallAsFunction.self,
                ##"{"card":{"expiryMonth":"03","expiryYear":"2030","holderName":"Adyen Test","number":"4111111111111111"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_REFERENCE"}"##
            ),
            "Recurring|post-scheduleAccountUpdater-scheduleAccountUpdaterWithCardData"
        )
        #expect(
            try Example.keeps(
                Adyen.Recurring.API.ScheduleAccountUpdater.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_REFERENCE","selectedRecurringDetailReference":"8814232895168272","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Recurring|post-scheduleAccountUpdater-scheduleAccountUpdaterWithTokenData"
        )
        #expect(
            try Example.keeps(
                Adyen.Recurring.ScheduleAccountUpdaterResult.self,
                ##"{"pspReference":"QFQTPCQ8HXSKGK82","result":"Success"}"##
            ),
            "Recurring|post-scheduleAccountUpdater-scheduleAccountUpdaterWithCardData-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Recurring.ScheduleAccountUpdaterResult.self,
                ##"{"pspReference":"JLCMPCQ8HXSKGK82","result":"Success"}"##
            ),
            "Recurring|post-scheduleAccountUpdater-scheduleAccountUpdaterWithTokenData-200"
        )
    }
}
