public import Adyen_Recurring_Types

extension Adyen.Recurring.Path {
    public struct NotifyShopper: Sendable {
        package let contract: AdyenRecurringContracts.API
    }
}

extension Adyen.Recurring.Path {
    public var notifyShopper: Adyen.Recurring.Path.NotifyShopper { .init(contract: contract) }
}

extension Adyen.Recurring.Path.NotifyShopper {
    public func callAsFunction(
        amount: Adyen.Recurring.Amount,
        merchantAccount: String,
        reference: String,
        shopperReference: String,
        billingDate: String? = nil,
        billingSequenceNumber: String? = nil,
        displayedReference: String? = nil,
        recurringDetailReference: String? = nil,
        storedPaymentMethodId: String? = nil
    ) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.NotifyShopperResult {
        try await self.contract.notifyShopper(
            AdyenRecurringContracts.API.NotifyShopper.RequestValues.CallAsFunction(
                amount: amount,
                merchantAccount: merchantAccount,
                reference: reference,
                shopperReference: shopperReference,
                billingDate: billingDate,
                billingSequenceNumber: billingSequenceNumber,
                displayedReference: displayedReference,
                recurringDetailReference: recurringDetailReference,
                storedPaymentMethodId: storedPaymentMethodId
            )
        )
    }
}
