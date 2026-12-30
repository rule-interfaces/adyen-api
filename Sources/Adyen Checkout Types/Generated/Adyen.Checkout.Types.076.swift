import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EcontextVoucherDetails: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        @Named("shopperEmail")
        public var shopperEmail: String
        @Named("telephoneNumber")
        public var telephoneNumber: String
        public var type: Adyen.Checkout.EcontextVoucherDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(
            firstName: String,
            lastName: String,
            shopperEmail: String,
            telephoneNumber: String,
            type: Adyen.Checkout.EcontextVoucherDetails.TypeValue,
            checkoutAttemptId: String? = nil,
            sdkData: String? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.shopperEmail = shopperEmail
            self.telephoneNumber = telephoneNumber
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.EcontextVoucherDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "econtext_seven_eleven": .econtextSevenEleven
            case "econtext_online": .econtextOnline
            case "econtext": .econtext
            case "econtext_stores": .econtextStores
            case "econtext_atm": .econtextAtm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .econtextSevenEleven: "econtext_seven_eleven"
        case .econtextOnline: "econtext_online"
        case .econtext: "econtext"
        case .econtextStores: "econtext_stores"
        case .econtextAtm: "econtext_atm"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.EcontextVoucherDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case econtextSevenEleven
        case econtextOnline
        case econtext
        case econtextStores
        case econtextAtm
        case other(String)
    }
}
