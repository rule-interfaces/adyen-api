public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct AccountHolder: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path {
    public func accountHolder(_ id: String) -> Adyen.Configuration.Path.AccountHolder { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.AccountHolder {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AccountHolder { try await self.contract.accountHolders.get(id: self.id) }

    public func update(
        balancePlatform: String? = nil,
        capabilities: [String: Adyen.Configuration.AccountHolderCapability]? = nil,
        contactDetails: Adyen.Configuration.ContactDetails? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        migratedAccountHolderCode: String? = nil,
        primaryBalanceAccount: String? = nil,
        reference: String? = nil,
        status: AdyenConfigurationContracts.API.AccountHolders.Request.Update.Status? = nil,
        timeZone: String? = nil,
        verificationDeadlines: [Adyen.Configuration.VerificationDeadline]? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AccountHolder {
        try await self.contract.accountHolders.update(
            id: self.id,
            AdyenConfigurationContracts.API.AccountHolders.Request.Update(
                balancePlatform: balancePlatform,
                capabilities: capabilities,
                contactDetails: contactDetails,
                description: description,
                metadata: metadata,
                migratedAccountHolderCode: migratedAccountHolderCode,
                primaryBalanceAccount: primaryBalanceAccount,
                reference: reference,
                status: status,
                timeZone: timeZone,
                verificationDeadlines: verificationDeadlines
            )
        )
    }
}
