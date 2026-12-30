import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RivertyDetails: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Checkout.RivertyDetails.TypeValue
        @Named("billingAddress")
        public var billingAddress: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("deliveryAddress")
        public var deliveryAddress: String?
        @Named("deviceFingerprint")
        public var deviceFingerprint: String?
        public var iban: String?
        @Named("merchantData")
        public var merchantData: String?
        @Named("personalDetails")
        public var personalDetails: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var subtype: String?

        public init(
            type: Adyen.Checkout.RivertyDetails.TypeValue,
            billingAddress: String? = nil,
            checkoutAttemptId: String? = nil,
            deliveryAddress: String? = nil,
            deviceFingerprint: String? = nil,
            iban: String? = nil,
            merchantData: String? = nil,
            personalDetails: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            subtype: String? = nil
        ) {
            self.type = type
            self.billingAddress = billingAddress
            self.checkoutAttemptId = checkoutAttemptId
            self.deliveryAddress = deliveryAddress
            self.deviceFingerprint = deviceFingerprint
            self.iban = iban
            self.merchantData = merchantData
            self.personalDetails = personalDetails
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
        }
    }
}

extension Adyen.Checkout.RivertyDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "riverty": .riverty
            case "riverty_account": .rivertyAccount
            case "riverty_installments": .rivertyInstallments
            case "sepadirectdebit_riverty": .sepadirectdebitRiverty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .riverty: "riverty"
        case .rivertyAccount: "riverty_account"
        case .rivertyInstallments: "riverty_installments"
        case .sepadirectdebitRiverty: "sepadirectdebit_riverty"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.RivertyDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case riverty
        case rivertyAccount
        case rivertyInstallments
        case sepadirectdebitRiverty
        case other(String)
    }
}
