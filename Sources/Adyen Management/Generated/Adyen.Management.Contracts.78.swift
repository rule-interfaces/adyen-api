public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant {
    public struct Store: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let storeId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func store(_ storeId: String) -> Adyen.Management.Path.Merchant.Store { .init(contract: contract, merchantId: merchantId, storeId: storeId) }
}

extension Adyen.Management.Path.Merchant.Store {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.Store { try await self.contract.merchants.stores.get(merchantId: self.merchantId, storeId: self.storeId) }

    public func update(
        address: Adyen.Management.UpdatableAddress? = nil,
        businessLineIds: [String]? = nil,
        description: String? = nil,
        externalReferenceId: String? = nil,
        phoneNumber: String? = nil,
        splitConfiguration: Adyen.Management.StoreSplitConfiguration? = nil,
        status: AdyenManagementContracts2.Merchants.Stores.Request.Update.Status? = nil,
        subMerchantData: Adyen.Management.SubMerchantData? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.Store {
        try await self.contract.merchants.stores.update(
            merchantId: self.merchantId,
            storeId: self.storeId,
            AdyenManagementContracts2.Merchants.Stores.Request.Update(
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
