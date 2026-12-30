public import Adyen_Recurring_Types

extension Adyen.Recurring.Path {
    public struct ScheduleAccountUpdater: Sendable {
        package let contract: AdyenRecurringContracts.API
    }
}

extension Adyen.Recurring.Path {
    public var scheduleAccountUpdater: Adyen.Recurring.Path.ScheduleAccountUpdater { .init(contract: contract) }
}

extension Adyen.Recurring.Path.ScheduleAccountUpdater {
    public func callAsFunction(
        merchantAccount: String,
        reference: String,
        additionalData: [String: String]? = nil,
        card: Adyen.Recurring.Card? = nil,
        selectedRecurringDetailReference: String? = nil,
        shopperReference: String? = nil
    ) async throws(Adyen.Recurring.Failure) -> Adyen.Recurring.ScheduleAccountUpdaterResult {
        try await self.contract.scheduleAccountUpdater(
            AdyenRecurringContracts.API.ScheduleAccountUpdater.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                reference: reference,
                additionalData: additionalData,
                card: card,
                selectedRecurringDetailReference: selectedRecurringDetailReference,
                shopperReference: shopperReference
            )
        )
    }
}
