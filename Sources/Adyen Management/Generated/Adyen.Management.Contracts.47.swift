import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path {
    public struct Merchant: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path {
    public func merchant(_ merchantId: String) -> Adyen.Management.Path.Merchant { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.Merchant { try await self.contract.merchants.get(merchantId: self.merchantId) }

    public func activate() async throws(Adyen.Management.Failure) -> Adyen.Management.RequestActivationResponse { try await self.contract.merchants.activate(merchantId: self.merchantId) }
}
