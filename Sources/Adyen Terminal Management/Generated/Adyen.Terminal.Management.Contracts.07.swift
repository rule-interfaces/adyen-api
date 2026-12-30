public import Adyen_Terminal_Management_Types

extension Adyen.Terminal.Management {
    public struct Path: Sendable {
        package let contract: AdyenTerminalManagementContracts.API

        public init(_ api: AdyenTerminalManagementContracts.API) { contract = api }
    }
}
