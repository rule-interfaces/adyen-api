import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentDetails: Hashable, Sendable, JSON.Coded {
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?
        public var type: Adyen.Checkout.PaymentDetails.TypeValue?

        public init(checkoutAttemptId: String? = nil, sdkData: String? = nil, type: Adyen.Checkout.PaymentDetails.TypeValue? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
            self.type = type
        }
    }
}

extension Adyen.Checkout.PaymentDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alipay": .alipay
            case "multibanco": .multibanco
            case "bankTransfer": .bankTransfer
            case "bankTransfer_IBAN": .bankTransferIban
            case "paynow": .paynow
            case "affirm_pos": .affirmPos
            case "iris": .iris
            case "wero": .wero
            case "trustly": .trustly
            case "trustlyvector": .trustlyvector
            case "oney": .oney
            case "facilypay": .facilypay
            case "facilypay_3x": .facilypay3X
            case "facilypay_4x": .facilypay4X
            case "facilypay_6x": .facilypay6X
            case "facilypay_10x": .facilypay10X
            case "facilypay_12x": .facilypay12X
            case "unionpay": .unionpay
            case "kcp_banktransfer": .kcpBanktransfer
            case "kcp_payco": .kcpPayco
            case "kcp_creditcard": .kcpCreditcard
            case "wechatpaySDK": .wechatpaySdk
            case "wechatpayQR": .wechatpayQr
            case "wechatpayWeb": .wechatpayWeb
            case "molpay_boost": .molpayBoost
            case "wallet_IN": .walletIn
            case "payu_IN_cashcard": .payuInCashcard
            case "payu_IN_nb": .payuInNb
            case "paytm": .paytm
            case "molpay_ebanking_VN": .molpayEbankingVn
            case "molpay_ebanking_MY": .molpayEbankingMy
            case "molpay_ebanking_direct_MY": .molpayEbankingDirectMy
            case "swish": .swish
            case "bizum": .bizum
            case "walley": .walley
            case "walley_b2b": .walleyB2b
            case "paypo": .paypo
            case "satispay": .satispay
            case "scalapay": .scalapay
            case "scalapay_3x": .scalapay3X
            case "scalapay_4x": .scalapay4X
            case "molpay_fpx": .molpayFpx
            case "payme": .payme
            case "payme_pos": .paymePos
            case "konbini": .konbini
            case "directEbanking": .directEbanking
            case "boletobancario": .boletobancario
            case "cashticket": .cashticket
            case "ikano": .ikano
            case "karenmillen": .karenmillen
            case "oasis": .oasis
            case "warehouse": .warehouse
            case "primeiropay_boleto": .primeiropayBoleto
            case "mada": .mada
            case "benefit": .benefit
            case "knet": .knet
            case "omannet": .omannet
            case "kcp_naverpay": .kcpNaverpay
            case "fawry": .fawry
            case "atome": .atome
            case "naps": .naps
            case "nordea": .nordea
            case "boletobancario_bradesco": .boletobancarioBradesco
            case "boletobancario_itau": .boletobancarioItau
            case "boletobancario_santander": .boletobancarioSantander
            case "boletobancario_bancodobrasil": .boletobancarioBancodobrasil
            case "boletobancario_hsbc": .boletobancarioHsbc
            case "molpay_maybank2u": .molpayMaybank2u
            case "molpay_cimb": .molpayCimb
            case "molpay_rhb": .molpayRhb
            case "molpay_amb": .molpayAmb
            case "molpay_hlb": .molpayHlb
            case "molpay_affin_epg": .molpayAffinEpg
            case "molpay_bankislam": .molpayBankislam
            case "molpay_publicbank": .molpayPublicbank
            case "fpx_agrobank": .fpxAgrobank
            case "touchngo": .touchngo
            case "maybank2u_mae": .maybank2uMae
            case "duitnow": .duitnow
            case "promptpay": .promptpay
            case "twint_pos": .twintPos
            case "alipay_hk": .alipayHk
            case "alipay_hk_web": .alipayHkWeb
            case "alipay_hk_wap": .alipayHkWap
            case "alipay_wap": .alipayWap
            case "balanceplatform": .balanceplatform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alipay: "alipay"
        case .multibanco: "multibanco"
        case .bankTransfer: "bankTransfer"
        case .bankTransferIban: "bankTransfer_IBAN"
        case .paynow: "paynow"
        case .affirmPos: "affirm_pos"
        case .iris: "iris"
        case .wero: "wero"
        case .trustly: "trustly"
        case .trustlyvector: "trustlyvector"
        case .oney: "oney"
        case .facilypay: "facilypay"
        case .facilypay3X: "facilypay_3x"
        case .facilypay4X: "facilypay_4x"
        case .facilypay6X: "facilypay_6x"
        case .facilypay10X: "facilypay_10x"
        case .facilypay12X: "facilypay_12x"
        case .unionpay: "unionpay"
        case .kcpBanktransfer: "kcp_banktransfer"
        case .kcpPayco: "kcp_payco"
        case .kcpCreditcard: "kcp_creditcard"
        case .wechatpaySdk: "wechatpaySDK"
        case .wechatpayQr: "wechatpayQR"
        case .wechatpayWeb: "wechatpayWeb"
        case .molpayBoost: "molpay_boost"
        case .walletIn: "wallet_IN"
        case .payuInCashcard: "payu_IN_cashcard"
        case .payuInNb: "payu_IN_nb"
        case .paytm: "paytm"
        case .molpayEbankingVn: "molpay_ebanking_VN"
        case .molpayEbankingMy: "molpay_ebanking_MY"
        case .molpayEbankingDirectMy: "molpay_ebanking_direct_MY"
        case .swish: "swish"
        case .bizum: "bizum"
        case .walley: "walley"
        case .walleyB2b: "walley_b2b"
        case .paypo: "paypo"
        case .satispay: "satispay"
        case .scalapay: "scalapay"
        case .scalapay3X: "scalapay_3x"
        case .scalapay4X: "scalapay_4x"
        case .molpayFpx: "molpay_fpx"
        case .payme: "payme"
        case .paymePos: "payme_pos"
        case .konbini: "konbini"
        case .directEbanking: "directEbanking"
        case .boletobancario: "boletobancario"
        case .cashticket: "cashticket"
        case .ikano: "ikano"
        case .karenmillen: "karenmillen"
        case .oasis: "oasis"
        case .warehouse: "warehouse"
        case .primeiropayBoleto: "primeiropay_boleto"
        case .mada: "mada"
        case .benefit: "benefit"
        case .knet: "knet"
        case .omannet: "omannet"
        case .kcpNaverpay: "kcp_naverpay"
        case .fawry: "fawry"
        case .atome: "atome"
        case .naps: "naps"
        case .nordea: "nordea"
        case .boletobancarioBradesco: "boletobancario_bradesco"
        case .boletobancarioItau: "boletobancario_itau"
        case .boletobancarioSantander: "boletobancario_santander"
        case .boletobancarioBancodobrasil: "boletobancario_bancodobrasil"
        case .boletobancarioHsbc: "boletobancario_hsbc"
        case .molpayMaybank2u: "molpay_maybank2u"
        case .molpayCimb: "molpay_cimb"
        case .molpayRhb: "molpay_rhb"
        case .molpayAmb: "molpay_amb"
        case .molpayHlb: "molpay_hlb"
        case .molpayAffinEpg: "molpay_affin_epg"
        case .molpayBankislam: "molpay_bankislam"
        case .molpayPublicbank: "molpay_publicbank"
        case .fpxAgrobank: "fpx_agrobank"
        case .touchngo: "touchngo"
        case .maybank2uMae: "maybank2u_mae"
        case .duitnow: "duitnow"
        case .promptpay: "promptpay"
        case .twintPos: "twint_pos"
        case .alipayHk: "alipay_hk"
        case .alipayHkWeb: "alipay_hk_web"
        case .alipayHkWap: "alipay_hk_wap"
        case .alipayWap: "alipay_wap"
        case .balanceplatform: "balanceplatform"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alipay
        case multibanco
        case bankTransfer
        case bankTransferIban
        case paynow
        case affirmPos
        case iris
        case wero
        case trustly
        case trustlyvector
        case oney
        case facilypay
        case facilypay3X
        case facilypay4X
        case facilypay6X
        case facilypay10X
        case facilypay12X
        case unionpay
        case kcpBanktransfer
        case kcpPayco
        case kcpCreditcard
        case wechatpaySdk
        case wechatpayQr
        case wechatpayWeb
        case molpayBoost
        case walletIn
        case payuInCashcard
        case payuInNb
        case paytm
        case molpayEbankingVn
        case molpayEbankingMy
        case molpayEbankingDirectMy
        case swish
        case bizum
        case walley
        case walleyB2b
        case paypo
        case satispay
        case scalapay
        case scalapay3X
        case scalapay4X
        case molpayFpx
        case payme
        case paymePos
        case konbini
        case directEbanking
        case boletobancario
        case cashticket
        case ikano
        case karenmillen
        case oasis
        case warehouse
        case primeiropayBoleto
        case mada
        case benefit
        case knet
        case omannet
        case kcpNaverpay
        case fawry
        case atome
        case naps
        case nordea
        case boletobancarioBradesco
        case boletobancarioItau
        case boletobancarioSantander
        case boletobancarioBancodobrasil
        case boletobancarioHsbc
        case molpayMaybank2u
        case molpayCimb
        case molpayRhb
        case molpayAmb
        case molpayHlb
        case molpayAffinEpg
        case molpayBankislam
        case molpayPublicbank
        case fpxAgrobank
        case touchngo
        case maybank2uMae
        case duitnow
        case promptpay
        case twintPos
        case alipayHk
        case alipayHkWeb
        case alipayHkWap
        case alipayWap
        case balanceplatform
        case other(String)
    }
}
