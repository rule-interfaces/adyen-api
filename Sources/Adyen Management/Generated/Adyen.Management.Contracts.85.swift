public import Adyen_Management_Contracts_3

extension Adyen.Management.Path {
    public struct Store: Sendable {
        package let contract: AdyenManagementContracts.API
        package let storeId: String
    }
}

extension Adyen.Management.Path {
    public func store(_ storeId: String) -> Adyen.Management.Path.Store { .init(contract: contract, storeId: storeId) }
}

extension Adyen.Management.Path.Store {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.Store { try await self.contract.stores.get(storeId: self.storeId) }

    public func update(
        address: Adyen.Management.UpdatableAddress? = nil,
        businessLineIds: [String]? = nil,
        description: String? = nil,
        externalReferenceId: String? = nil,
        phoneNumber: String? = nil,
        splitConfiguration: Adyen.Management.StoreSplitConfiguration? = nil,
        status: AdyenManagementContracts3.Stores.Request.Update.Status? = nil,
        subMerchantData: Adyen.Management.SubMerchantData? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.Store {
        try await self.contract.stores.update(
            storeId: self.storeId,
            AdyenManagementContracts3.Stores.Request.Update(
                address: address,
                businessLineIds: businessLineIds,
                description: description,
                externalReferenceId: externalReferenceId,
                phoneNumber: phoneNumber,
                splitConfiguration: splitConfiguration,
                status: status,
                subMerchantData: subMerchantData
            )
        )
    }
}
