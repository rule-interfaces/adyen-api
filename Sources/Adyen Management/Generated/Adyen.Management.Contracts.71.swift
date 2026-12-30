public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant.SplitConfiguration {
    public struct Rules: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let splitConfigurationId: String
    }
}

extension Adyen.Management.Path.Merchant.SplitConfiguration {
    public var rules: Adyen.Management.Path.Merchant.SplitConfiguration.Rules { .init(contract: contract, merchantId: merchantId, splitConfigurationId: splitConfigurationId) }
}
