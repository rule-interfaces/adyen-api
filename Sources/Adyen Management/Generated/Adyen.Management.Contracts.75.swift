public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct StoreWithReference: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let reference: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func storeWithReference(_ reference: String) -> Adyen.Management.Path.Merchant.StoreWithReference { .init(contract: contract, merchantId: merchantId, reference: reference) }
}
