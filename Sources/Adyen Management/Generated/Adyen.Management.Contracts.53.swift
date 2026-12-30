import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct SplitConfigurations: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var splitConfigurations: Adyen.Management.Path.Merchant.SplitConfigurations { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.SplitConfigurations {
    public func list() async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfigurationList { try await self.contract.merchants.splitConfigurations.list(merchantId: self.merchantId) }

    public func create(
        description: String,
        rules: [Adyen.Management.SplitConfigurationRule],
        splitConfigurationId: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration {
        try await self.contract.merchants.splitConfigurations.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.SplitConfigurations.Request.Create(description: description, rules: rules, splitConfigurationId: splitConfigurationId)
        )
    }
}
