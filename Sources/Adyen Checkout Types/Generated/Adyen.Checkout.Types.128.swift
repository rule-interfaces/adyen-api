import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCaptureResponse: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentPspReference")
        public var paymentPspReference: String
        @Named("pspReference")
        public var pspReference: String
        public let status: Adyen.Checkout.PaymentCaptureResponse.Status
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        @Named("platformChargebackLogic")
        public var platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic?
        public var reference: String?
        public var splits: [Adyen.Checkout.Split]?
        @Named("subMerchants")
        public var subMerchants: [Adyen.Checkout.SubMerchantInfo]?

        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            paymentPspReference: String,
            pspReference: String,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic? = nil,
            reference: String? = nil,
            splits: [Adyen.Checkout.Split]? = nil,
            subMerchants: [Adyen.Checkout.SubMerchantInfo]? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.paymentPspReference = paymentPspReference
            self.pspReference = pspReference
            self.lineItems = lineItems
            self.platformChargebackLogic = platformChargebackLogic
            self.reference = reference
            self.splits = splits
            self.subMerchants = subMerchants
            self.status = .received
        }

        private init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            paymentPspReference: String,
            pspReference: String,
            status: Adyen.Checkout.PaymentCaptureResponse.Status,
            lineItems: [Adyen.Checkout.LineItem]?,
            platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic?,
            reference: String?,
            splits: [Adyen.Checkout.Split]?,
            subMerchants: [Adyen.Checkout.SubMerchantInfo]?
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.paymentPspReference = paymentPspReference
            self.pspReference = pspReference
            self.status = status
            self.lineItems = lineItems
            self.platformChargebackLogic = platformChargebackLogic
            self.reference = reference
            self.splits = splits
            self.subMerchants = subMerchants
        }
    }
}

extension Adyen.Checkout.PaymentCaptureResponse.Status {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PaymentCaptureResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case received
    }
}
