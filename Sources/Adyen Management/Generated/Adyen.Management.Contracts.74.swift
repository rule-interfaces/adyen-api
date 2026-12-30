public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant.SplitConfiguration.Rule {
    public struct SplitLogicStep: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let splitConfigurationId: String
        package let ruleId: String
        package let splitLogicId: String
    }
}

extension Adyen.Management.Path.Merchant.SplitConfiguration.Rule {
    public func splitLogic(_ splitLogicId: String) -> Adyen.Management.Path.Merchant.SplitConfiguration.Rule.SplitLogicStep {
        .init(contract: contract, merchantId: merchantId, splitConfigurationId: splitConfigurationId, ruleId: ruleId, splitLogicId: splitLogicId)
    }
}

extension Adyen.Management.Path.Merchant.SplitConfiguration.Rule.SplitLogicStep {
    public func update(
        commission: Adyen.Management.Commission,
        acquiringFees: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AcquiringFees? = nil,
        additionalCommission: Adyen.Management.AdditionalCommission? = nil,
        adyenCommission: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenCommission? = nil,
        adyenFees: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenFees? = nil,
        adyenMarkup: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenMarkup? = nil,
        chargeback: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Chargeback? = nil,
        chargebackCostAllocation: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.ChargebackCostAllocation? = nil,
        dcc: Adyen.Management.SplitDcc? = nil,
        interchange: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Interchange? = nil,
        paymentFee: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.PaymentFee? = nil,
        refund: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Refund? = nil,
        refundCostAllocation: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.RefundCostAllocation? = nil,
        remainder: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Remainder? = nil,
        schemeFee: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.SchemeFee? = nil,
        splitLogicId: String? = nil,
        surcharge: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Surcharge? = nil,
        tip: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Tip? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration {
        try await self.contract.merchants.splitConfigurations.rules.splitLogic.update(
            merchantId: self.merchantId,
            splitConfigurationId: self.splitConfigurationId,
            ruleId: self.ruleId,
            splitLogicId: self.splitLogicId,
            AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update(
                commission: commission,
                acquiringFees: acquiringFees,
                additionalCommission: additionalCommission,
                adyenCommission: adyenCommission,
                adyenFees: adyenFees,
                adyenMarkup: adyenMarkup,
                chargeback: chargeback,
                chargebackCostAllocation: chargebackCostAllocation,
                dcc: dcc,
                interchange: interchange,
                paymentFee: paymentFee,
                refund: refund,
                refundCostAllocation: refundCostAllocation,
                remainder: remainder,
                schemeFee: schemeFee,
                splitLogicId: splitLogicId,
                surcharge: surcharge,
                tip: tip
            )
        )
    }
}
