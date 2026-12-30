public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct AccountHolders: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var accountHolders: Adyen.Configuration.Path.AccountHolders { .init(contract: contract) }
}

extension Adyen.Configuration.Path.AccountHolders {
    public func create(
        legalEntityId: String,
        balancePlatform: String? = nil,
        capabilities: [String: Adyen.Configuration.AccountHolderCapability]? = nil,
        contactDetails: Adyen.Configuration.ContactDetails? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        migratedAccountHolderCode: String? = nil,
        reference: String? = nil,
        timeZone: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AccountHolder {
        try await self.contract.accountHolders.create(
            AdyenConfigurationContracts.API.AccountHolders.Request.Create(
                legalEntityId: legalEntityId,
                balancePlatform: balancePlatform,
                capabilities: capabilities,
                contactDetails: contactDetails,
                description: description,
                metadata: metadata,
                migratedAccountHolderCode: migratedAccountHolderCode,
                reference: reference,
                timeZone: timeZone
            )
        )
    }
}
