public import Adyen_Recurring_Types

extension Adyen.Recurring {
    public struct Path: Sendable {
        package let contract: AdyenRecurringContracts.API

        public init(_ api: AdyenRecurringContracts.API) { contract = api }
    }
}
