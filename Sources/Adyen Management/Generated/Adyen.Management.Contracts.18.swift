import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct ShippingLocations: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var shippingLocations: Adyen.Management.Path.Company.ShippingLocations { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.ShippingLocations {
    public func list(name: String? = nil, offset: Int32? = nil, limit: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ShippingLocationsResponse {
        try await self.contract.companies.shippingLocations.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.ShippingLocations.Request.ListQuery(name: name, offset: offset, limit: limit)
        )
    }

    public func create(
        address: Adyen.Management.Address? = nil,
        contact: Adyen.Management.Contact? = nil,
        id: String? = nil,
        name: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ShippingLocation {
        try await self.contract.companies.shippingLocations.create(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.ShippingLocations.Request.Create(address: address, contact: contact, id: id, name: name)
        )
    }
}
