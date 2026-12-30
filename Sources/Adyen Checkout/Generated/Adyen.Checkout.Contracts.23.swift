public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenCheckoutContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var applePay: AdyenCheckoutContracts.API.ApplePay { get }
            var cancels: AdyenCheckoutContracts.API.Cancels { get }
            var cardDetails: AdyenCheckoutContracts.API.CardDetails { get }
            var donationCampaigns: AdyenCheckoutContracts.API.DonationCampaigns { get }
            var donations: AdyenCheckoutContracts.API.Donations { get }
            var forward: AdyenCheckoutContracts.API.Forward { get }
            var orders: AdyenCheckoutContracts.API.Orders { get }
            var originKeys: AdyenCheckoutContracts.API.OriginKeys { get }
            var paymentLinks: AdyenCheckoutContracts.API.PaymentLinks { get }
            var paymentMethods: AdyenCheckoutContracts.API.PaymentMethods { get }
            var payments: AdyenCheckoutContracts.API.Payments { get }
            var paypal: AdyenCheckoutContracts.API.Paypal { get }
            var sessions: AdyenCheckoutContracts.API.Sessions { get }
            var storedPaymentMethods: AdyenCheckoutContracts.API.StoredPaymentMethods { get }
            var calculateTax: AdyenCheckoutContracts.API.CalculateTax { get }
            var validateShopperId: AdyenCheckoutContracts.API.ValidateShopperId { get }
            var verifyShopperTaxIdentification: AdyenCheckoutContracts.API.VerifyShopperTaxIdentification { get }
        }
    }
}

extension AdyenCheckoutContracts.API: HTTP.Interface {}
