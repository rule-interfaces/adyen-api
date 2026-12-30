public import Adyen_Management_Contracts_2

extension Adyen.Management.Path.Merchant {
    public struct PaymentMethodSettings: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var paymentMethodSettings: Adyen.Management.Path.Merchant.PaymentMethodSettings { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.PaymentMethodSettings {
    public func list(
        storeId: String? = nil,
        businessLineId: String? = nil,
        pageSize: Int32? = nil,
        pageNumber: Int32? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.PaymentMethodResponse {
        try await self.contract.merchants.paymentMethodSettings.list(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.ListQuery(storeId: storeId, businessLineId: businessLineId, pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(
        type: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.TypeValue,
        accel: Adyen.Management.AccelInfo? = nil,
        affirm: Adyen.Management.AffirmInfo? = nil,
        afterpayTouch: Adyen.Management.AfterpayTouchInfo? = nil,
        alipayPlus: Adyen.Management.AlipayPlusInfo? = nil,
        amex: Adyen.Management.AmexInfo? = nil,
        ancv: Adyen.Management.AncvInfo? = nil,
        applePay: Adyen.Management.ApplePayInfo? = nil,
        bcmc: Adyen.Management.BcmcInfo? = nil,
        boncard: Adyen.Management.BoncardInfo? = nil,
        businessLineId: String? = nil,
        carnet: Adyen.Management.CarnetInfo? = nil,
        cartesBancaires: Adyen.Management.CartesBancairesInfo? = nil,
        clearpay: Adyen.Management.ClearpayInfo? = nil,
        countries: [String]? = nil,
        cup: Adyen.Management.GenericPmWithTdiInfo? = nil,
        currencies: [String]? = nil,
        customRoutingFlags: [String]? = nil,
        diners: Adyen.Management.DinersInfo? = nil,
        discover: Adyen.Management.GenericPmWithTdiInfo? = nil,
        ebt: Adyen.Management.EbtInfo? = nil,
        eftDirectdebitCa: Adyen.Management.GenericPmWithTdiInfo? = nil,
        eftposAustralia: Adyen.Management.GenericPmWithTdiInfo? = nil,
        girocard: Adyen.Management.GenericPmWithTdiInfo? = nil,
        givex: Adyen.Management.GivexInfo? = nil,
        googlePay: Adyen.Management.GooglePayInfo? = nil,
        ideal: Adyen.Management.GenericPmWithTdiInfo? = nil,
        interacCard: Adyen.Management.GenericPmWithTdiInfo? = nil,
        jcb: Adyen.Management.JCBInfo? = nil,
        klarna: Adyen.Management.KlarnaInfo? = nil,
        maestro: Adyen.Management.GenericPmWithTdiInfo? = nil,
        maestroUsa: Adyen.Management.GenericPmWithTdiInfo? = nil,
        mc: Adyen.Management.GenericPmWithTdiInfo? = nil,
        mealVoucherFr: Adyen.Management.MealVoucherFRInfo? = nil,
        nyce: Adyen.Management.NyceInfo? = nil,
        paybybankPlaid: Adyen.Management.PayByBankPlaidInfo? = nil,
        paybybankPlaidCa: Adyen.Management.PayByBankPlaidInfo? = nil,
        payme: Adyen.Management.PayMeInfo? = nil,
        paypal: Adyen.Management.PayPalInfo? = nil,
        payto: Adyen.Management.PayToInfo? = nil,
        pix: Adyen.Management.PixInfo? = nil,
        pulse: Adyen.Management.PulseInfo? = nil,
        reference: String? = nil,
        sepadirectdebit: Adyen.Management.SepaDirectDebitInfo? = nil,
        shopperInteraction: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.ShopperInteraction? = nil,
        sodexo: Adyen.Management.SodexoInfo? = nil,
        sofort: Adyen.Management.SofortInfo? = nil,
        star: Adyen.Management.StarInfo? = nil,
        storeIds: [String]? = nil,
        svs: Adyen.Management.SvsInfo? = nil,
        swish: Adyen.Management.SwishInfo? = nil,
        ticket: Adyen.Management.TicketInfo? = nil,
        twint: Adyen.Management.TwintInfo? = nil,
        valuelink: Adyen.Management.ValuelinkInfo? = nil,
        vipps: Adyen.Management.VippsInfo? = nil,
        visa: Adyen.Management.GenericPmWithTdiInfo? = nil,
        wechatpay: Adyen.Management.WeChatPayInfo? = nil,
        wechatpayPos: Adyen.Management.WeChatPayPosInfo? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.PaymentMethod {
        try await self.contract.merchants.paymentMethodSettings.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create(
                type: type,
                accel: accel,
                affirm: affirm,
                afterpayTouch: afterpayTouch,
                alipayPlus: alipayPlus,
                amex: amex,
                ancv: ancv,
                applePay: applePay,
                bcmc: bcmc,
                boncard: boncard,
                businessLineId: businessLineId,
                carnet: carnet,
                cartesBancaires: cartesBancaires,
                clearpay: clearpay,
                countries: countries,
                cup: cup,
                currencies: currencies,
                customRoutingFlags: customRoutingFlags,
                diners: diners,
                discover: discover,
                ebt: ebt,
                eftDirectdebitCa: eftDirectdebitCa,
                eftposAustralia: eftposAustralia,
                girocard: girocard,
                givex: givex,
                googlePay: googlePay,
                ideal: ideal,
                interacCard: interacCard,
                jcb: jcb,
                klarna: klarna,
                maestro: maestro,
                maestroUsa: maestroUsa,
                mc: mc,
                mealVoucherFr: mealVoucherFr,
                nyce: nyce,
                paybybankPlaid: paybybankPlaid,
                paybybankPlaidCa: paybybankPlaidCa,
                payme: payme,
                paypal: paypal,
                payto: payto,
                pix: pix,
                pulse: pulse,
                reference: reference,
                sepadirectdebit: sepadirectdebit,
                shopperInteraction: shopperInteraction,
                sodexo: sodexo,
                sofort: sofort,
                star: star,
                storeIds: storeIds,
                svs: svs,
                swish: swish,
                ticket: ticket,
                twint: twint,
                valuelink: valuelink,
                vipps: vipps,
                visa: visa,
                wechatpay: wechatpay,
                wechatpayPos: wechatpayPos
            )
        )
    }
}
