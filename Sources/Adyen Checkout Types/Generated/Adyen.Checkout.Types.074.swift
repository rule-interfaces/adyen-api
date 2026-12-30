import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DragonpayDetails: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var type: Adyen.Checkout.DragonpayDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("shopperEmail")
        public var shopperEmail: String?

        public init(issuer: String, type: Adyen.Checkout.DragonpayDetails.TypeValue, checkoutAttemptId: String? = nil, sdkData: String? = nil, shopperEmail: String? = nil) {
            self.issuer = issuer
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
            self.shopperEmail = shopperEmail
        }
    }
}

extension Adyen.Checkout.DragonpayDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dragonpay_ebanking": .dragonpayEbanking
            case "dragonpay_otc_banking": .dragonpayOtcBanking
            case "dragonpay_otc_non_banking": .dragonpayOtcNonBanking
            case "dragonpay_otc_philippines": .dragonpayOtcPhilippines
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dragonpayEbanking: "dragonpay_ebanking"
        case .dragonpayOtcBanking: "dragonpay_otc_banking"
        case .dragonpayOtcNonBanking: "dragonpay_otc_non_banking"
        case .dragonpayOtcPhilippines: "dragonpay_otc_philippines"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.DragonpayDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dragonpayEbanking
        case dragonpayOtcBanking
        case dragonpayOtcNonBanking
        case dragonpayOtcPhilippines
        case other(String)
    }
}
