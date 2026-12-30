import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentRefundResponse: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentPspReference")
        public var paymentPspReference: String
        @Named("pspReference")
        public var pspReference: String
        public let status: Adyen.Checkout.PaymentRefundResponse.Status
        @Named("capturePspReference")
        public var capturePspReference: String?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        @Named("merchantRefundReason")
        public var merchantRefundReason: Adyen.Checkout.PaymentRefundResponse.MerchantRefundReason?
        public var reference: String?
        public var splits: [Adyen.Checkout.Split]?
        public var store: String?

        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            paymentPspReference: String,
            pspReference: String,
            capturePspReference: String? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            merchantRefundReason: Adyen.Checkout.PaymentRefundResponse.MerchantRefundReason? = nil,
            reference: String? = nil,
            splits: [Adyen.Checkout.Split]? = nil,
            store: String? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.paymentPspReference = paymentPspReference
            self.pspReference = pspReference
            self.capturePspReference = capturePspReference
            self.lineItems = lineItems
            self.merchantRefundReason = merchantRefundReason
            self.reference = reference
            self.splits = splits
            self.store = store
            self.status = .received
        }

        private init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            paymentPspReference: String,
            pspReference: String,
            status: Adyen.Checkout.PaymentRefundResponse.Status,
            capturePspReference: String?,
            lineItems: [Adyen.Checkout.LineItem]?,
            merchantRefundReason: Adyen.Checkout.PaymentRefundResponse.MerchantRefundReason?,
            reference: String?,
            splits: [Adyen.Checkout.Split]?,
            store: String?
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.paymentPspReference = paymentPspReference
            self.pspReference = pspReference
            self.status = status
            self.capturePspReference = capturePspReference
            self.lineItems = lineItems
            self.merchantRefundReason = merchantRefundReason
            self.reference = reference
            self.splits = splits
            self.store = store
        }
    }
}

extension Adyen.Checkout.PaymentRefundResponse.MerchantRefundReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FRAUD": .fraud
            case "CUSTOMER REQUEST": .customerRequest
            case "RETURN": .`return`
            case "DUPLICATE": .duplicate
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fraud: "FRAUD"
        case .customerRequest: "CUSTOMER REQUEST"
        case .`return`: "RETURN"
        case .duplicate: "DUPLICATE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentRefundResponse.Status {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PaymentRefundResponse {
    public enum MerchantRefundReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraud
        case customerRequest
        case `return`
        case duplicate
        case other
        case otherValue(String)
    }
}

extension Adyen.Checkout.PaymentRefundResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case received
    }
}
