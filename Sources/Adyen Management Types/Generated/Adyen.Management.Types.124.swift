import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var accel: Adyen.Management.AccelResponseInfo?
        public var affirm: Adyen.Management.AffirmResponseInfo?
        @Named("afterpayTouch")
        public var afterpayTouch: Adyen.Management.AfterpayTouchResponseInfo?
        @Named("alipayPlus")
        public var alipayPlus: Adyen.Management.AlipayPlusResponseInfo?
        public var allowed: Bool?
        public var amex: Adyen.Management.AmexResponseInfo?
        public var ancv: Adyen.Management.AncvResponseInfo?
        @Named("applePay")
        public var applePay: Adyen.Management.ApplePayResponseInfo?
        @Named("associatedPaymentMethods")
        public var associatedPaymentMethods: [Adyen.Management.AssociatedPaymentMethod]?
        public var bcmc: Adyen.Management.BcmcResponseInfo?
        public var boncard: Adyen.Management.BoncardResponseInfo?
        @Named("businessLineId")
        public var businessLineId: String?
        public var carnet: Adyen.Management.CarnetResponseInfo?
        @Named("cartesBancaires")
        public var cartesBancaires: Adyen.Management.CartesBancairesResponseInfo?
        public var clearpay: Adyen.Management.ClearpayResponseInfo?
        public var countries: [String]?
        public var cup: Adyen.Management.CupResponseInfo?
        public var currencies: [String]?
        @Named("customRoutingFlags")
        public var customRoutingFlags: [String]?
        public var diners: Adyen.Management.DinersResponseInfo?
        public var discover: Adyen.Management.DiscoverResponseInfo?
        public var ebt: Adyen.Management.EbtResponseInfo?
        @Named("eft_directdebit_CA")
        public var eftDirectdebitCa: Adyen.Management.EFTDirectDebitCAResponseInfo?
        public var eftposAustralia: Adyen.Management.EftPosAustraliaResponseInfo?
        public var enabled: Bool?
        public var girocard: Adyen.Management.GirocardResponseInfo?
        public var givex: Adyen.Management.GivexResponseInfo?
        @Named("googlePay")
        public var googlePay: Adyen.Management.GooglePayResponseInfo?
        public var ideal: Adyen.Management.IdealResponseInfo?
        public var interacCard: Adyen.Management.InteracCardResponseInfo?
        public var jcb: Adyen.Management.JCBResponseInfo?
        public var klarna: Adyen.Management.KlarnaResponseInfo?
        public var maestro: Adyen.Management.MaestroResponseInfo?
        public var maestroUsa: Adyen.Management.MaestroUSAResponseInfo?
        public var mc: Adyen.Management.MCResponseInfo?
        @Named("mealVoucher_FR")
        public var mealVoucherFr: Adyen.Management.MealVoucherFRResponseInfo?
        @Named("merchantCategoryCode")
        public var merchantCategoryCode: String?
        public var mid: String?
        public var nyce: Adyen.Management.NyceResponseInfo?
        public var paybybankPlaid: Adyen.Management.PayByBankPlaidResponseInfo?
        public var paybybankPlaidCa: Adyen.Management.PayByBankPlaidResponseInfo?
        public var payme: Adyen.Management.PayMeResponseInfo?
        public var paypal: Adyen.Management.PayPalResponseInfo?
        public var payto: Adyen.Management.PayToResponseInfo?
        public var pix: Adyen.Management.PixResponseInfo?
        public var pulse: Adyen.Management.PulseResponseInfo?
        public var reference: String?
        public var sepadirectdebit: Adyen.Management.SepaDirectDebitResponseInfo?
        @Named("shopperInteraction")
        public var shopperInteraction: String?
        public var sodexo: Adyen.Management.SodexoResponseInfo?
        public var sofort: Adyen.Management.SofortResponseInfo?
        public var star: Adyen.Management.StarResponseInfo?
        @Named("storeIds")
        public var storeIds: [String]?
        public var svs: Adyen.Management.SvsResponseInfo?
        public var swish: Adyen.Management.SwishResponseInfo?
        public var ticket: Adyen.Management.TicketResponseInfo?
        public var twint: Adyen.Management.TwintResponseInfo?
        public var type: String?
        public var valuelink: Adyen.Management.ValuelinkResponseInfo?
        @Named("verificationStatus")
        public var verificationStatus: Adyen.Management.PaymentMethod.VerificationStatus?
        public var vipps: Adyen.Management.VippsResponseInfo?
        public var visa: Adyen.Management.VisaResponseInfo?
        public var wechatpay: Adyen.Management.WeChatPayResponseInfo?
        public var wechatpayPos: Adyen.Management.WeChatPayPosResponseInfo?

        @inline(never)
        public init(
            id: String,
            accel: Adyen.Management.AccelResponseInfo? = nil,
            affirm: Adyen.Management.AffirmResponseInfo? = nil,
            afterpayTouch: Adyen.Management.AfterpayTouchResponseInfo? = nil,
            alipayPlus: Adyen.Management.AlipayPlusResponseInfo? = nil,
            allowed: Bool? = nil,
            amex: Adyen.Management.AmexResponseInfo? = nil,
            ancv: Adyen.Management.AncvResponseInfo? = nil,
            applePay: Adyen.Management.ApplePayResponseInfo? = nil,
            associatedPaymentMethods: [Adyen.Management.AssociatedPaymentMethod]? = nil,
            bcmc: Adyen.Management.BcmcResponseInfo? = nil,
            boncard: Adyen.Management.BoncardResponseInfo? = nil,
            businessLineId: String? = nil,
            carnet: Adyen.Management.CarnetResponseInfo? = nil,
            cartesBancaires: Adyen.Management.CartesBancairesResponseInfo? = nil,
            clearpay: Adyen.Management.ClearpayResponseInfo? = nil,
            countries: [String]? = nil,
            cup: Adyen.Management.CupResponseInfo? = nil,
            currencies: [String]? = nil,
            customRoutingFlags: [String]? = nil,
            diners: Adyen.Management.DinersResponseInfo? = nil,
            discover: Adyen.Management.DiscoverResponseInfo? = nil,
            ebt: Adyen.Management.EbtResponseInfo? = nil,
            eftDirectdebitCa: Adyen.Management.EFTDirectDebitCAResponseInfo? = nil,
            eftposAustralia: Adyen.Management.EftPosAustraliaResponseInfo? = nil,
            enabled: Bool? = nil,
            girocard: Adyen.Management.GirocardResponseInfo? = nil,
            givex: Adyen.Management.GivexResponseInfo? = nil,
            googlePay: Adyen.Management.GooglePayResponseInfo? = nil,
            ideal: Adyen.Management.IdealResponseInfo? = nil,
            interacCard: Adyen.Management.InteracCardResponseInfo? = nil,
            jcb: Adyen.Management.JCBResponseInfo? = nil,
            klarna: Adyen.Management.KlarnaResponseInfo? = nil,
            maestro: Adyen.Management.MaestroResponseInfo? = nil,
            maestroUsa: Adyen.Management.MaestroUSAResponseInfo? = nil,
            mc: Adyen.Management.MCResponseInfo? = nil,
            mealVoucherFr: Adyen.Management.MealVoucherFRResponseInfo? = nil,
            merchantCategoryCode: String? = nil,
            mid: String? = nil,
            nyce: Adyen.Management.NyceResponseInfo? = nil,
            paybybankPlaid: Adyen.Management.PayByBankPlaidResponseInfo? = nil,
            paybybankPlaidCa: Adyen.Management.PayByBankPlaidResponseInfo? = nil,
            payme: Adyen.Management.PayMeResponseInfo? = nil,
            paypal: Adyen.Management.PayPalResponseInfo? = nil,
            payto: Adyen.Management.PayToResponseInfo? = nil,
            pix: Adyen.Management.PixResponseInfo? = nil,
            pulse: Adyen.Management.PulseResponseInfo? = nil,
            reference: String? = nil,
            sepadirectdebit: Adyen.Management.SepaDirectDebitResponseInfo? = nil,
            shopperInteraction: String? = nil,
            sodexo: Adyen.Management.SodexoResponseInfo? = nil,
            sofort: Adyen.Management.SofortResponseInfo? = nil,
            star: Adyen.Management.StarResponseInfo? = nil,
            storeIds: [String]? = nil,
            svs: Adyen.Management.SvsResponseInfo? = nil,
            swish: Adyen.Management.SwishResponseInfo? = nil,
            ticket: Adyen.Management.TicketResponseInfo? = nil,
            twint: Adyen.Management.TwintResponseInfo? = nil,
            type: String? = nil,
            valuelink: Adyen.Management.ValuelinkResponseInfo? = nil,
            verificationStatus: Adyen.Management.PaymentMethod.VerificationStatus? = nil,
            vipps: Adyen.Management.VippsResponseInfo? = nil,
            visa: Adyen.Management.VisaResponseInfo? = nil,
            wechatpay: Adyen.Management.WeChatPayResponseInfo? = nil,
            wechatpayPos: Adyen.Management.WeChatPayPosResponseInfo? = nil
        ) {
            self.id = id
            self.accel = accel
            self.affirm = affirm
            self.afterpayTouch = afterpayTouch
            self.alipayPlus = alipayPlus
            self.allowed = allowed
            self.amex = amex
            self.ancv = ancv
            self.applePay = applePay
            self.associatedPaymentMethods = associatedPaymentMethods
            self.bcmc = bcmc
            self.boncard = boncard
            self.businessLineId = businessLineId
            self.carnet = carnet
            self.cartesBancaires = cartesBancaires
            self.clearpay = clearpay
            self.countries = countries
            self.cup = cup
            self.currencies = currencies
            self.customRoutingFlags = customRoutingFlags
            self.diners = diners
            self.discover = discover
            self.ebt = ebt
            self.eftDirectdebitCa = eftDirectdebitCa
            self.eftposAustralia = eftposAustralia
            self.enabled = enabled
            self.girocard = girocard
            self.givex = givex
            self.googlePay = googlePay
            self.ideal = ideal
            self.interacCard = interacCard
            self.jcb = jcb
            self.klarna = klarna
            self.maestro = maestro
            self.maestroUsa = maestroUsa
            self.mc = mc
            self.mealVoucherFr = mealVoucherFr
            self.merchantCategoryCode = merchantCategoryCode
            self.mid = mid
            self.nyce = nyce
            self.paybybankPlaid = paybybankPlaid
            self.paybybankPlaidCa = paybybankPlaidCa
            self.payme = payme
            self.paypal = paypal
            self.payto = payto
            self.pix = pix
            self.pulse = pulse
            self.reference = reference
            self.sepadirectdebit = sepadirectdebit
            self.shopperInteraction = shopperInteraction
            self.sodexo = sodexo
            self.sofort = sofort
            self.star = star
            self.storeIds = storeIds
            self.svs = svs
            self.swish = swish
            self.ticket = ticket
            self.twint = twint
            self.type = type
            self.valuelink = valuelink
            self.verificationStatus = verificationStatus
            self.vipps = vipps
            self.visa = visa
            self.wechatpay = wechatpay
            self.wechatpayPos = wechatpayPos
        }
    }
}

extension Adyen.Management.PaymentMethod.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "pending": .pending
            case "invalid": .invalid
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .pending: "pending"
        case .invalid: "invalid"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.PaymentMethod {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case pending
        case invalid
        case rejected
        case other(String)
    }
}
