import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VisaCheckoutDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.VisaCheckoutDetails.TypeValue.visacheckout)
        public let type: Adyen.Checkout.VisaCheckoutDetails.TypeValue
        @Named("visaCheckoutCallId")
        public var visaCheckoutCallId: String
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("fundingSource")
        public var fundingSource: Adyen.Checkout.VisaCheckoutDetails.FundingSource?
        @Named("sdkData")
        public var sdkData: String?

        public init(visaCheckoutCallId: String, checkoutAttemptId: String? = nil, fundingSource: Adyen.Checkout.VisaCheckoutDetails.FundingSource? = nil, sdkData: String? = nil) {
            self.visaCheckoutCallId = visaCheckoutCallId
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.sdkData = sdkData
            self.type = .visacheckout
        }

        private init(
            type: Adyen.Checkout.VisaCheckoutDetails.TypeValue,
            visaCheckoutCallId: String,
            checkoutAttemptId: String?,
            fundingSource: Adyen.Checkout.VisaCheckoutDetails.FundingSource?,
            sdkData: String?
        ) {
            self.type = type
            self.visaCheckoutCallId = visaCheckoutCallId
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.VisaCheckoutDetails.FundingSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.VisaCheckoutDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.VisaCheckoutDetails {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension Adyen.Checkout.VisaCheckoutDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case visacheckout
    }
}
