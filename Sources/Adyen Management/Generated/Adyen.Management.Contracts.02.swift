public import Adyen_Management_Types

extension Adyen.Management {
    public struct Path: Sendable {
        package let contract: AdyenManagementContracts.API

        public init(_ api: AdyenManagementContracts.API) { contract = api }
    }
}
