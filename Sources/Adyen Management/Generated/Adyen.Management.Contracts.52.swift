import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct ShippingLocations: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var shippingLocations: Adyen.Management.Path.Merchant.ShippingLocations { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.ShippingLocations {
    public func list(name: String? = nil, offset: Int32? = nil, limit: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ShippingLocationsResponse {
        try await self.contract.merchants.shippingLocations.list(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.ShippingLocations.Request.ListQuery(name: name, offset: offset, limit: limit)
        )
    }

    public func create(
        address: Adyen.Management.Address? = nil,
        contact: Adyen.Management.Contact? = nil,
        id: String? = nil,
        name: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ShippingLocation {
        try await self.contract.merchants.shippingLocations.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.ShippingLocations.Request.Create(address: address, contact: contact, id: id, name: name)
        )
    }
}
