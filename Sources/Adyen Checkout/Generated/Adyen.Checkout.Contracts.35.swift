public import Adyen_Checkout_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Checkout.Path {
    public struct PaymentLinks: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var paymentLinks: Adyen.Checkout.Path.PaymentLinks { .init(contract: contract) }
}

extension Adyen.Checkout.Path.PaymentLinks {
    public func create(
        amount: Adyen.Checkout.Amount,
        merchantAccount: String,
        reference: String,
        allowedPaymentMethods: [String]? = nil,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        billingAddress: Adyen.Checkout.Address? = nil,
        blockedPaymentMethods: [String]? = nil,
        captureDelayHours: Int32? = nil,
        countryCode: String? = nil,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deliveryAddress: Adyen.Checkout.Address? = nil,
        description: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fundOrigin: Adyen.Checkout.FundOrigin? = nil,
        fundRecipient: Adyen.Checkout.FundRecipient? = nil,
        installmentOptions: [String: Adyen.Checkout.InstallmentOption]? = nil,
        lineItems: [Adyen.Checkout.LineItem]? = nil,
        manualCapture: Bool? = nil,
        mcc: String? = nil,
        merchantOrderReference: String? = nil,
        metadata: [String: String]? = nil,
        platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic? = nil,
        recurringProcessingModel: AdyenCheckoutContracts.API.PaymentLinks.Request.Create.RecurringProcessingModel? = nil,
        requiredShopperFields: [AdyenCheckoutContracts.API.PaymentLinks.Request.Create.RequiredShopperFields]? = nil,
        returnUrl: String? = nil,
        reusable: Bool? = nil,
        riskData: Adyen.Checkout.RiskData? = nil,
        shopperEmail: String? = nil,
        shopperLocale: String? = nil,
        shopperName: Adyen.Checkout.Name? = nil,
        shopperReference: String? = nil,
        shopperStatement: String? = nil,
        showRemovePaymentMethodButton: Bool? = nil,
        socialSecurityNumber: String? = nil,
        splitCardFundingSources: Bool? = nil,
        splits: [Adyen.Checkout.Split]? = nil,
        store: String? = nil,
        storePaymentMethodMode: AdyenCheckoutContracts.API.PaymentLinks.Request.Create.StorePaymentMethodMode? = nil,
        telephoneNumber: String? = nil,
        themeId: String? = nil,
        threeDs2RequestData: Adyen.Checkout.CheckoutSessionThreeDS2RequestData? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentLinkResponse {
        try await self.contract.paymentLinks.create(
            AdyenCheckoutContracts.API.PaymentLinks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.PaymentLinks.Request.Create(
                amount: amount,
                merchantAccount: merchantAccount,
                reference: reference,
                allowedPaymentMethods: allowedPaymentMethods,
                applicationInfo: applicationInfo,
                billingAddress: billingAddress,
                blockedPaymentMethods: blockedPaymentMethods,
                captureDelayHours: captureDelayHours,
                countryCode: countryCode,
                dateOfBirth: dateOfBirth,
                deliverAt: deliverAt,
                deliveryAddress: deliveryAddress,
                description: description,
                expiresAt: expiresAt,
                fundOrigin: fundOrigin,
                fundRecipient: fundRecipient,
                installmentOptions: installmentOptions,
                lineItems: lineItems,
                manualCapture: manualCapture,
                mcc: mcc,
                merchantOrderReference: merchantOrderReference,
                metadata: metadata,
                platformChargebackLogic: platformChargebackLogic,
                recurringProcessingModel: recurringProcessingModel,
                requiredShopperFields: requiredShopperFields,
                returnUrl: returnUrl,
                reusable: reusable,
                riskData: riskData,
                shopperEmail: shopperEmail,
                shopperLocale: shopperLocale,
                shopperName: shopperName,
                shopperReference: shopperReference,
                shopperStatement: shopperStatement,
                showRemovePaymentMethodButton: showRemovePaymentMethodButton,
                socialSecurityNumber: socialSecurityNumber,
                splitCardFundingSources: splitCardFundingSources,
                splits: splits,
                store: store,
                storePaymentMethodMode: storePaymentMethodMode,
                telephoneNumber: telephoneNumber,
                themeId: themeId,
                threeDs2RequestData: threeDs2RequestData
            )
        )
    }
}
