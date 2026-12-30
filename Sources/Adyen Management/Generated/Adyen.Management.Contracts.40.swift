public import Adyen_Management_Contracts_1

extension Adyen.Management.Path.Company {
    public struct Webhook: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let webhookId: String
    }
}

extension Adyen.Management.Path.Company {
    public func webhook(_ webhookId: String) -> Adyen.Management.Path.Company.Webhook { .init(contract: contract, companyId: companyId, webhookId: webhookId) }
}

extension Adyen.Management.Path.Company.Webhook {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook { try await self.contract.companies.webhooks.get(companyId: self.companyId, webhookId: self.webhookId) }

    public func update(
        acceptsExpiredCertificate: Bool? = nil,
        acceptsSelfSignedCertificate: Bool? = nil,
        acceptsUntrustedRootCertificate: Bool? = nil,
        active: Bool? = nil,
        additionalSettings: Adyen.Management.AdditionalSettings? = nil,
        communicationFormat: AdyenManagementContracts1.Companies.Webhooks.Request.Update.CommunicationFormat? = nil,
        description: String? = nil,
        encryptionProtocol: AdyenManagementContracts1.Companies.Webhooks.Request.Update.EncryptionProtocol? = nil,
        filterMerchantAccountType: AdyenManagementContracts1.Companies.Webhooks.Request.Update.FilterMerchantAccountType? = nil,
        filterMerchantAccounts: [String]? = nil,
        networkType: AdyenManagementContracts1.Companies.Webhooks.Request.Update.NetworkType? = nil,
        password: String? = nil,
        populateSoapActionHeader: Bool? = nil,
        url: String? = nil,
        username: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook {
        try await self.contract.companies.webhooks.update(
            companyId: self.companyId,
            webhookId: self.webhookId,
            AdyenManagementContracts1.Companies.Webhooks.Request.Update(
                acceptsExpiredCertificate: acceptsExpiredCertificate,
                acceptsSelfSignedCertificate: acceptsSelfSignedCertificate,
                acceptsUntrustedRootCertificate: acceptsUntrustedRootCertificate,
                active: active,
                additionalSettings: additionalSettings,
                communicationFormat: communicationFormat,
                description: description,
                encryptionProtocol: encryptionProtocol,
                filterMerchantAccountType: filterMerchantAccountType,
                filterMerchantAccounts: filterMerchantAccounts,
                networkType: networkType,
                password: password,
                populateSoapActionHeader: populateSoapActionHeader,
                url: url,
                username: username
            )
        )
    }

    public func delete() async throws(Adyen.Management.Failure) { try await self.contract.companies.webhooks.delete(companyId: self.companyId, webhookId: self.webhookId) }

    public func generateHmac() async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateHmacKeyResponse {
        try await self.contract.companies.webhooks.generateHmac(companyId: self.companyId, webhookId: self.webhookId)
    }

    public func test(
        merchantIds: [String]? = nil,
        notification: Adyen.Management.CustomNotification? = nil,
        types: [String]? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.TestWebhookResponse {
        try await self.contract.companies.webhooks.test(
            companyId: self.companyId,
            webhookId: self.webhookId,
            AdyenManagementContracts1.Companies.Webhooks.Request.Test(merchantIds: merchantIds, notification: notification, types: types)
        )
    }
}
