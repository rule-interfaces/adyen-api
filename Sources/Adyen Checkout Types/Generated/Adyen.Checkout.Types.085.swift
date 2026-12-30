import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MasterpassDetails: Hashable, Sendable, JSON.Coded {
        @Named("masterpassTransactionId")
        public var masterpassTransactionId: String
        @Absent(Adyen.Checkout.MasterpassDetails.TypeValue.masterpass)
        public let type: Adyen.Checkout.MasterpassDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("fundingSource")
        public var fundingSource: Adyen.Checkout.MasterpassDetails.FundingSource?
        @Named("sdkData")
        public var sdkData: String?

        public init(masterpassTransactionId: String, checkoutAttemptId: String? = nil, fundingSource: Adyen.Checkout.MasterpassDetails.FundingSource? = nil, sdkData: String? = nil) {
            self.masterpassTransactionId = masterpassTransactionId
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.sdkData = sdkData
            self.type = .masterpass
        }

        private init(
            masterpassTransactionId: String,
            type: Adyen.Checkout.MasterpassDetails.TypeValue,
            checkoutAttemptId: String?,
            fundingSource: Adyen.Checkout.MasterpassDetails.FundingSource?,
            sdkData: String?
        ) {
            self.masterpassTransactionId = masterpassTransactionId
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.MasterpassDetails.FundingSource {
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

extension Adyen.Checkout.MasterpassDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.MasterpassDetails {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension Adyen.Checkout.MasterpassDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case masterpass
    }
}
