import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path {
    public struct Merchants: Sendable {
        package let contract: AdyenManagementContracts.API
    }
}

extension Adyen.Management.Path {
    public var merchants: Adyen.Management.Path.Merchants { .init(contract: contract) }
}

extension Adyen.Management.Path.Merchants {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListMerchantResponse {
        try await self.contract.merchants.list(AdyenManagementContracts2.Merchants.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize))
    }

    public func create(
        companyId: String,
        businessLineId: String? = nil,
        description: String? = nil,
        legalEntityId: String? = nil,
        pricingPlan: String? = nil,
        reference: String? = nil,
        salesChannels: [String]? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateMerchantResponse {
        try await self.contract.merchants.create(
            AdyenManagementContracts2.Merchants.Request.Create(
                companyId: companyId,
                businessLineId: businessLineId,
                description: description,
                legalEntityId: legalEntityId,
                pricingPlan: pricingPlan,
                reference: reference,
                salesChannels: salesChannels
            )
        )
    }
}
