public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant {
    public struct Webhooks: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var webhooks: Adyen.Management.Path.Merchant.Webhooks { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.Webhooks {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListWebhooksResponse {
        try await self.contract.merchants.webhooks.list(merchantId: self.merchantId, AdyenManagementContracts2.Merchants.Webhooks.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize))
    }

    public func create(
        active: Bool,
        communicationFormat: AdyenManagementContracts2.Merchants.Webhooks.Request.Create.CommunicationFormat,
        type: String,
        url: String,
        acceptsExpiredCertificate: Bool? = nil,
        acceptsSelfSignedCertificate: Bool? = nil,
        acceptsUntrustedRootCertificate: Bool? = nil,
        additionalSettings: Adyen.Management.AdditionalSettings? = nil,
        description: String? = nil,
        encryptionProtocol: AdyenManagementContracts2.Merchants.Webhooks.Request.Create.EncryptionProtocol? = nil,
        networkType: AdyenManagementContracts2.Merchants.Webhooks.Request.Create.NetworkType? = nil,
        password: String? = nil,
        populateSoapActionHeader: Bool? = nil,
        username: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook {
        try await self.contract.merchants.webhooks.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.Webhooks.Request.Create(
                active: active,
                communicationFormat: communicationFormat,
                type: type,
                url: url,
                acceptsExpiredCertificate: acceptsExpiredCertificate,
                acceptsSelfSignedCertificate: acceptsSelfSignedCertificate,
                acceptsUntrustedRootCertificate: acceptsUntrustedRootCertificate,
                additionalSettings: additionalSettings,
                description: description,
                encryptionProtocol: encryptionProtocol,
                networkType: networkType,
                password: password,
                populateSoapActionHeader: populateSoapActionHeader,
                username: username
            )
        )
    }
}
