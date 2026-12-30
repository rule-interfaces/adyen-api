import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EftDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.EftDetails.TypeValue.eftDirectdebitCa)
        public let type: Adyen.Checkout.EftDetails.TypeValue
        @Named("bankAccountNumber")
        public var bankAccountNumber: String?
        @Named("bankCode")
        public var bankCode: String?
        @Named("bankLocationId")
        public var bankLocationId: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("ownerName")
        public var ownerName: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            bankAccountNumber: String? = nil,
            bankCode: String? = nil,
            bankLocationId: String? = nil,
            checkoutAttemptId: String? = nil,
            ownerName: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.bankAccountNumber = bankAccountNumber
            self.bankCode = bankCode
            self.bankLocationId = bankLocationId
            self.checkoutAttemptId = checkoutAttemptId
            self.ownerName = ownerName
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .eftDirectdebitCa
        }

        private init(
            type: Adyen.Checkout.EftDetails.TypeValue,
            bankAccountNumber: String?,
            bankCode: String?,
            bankLocationId: String?,
            checkoutAttemptId: String?,
            ownerName: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?
        ) {
            self.type = type
            self.bankAccountNumber = bankAccountNumber
            self.bankCode = bankCode
            self.bankLocationId = bankLocationId
            self.checkoutAttemptId = checkoutAttemptId
            self.ownerName = ownerName
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.EftDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.EftDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eftDirectdebitCa = "eft_directdebit_CA"
    }
}
