import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct Stores: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var stores: Adyen.Management.Path.Merchant.Stores { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.Stores {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil, reference: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListStoresResponse {
        try await self.contract.merchants.stores.list(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.Stores.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, reference: reference)
        )
    }

    public func create(
        address: Adyen.Management.StoreLocation,
        description: String,
        phoneNumber: String,
        shopperStatement: String,
        businessLineIds: [String]? = nil,
        externalReferenceId: String? = nil,
        localizedInformation: Adyen.Management.LocalizedInformation? = nil,
        reference: String? = nil,
        splitConfiguration: Adyen.Management.StoreSplitConfiguration? = nil,
        subMerchantData: Adyen.Management.SubMerchantData? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.Store {
        try await self.contract.merchants.stores.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.Stores.Request.Create(
                address: address,
                description: description,
                phoneNumber: phoneNumber,
                shopperStatement: shopperStatement,
                businessLineIds: businessLineIds,
                externalReferenceId: externalReferenceId,
                localizedInformation: localizedInformation,
                reference: reference,
                splitConfiguration: splitConfiguration,
                subMerchantData: subMerchantData
            )
        )
    }
}
