import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenInvoiceDetails: Hashable, Sendable, JSON.Coded {
        @Named("billingAddress")
        public var billingAddress: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("deliveryAddress")
        public var deliveryAddress: String?
        @Named("personalDetails")
        public var personalDetails: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var type: Adyen.Checkout.OpenInvoiceDetails.TypeValue?

        public init(
            billingAddress: String? = nil,
            checkoutAttemptId: String? = nil,
            deliveryAddress: String? = nil,
            personalDetails: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            type: Adyen.Checkout.OpenInvoiceDetails.TypeValue? = nil
        ) {
            self.billingAddress = billingAddress
            self.checkoutAttemptId = checkoutAttemptId
            self.deliveryAddress = deliveryAddress
            self.personalDetails = personalDetails
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = type
        }
    }
}

extension Adyen.Checkout.OpenInvoiceDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openinvoice": .openinvoice
            case "afterpay_directdebit": .afterpayDirectdebit
            case "atome_pos": .atomePos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openinvoice: "openinvoice"
        case .afterpayDirectdebit: "afterpay_directdebit"
        case .atomePos: "atome_pos"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.OpenInvoiceDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openinvoice
        case afterpayDirectdebit
        case atomePos
        case other(String)
    }
}
