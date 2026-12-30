import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct AndroidApps: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var androidApps: Adyen.Management.Path.Company.AndroidApps { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.AndroidApps {
    public func list(
        pageNumber: Int32? = nil,
        pageSize: Int32? = nil,
        packageName: String? = nil,
        versionCode: Int32? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.AndroidAppsResponse {
        try await self.contract.companies.androidApps.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.AndroidApps.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, packageName: packageName, versionCode: versionCode)
        )
    }

    public func create() async throws(Adyen.Management.Failure) -> Adyen.Management.UploadAndroidAppResponse { try await self.contract.companies.androidApps.create(companyId: self.companyId) }
}
