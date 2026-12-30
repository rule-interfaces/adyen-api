import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct BillingEntities: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var billingEntities: Adyen.Management.Path.Merchant.BillingEntities { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.BillingEntities {
    public func list(name: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.BillingEntitiesResponse {
        try await self.contract.merchants.billingEntities.list(merchantId: self.merchantId, AdyenManagementContracts2.Merchants.BillingEntities.Request.ListQuery(name: name))
    }
}
