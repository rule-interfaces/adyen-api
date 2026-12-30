public import Adyen_Stored_Value_Types

extension Adyen.Stored.Value {
    public struct Path: Sendable {
        package let contract: AdyenStoredValueContracts.API

        public init(_ api: AdyenStoredValueContracts.API) { contract = api }
    }
}
