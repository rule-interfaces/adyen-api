public import Adyen_Management_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts2.Merchants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethodSettings: PaymentMethodSettings.Interface, Sendable {
        public protocol Interface {
            var getApplePayDomains: AdyenManagementContracts2.Merchants.PaymentMethodSettings.GetApplePayDomains { get }
            func list(
                merchantId: String,
                _ query: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.ListQuery
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.PaymentMethodResponse
            func create(
                merchantId: String,
                _ request: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.PaymentMethod
            func get(merchantId: String, paymentMethodId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.PaymentMethod
            func update(
                merchantId: String,
                paymentMethodId: String,
                _ request: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.PaymentMethod
            func addApplePayDomains(
                merchantId: String,
                paymentMethodId: String,
                _ request: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.AddApplePayDomains
            ) async throws(Adyen.Management.Failure)
        }
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "paymentMethodSettings"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "paymentMethodSettings"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "paymentMethodSettings"
        \.paymentMethodId
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "paymentMethodSettings"
        \.paymentMethodId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.AddApplePayDomains: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "paymentMethodSettings"
        \.paymentMethodId
        "addApplePayDomains"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.AddApplePayDomains.self)
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("storeId")
        public var storeId: String?
        @Named("businessLineId")
        public var businessLineId: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageNumber")
        public var pageNumber: Int32?

        public init(storeId: String? = nil, businessLineId: String? = nil, pageSize: Int32? = nil, pageNumber: Int32? = nil) {
            self.storeId = storeId
            self.businessLineId = businessLineId
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.TypeValue
        public var accel: Adyen.Management.AccelInfo?
        public var affirm: Adyen.Management.AffirmInfo?
        @Named("afterpayTouch")
        public var afterpayTouch: Adyen.Management.AfterpayTouchInfo?
        @Named("alipayPlus")
        public var alipayPlus: Adyen.Management.AlipayPlusInfo?
        public var amex: Adyen.Management.AmexInfo?
        public var ancv: Adyen.Management.AncvInfo?
        @Named("applePay")
        public var applePay: Adyen.Management.ApplePayInfo?
        public var bcmc: Adyen.Management.BcmcInfo?
        public var boncard: Adyen.Management.BoncardInfo?
        @Named("businessLineId")
        public var businessLineId: String?
        public var carnet: Adyen.Management.CarnetInfo?
        @Named("cartesBancaires")
        public var cartesBancaires: Adyen.Management.CartesBancairesInfo?
        public var clearpay: Adyen.Management.ClearpayInfo?
        public var countries: [String]?
        public var cup: Adyen.Management.GenericPmWithTdiInfo?
        public var currencies: [String]?
        @Named("customRoutingFlags")
        public var customRoutingFlags: [String]?
        public var diners: Adyen.Management.DinersInfo?
        public var discover: Adyen.Management.GenericPmWithTdiInfo?
        public var ebt: Adyen.Management.EbtInfo?
        @Named("eft_directdebit_CA")
        public var eftDirectdebitCa: Adyen.Management.GenericPmWithTdiInfo?
        public var eftposAustralia: Adyen.Management.GenericPmWithTdiInfo?
        public var girocard: Adyen.Management.GenericPmWithTdiInfo?
        public var givex: Adyen.Management.GivexInfo?
        @Named("googlePay")
        public var googlePay: Adyen.Management.GooglePayInfo?
        public var ideal: Adyen.Management.GenericPmWithTdiInfo?
        public var interacCard: Adyen.Management.GenericPmWithTdiInfo?
        public var jcb: Adyen.Management.JCBInfo?
        public var klarna: Adyen.Management.KlarnaInfo?
        public var maestro: Adyen.Management.GenericPmWithTdiInfo?
        public var maestroUsa: Adyen.Management.GenericPmWithTdiInfo?
        public var mc: Adyen.Management.GenericPmWithTdiInfo?
        @Named("mealVoucher_FR")
        public var mealVoucherFr: Adyen.Management.MealVoucherFRInfo?
        public var nyce: Adyen.Management.NyceInfo?
        public var paybybankPlaid: Adyen.Management.PayByBankPlaidInfo?
        public var paybybankPlaidCa: Adyen.Management.PayByBankPlaidInfo?
        public var payme: Adyen.Management.PayMeInfo?
        public var paypal: Adyen.Management.PayPalInfo?
        public var payto: Adyen.Management.PayToInfo?
        public var pix: Adyen.Management.PixInfo?
        public var pulse: Adyen.Management.PulseInfo?
        public var reference: String?
        public var sepadirectdebit: Adyen.Management.SepaDirectDebitInfo?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.ShopperInteraction?
        public var sodexo: Adyen.Management.SodexoInfo?
        public var sofort: Adyen.Management.SofortInfo?
        public var star: Adyen.Management.StarInfo?
        @Named("storeIds")
        public var storeIds: [String]?
        public var svs: Adyen.Management.SvsInfo?
        public var swish: Adyen.Management.SwishInfo?
        public var ticket: Adyen.Management.TicketInfo?
        public var twint: Adyen.Management.TwintInfo?
        public var valuelink: Adyen.Management.ValuelinkInfo?
        public var vipps: Adyen.Management.VippsInfo?
        public var visa: Adyen.Management.GenericPmWithTdiInfo?
        public var wechatpay: Adyen.Management.WeChatPayInfo?
        public var wechatpayPos: Adyen.Management.WeChatPayPosInfo?

        @inline(never)
        public init(
            type: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.TypeValue,
            accel: Adyen.Management.AccelInfo? = nil,
            affirm: Adyen.Management.AffirmInfo? = nil,
            afterpayTouch: Adyen.Management.AfterpayTouchInfo? = nil,
            alipayPlus: Adyen.Management.AlipayPlusInfo? = nil,
            amex: Adyen.Management.AmexInfo? = nil,
            ancv: Adyen.Management.AncvInfo? = nil,
            applePay: Adyen.Management.ApplePayInfo? = nil,
            bcmc: Adyen.Management.BcmcInfo? = nil,
            boncard: Adyen.Management.BoncardInfo? = nil,
            businessLineId: String? = nil,
            carnet: Adyen.Management.CarnetInfo? = nil,
            cartesBancaires: Adyen.Management.CartesBancairesInfo? = nil,
            clearpay: Adyen.Management.ClearpayInfo? = nil,
            countries: [String]? = nil,
            cup: Adyen.Management.GenericPmWithTdiInfo? = nil,
            currencies: [String]? = nil,
            customRoutingFlags: [String]? = nil,
            diners: Adyen.Management.DinersInfo? = nil,
            discover: Adyen.Management.GenericPmWithTdiInfo? = nil,
            ebt: Adyen.Management.EbtInfo? = nil,
            eftDirectdebitCa: Adyen.Management.GenericPmWithTdiInfo? = nil,
            eftposAustralia: Adyen.Management.GenericPmWithTdiInfo? = nil,
            girocard: Adyen.Management.GenericPmWithTdiInfo? = nil,
            givex: Adyen.Management.GivexInfo? = nil,
            googlePay: Adyen.Management.GooglePayInfo? = nil,
            ideal: Adyen.Management.GenericPmWithTdiInfo? = nil,
            interacCard: Adyen.Management.GenericPmWithTdiInfo? = nil,
            jcb: Adyen.Management.JCBInfo? = nil,
            klarna: Adyen.Management.KlarnaInfo? = nil,
            maestro: Adyen.Management.GenericPmWithTdiInfo? = nil,
            maestroUsa: Adyen.Management.GenericPmWithTdiInfo? = nil,
            mc: Adyen.Management.GenericPmWithTdiInfo? = nil,
            mealVoucherFr: Adyen.Management.MealVoucherFRInfo? = nil,
            nyce: Adyen.Management.NyceInfo? = nil,
            paybybankPlaid: Adyen.Management.PayByBankPlaidInfo? = nil,
            paybybankPlaidCa: Adyen.Management.PayByBankPlaidInfo? = nil,
            payme: Adyen.Management.PayMeInfo? = nil,
            paypal: Adyen.Management.PayPalInfo? = nil,
            payto: Adyen.Management.PayToInfo? = nil,
            pix: Adyen.Management.PixInfo? = nil,
            pulse: Adyen.Management.PulseInfo? = nil,
            reference: String? = nil,
            sepadirectdebit: Adyen.Management.SepaDirectDebitInfo? = nil,
            shopperInteraction: AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.ShopperInteraction? = nil,
            sodexo: Adyen.Management.SodexoInfo? = nil,
            sofort: Adyen.Management.SofortInfo? = nil,
            star: Adyen.Management.StarInfo? = nil,
            storeIds: [String]? = nil,
            svs: Adyen.Management.SvsInfo? = nil,
            swish: Adyen.Management.SwishInfo? = nil,
            ticket: Adyen.Management.TicketInfo? = nil,
            twint: Adyen.Management.TwintInfo? = nil,
            valuelink: Adyen.Management.ValuelinkInfo? = nil,
            vipps: Adyen.Management.VippsInfo? = nil,
            visa: Adyen.Management.GenericPmWithTdiInfo? = nil,
            wechatpay: Adyen.Management.WeChatPayInfo? = nil,
            wechatpayPos: Adyen.Management.WeChatPayPosInfo? = nil
        ) {
            self.type = type
            self.accel = accel
            self.affirm = affirm
            self.afterpayTouch = afterpayTouch
            self.alipayPlus = alipayPlus
            self.amex = amex
            self.ancv = ancv
            self.applePay = applePay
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
            self.valuelink = valuelink
            self.vipps = vipps
            self.visa = visa
            self.wechatpay = wechatpay
            self.wechatpayPos = wechatpayPos
        }
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var accel: Adyen.Management.AccelUpdateInfo?
        public var affirm: Adyen.Management.AffirmUpdateInfo?
        public var bcmc: Adyen.Management.BcmcUpdateInfo?
        public var boncard: Adyen.Management.BoncardUpdateInfo?
        public var carnet: Adyen.Management.GenericPmWithTdiUpdateInfo?
        @Named("cartesBancaires")
        public var cartesBancaires: Adyen.Management.CartesBancairesUpdateInfo?
        public var cashapp: Adyen.Management.CashAppUpdateInfo?
        public var countries: [String]?
        public var cup: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var currencies: [String]?
        @Named("customRoutingFlags")
        public var customRoutingFlags: [String]?
        public var diners: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var discover: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var ebt: Adyen.Management.EbtUpdateInfo?
        @Named("eft_directdebit_CA")
        public var eftDirectdebitCa: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var eftposAustralia: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var enabled: Bool?
        public var girocard: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var ideal: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var interacCard: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var jcb: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var maestro: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var maestroUsa: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var mc: Adyen.Management.GenericPmWithTdiUpdateInfo?
        public var nyce: Adyen.Management.NyceUpdateInfo?
        public var paybybankPlaid: Adyen.Management.PayByBankPlaidUpdateInfo?
        public var paybybankPlaidCa: Adyen.Management.PayByBankPlaidUpdateInfo?
        public var pulse: Adyen.Management.PulseUpdateInfo?
        public var sepadirectdebit: Adyen.Management.SepaDirectDebitUpdateInfo?
        public var star: Adyen.Management.StarUpdateInfo?
        @Named("storeId")
        public var storeId: String?
        @Named("storeIds")
        public var storeIds: [String]?
        public var visa: Adyen.Management.GenericPmWithTdiUpdateInfo?

        @inline(never)
        public init(
            accel: Adyen.Management.AccelUpdateInfo? = nil,
            affirm: Adyen.Management.AffirmUpdateInfo? = nil,
            bcmc: Adyen.Management.BcmcUpdateInfo? = nil,
            boncard: Adyen.Management.BoncardUpdateInfo? = nil,
            carnet: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            cartesBancaires: Adyen.Management.CartesBancairesUpdateInfo? = nil,
            cashapp: Adyen.Management.CashAppUpdateInfo? = nil,
            countries: [String]? = nil,
            cup: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            currencies: [String]? = nil,
            customRoutingFlags: [String]? = nil,
            diners: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            discover: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            ebt: Adyen.Management.EbtUpdateInfo? = nil,
            eftDirectdebitCa: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            eftposAustralia: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            enabled: Bool? = nil,
            girocard: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            ideal: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            interacCard: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            jcb: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            maestro: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            maestroUsa: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            mc: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil,
            nyce: Adyen.Management.NyceUpdateInfo? = nil,
            paybybankPlaid: Adyen.Management.PayByBankPlaidUpdateInfo? = nil,
            paybybankPlaidCa: Adyen.Management.PayByBankPlaidUpdateInfo? = nil,
            pulse: Adyen.Management.PulseUpdateInfo? = nil,
            sepadirectdebit: Adyen.Management.SepaDirectDebitUpdateInfo? = nil,
            star: Adyen.Management.StarUpdateInfo? = nil,
            storeId: String? = nil,
            storeIds: [String]? = nil,
            visa: Adyen.Management.GenericPmWithTdiUpdateInfo? = nil
        ) {
            self.accel = accel
            self.affirm = affirm
            self.bcmc = bcmc
            self.boncard = boncard
            self.carnet = carnet
            self.cartesBancaires = cartesBancaires
            self.cashapp = cashapp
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
            self.ideal = ideal
            self.interacCard = interacCard
            self.jcb = jcb
            self.maestro = maestro
            self.maestroUsa = maestroUsa
            self.mc = mc
            self.nyce = nyce
            self.paybybankPlaid = paybybankPlaid
            self.paybybankPlaidCa = paybybankPlaidCa
            self.pulse = pulse
            self.sepadirectdebit = sepadirectdebit
            self.star = star
            self.storeId = storeId
            self.storeIds = storeIds
            self.visa = visa
        }
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddApplePayDomains: Hashable, Sendable, JSON.Coded {
        public var domains: [String]

        public init(domains: [String]) {
            self.domains = domains
        }
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.ShopperInteraction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eCommerce": .eCommerce
            case "pos": .pos
            case "moto": .moto
            case "contAuth": .contAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eCommerce: "eCommerce"
        case .pos: "pos"
        case .moto: "moto"
        case .contAuth: "contAuth"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abrapetite": .abrapetite
            case "abrapetite_credit": .abrapetiteCredit
            case "abrapetite_debit": .abrapetiteDebit
            case "abrapetite_prepaid": .abrapetitePrepaid
            case "accel": .accel
            case "ach": .ach
            case "affirm": .affirm
            case "afterpaytouch": .afterpaytouch
            case "alelo": .alelo
            case "alipay": .alipay
            case "alipay_hk": .alipayHk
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
            case "alipay_wap": .alipayWap
            case "amex": .amex
            case "ancv": .ancv
            case "applepay": .applepay
            case "avancard": .avancard
            case "avancard_credit": .avancardCredit
            case "avancard_debit": .avancardDebit
            case "banese_card": .baneseCard
            case "banese_card_credit": .baneseCardCredit
            case "banese_card_debit": .baneseCardDebit
            case "banese_card_prepaid": .baneseCardPrepaid
            case "bcmc": .bcmc
            case "blik": .blik
            case "blik_pos": .blikPos
            case "boncard": .boncard
            case "br_schemes": .brSchemes
            case "carnet": .carnet
            case "cartebancaire": .cartebancaire
            case "cashapp": .cashapp
            case "clearpay": .clearpay
            case "clicktopay": .clicktopay
            case "cooper": .cooper
            case "cooper_credit": .cooperCredit
            case "cooper_debit": .cooperDebit
            case "cooper_food_debit": .cooperFoodDebit
            case "cooper_meal_debit": .cooperMealDebit
            case "cooper_prepaid": .cooperPrepaid
            case "cooper_private_credit": .cooperPrivateCredit
            case "cooper_retail_credit": .cooperRetailCredit
            case "credtodos": .credtodos
            case "credtodos_private_credit": .credtodosPrivateCredit
            case "credtodos_private_debit": .credtodosPrivateDebit
            case "cup": .cup
            case "diners": .diners
            case "directdebit_AU": .directdebitAu
            case "directdebit_GB": .directdebitGb
            case "discover": .discover
            case "ebanking_FI": .ebankingFi
            case "ebt": .ebt
            case "eft_directdebit_CA": .eftDirectdebitCa
            case "eftpos_australia": .eftposAustralia
            case "elo": .elo
            case "elocredit": .elocredit
            case "elodebit": .elodebit
            case "girocard": .girocard
            case "givex": .givex
            case "googlepay": .googlepay
            case "green_card": .greenCard
            case "green_card_credit": .greenCardCredit
            case "green_card_debit": .greenCardDebit
            case "green_card_food_prepaid": .greenCardFoodPrepaid
            case "green_card_meal_prepaid": .greenCardMealPrepaid
            case "green_card_prepaid": .greenCardPrepaid
            case "hiper": .hiper
            case "hipercard": .hipercard
            case "ideal": .ideal
            case "interac_card": .interacCard
            case "jcb": .jcb
            case "klarna": .klarna
            case "klarna_account": .klarnaAccount
            case "klarna_b2b": .klarnaB2b
            case "klarna_paynow": .klarnaPaynow
            case "le_card": .leCard
            case "le_card_credit": .leCardCredit
            case "le_card_debit": .leCardDebit
            case "maestro": .maestro
            case "maestro_usa": .maestroUsa
            case "maxifrota": .maxifrota
            case "maxifrota_prepaid": .maxifrotaPrepaid
            case "mbway": .mbway
            case "mc": .mc
            case "mcdebit": .mcdebit
            case "mealVoucher_FR": .mealVoucherFr
            case "megaleve": .megaleve
            case "megaleve_credit": .megaleveCredit
            case "megaleve_debit": .megaleveDebit
            case "mobilepay": .mobilepay
            case "multibanco": .multibanco
            case "nutricash": .nutricash
            case "nutricash_prepaid": .nutricashPrepaid
            case "nyce": .nyce
            case "onlineBanking_PL": .onlineBankingPl
            case "paybybank": .paybybank
            case "paybybank_plaid": .paybybankPlaid
            case "paybybank_plaid_ca": .paybybankPlaidCa
            case "payme": .payme
            case "payme_pos": .paymePos
            case "paynow": .paynow
            case "paynow_pos": .paynowPos
            case "paypal": .paypal
            case "payto": .payto
            case "personal_card": .personalCard
            case "personal_card_credit": .personalCardCredit
            case "personal_card_debit": .personalCardDebit
            case "pix": .pix
            case "pulse": .pulse
            case "romcard": .romcard
            case "romcard_credit": .romcardCredit
            case "romcard_debit": .romcardDebit
            case "senff": .senff
            case "senff_credit": .senffCredit
            case "sepadirectdebit": .sepadirectdebit
            case "sodexo": .sodexo
            case "star": .star
            case "svs": .svs
            case "swish": .swish
            case "ticket": .ticket
            case "todo_giftcard": .todoGiftcard
            case "trustly": .trustly
            case "twint": .twint
            case "twint_pos": .twintPos
            case "up_brazil": .upBrazil
            case "up_brazil_credit": .upBrazilCredit
            case "up_brazil_debit": .upBrazilDebit
            case "up_brazil_prepaid": .upBrazilPrepaid
            case "vale_refeicao": .valeRefeicao
            case "vale_refeicao_prepaid": .valeRefeicaoPrepaid
            case "valuelink": .valuelink
            case "vegas_card": .vegasCard
            case "vegas_card_credit": .vegasCardCredit
            case "vegas_card_debit": .vegasCardDebit
            case "vero_card": .veroCard
            case "vero_card_credit": .veroCardCredit
            case "vero_card_debit": .veroCardDebit
            case "vero_card_prepaid": .veroCardPrepaid
            case "vipps": .vipps
            case "visa": .visa
            case "visadebit": .visadebit
            case "vpay": .vpay
            case "wechatpay": .wechatpay
            case "wechatpay_pos": .wechatpayPos
            case "wero": .wero
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abrapetite: "abrapetite"
        case .abrapetiteCredit: "abrapetite_credit"
        case .abrapetiteDebit: "abrapetite_debit"
        case .abrapetitePrepaid: "abrapetite_prepaid"
        case .accel: "accel"
        case .ach: "ach"
        case .affirm: "affirm"
        case .afterpaytouch: "afterpaytouch"
        case .alelo: "alelo"
        case .alipay: "alipay"
        case .alipayHk: "alipay_hk"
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
        case .alipayWap: "alipay_wap"
        case .amex: "amex"
        case .ancv: "ancv"
        case .applepay: "applepay"
        case .avancard: "avancard"
        case .avancardCredit: "avancard_credit"
        case .avancardDebit: "avancard_debit"
        case .baneseCard: "banese_card"
        case .baneseCardCredit: "banese_card_credit"
        case .baneseCardDebit: "banese_card_debit"
        case .baneseCardPrepaid: "banese_card_prepaid"
        case .bcmc: "bcmc"
        case .blik: "blik"
        case .blikPos: "blik_pos"
        case .boncard: "boncard"
        case .brSchemes: "br_schemes"
        case .carnet: "carnet"
        case .cartebancaire: "cartebancaire"
        case .cashapp: "cashapp"
        case .clearpay: "clearpay"
        case .clicktopay: "clicktopay"
        case .cooper: "cooper"
        case .cooperCredit: "cooper_credit"
        case .cooperDebit: "cooper_debit"
        case .cooperFoodDebit: "cooper_food_debit"
        case .cooperMealDebit: "cooper_meal_debit"
        case .cooperPrepaid: "cooper_prepaid"
        case .cooperPrivateCredit: "cooper_private_credit"
        case .cooperRetailCredit: "cooper_retail_credit"
        case .credtodos: "credtodos"
        case .credtodosPrivateCredit: "credtodos_private_credit"
        case .credtodosPrivateDebit: "credtodos_private_debit"
        case .cup: "cup"
        case .diners: "diners"
        case .directdebitAu: "directdebit_AU"
        case .directdebitGb: "directdebit_GB"
        case .discover: "discover"
        case .ebankingFi: "ebanking_FI"
        case .ebt: "ebt"
        case .eftDirectdebitCa: "eft_directdebit_CA"
        case .eftposAustralia: "eftpos_australia"
        case .elo: "elo"
        case .elocredit: "elocredit"
        case .elodebit: "elodebit"
        case .girocard: "girocard"
        case .givex: "givex"
        case .googlepay: "googlepay"
        case .greenCard: "green_card"
        case .greenCardCredit: "green_card_credit"
        case .greenCardDebit: "green_card_debit"
        case .greenCardFoodPrepaid: "green_card_food_prepaid"
        case .greenCardMealPrepaid: "green_card_meal_prepaid"
        case .greenCardPrepaid: "green_card_prepaid"
        case .hiper: "hiper"
        case .hipercard: "hipercard"
        case .ideal: "ideal"
        case .interacCard: "interac_card"
        case .jcb: "jcb"
        case .klarna: "klarna"
        case .klarnaAccount: "klarna_account"
        case .klarnaB2b: "klarna_b2b"
        case .klarnaPaynow: "klarna_paynow"
        case .leCard: "le_card"
        case .leCardCredit: "le_card_credit"
        case .leCardDebit: "le_card_debit"
        case .maestro: "maestro"
        case .maestroUsa: "maestro_usa"
        case .maxifrota: "maxifrota"
        case .maxifrotaPrepaid: "maxifrota_prepaid"
        case .mbway: "mbway"
        case .mc: "mc"
        case .mcdebit: "mcdebit"
        case .mealVoucherFr: "mealVoucher_FR"
        case .megaleve: "megaleve"
        case .megaleveCredit: "megaleve_credit"
        case .megaleveDebit: "megaleve_debit"
        case .mobilepay: "mobilepay"
        case .multibanco: "multibanco"
        case .nutricash: "nutricash"
        case .nutricashPrepaid: "nutricash_prepaid"
        case .nyce: "nyce"
        case .onlineBankingPl: "onlineBanking_PL"
        case .paybybank: "paybybank"
        case .paybybankPlaid: "paybybank_plaid"
        case .paybybankPlaidCa: "paybybank_plaid_ca"
        case .payme: "payme"
        case .paymePos: "payme_pos"
        case .paynow: "paynow"
        case .paynowPos: "paynow_pos"
        case .paypal: "paypal"
        case .payto: "payto"
        case .personalCard: "personal_card"
        case .personalCardCredit: "personal_card_credit"
        case .personalCardDebit: "personal_card_debit"
        case .pix: "pix"
        case .pulse: "pulse"
        case .romcard: "romcard"
        case .romcardCredit: "romcard_credit"
        case .romcardDebit: "romcard_debit"
        case .senff: "senff"
        case .senffCredit: "senff_credit"
        case .sepadirectdebit: "sepadirectdebit"
        case .sodexo: "sodexo"
        case .star: "star"
        case .svs: "svs"
        case .swish: "swish"
        case .ticket: "ticket"
        case .todoGiftcard: "todo_giftcard"
        case .trustly: "trustly"
        case .twint: "twint"
        case .twintPos: "twint_pos"
        case .upBrazil: "up_brazil"
        case .upBrazilCredit: "up_brazil_credit"
        case .upBrazilDebit: "up_brazil_debit"
        case .upBrazilPrepaid: "up_brazil_prepaid"
        case .valeRefeicao: "vale_refeicao"
        case .valeRefeicaoPrepaid: "vale_refeicao_prepaid"
        case .valuelink: "valuelink"
        case .vegasCard: "vegas_card"
        case .vegasCardCredit: "vegas_card_credit"
        case .vegasCardDebit: "vegas_card_debit"
        case .veroCard: "vero_card"
        case .veroCardCredit: "vero_card_credit"
        case .veroCardDebit: "vero_card_debit"
        case .veroCardPrepaid: "vero_card_prepaid"
        case .vipps: "vipps"
        case .visa: "visa"
        case .visadebit: "visadebit"
        case .vpay: "vpay"
        case .wechatpay: "wechatpay"
        case .wechatpayPos: "wechatpay_pos"
        case .wero: "wero"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eCommerce
        case pos
        case moto
        case contAuth
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abrapetite
        case abrapetiteCredit
        case abrapetiteDebit
        case abrapetitePrepaid
        case accel
        case ach
        case affirm
        case afterpaytouch
        case alelo
        case alipay
        case alipayHk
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
        case alipayWap
        case amex
        case ancv
        case applepay
        case avancard
        case avancardCredit
        case avancardDebit
        case baneseCard
        case baneseCardCredit
        case baneseCardDebit
        case baneseCardPrepaid
        case bcmc
        case blik
        case blikPos
        case boncard
        case brSchemes
        case carnet
        case cartebancaire
        case cashapp
        case clearpay
        case clicktopay
        case cooper
        case cooperCredit
        case cooperDebit
        case cooperFoodDebit
        case cooperMealDebit
        case cooperPrepaid
        case cooperPrivateCredit
        case cooperRetailCredit
        case credtodos
        case credtodosPrivateCredit
        case credtodosPrivateDebit
        case cup
        case diners
        case directdebitAu
        case directdebitGb
        case discover
        case ebankingFi
        case ebt
        case eftDirectdebitCa
        case eftposAustralia
        case elo
        case elocredit
        case elodebit
        case girocard
        case givex
        case googlepay
        case greenCard
        case greenCardCredit
        case greenCardDebit
        case greenCardFoodPrepaid
        case greenCardMealPrepaid
        case greenCardPrepaid
        case hiper
        case hipercard
        case ideal
        case interacCard
        case jcb
        case klarna
        case klarnaAccount
        case klarnaB2b
        case klarnaPaynow
        case leCard
        case leCardCredit
        case leCardDebit
        case maestro
        case maestroUsa
        case maxifrota
        case maxifrotaPrepaid
        case mbway
        case mc
        case mcdebit
        case mealVoucherFr
        case megaleve
        case megaleveCredit
        case megaleveDebit
        case mobilepay
        case multibanco
        case nutricash
        case nutricashPrepaid
        case nyce
        case onlineBankingPl
        case paybybank
        case paybybankPlaid
        case paybybankPlaidCa
        case payme
        case paymePos
        case paynow
        case paynowPos
        case paypal
        case payto
        case personalCard
        case personalCardCredit
        case personalCardDebit
        case pix
        case pulse
        case romcard
        case romcardCredit
        case romcardDebit
        case senff
        case senffCredit
        case sepadirectdebit
        case sodexo
        case star
        case svs
        case swish
        case ticket
        case todoGiftcard
        case trustly
        case twint
        case twintPos
        case upBrazil
        case upBrazilCredit
        case upBrazilDebit
        case upBrazilPrepaid
        case valeRefeicao
        case valeRefeicaoPrepaid
        case valuelink
        case vegasCard
        case vegasCardCredit
        case vegasCardDebit
        case veroCard
        case veroCardCredit
        case veroCardDebit
        case veroCardPrepaid
        case vipps
        case visa
        case visadebit
        case vpay
        case wechatpay
        case wechatpayPos
        case wero
        case other(String)
    }
}
