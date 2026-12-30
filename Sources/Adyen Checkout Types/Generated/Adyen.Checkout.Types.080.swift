import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenericIssuerPaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var type: Adyen.Checkout.GenericIssuerPaymentMethodDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            issuer: String,
            type: Adyen.Checkout.GenericIssuerPaymentMethodDetails.TypeValue,
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.issuer = issuer
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.GenericIssuerPaymentMethodDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "onlineBanking_PL": .onlineBankingPl
            case "eps": .eps
            case "onlineBanking_SK": .onlineBankingSk
            case "onlineBanking_CZ": .onlineBankingCz
            case "onlinebanking_IN": .onlinebankingIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onlineBankingPl: "onlineBanking_PL"
        case .eps: "eps"
        case .onlineBankingSk: "onlineBanking_SK"
        case .onlineBankingCz: "onlineBanking_CZ"
        case .onlinebankingIn: "onlinebanking_IN"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.GenericIssuerPaymentMethodDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onlineBankingPl
        case eps
        case onlineBankingSk
        case onlineBankingCz
        case onlinebankingIn
        case other(String)
    }
}
