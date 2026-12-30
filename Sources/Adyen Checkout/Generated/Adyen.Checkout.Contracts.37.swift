public import Adyen_Checkout_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Checkout.Path.PaymentMethods {
    public struct Balance: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path.PaymentMethods {
    public var balance: Adyen.Checkout.Path.PaymentMethods.Balance { .init(contract: contract) }
}

extension Adyen.Checkout.Path.PaymentMethods.Balance {
    public func get(
        amount: Adyen.Checkout.Amount,
        merchantAccount: String,
        paymentMethod: [String: String],
        accountInfo: Adyen.Checkout.AccountInfo? = nil,
        additionalAmount: Adyen.Checkout.Amount? = nil,
        additionalData: [String: String]? = nil,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        billingAddress: Adyen.Checkout.Address? = nil,
        browserInfo: Adyen.Checkout.BrowserInfo? = nil,
        captureDelayHours: Int32? = nil,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dccQuote: Adyen.Checkout.ForexQuote? = nil,
        deliveryAddress: Adyen.Checkout.Address? = nil,
        deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deviceFingerprint: String? = nil,
        fraudOffset: Int32? = nil,
        installments: Adyen.Checkout.Installments? = nil,
        localizedShopperStatement: [String: String]? = nil,
        mcc: String? = nil,
        merchantOrderReference: String? = nil,
        merchantRiskIndicator: Adyen.Checkout.MerchantRiskIndicator? = nil,
        metadata: [String: String]? = nil,
        orderReference: String? = nil,
        recurring: Adyen.Checkout.Recurring? = nil,
        recurringProcessingModel: AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.RecurringProcessingModel? = nil,
        reference: String? = nil,
        selectedBrand: String? = nil,
        selectedRecurringDetailReference: String? = nil,
        sessionId: String? = nil,
        shopperEmail: String? = nil,
        shopperIp: String? = nil,
        shopperInteraction: AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.ShopperInteraction? = nil,
        shopperLocale: String? = nil,
        shopperName: Adyen.Checkout.Name? = nil,
        shopperReference: String? = nil,
        shopperStatement: String? = nil,
        socialSecurityNumber: String? = nil,
        splits: [Adyen.Checkout.Split]? = nil,
        store: String? = nil,
        telephoneNumber: String? = nil,
        threeDs2RequestData: Adyen.Checkout.ThreeDS2RequestData? = nil,
        threeDsAuthenticationOnly: Bool? = nil,
        totalsGroup: String? = nil,
        trustedShopper: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.BalanceCheckResponse {
        try await self.contract.paymentMethods.balance.get(
            AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.GetHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get(
                amount: amount,
                merchantAccount: merchantAccount,
                paymentMethod: paymentMethod,
                accountInfo: accountInfo,
                additionalAmount: additionalAmount,
                additionalData: additionalData,
                applicationInfo: applicationInfo,
                billingAddress: billingAddress,
                browserInfo: browserInfo,
                captureDelayHours: captureDelayHours,
                dateOfBirth: dateOfBirth,
                dccQuote: dccQuote,
                deliveryAddress: deliveryAddress,
                deliveryDate: deliveryDate,
                deviceFingerprint: deviceFingerprint,
                fraudOffset: fraudOffset,
                installments: installments,
                localizedShopperStatement: localizedShopperStatement,
                mcc: mcc,
                merchantOrderReference: merchantOrderReference,
                merchantRiskIndicator: merchantRiskIndicator,
                metadata: metadata,
                orderReference: orderReference,
                recurring: recurring,
                recurringProcessingModel: recurringProcessingModel,
                reference: reference,
                selectedBrand: selectedBrand,
                selectedRecurringDetailReference: selectedRecurringDetailReference,
                sessionId: sessionId,
                shopperEmail: shopperEmail,
                shopperIp: shopperIp,
                shopperInteraction: shopperInteraction,
                shopperLocale: shopperLocale,
                shopperName: shopperName,
                shopperReference: shopperReference,
                shopperStatement: shopperStatement,
                socialSecurityNumber: socialSecurityNumber,
                splits: splits,
                store: store,
                telephoneNumber: telephoneNumber,
                threeDs2RequestData: threeDs2RequestData,
                threeDsAuthenticationOnly: threeDsAuthenticationOnly,
                totalsGroup: totalsGroup,
                trustedShopper: trustedShopper
            )
        )
    }
}
