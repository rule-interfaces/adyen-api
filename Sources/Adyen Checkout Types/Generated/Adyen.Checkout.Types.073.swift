import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DokuDetails: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        @Named("shopperEmail")
        public var shopperEmail: String
        public var type: Adyen.Checkout.DokuDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(firstName: String, lastName: String, shopperEmail: String, type: Adyen.Checkout.DokuDetails.TypeValue, checkoutAttemptId: String? = nil, sdkData: String? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.shopperEmail = shopperEmail
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.DokuDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "doku_mandiri_va": .dokuMandiriVa
            case "doku_cimb_va": .dokuCimbVa
            case "doku_danamon_va": .dokuDanamonVa
            case "doku_bni_va": .dokuBniVa
            case "doku_permata_lite_atm": .dokuPermataLiteAtm
            case "doku_bri_va": .dokuBriVa
            case "doku_bca_va": .dokuBcaVa
            case "doku_alfamart": .dokuAlfamart
            case "doku_indomaret": .dokuIndomaret
            case "doku_wallet": .dokuWallet
            case "doku_ovo": .dokuOvo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dokuMandiriVa: "doku_mandiri_va"
        case .dokuCimbVa: "doku_cimb_va"
        case .dokuDanamonVa: "doku_danamon_va"
        case .dokuBniVa: "doku_bni_va"
        case .dokuPermataLiteAtm: "doku_permata_lite_atm"
        case .dokuBriVa: "doku_bri_va"
        case .dokuBcaVa: "doku_bca_va"
        case .dokuAlfamart: "doku_alfamart"
        case .dokuIndomaret: "doku_indomaret"
        case .dokuWallet: "doku_wallet"
        case .dokuOvo: "doku_ovo"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.DokuDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dokuMandiriVa
        case dokuCimbVa
        case dokuDanamonVa
        case dokuBniVa
        case dokuPermataLiteAtm
        case dokuBriVa
        case dokuBcaVa
        case dokuAlfamart
        case dokuIndomaret
        case dokuWallet
        case dokuOvo
        case other(String)
    }
}
