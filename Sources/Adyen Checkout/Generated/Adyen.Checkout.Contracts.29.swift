public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct DonationCampaigns: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var donationCampaigns: Adyen.Checkout.Path.DonationCampaigns { .init(contract: contract) }
}

extension Adyen.Checkout.Path.DonationCampaigns {
    public func list(
        currency: String,
        merchantAccount: String,
        label: String? = nil,
        locale: String? = nil,
        store: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.DonationCampaignsResponse {
        try await self.contract.donationCampaigns.list(
            AdyenCheckoutContracts.API.DonationCampaigns.Request.ListHeaders(idempotencyKey: idempotencyKey),
            AdyenCheckoutContracts.API.DonationCampaigns.Request.List(currency: currency, merchantAccount: merchantAccount, label: label, locale: locale, store: store)
        )
    }
}
