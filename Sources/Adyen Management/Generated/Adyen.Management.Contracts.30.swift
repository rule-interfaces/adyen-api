import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct ClientCertificates: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var clientCertificates: Adyen.Management.Path.Company.ClientCertificates { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.ClientCertificates {
    public func list() async throws(Adyen.Management.Failure) -> Adyen.Management.CertificateSearchResponse { try await self.contract.companies.clientCertificates.list(companyId: self.companyId) }

    public func create(apiCredential: String, certificateSigningRequest: String) async throws(Adyen.Management.Failure) -> Adyen.Management.ClientCertificateWithChain {
        try await self.contract.companies.clientCertificates.create(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.ClientCertificates.Request.Create(apiCredential: apiCredential, certificateSigningRequest: certificateSigningRequest)
        )
    }
}
