public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant.SplitConfiguration {
    public struct Rule: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let splitConfigurationId: String
        package let ruleId: String
    }
}

extension Adyen.Management.Path.Merchant.SplitConfiguration {
    public func rule(_ ruleId: String) -> Adyen.Management.Path.Merchant.SplitConfiguration.Rule {
        .init(contract: contract, merchantId: merchantId, splitConfigurationId: splitConfigurationId, ruleId: ruleId)
    }
}

extension Adyen.Management.Path.Merchant.SplitConfiguration.Rule {
    public func update(
        currency: String,
        fundingSource: String,
        paymentMethod: String,
        shopperInteraction: String,
        cardUsageType: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request.Update.CardUsageType? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration {
        try await self.contract.merchants.splitConfigurations.rules.update(
            merchantId: self.merchantId,
            splitConfigurationId: self.splitConfigurationId,
            ruleId: self.ruleId,
            AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.Request.Update(
                currency: currency,
                fundingSource: fundingSource,
                paymentMethod: paymentMethod,
                shopperInteraction: shopperInteraction,
                cardUsageType: cardUsageType
            )
        )
    }

    public func delete() async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration {
        try await self.contract.merchants.splitConfigurations.rules.delete(merchantId: self.merchantId, splitConfigurationId: self.splitConfigurationId, ruleId: self.ruleId)
    }
}
