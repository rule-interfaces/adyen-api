import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodResponse: Hashable, Sendable, JSON.Coded {
        @Named("itemsTotal")
        public var itemsTotal: Int32
        @Named("pagesTotal")
        public var pagesTotal: Int32
        @Named("_links")
        public var links: Adyen.Management.PaginationLinks?
        public var data: [Adyen.Management.PaymentMethod]?
        @Named("typesWithErrors")
        public var typesWithErrors: [Adyen.Management.PaymentMethodResponse.TypesWithErrors]?

        public init(
            itemsTotal: Int32,
            pagesTotal: Int32,
            links: Adyen.Management.PaginationLinks? = nil,
            data: [Adyen.Management.PaymentMethod]? = nil,
            typesWithErrors: [Adyen.Management.PaymentMethodResponse.TypesWithErrors]? = nil
        ) {
            self.itemsTotal = itemsTotal
            self.pagesTotal = pagesTotal
            self.links = links
            self.data = data
            self.typesWithErrors = typesWithErrors
        }
    }
}

extension Adyen.Management.PaymentMethodResponse.TypesWithErrors {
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

extension Adyen.Management.PaymentMethodResponse {
    public enum TypesWithErrors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
