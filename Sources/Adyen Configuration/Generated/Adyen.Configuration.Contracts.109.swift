public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct TransactionRule: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let transactionRuleId: String
    }
}

extension Adyen.Configuration.Path {
    public func transactionRule(_ transactionRuleId: String) -> Adyen.Configuration.Path.TransactionRule { .init(contract: contract, transactionRuleId: transactionRuleId) }
}

extension Adyen.Configuration.Path.TransactionRule {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRuleResponse {
        try await self.contract.transactionRules.get(transactionRuleId: self.transactionRuleId)
    }

    public func update(
        description: String,
        entityKey: Adyen.Configuration.TransactionRuleEntityKey,
        interval: Adyen.Configuration.TransactionRuleInterval,
        reference: String,
        ruleRestrictions: Adyen.Configuration.TransactionRuleRestrictions,
        type: AdyenConfigurationContracts.API.TransactionRules.Request.Update.TypeValue,
        aggregationLevel: String? = nil,
        endDate: String? = nil,
        outcomeType: AdyenConfigurationContracts.API.TransactionRules.Request.Update.OutcomeType? = nil,
        overridesRule: String? = nil,
        purpose: AdyenConfigurationContracts.API.TransactionRules.Request.Update.Purpose? = nil,
        requestType: AdyenConfigurationContracts.API.TransactionRules.Request.Update.RequestType? = nil,
        score: Int32? = nil,
        startDate: String? = nil,
        status: AdyenConfigurationContracts.API.TransactionRules.Request.Update.Status? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRule {
        try await self.contract.transactionRules.update(
            transactionRuleId: self.transactionRuleId,
            AdyenConfigurationContracts.API.TransactionRules.Request.Update(
                description: description,
                entityKey: entityKey,
                interval: interval,
                reference: reference,
                ruleRestrictions: ruleRestrictions,
                type: type,
                aggregationLevel: aggregationLevel,
                endDate: endDate,
                outcomeType: outcomeType,
                overridesRule: overridesRule,
                purpose: purpose,
                requestType: requestType,
                score: score,
                startDate: startDate,
                status: status
            )
        )
    }

    public func delete() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRule {
        try await self.contract.transactionRules.delete(transactionRuleId: self.transactionRuleId)
    }
}
