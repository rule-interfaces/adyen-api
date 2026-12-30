import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct AndroidApp: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let id: String
    }
}

extension Adyen.Management.Path.Company {
    public func androidApp(_ id: String) -> Adyen.Management.Path.Company.AndroidApp { .init(contract: contract, companyId: companyId, id: id) }
}

extension Adyen.Management.Path.Company.AndroidApp {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.AndroidApp { try await self.contract.companies.androidApps.get(companyId: self.companyId, id: self.id) }

    public func update() async throws(Adyen.Management.Failure) -> Adyen.Management.ReprocessAndroidAppResponse {
        try await self.contract.companies.androidApps.update(companyId: self.companyId, id: self.id)
    }
}
