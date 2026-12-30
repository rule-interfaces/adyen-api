import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredPaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var type: Adyen.Checkout.StoredPaymentMethodDetails.TypeValue?

        public init(
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            type: Adyen.Checkout.StoredPaymentMethodDetails.TypeValue? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = type
        }
    }
}

extension Adyen.Checkout.StoredPaymentMethodDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alipay_plus": .alipayPlus
            case "alipay_plus_alipay_cn": .alipayPlusAlipayCn
            case "alipay_plus_alipay_hk": .alipayPlusAlipayHk
            case "alipay_plus_dana": .alipayPlusDana
            case "alipay_plus_gcash": .alipayPlusGcash
            case "alipay_plus_kakaopay": .alipayPlusKakaopay
            case "alipay_plus_kplus": .alipayPlusKplus
            case "alipay_plus_naverpay": .alipayPlusNaverpay
            case "alipay_plus_rabbitlinepay": .alipayPlusRabbitlinepay
            case "alipay_plus_tosspay": .alipayPlusTosspay
            case "alipay_plus_touchngo": .alipayPlusTouchngo
            case "alipay_plus_truemoney": .alipayPlusTruemoney
            case "bcmc_mobile": .bcmcMobile
            case "bcmc_mobile_QR": .bcmcMobileQr
            case "bcmc_mobile_app": .bcmcMobileApp
            case "momo_wallet": .momoWallet
            case "momo_wallet_app": .momoWalletApp
            case "revolutpay": .revolutpay
            case "paymaya_wallet": .paymayaWallet
            case "grabpay_SG": .grabpaySg
            case "grabpay_MY": .grabpayMy
            case "grabpay_TH": .grabpayTh
            case "grabpay_ID": .grabpayId
            case "grabpay_VN": .grabpayVn
            case "grabpay_PH": .grabpayPh
            case "oxxo": .oxxo
            case "gcash": .gcash
            case "dana": .dana
            case "kakaopay": .kakaopay
            case "truemoney": .truemoney
            case "paysafecard": .paysafecard
            case "gopay_wallet": .gopayWallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alipayPlus: "alipay_plus"
        case .alipayPlusAlipayCn: "alipay_plus_alipay_cn"
        case .alipayPlusAlipayHk: "alipay_plus_alipay_hk"
        case .alipayPlusDana: "alipay_plus_dana"
        case .alipayPlusGcash: "alipay_plus_gcash"
        case .alipayPlusKakaopay: "alipay_plus_kakaopay"
        case .alipayPlusKplus: "alipay_plus_kplus"
        case .alipayPlusNaverpay: "alipay_plus_naverpay"
        case .alipayPlusRabbitlinepay: "alipay_plus_rabbitlinepay"
        case .alipayPlusTosspay: "alipay_plus_tosspay"
        case .alipayPlusTouchngo: "alipay_plus_touchngo"
        case .alipayPlusTruemoney: "alipay_plus_truemoney"
        case .bcmcMobile: "bcmc_mobile"
        case .bcmcMobileQr: "bcmc_mobile_QR"
        case .bcmcMobileApp: "bcmc_mobile_app"
        case .momoWallet: "momo_wallet"
        case .momoWalletApp: "momo_wallet_app"
        case .revolutpay: "revolutpay"
        case .paymayaWallet: "paymaya_wallet"
        case .grabpaySg: "grabpay_SG"
        case .grabpayMy: "grabpay_MY"
        case .grabpayTh: "grabpay_TH"
        case .grabpayId: "grabpay_ID"
        case .grabpayVn: "grabpay_VN"
        case .grabpayPh: "grabpay_PH"
        case .oxxo: "oxxo"
        case .gcash: "gcash"
        case .dana: "dana"
        case .kakaopay: "kakaopay"
        case .truemoney: "truemoney"
        case .paysafecard: "paysafecard"
        case .gopayWallet: "gopay_wallet"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.StoredPaymentMethodDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alipayPlus
        case alipayPlusAlipayCn
        case alipayPlusAlipayHk
        case alipayPlusDana
        case alipayPlusGcash
        case alipayPlusKakaopay
        case alipayPlusKplus
        case alipayPlusNaverpay
        case alipayPlusRabbitlinepay
        case alipayPlusTosspay
        case alipayPlusTouchngo
        case alipayPlusTruemoney
        case bcmcMobile
        case bcmcMobileQr
        case bcmcMobileApp
        case momoWallet
        case momoWalletApp
        case revolutpay
        case paymayaWallet
        case grabpaySg
        case grabpayMy
        case grabpayTh
        case grabpayId
        case grabpayVn
        case grabpayPh
        case oxxo
        case gcash
        case dana
        case kakaopay
        case truemoney
        case paysafecard
        case gopayWallet
        case other(String)
    }
}
