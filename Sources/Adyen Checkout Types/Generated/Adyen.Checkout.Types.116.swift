import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipDetails: Hashable, Sendable, JSON.Coded {
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("clickAndCollect")
        public var clickAndCollect: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var type: Adyen.Checkout.ZipDetails.TypeValue?

        public init(
            checkoutAttemptId: String? = nil,
            clickAndCollect: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            type: Adyen.Checkout.ZipDetails.TypeValue? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.clickAndCollect = clickAndCollect
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = type
        }
    }
}

extension Adyen.Checkout.ZipDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "zip": .zip
            case "zip_pos": .zipPos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zip: "zip"
        case .zipPos: "zip_pos"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ZipDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zip
        case zipPos
        case other(String)
    }
}
