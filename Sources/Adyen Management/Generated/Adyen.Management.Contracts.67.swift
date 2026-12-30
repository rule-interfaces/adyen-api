import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct PaymentMethodSetting: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let paymentMethodId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func paymentMethodSetting(_ paymentMethodId: String) -> Adyen.Management.Path.Merchant.PaymentMethodSetting {
        .init(contract: contract, merchantId: merchantId, paymentMethodId: paymentMethodId)
    }
}

extension Adyen.Management.Path.Merchant.PaymentMethodSetting {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.PaymentMethod {
        try await self.contract.merchants.paymentMethodSettings.get(merchantId: self.merchantId, paymentMethodId: self.paymentMethodId)
    }

    public func update(
        accel: Adyen.Management.AccelUpdateInfo? = nil,
        affirm: Adyen.Management.AffirmUpdateInfo? = nil,
        bcmc: Adyen.Management.BcmcUpdateInfo? = nil,
        boncard: Adyen.Management.BoncardUpdateInfo? = nil,
        carnet: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        cartesBancaires: Adyen.Management.CartesBancairesUpdateInfo? = nil,
        cashapp: Adyen.Management.CashAppUpdateInfo? = nil,
        countries: [String]? = nil,
        cup: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        currencies: [String]? = nil,
        customRoutingFlags: [String]? = nil,
        diners: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        discover: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        ebt: Adyen.Management.EbtUpdateInfo? = nil,
        eftDirectdebitCa: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        eftposAustralia: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        enabled: Bool? = nil,
        girocard: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        ideal: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        interacCard: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        jcb: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        maestro: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        maestroUsa: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        mc: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
        nyce: Adyen.Management.NyceUpdateInfo? = nil,
        paybybankPlaid: Adyen.Management.PayByBankPlaidUpdateInfo? = nil,
        paybybankPlaidCa: Adyen.Management.PayByBankPlaidUpdateInfo? = nil,
        pulse: Adyen.Management.PulseUpdateInfo? = nil,
        sepadirectdebit: Adyen.Management.SepaDirectDebitUpdateInfo? = nil,
        star: Adyen.Management.StarUpdateInfo? = nil,
        storeId: String? = nil,
        storeIds: [String]? = nil,
        visa: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.PaymentMethod {
        try await self.contract.merchants.paymentMethodSettings.update(
            merchantId: self.merchantId,
            paymentMethodId: self.paymentMethodId,
            AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Update(
                accel: accel,
                affirm: affirm,
                bcmc: bcmc,
                boncard: boncard,
                carnet: carnet,
                cartesBancaires: cartesBancaires,
                cashapp: cashapp,
                countries: countries,
                cup: cup,
                currencies: currencies,
                customRoutingFlags: customRoutingFlags,
                diners: diners,
                discover: discover,
                ebt: ebt,
                eftDirectdebitCa: eftDirectdebitCa,
                eftposAustralia: eftposAustralia,
                enabled: enabled,
                girocard: girocard,
                ideal: ideal,
                interacCard: interacCard,
                jcb: jcb,
                maestro: maestro,
                maestroUsa: maestroUsa,
                mc: mc,
                nyce: nyce,
                paybybankPlaid: paybybankPlaid,
                paybybankPlaidCa: paybybankPlaidCa,
                pulse: pulse,
                sepadirectdebit: sepadirectdebit,
                star: star,
                storeId: storeId,
                storeIds: storeIds,
                visa: visa
            )
        )
    }

    public func addApplePayDomains(domains: [String]) async throws(Adyen.Management.Failure) {
        try await self.contract.merchants.paymentMethodSettings.addApplePayDomains(
            merchantId: self.merchantId,
            paymentMethodId: self.paymentMethodId,
            AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.AddApplePayDomains(domains: domains)
        )
    }
}
