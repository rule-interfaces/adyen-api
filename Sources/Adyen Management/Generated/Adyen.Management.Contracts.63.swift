import Adyen_Management_Contracts_2
public import Adyen_Management_Types
public import JSON

extension Adyen.Management.Path.Merchant.TerminalThemes {
    public struct Unapply: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant.TerminalThemes {
    public var unapply: Adyen.Management.Path.Merchant.TerminalThemes.Unapply { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.TerminalThemes.Unapply {
    public func callAsFunction() async throws(Adyen.Management.Failure) -> JSON { try await self.contract.merchants.terminalThemes.unapply(merchantId: self.merchantId) }
}
