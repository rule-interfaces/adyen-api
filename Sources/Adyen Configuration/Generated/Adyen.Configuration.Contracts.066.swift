public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct TransactionRules: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var transactionRules: Adyen.Configuration.Path.TransactionRules { .init(contract: contract) }
}

extension Adyen.Configuration.Path.TransactionRules {
    public func create(
        description: String,
        entityKey: Adyen.Configuration.TransactionRuleEntityKey,
        interval: Adyen.Configuration.TransactionRuleInterval,
        reference: String,
        ruleRestrictions: Adyen.Configuration.TransactionRuleRestrictions,
        type: AdyenConfigurationContracts.API.TransactionRules.Request.Create.TypeValue,
        aggregationLevel: String? = nil,
        endDate: String? = nil,
        outcomeType: AdyenConfigurationContracts.API.TransactionRules.Request.Create.OutcomeType? = nil,
        overridesRule: String? = nil,
        purpose: AdyenConfigurationContracts.API.TransactionRules.Request.Create.Purpose? = nil,
        requestType: AdyenConfigurationContracts.API.TransactionRules.Request.Create.RequestType? = nil,
        score: Int32? = nil,
        startDate: String? = nil,
        status: AdyenConfigurationContracts.API.TransactionRules.Request.Create.Status? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRule {
        try await self.contract.transactionRules.create(
            AdyenConfigurationContracts.API.TransactionRules.Request.Create(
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
}
