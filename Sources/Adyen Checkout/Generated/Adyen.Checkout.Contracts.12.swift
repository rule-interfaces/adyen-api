public import Adyen_Checkout_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AdyenCheckoutContracts.API.PaymentMethods {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            func get(
                _ headers: AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.GetHeaders,
                _ request: AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.BalanceCheckResponse
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance: HTTP.Interface {}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/paymentMethods/balance"
        HTTP.Header.record(AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.GetHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.self)
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentMethod")
        public var paymentMethod: [String: String]
        @Named("accountInfo")
        public var accountInfo: Adyen.Checkout.AccountInfo?
        @Named("additionalAmount")
        public var additionalAmount: Adyen.Checkout.Amount?
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        @Named("billingAddress")
        public var billingAddress: Adyen.Checkout.Address?
        @Named("browserInfo")
        public var browserInfo: Adyen.Checkout.BrowserInfo?
        @Named("captureDelayHours")
        public var captureDelayHours: Int32?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dccQuote")
        public var dccQuote: Adyen.Checkout.ForexQuote?
        @Named("deliveryAddress")
        public var deliveryAddress: Adyen.Checkout.Address?
        @Named("deliveryDate")
        public var deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deviceFingerprint")
        public var deviceFingerprint: String?
        @Named("fraudOffset")
        public var fraudOffset: Int32?
        public var installments: Adyen.Checkout.Installments?
        @Named("localizedShopperStatement")
        public var localizedShopperStatement: [String: String]?
        public var mcc: String?
        @Named("merchantOrderReference")
        public var merchantOrderReference: String?
        @Named("merchantRiskIndicator")
        public var merchantRiskIndicator: Adyen.Checkout.MerchantRiskIndicator?
        public var metadata: [String: String]?
        @Named("orderReference")
        public var orderReference: String?
        public var recurring: Adyen.Checkout.Recurring?
        @Named("recurringProcessingModel")
        public var recurringProcessingModel: AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.RecurringProcessingModel?
        public var reference: String?
        @Named("selectedBrand")
        public var selectedBrand: String?
        @Named("selectedRecurringDetailReference")
        public var selectedRecurringDetailReference: String?
        @Named("sessionId")
        public var sessionId: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperIP")
        public var shopperIp: String?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.ShopperInteraction?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("shopperName")
        public var shopperName: Adyen.Checkout.Name?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("shopperStatement")
        public var shopperStatement: String?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?
        public var splits: [Adyen.Checkout.Split]?
        public var store: String?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("threeDS2RequestData")
        public var threeDs2RequestData: Adyen.Checkout.ThreeDS2RequestData?
        @Named("threeDSAuthenticationOnly")
        public var threeDsAuthenticationOnly: Bool?
        @Named("totalsGroup")
        public var totalsGroup: String?
        @Named("trustedShopper")
        public var trustedShopper: Bool?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            paymentMethod: [String: String],
            accountInfo: Adyen.Checkout.AccountInfo? = nil,
            additionalAmount: Adyen.Checkout.Amount? = nil,
            additionalData: [String: String]? = nil,
            applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
            billingAddress: Adyen.Checkout.Address? = nil,
            browserInfo: Adyen.Checkout.BrowserInfo? = nil,
            captureDelayHours: Int32? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dccQuote: Adyen.Checkout.ForexQuote? = nil,
            deliveryAddress: Adyen.Checkout.Address? = nil,
            deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deviceFingerprint: String? = nil,
            fraudOffset: Int32? = nil,
            installments: Adyen.Checkout.Installments? = nil,
            localizedShopperStatement: [String: String]? = nil,
            mcc: String? = nil,
            merchantOrderReference: String? = nil,
            merchantRiskIndicator: Adyen.Checkout.MerchantRiskIndicator? = nil,
            metadata: [String: String]? = nil,
            orderReference: String? = nil,
            recurring: Adyen.Checkout.Recurring? = nil,
            recurringProcessingModel: AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.RecurringProcessingModel? = nil,
            reference: String? = nil,
            selectedBrand: String? = nil,
            selectedRecurringDetailReference: String? = nil,
            sessionId: String? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil,
            shopperInteraction: AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.ShopperInteraction? = nil,
            shopperLocale: String? = nil,
            shopperName: Adyen.Checkout.Name? = nil,
            shopperReference: String? = nil,
            shopperStatement: String? = nil,
            socialSecurityNumber: String? = nil,
            splits: [Adyen.Checkout.Split]? = nil,
            store: String? = nil,
            telephoneNumber: String? = nil,
            threeDs2RequestData: Adyen.Checkout.ThreeDS2RequestData? = nil,
            threeDsAuthenticationOnly: Bool? = nil,
            totalsGroup: String? = nil,
            trustedShopper: Bool? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.paymentMethod = paymentMethod
            self.accountInfo = accountInfo
            self.additionalAmount = additionalAmount
            self.additionalData = additionalData
            self.applicationInfo = applicationInfo
            self.billingAddress = billingAddress
            self.browserInfo = browserInfo
            self.captureDelayHours = captureDelayHours
            self.dateOfBirth = dateOfBirth
            self.dccQuote = dccQuote
            self.deliveryAddress = deliveryAddress
            self.deliveryDate = deliveryDate
            self.deviceFingerprint = deviceFingerprint
            self.fraudOffset = fraudOffset
            self.installments = installments
            self.localizedShopperStatement = localizedShopperStatement
            self.mcc = mcc
            self.merchantOrderReference = merchantOrderReference
            self.merchantRiskIndicator = merchantRiskIndicator
            self.metadata = metadata
            self.orderReference = orderReference
            self.recurring = recurring
            self.recurringProcessingModel = recurringProcessingModel
            self.reference = reference
            self.selectedBrand = selectedBrand
            self.selectedRecurringDetailReference = selectedRecurringDetailReference
            self.sessionId = sessionId
            self.shopperEmail = shopperEmail
            self.shopperIp = shopperIp
            self.shopperInteraction = shopperInteraction
            self.shopperLocale = shopperLocale
            self.shopperName = shopperName
            self.shopperReference = shopperReference
            self.shopperStatement = shopperStatement
            self.socialSecurityNumber = socialSecurityNumber
            self.splits = splits
            self.store = store
            self.telephoneNumber = telephoneNumber
            self.threeDs2RequestData = threeDs2RequestData
            self.threeDsAuthenticationOnly = threeDsAuthenticationOnly
            self.totalsGroup = totalsGroup
            self.trustedShopper = trustedShopper
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.GetHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.RecurringProcessingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CardOnFile": .cardOnFile
            case "Subscription": .subscription
            case "UnscheduledCardOnFile": .unscheduledCardOnFile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardOnFile: "CardOnFile"
        case .subscription: "Subscription"
        case .unscheduledCardOnFile: "UnscheduledCardOnFile"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get.ShopperInteraction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ecommerce": .ecommerce
            case "ContAuth": .contAuth
            case "Moto": .moto
            case "POS": .pos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommerce: "Ecommerce"
        case .contAuth: "ContAuth"
        case .moto: "Moto"
        case .pos: "POS"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Balance.Request.Get {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}
