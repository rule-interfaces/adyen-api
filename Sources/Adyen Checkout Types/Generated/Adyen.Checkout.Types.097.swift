import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayWithGoogleDetails: Hashable, Sendable, JSON.Coded {
        @Named("googlePayToken")
        public var googlePayToken: String
        @Absent(Adyen.Checkout.PayWithGoogleDetails.TypeValue.paywithgoogle)
        public let type: Adyen.Checkout.PayWithGoogleDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("fundingSource")
        public var fundingSource: Adyen.Checkout.PayWithGoogleDetails.FundingSource?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var subtype: Adyen.Checkout.PayWithGoogleDetails.Subtype?
        @Named("threeDS2SdkVersion")
        public var threeDs2SdkVersion: String?

        public init(
            googlePayToken: String,
            checkoutAttemptId: String? = nil,
            fundingSource: Adyen.Checkout.PayWithGoogleDetails.FundingSource? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            subtype: Adyen.Checkout.PayWithGoogleDetails.Subtype? = nil,
            threeDs2SdkVersion: String? = nil
        ) {
            self.googlePayToken = googlePayToken
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
            self.threeDs2SdkVersion = threeDs2SdkVersion
            self.type = .paywithgoogle
        }

        private init(
            googlePayToken: String,
            type: Adyen.Checkout.PayWithGoogleDetails.TypeValue,
            checkoutAttemptId: String?,
            fundingSource: Adyen.Checkout.PayWithGoogleDetails.FundingSource?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?,
            subtype: Adyen.Checkout.PayWithGoogleDetails.Subtype?,
            threeDs2SdkVersion: String?
        ) {
            self.googlePayToken = googlePayToken
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.fundingSource = fundingSource
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
            self.threeDs2SdkVersion = threeDs2SdkVersion
        }
    }
}

extension Adyen.Checkout.PayWithGoogleDetails.FundingSource {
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

extension Adyen.Checkout.PayWithGoogleDetails.Subtype {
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

extension Adyen.Checkout.PayWithGoogleDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PayWithGoogleDetails {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension Adyen.Checkout.PayWithGoogleDetails {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case express
        case sdk
        case other(String)
    }
}

extension Adyen.Checkout.PayWithGoogleDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paywithgoogle
    }
}

extension Adyen.Checkout.PayWithGoogleDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "googlePayToken": "hidden",
                "checkoutAttemptId": checkoutAttemptId as Any,
                "fundingSource": fundingSource as Any,
                "recurringDetailReference": recurringDetailReference as Any,
                "sdkData": sdkData as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
                "subtype": subtype as Any,
                "threeDs2SdkVersion": threeDs2SdkVersion as Any,
            ],
            displayStyle: .struct
        )
    }
}
