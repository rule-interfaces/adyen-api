import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MolPayDetails: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var type: Adyen.Checkout.MolPayDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(issuer: String, type: Adyen.Checkout.MolPayDetails.TypeValue, checkoutAttemptId: String? = nil, sdkData: String? = nil) {
            self.issuer = issuer
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.MolPayDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "molpay_ebanking_fpx_MY": .molpayEbankingFpxMy
            case "molpay_ebanking_TH": .molpayEbankingTh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .molpayEbankingFpxMy: "molpay_ebanking_fpx_MY"
        case .molpayEbankingTh: "molpay_ebanking_TH"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.MolPayDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case molpayEbankingFpxMy
        case molpayEbankingTh
        case other(String)
    }
}
