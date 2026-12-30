public import Adyen_Checkout_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Checkout.Path {
    public struct Donations: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var donations: Adyen.Checkout.Path.Donations { .init(contract: contract) }
}

extension Adyen.Checkout.Path.Donations {
    public func create(
        amount: Adyen.Checkout.Amount,
        merchantAccount: String,
        reference: String,
        returnUrl: String,
        accountInfo: Adyen.Checkout.AccountInfo? = nil,
        applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
        authenticationData: Adyen.Checkout.AuthenticationData? = nil,
        billingAddress: Adyen.Checkout.BillingAddress? = nil,
        browserInfo: Adyen.Checkout.BrowserInfo? = nil,
        channel: AdyenCheckoutContracts.API.Donations.Request.Create.Channel? = nil,
        checkoutAttemptId: String? = nil,
        countryCode: String? = nil,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deliveryAddress: Adyen.Checkout.DeliveryAddress? = nil,
        deviceFingerprint: String? = nil,
        donationAccount: String? = nil,
        donationCampaignId: String? = nil,
        donationOriginalPspReference: String? = nil,
        donationToken: String? = nil,
        lineItems: [Adyen.Checkout.LineItem]? = nil,
        merchantRiskIndicator: Adyen.Checkout.MerchantRiskIndicator? = nil,
        metadata: [String: String]? = nil,
        mpiData: Adyen.Checkout.ThreeDSecureData? = nil,
        origin: String? = nil,
        paymentMethod: AdyenCheckoutContracts.API.Donations.Request.Create.PaymentMethod? = nil,
        recurringProcessingModel: AdyenCheckoutContracts.API.Donations.Request.Create.RecurringProcessingModel? = nil,
        redirectFromIssuerMethod: String? = nil,
        redirectToIssuerMethod: String? = nil,
        sessionValidity: String? = nil,
        shopperEmail: String? = nil,
        shopperIp: String? = nil,
        shopperInteraction: AdyenCheckoutContracts.API.Donations.Request.Create.ShopperInteraction? = nil,
        shopperLocale: String? = nil,
        shopperName: Adyen.Checkout.ShopperName? = nil,
        shopperReference: String? = nil,
        socialSecurityNumber: String? = nil,
        store: String? = nil,
        telephoneNumber: String? = nil,
        threeDs2RequestData: Adyen.Checkout.ThreeDS2RequestFields? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.DonationPaymentResponse {
        try await self.contract.donations.create(
            AdyenCheckoutContracts.API.Donations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.Donations.Request.Create(
                amount: amount,
                merchantAccount: merchantAccount,
                reference: reference,
                returnUrl: returnUrl,
                accountInfo: accountInfo,
                applicationInfo: applicationInfo,
                authenticationData: authenticationData,
                billingAddress: billingAddress,
                browserInfo: browserInfo,
                channel: channel,
                checkoutAttemptId: checkoutAttemptId,
                countryCode: countryCode,
                dateOfBirth: dateOfBirth,
                deliveryAddress: deliveryAddress,
                deviceFingerprint: deviceFingerprint,
                donationAccount: donationAccount,
                donationCampaignId: donationCampaignId,
                donationOriginalPspReference: donationOriginalPspReference,
                donationToken: donationToken,
                lineItems: lineItems,
                merchantRiskIndicator: merchantRiskIndicator,
                metadata: metadata,
                mpiData: mpiData,
                origin: origin,
                paymentMethod: paymentMethod,
                recurringProcessingModel: recurringProcessingModel,
                redirectFromIssuerMethod: redirectFromIssuerMethod,
                redirectToIssuerMethod: redirectToIssuerMethod,
                sessionValidity: sessionValidity,
                shopperEmail: shopperEmail,
                shopperIp: shopperIp,
                shopperInteraction: shopperInteraction,
                shopperLocale: shopperLocale,
                shopperName: shopperName,
                shopperReference: shopperReference,
                socialSecurityNumber: socialSecurityNumber,
                store: store,
                telephoneNumber: telephoneNumber,
                threeDs2RequestData: threeDs2RequestData
            )
        )
    }
}
