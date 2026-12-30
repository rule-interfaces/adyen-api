public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant {
    public struct SplitConfiguration: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let splitConfigurationId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func splitConfiguration(_ splitConfigurationId: String) -> Adyen.Management.Path.Merchant.SplitConfiguration {
        .init(contract: contract, merchantId: merchantId, splitConfigurationId: splitConfigurationId)
    }
}

extension Adyen.Management.Path.Merchant.SplitConfiguration {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration {
        try await self.contract.merchants.splitConfigurations.get(merchantId: self.merchantId, splitConfigurationId: self.splitConfigurationId)
    }

    public func createRule(
        currency: String,
        fundingSource: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.FundingSource,
        paymentMethod: String,
        shopperInteraction: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.ShopperInteraction,
        splitLogic: Adyen.Management.SplitConfigurationLogic,
        cardRegion: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.CardRegion? = nil,
        cardUsageType: AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule.CardUsageType? = nil,
        ruleId: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration {
        try await self.contract.merchants.splitConfigurations.createRule(
            merchantId: self.merchantId,
            splitConfigurationId: self.splitConfigurationId,
            AdyenManagementContracts2.Merchants.SplitConfigurations.Request.CreateRule(
                currency: currency,
                fundingSource: fundingSource,
                paymentMethod: paymentMethod,
                shopperInteraction: shopperInteraction,
                splitLogic: splitLogic,
                cardRegion: cardRegion,
                cardUsageType: cardUsageType,
                ruleId: ruleId
            )
        )
    }

    public func update(description: String) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration {
        try await self.contract.merchants.splitConfigurations.update(
            merchantId: self.merchantId,
            splitConfigurationId: self.splitConfigurationId,
            AdyenManagementContracts2.Merchants.SplitConfigurations.Request.Update(description: description)
        )
    }

    public func delete() async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration {
        try await self.contract.merchants.splitConfigurations.delete(merchantId: self.merchantId, splitConfigurationId: self.splitConfigurationId)
    }
}
