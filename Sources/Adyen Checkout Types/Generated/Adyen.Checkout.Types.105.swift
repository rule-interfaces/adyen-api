import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamsungPayDetails: Hashable, Sendable, JSON.Coded {
        @Named("samsungPayToken")
        public var samsungPayToken: String
        @Absent(Adyen.Checkout.SamsungPayDetails.TypeValue.samsungpay)
        public let type: Adyen.Checkout.SamsungPayDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("fundingSource")
        public var fundingSource: Adyen.Checkout.SamsungPayDetails.FundingSource?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            samsungPayToken: String,
            checkoutAttemptId: String? = nil,
            fundingSource: Adyen.Checkout.SamsungPayDetails.FundingSource? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.samsungPayToken = samsungPayToken
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .samsungpay
        }

        private init(
            samsungPayToken: String,
            type: Adyen.Checkout.SamsungPayDetails.TypeValue,
            checkoutAttemptId: String?,
            fundingSource: Adyen.Checkout.SamsungPayDetails.FundingSource?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?
        ) {
            self.samsungPayToken = samsungPayToken
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.SamsungPayDetails.FundingSource {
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

extension Adyen.Checkout.SamsungPayDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.SamsungPayDetails {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension Adyen.Checkout.SamsungPayDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case samsungpay
    }
}

extension Adyen.Checkout.SamsungPayDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "samsungPayToken": "hidden",
                "checkoutAttemptId": checkoutAttemptId as Any,
                "fundingSource": fundingSource as Any,
                "recurringDetailReference": recurringDetailReference as Any,
                "sdkData": sdkData as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
            ],
            displayStyle: .struct
        )
    }
}
