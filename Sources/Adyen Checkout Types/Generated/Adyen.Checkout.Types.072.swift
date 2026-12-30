import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectDebitAuDetails: Hashable, Sendable, JSON.Coded {
        @Named("holderName")
        public var holderName: String
        @Absent(Adyen.Checkout.DirectDebitAuDetails.TypeValue.directdebitAu)
        public let type: Adyen.Checkout.DirectDebitAuDetails.TypeValue
        @Named("bankAccountNumber")
        public var bankAccountNumber: String?
        @Named("bankBranchCode")
        public var bankBranchCode: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            holderName: String,
            bankAccountNumber: String? = nil,
            bankBranchCode: String? = nil,
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.holderName = holderName
            self.bankAccountNumber = bankAccountNumber
            self.bankBranchCode = bankBranchCode
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .directdebitAu
        }

        private init(
            holderName: String,
            type: Adyen.Checkout.DirectDebitAuDetails.TypeValue,
            bankAccountNumber: String?,
            bankBranchCode: String?,
            checkoutAttemptId: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?
        ) {
            self.holderName = holderName
            self.type = type
            self.bankAccountNumber = bankAccountNumber
            self.bankBranchCode = bankBranchCode
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.DirectDebitAuDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.DirectDebitAuDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directdebitAu = "directdebit_AU"
    }
}
