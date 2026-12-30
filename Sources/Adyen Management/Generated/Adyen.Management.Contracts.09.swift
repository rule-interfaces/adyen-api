import Adyen_Management_Contracts_3
public import Adyen_Management_Types

extension Adyen.Management.Path {
    public struct Stores: Sendable {
        package let contract: AdyenManagementContracts.API
    }
}

extension Adyen.Management.Path {
    public var stores: Adyen.Management.Path.Stores { .init(contract: contract) }
}

extension Adyen.Management.Path.Stores {
    public func list(
        pageNumber: Int32? = nil,
        pageSize: Int32? = nil,
        reference: String? = nil,
        merchantId: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ListStoresResponse {
        try await self.contract.stores.list(AdyenManagementContracts3.Stores.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, reference: reference, merchantId: merchantId))
    }

    public func create(
        address: Adyen.Management.StoreLocation,
        description: String,
        merchantId: String,
        phoneNumber: String,
        shopperStatement: String,
        businessLineIds: [String]? = nil,
        externalReferenceId: String? = nil,
        localizedInformation: Adyen.Management.LocalizedInformation? = nil,
        reference: String? = nil,
        splitConfiguration: Adyen.Management.StoreSplitConfiguration? = nil,
        subMerchantData: Adyen.Management.SubMerchantData? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.Store {
        try await self.contract.stores.create(
            AdyenManagementContracts3.Stores.Request.Create(
                address: address,
                description: description,
                merchantId: merchantId,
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
