public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant.SplitConfiguration.Rule {
    public struct SplitLogic: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let splitConfigurationId: String
        package let ruleId: String
    }
}

extension Adyen.Management.Path.Merchant.SplitConfiguration.Rule {
    public var splitLogic: Adyen.Management.Path.Merchant.SplitConfiguration.Rule.SplitLogic {
        .init(contract: contract, merchantId: merchantId, splitConfigurationId: splitConfigurationId, ruleId: ruleId)
    }
}
