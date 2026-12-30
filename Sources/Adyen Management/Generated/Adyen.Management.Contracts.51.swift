import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct PayoutSettings: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var payoutSettings: Adyen.Management.Path.Merchant.PayoutSettings { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.PayoutSettings {
    public func list() async throws(Adyen.Management.Failure) -> Adyen.Management.PayoutSettingsResponse { try await self.contract.merchants.payoutSettings.list(merchantId: self.merchantId) }

    public func create(transferInstrumentId: String, enabled: Bool? = nil, enabledFromDate: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.PayoutSettings {
        try await self.contract.merchants.payoutSettings.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.PayoutSettings.Request.Create(transferInstrumentId: transferInstrumentId, enabled: enabled, enabledFromDate: enabledFromDate)
        )
    }
}
