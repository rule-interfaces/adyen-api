import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BacsDirectDebitDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.BacsDirectDebitDetails.TypeValue.directdebitGb)
        public let type: Adyen.Checkout.BacsDirectDebitDetails.TypeValue
        @Named("bankAccountNumber")
        public var bankAccountNumber: String?
        @Named("bankLocationId")
        public var bankLocationId: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("holderName")
        public var holderName: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(
            bankAccountNumber: String? = nil,
            bankLocationId: String? = nil,
            checkoutAttemptId: String? = nil,
            holderName: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            transferInstrumentId: String? = nil
        ) {
            self.bankAccountNumber = bankAccountNumber
            self.bankLocationId = bankLocationId
            self.checkoutAttemptId = checkoutAttemptId
            self.holderName = holderName
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.transferInstrumentId = transferInstrumentId
            self.type = .directdebitGb
        }

        private init(
            type: Adyen.Checkout.BacsDirectDebitDetails.TypeValue,
            bankAccountNumber: String?,
            bankLocationId: String?,
            checkoutAttemptId: String?,
            holderName: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?,
            transferInstrumentId: String?
        ) {
            self.type = type
            self.bankAccountNumber = bankAccountNumber
            self.bankLocationId = bankLocationId
            self.checkoutAttemptId = checkoutAttemptId
            self.holderName = holderName
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.transferInstrumentId = transferInstrumentId
        }
    }
}

extension Adyen.Checkout.BacsDirectDebitDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.BacsDirectDebitDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directdebitGb = "directdebit_GB"
    }
}
