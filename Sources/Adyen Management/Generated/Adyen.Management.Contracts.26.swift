public import Adyen_Management_Contracts_1

extension Adyen.Management.Path.Company {
    public struct Webhooks: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var webhooks: Adyen.Management.Path.Company.Webhooks { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.Webhooks {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListWebhooksResponse {
        try await self.contract.companies.webhooks.list(companyId: self.companyId, AdyenManagementContracts1.Companies.Webhooks.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize))
    }

    public func create(
        active: Bool,
        communicationFormat: AdyenManagementContracts1.Companies.Webhooks.Request.Create.CommunicationFormat,
        filterMerchantAccountType: AdyenManagementContracts1.Companies.Webhooks.Request.Create.FilterMerchantAccountType,
        filterMerchantAccounts: [String],
        type: String,
        url: String,
        acceptsExpiredCertificate: Bool? = nil,
        acceptsSelfSignedCertificate: Bool? = nil,
        acceptsUntrustedRootCertificate: Bool? = nil,
        additionalSettings: Adyen.Management.AdditionalSettings? = nil,
        description: String? = nil,
        encryptionProtocol: AdyenManagementContracts1.Companies.Webhooks.Request.Create.EncryptionProtocol? = nil,
        networkType: AdyenManagementContracts1.Companies.Webhooks.Request.Create.NetworkType? = nil,
        password: String? = nil,
        populateSoapActionHeader: Bool? = nil,
        username: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.Webhook {
        try await self.contract.companies.webhooks.create(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.Webhooks.Request.Create(
                active: active,
                communicationFormat: communicationFormat,
                filterMerchantAccountType: filterMerchantAccountType,
                filterMerchantAccounts: filterMerchantAccounts,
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
