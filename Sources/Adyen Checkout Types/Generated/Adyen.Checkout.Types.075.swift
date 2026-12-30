import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EBankingFinlandDetails: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.EBankingFinlandDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        public var issuer: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(checkoutAttemptId: String? = nil, issuer: String? = nil, sdkData: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.issuer = issuer
            self.sdkData = sdkData
            self.type = .ebankingFi
        }

        private init(type: Adyen.Checkout.EBankingFinlandDetails.TypeValue, checkoutAttemptId: String?, issuer: String?, sdkData: String?) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.issuer = issuer
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.EBankingFinlandDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.EBankingFinlandDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ebankingFi = "ebanking_FI"
    }
}
