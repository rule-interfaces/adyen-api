public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant {
    public struct Webhook: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let webhookId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func webhook(_ webhookId: String) -> Adyen.Management.Path.Merchant.Webhook { .init(contract: contract, merchantId: merchantId, webhookId: webhookId) }
}

extension Adyen.Management.Path.Merchant.Webhook {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook { try await self.contract.merchants.webhooks.get(merchantId: self.merchantId, webhookId: self.webhookId) }

    public func update(
        acceptsExpiredCertificate: Bool? = nil,
        acceptsSelfSignedCertificate: Bool? = nil,
        acceptsUntrustedRootCertificate: Bool? = nil,
        active: Bool? = nil,
        additionalSettings: Adyen.Management.AdditionalSettings? = nil,
        communicationFormat: AdyenManagementContracts2.Merchants.Webhooks.Request.Update.CommunicationFormat? = nil,
        description: String? = nil,
        encryptionProtocol: AdyenManagementContracts2.Merchants.Webhooks.Request.Update.EncryptionProtocol? = nil,
        networkType: AdyenManagementContracts2.Merchants.Webhooks.Request.Update.NetworkType? = nil,
        password: String? = nil,
        populateSoapActionHeader: Bool? = nil,
        url: String? = nil,
        username: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook {
        try await self.contract.merchants.webhooks.update(
            merchantId: self.merchantId,
            webhookId: self.webhookId,
            AdyenManagementContracts2.Merchants.Webhooks.Request.Update(
                acceptsExpiredCertificate: acceptsExpiredCertificate,
                acceptsSelfSignedCertificate: acceptsSelfSignedCertificate,
                acceptsUntrustedRootCertificate: acceptsUntrustedRootCertificate,
                active: active,
                additionalSettings: additionalSettings,
                communicationFormat: communicationFormat,
                description: description,
                encryptionProtocol: encryptionProtocol,
                networkType: networkType,
                password: password,
                populateSoapActionHeader: populateSoapActionHeader,
                url: url,
                username: username
            )
        )
    }

    public func delete() async throws(Adyen.Management.Failure) { try await self.contract.merchants.webhooks.delete(merchantId: self.merchantId, webhookId: self.webhookId) }

    public func generateHmac() async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateHmacKeyResponse {
        try await self.contract.merchants.webhooks.generateHmac(merchantId: self.merchantId, webhookId: self.webhookId)
    }

    public func test(notification: Adyen.Management.CustomNotification? = nil, types: [String]? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.TestWebhookResponse {
        try await self.contract.merchants.webhooks.test(
            merchantId: self.merchantId,
            webhookId: self.webhookId,
            AdyenManagementContracts2.Merchants.Webhooks.Request.Test(notification: notification, types: types)
        )
    }
}
