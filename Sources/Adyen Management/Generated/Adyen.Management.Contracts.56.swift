import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct TerminalModels: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var terminalModels: Adyen.Management.Path.Merchant.TerminalModels { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.TerminalModels {
    public func list() async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalModelsResponse { try await self.contract.merchants.terminalModels.list(merchantId: self.merchantId) }
}
