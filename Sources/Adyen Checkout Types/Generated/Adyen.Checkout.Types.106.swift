import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDirectDebitDetails: Hashable, Sendable, JSON.Coded {
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("dueDate")
        public var dueDate: String?
        public var iban: String?
        @Named("ownerName")
        public var ownerName: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?
        public var type: Adyen.Checkout.SepaDirectDebitDetails.TypeValue?

        public init(
            checkoutAttemptId: String? = nil,
            dueDate: String? = nil,
            iban: String? = nil,
            ownerName: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            transferInstrumentId: String? = nil,
            type: Adyen.Checkout.SepaDirectDebitDetails.TypeValue? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.dueDate = dueDate
            self.iban = iban
            self.ownerName = ownerName
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.transferInstrumentId = transferInstrumentId
            self.type = type
        }
    }
}

extension Adyen.Checkout.SepaDirectDebitDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sepadirectdebit": .sepadirectdebit
            case "sepadirectdebit_amazonpay": .sepadirectdebitAmazonpay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sepadirectdebit: "sepadirectdebit"
        case .sepadirectdebitAmazonpay: "sepadirectdebit_amazonpay"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.SepaDirectDebitDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sepadirectdebit
        case sepadirectdebitAmazonpay
        case other(String)
    }
}
