import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayByBankCADirectDebitDetails: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.PayByBankCADirectDebitDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(checkoutAttemptId: String? = nil, recurringDetailReference: String? = nil, sdkData: String? = nil, storedPaymentMethodId: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .paybybankCa
        }

        private init(type: Adyen.Checkout.PayByBankCADirectDebitDetails.TypeValue, checkoutAttemptId: String?, recurringDetailReference: String?, sdkData: String?, storedPaymentMethodId: String?) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.PayByBankCADirectDebitDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PayByBankCADirectDebitDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paybybankCa = "paybybank_ca"
    }
}
