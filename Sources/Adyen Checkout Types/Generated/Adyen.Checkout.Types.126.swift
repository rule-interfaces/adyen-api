import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentAmountUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentPspReference")
        public var paymentPspReference: String
        @Named("pspReference")
        public var pspReference: String
        public var reference: String
        public var status: Adyen.Checkout.PaymentAmountUpdateResponse.Status
        @Named("adjustAuthorisationData")
        public var adjustAuthorisationData: String?
        @Named("industryUsage")
        public var industryUsage: Adyen.Checkout.PaymentAmountUpdateResponse.IndustryUsage?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        public var splits: [Adyen.Checkout.Split]?

        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            paymentPspReference: String,
            pspReference: String,
            reference: String,
            status: Adyen.Checkout.PaymentAmountUpdateResponse.Status,
            adjustAuthorisationData: String? = nil,
            industryUsage: Adyen.Checkout.PaymentAmountUpdateResponse.IndustryUsage? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            splits: [Adyen.Checkout.Split]? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.paymentPspReference = paymentPspReference
            self.pspReference = pspReference
            self.reference = reference
            self.status = status
            self.adjustAuthorisationData = adjustAuthorisationData
            self.industryUsage = industryUsage
            self.lineItems = lineItems
            self.splits = splits
        }
    }
}

extension Adyen.Checkout.PaymentAmountUpdateResponse.IndustryUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delayedCharge": .delayedCharge
            case "installment": .installment
            case "noShow": .noShow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delayedCharge: "delayedCharge"
        case .installment: "installment"
        case .noShow: "noShow"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentAmountUpdateResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorised": .authorised
            case "received": .received
            case "refused": .refused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorised: "authorised"
        case .received: "received"
        case .refused: "refused"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentAmountUpdateResponse {
    public enum IndustryUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delayedCharge
        case installment
        case noShow
        case other(String)
    }
}

extension Adyen.Checkout.PaymentAmountUpdateResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case received
        case refused
        case other(String)
    }
}
