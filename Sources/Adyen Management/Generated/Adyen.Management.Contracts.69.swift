import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct PayoutSetting: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let payoutSettingsId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func payoutSetting(_ payoutSettingsId: String) -> Adyen.Management.Path.Merchant.PayoutSetting { .init(contract: contract, merchantId: merchantId, payoutSettingsId: payoutSettingsId) }
}

extension Adyen.Management.Path.Merchant.PayoutSetting {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.PayoutSettings {
        try await self.contract.merchants.payoutSettings.get(merchantId: self.merchantId, payoutSettingsId: self.payoutSettingsId)
    }

    public func update(enabled: Bool? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.PayoutSettings {
        try await self.contract.merchants.payoutSettings.update(
            merchantId: self.merchantId,
            payoutSettingsId: self.payoutSettingsId,
            AdyenManagementContracts2.Merchants.PayoutSettings.Request.Update(enabled: enabled)
        )
    }

    public func delete() async throws(Adyen.Management.Failure) { try await self.contract.merchants.payoutSettings.delete(merchantId: self.merchantId, payoutSettingsId: self.payoutSettingsId) }
}
