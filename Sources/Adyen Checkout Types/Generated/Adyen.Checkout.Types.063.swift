import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayDetails: Hashable, Sendable, JSON.Coded {
        @Named("applePayToken")
        public var applePayToken: String
        @Absent(Adyen.Checkout.ApplePayDetails.TypeValue.applepay)
        public let type: Adyen.Checkout.ApplePayDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("fundingSource")
        public var fundingSource: Adyen.Checkout.ApplePayDetails.FundingSource?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var subtype: Adyen.Checkout.ApplePayDetails.Subtype?

        public init(
            applePayToken: String,
            checkoutAttemptId: String? = nil,
            fundingSource: Adyen.Checkout.ApplePayDetails.FundingSource? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            subtype: Adyen.Checkout.ApplePayDetails.Subtype? = nil
        ) {
            self.applePayToken = applePayToken
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
            self.type = .applepay
        }

        private init(
            applePayToken: String,
            type: Adyen.Checkout.ApplePayDetails.TypeValue,
            checkoutAttemptId: String?,
            fundingSource: Adyen.Checkout.ApplePayDetails.FundingSource?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?,
            subtype: Adyen.Checkout.ApplePayDetails.Subtype?
        ) {
            self.applePayToken = applePayToken
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
        }
    }
}

extension Adyen.Checkout.ApplePayDetails.FundingSource {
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

extension Adyen.Checkout.ApplePayDetails.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "express": .express
            case "sdk": .sdk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .express: "express"
        case .sdk: "sdk"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ApplePayDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.ApplePayDetails {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension Adyen.Checkout.ApplePayDetails {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case express
        case sdk
        case other(String)
    }
}

extension Adyen.Checkout.ApplePayDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applepay
    }
}

extension Adyen.Checkout.ApplePayDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "applePayToken": "hidden",
                "checkoutAttemptId": checkoutAttemptId as Any,
                "fundingSource": fundingSource as Any,
                "recurringDetailReference": recurringDetailReference as Any,
                "sdkData": sdkData as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
                "subtype": subtype as Any,
            ],
            displayStyle: .struct
        )
    }
}
