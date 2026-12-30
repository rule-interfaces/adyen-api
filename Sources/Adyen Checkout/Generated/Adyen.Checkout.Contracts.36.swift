public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct PaymentMethods: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var paymentMethods: Adyen.Checkout.Path.PaymentMethods { .init(contract: contract) }
}

extension Adyen.Checkout.Path.PaymentMethods {
    public func list(
        merchantAccount: String,
        additionalData: [String: String]? = nil,
        allowedPaymentMethods: [String]? = nil,
        amount: Adyen.Checkout.Amount? = nil,
        blockedPaymentMethods: [String]? = nil,
        browserInfo: Adyen.Checkout.BrowserInfo? = nil,
        channel: AdyenCheckoutContracts.API.PaymentMethods.Request.List.Channel? = nil,
        countryCode: String? = nil,
        order: Adyen.Checkout.EncryptedOrderData? = nil,
        shopperConversionId: String? = nil,
        shopperEmail: String? = nil,
        shopperIp: String? = nil,
        shopperLocale: String? = nil,
        shopperReference: String? = nil,
        splitCardFundingSources: Bool? = nil,
        store: String? = nil,
        storeFiltrationMode: AdyenCheckoutContracts.API.PaymentMethods.Request.List.StoreFiltrationMode? = nil,
        telephoneNumber: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentMethodsResponse {
        try await self.contract.paymentMethods.list(
            AdyenCheckoutContracts.API.PaymentMethods.Request.ListHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.PaymentMethods.Request.List(
                merchantAccount: merchantAccount,
                additionalData: additionalData,
                allowedPaymentMethods: allowedPaymentMethods,
                amount: amount,
                blockedPaymentMethods: blockedPaymentMethods,
                browserInfo: browserInfo,
                channel: channel,
                countryCode: countryCode,
                order: order,
                shopperConversionId: shopperConversionId,
                shopperEmail: shopperEmail,
                shopperIp: shopperIp,
                shopperLocale: shopperLocale,
                shopperReference: shopperReference,
                splitCardFundingSources: splitCardFundingSources,
                store: store,
                storeFiltrationMode: storeFiltrationMode,
                telephoneNumber: telephoneNumber
            )
        )
    }
}
