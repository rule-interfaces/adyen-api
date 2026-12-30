import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct AndroidCertificates: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var androidCertificates: Adyen.Management.Path.Company.AndroidCertificates { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.AndroidCertificates {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil, certificateName: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.AndroidCertificatesResponse {
        try await self.contract.companies.androidCertificates.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.AndroidCertificates.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, certificateName: certificateName)
        )
    }

    public func create() async throws(Adyen.Management.Failure) -> Adyen.Management.UploadAndroidCertificateResponse {
        try await self.contract.companies.androidCertificates.create(companyId: self.companyId)
    }
}
