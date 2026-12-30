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

extension AdyenCheckoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AdyenCheckoutContracts.API.Sessions.Request.CreateHeaders,
                _ request: AdyenCheckoutContracts.API.Sessions.Request.Create
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CreateCheckoutSessionResponse
            func get(sessionId: String, _ query: AdyenCheckoutContracts.API.Sessions.Request.GetQuery) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.SessionResultResponse
            func update(sessionId: String, _ request: AdyenCheckoutContracts.API.Sessions.Request.Update) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CheckoutSessionPatchSessionResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/sessions"
        HTTP.Header.record(AdyenCheckoutContracts.API.Sessions.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Sessions.Request.Create.self)
    }
}

extension AdyenCheckoutContracts.API.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v72/sessions"
        \.sessionId
        HTTP.Query.form(AdyenCheckoutContracts.API.Sessions.Request.GetQuery.self)
    }
}

extension AdyenCheckoutContracts.API.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v72/sessions"
        \.sessionId
        HTTP.Body.json(AdyenCheckoutContracts.API.Sessions.Request.Update.self)
    }
}

extension AdyenCheckoutContracts.API.Sessions {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.Sessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        public var reference: String
        @Named("returnUrl")
        public var returnUrl: String
        @Named("accountInfo")
        public var accountInfo: Adyen.Checkout.AccountInfo?
        @Named("additionalAmount")
        public var additionalAmount: Adyen.Checkout.Amount?
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("allowedPaymentMethods")
        public var allowedPaymentMethods: [String]?
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        @Named("authenticationData")
        public var authenticationData: Adyen.Checkout.AuthenticationData?
        @Named("billingAddress")
        public var billingAddress: Adyen.Checkout.BillingAddress?
        @Named("blockedPaymentMethods")
        public var blockedPaymentMethods: [String]?
        @Named("captureDelayHours")
        public var captureDelayHours: Int32?
        public var channel: AdyenCheckoutContracts.API.Sessions.Request.Create.Channel?
        public var company: Adyen.Checkout.Company?
        @Named("countryCode")
        public var countryCode: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("deliverAt")
        public var deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryAddress")
        public var deliveryAddress: Adyen.Checkout.DeliveryAddress?
        @Named("enableOneClick")
        public var enableOneClick: Bool?
        @Named("enablePayOut")
        public var enablePayOut: Bool?
        @Named("enableRecurring")
        public var enableRecurring: Bool?
        @Named("enhancedSchemeData")
        public var enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fundOrigin")
        public var fundOrigin: Adyen.Checkout.FundOrigin?
        @Named("fundRecipient")
        public var fundRecipient: Adyen.Checkout.FundRecipient?
        @Named("installmentOptions")
        public var installmentOptions: [String: Adyen.Checkout.CheckoutSessionInstallmentOption]?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        public var mandate: Adyen.Checkout.Mandate?
        public var mcc: String?
        @Named("merchantOrderReference")
        public var merchantOrderReference: String?
        public var metadata: [String: String]?
        public var mode: AdyenCheckoutContracts.API.Sessions.Request.Create.Mode?
        @Named("mpiData")
        public var mpiData: Adyen.Checkout.ThreeDSecureData?
        public var payable: Bool?
        @Named("platformChargebackLogic")
        public var platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic?
        @Named("recurringExpiry")
        public var recurringExpiry: String?
        @Named("recurringFrequency")
        public var recurringFrequency: String?
        @Named("recurringProcessingModel")
        public var recurringProcessingModel: AdyenCheckoutContracts.API.Sessions.Request.Create.RecurringProcessingModel?
        @Named("redirectFromIssuerMethod")
        public var redirectFromIssuerMethod: String?
        @Named("redirectToIssuerMethod")
        public var redirectToIssuerMethod: String?
        @Named("riskData")
        public var riskData: Adyen.Checkout.RiskData?
        @Named("shopperConversionId")
        public var shopperConversionId: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperIP")
        public var shopperIp: String?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenCheckoutContracts.API.Sessions.Request.Create.ShopperInteraction?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("shopperName")
        public var shopperName: Adyen.Checkout.ShopperName?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("shopperStatement")
        public var shopperStatement: String?
        @Named("showInstallmentAmount")
        public var showInstallmentAmount: Bool?
        @Named("showRemovePaymentMethodButton")
        public var showRemovePaymentMethodButton: Bool?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?
        @Named("splitCardFundingSources")
        public var splitCardFundingSources: Bool?
        public var splits: [Adyen.Checkout.Split]?
        public var store: String?
        @Named("storeFiltrationMode")
        public var storeFiltrationMode: AdyenCheckoutContracts.API.Sessions.Request.Create.StoreFiltrationMode?
        @Named("storePaymentMethod")
        public var storePaymentMethod: Bool?
        @Named("storePaymentMethodMode")
        public var storePaymentMethodMode: AdyenCheckoutContracts.API.Sessions.Request.Create.StorePaymentMethodMode?
        @Named("taxCalculation")
        public var taxCalculation: Adyen.Checkout.BrTaxCalculation?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("themeId")
        public var themeId: String?
        @Named("thirdPartyTokenRedundancyInfo")
        public var thirdPartyTokenRedundancyInfo: Adyen.Checkout.ThirdPartyTokenRedundancyInfo?
        @Named("threeDS2RequestData")
        public var threeDs2RequestData: Adyen.Checkout.CheckoutSessionThreeDS2RequestData?
        @Named("threeDSAuthenticationOnly")
        public var threeDsAuthenticationOnly: Bool?
        @Named("trustedShopper")
        public var trustedShopper: Bool?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            reference: String,
            returnUrl: String,
            accountInfo: Adyen.Checkout.AccountInfo? = nil,
            additionalAmount: Adyen.Checkout.Amount? = nil,
            additionalData: [String: String]? = nil,
            allowedPaymentMethods: [String]? = nil,
            applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
            authenticationData: Adyen.Checkout.AuthenticationData? = nil,
            billingAddress: Adyen.Checkout.BillingAddress? = nil,
            blockedPaymentMethods: [String]? = nil,
            captureDelayHours: Int32? = nil,
            channel: AdyenCheckoutContracts.API.Sessions.Request.Create.Channel? = nil,
            company: Adyen.Checkout.Company? = nil,
            countryCode: String? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryAddress: Adyen.Checkout.DeliveryAddress? = nil,
            enableOneClick: Bool? = nil,
            enablePayOut: Bool? = nil,
            enableRecurring: Bool? = nil,
            enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fundOrigin: Adyen.Checkout.FundOrigin? = nil,
            fundRecipient: Adyen.Checkout.FundRecipient? = nil,
            installmentOptions: [String: Adyen.Checkout.CheckoutSessionInstallmentOption]? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            mandate: Adyen.Checkout.Mandate? = nil,
            mcc: String? = nil,
            merchantOrderReference: String? = nil,
            metadata: [String: String]? = nil,
            mode: AdyenCheckoutContracts.API.Sessions.Request.Create.Mode? = nil,
            mpiData: Adyen.Checkout.ThreeDSecureData? = nil,
            payable: Bool? = nil,
            platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic? = nil,
            recurringExpiry: String? = nil,
            recurringFrequency: String? = nil,
            recurringProcessingModel: AdyenCheckoutContracts.API.Sessions.Request.Create.RecurringProcessingModel? = nil,
            redirectFromIssuerMethod: String? = nil,
            redirectToIssuerMethod: String? = nil,
            riskData: Adyen.Checkout.RiskData? = nil,
            shopperConversionId: String? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil,
            shopperInteraction: AdyenCheckoutContracts.API.Sessions.Request.Create.ShopperInteraction? = nil,
            shopperLocale: String? = nil,
            shopperName: Adyen.Checkout.ShopperName? = nil,
            shopperReference: String? = nil,
            shopperStatement: String? = nil,
            showInstallmentAmount: Bool? = nil,
            showRemovePaymentMethodButton: Bool? = nil,
            socialSecurityNumber: String? = nil,
            splitCardFundingSources: Bool? = nil,
            splits: [Adyen.Checkout.Split]? = nil,
            store: String? = nil,
            storeFiltrationMode: AdyenCheckoutContracts.API.Sessions.Request.Create.StoreFiltrationMode? = nil,
            storePaymentMethod: Bool? = nil,
            storePaymentMethodMode: AdyenCheckoutContracts.API.Sessions.Request.Create.StorePaymentMethodMode? = nil,
            taxCalculation: Adyen.Checkout.BrTaxCalculation? = nil,
            telephoneNumber: String? = nil,
            themeId: String? = nil,
            thirdPartyTokenRedundancyInfo: Adyen.Checkout.ThirdPartyTokenRedundancyInfo? = nil,
            threeDs2RequestData: Adyen.Checkout.CheckoutSessionThreeDS2RequestData? = nil,
            threeDsAuthenticationOnly: Bool? = nil,
            trustedShopper: Bool? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.reference = reference
            self.returnUrl = returnUrl
            self.accountInfo = accountInfo
            self.additionalAmount = additionalAmount
            self.additionalData = additionalData
            self.allowedPaymentMethods = allowedPaymentMethods
            self.applicationInfo = applicationInfo
            self.authenticationData = authenticationData
            self.billingAddress = billingAddress
            self.blockedPaymentMethods = blockedPaymentMethods
            self.captureDelayHours = captureDelayHours
            self.channel = channel
            self.company = company
            self.countryCode = countryCode
            self.dateOfBirth = dateOfBirth
            self.deliverAt = deliverAt
            self.deliveryAddress = deliveryAddress
            self.enableOneClick = enableOneClick
            self.enablePayOut = enablePayOut
            self.enableRecurring = enableRecurring
            self.enhancedSchemeData = enhancedSchemeData
            self.expiresAt = expiresAt
            self.fundOrigin = fundOrigin
            self.fundRecipient = fundRecipient
            self.installmentOptions = installmentOptions
            self.lineItems = lineItems
            self.mandate = mandate
            self.mcc = mcc
            self.merchantOrderReference = merchantOrderReference
            self.metadata = metadata
            self.mode = mode
            self.mpiData = mpiData
            self.payable = payable
            self.platformChargebackLogic = platformChargebackLogic
            self.recurringExpiry = recurringExpiry
            self.recurringFrequency = recurringFrequency
            self.recurringProcessingModel = recurringProcessingModel
            self.redirectFromIssuerMethod = redirectFromIssuerMethod
            self.redirectToIssuerMethod = redirectToIssuerMethod
            self.riskData = riskData
            self.shopperConversionId = shopperConversionId
            self.shopperEmail = shopperEmail
            self.shopperIp = shopperIp
            self.shopperInteraction = shopperInteraction
            self.shopperLocale = shopperLocale
            self.shopperName = shopperName
            self.shopperReference = shopperReference
            self.shopperStatement = shopperStatement
            self.showInstallmentAmount = showInstallmentAmount
            self.showRemovePaymentMethodButton = showRemovePaymentMethodButton
            self.socialSecurityNumber = socialSecurityNumber
            self.splitCardFundingSources = splitCardFundingSources
            self.splits = splits
            self.store = store
            self.storeFiltrationMode = storeFiltrationMode
            self.storePaymentMethod = storePaymentMethod
            self.storePaymentMethodMode = storePaymentMethodMode
            self.taxCalculation = taxCalculation
            self.telephoneNumber = telephoneNumber
            self.themeId = themeId
            self.thirdPartyTokenRedundancyInfo = thirdPartyTokenRedundancyInfo
            self.threeDs2RequestData = threeDs2RequestData
            self.threeDsAuthenticationOnly = threeDsAuthenticationOnly
            self.trustedShopper = trustedShopper
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("sessionResult")
        public var sessionResult: String

        public init(sessionResult: String) {
            self.sessionResult = sessionResult
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("sessionData")
        public var sessionData: String
        public var amount: Adyen.Checkout.SessionAmountUpdate?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.SessionPatchLineItem]?
        public var payable: Bool?
        @Named("returnUrl")
        public var returnUrl: String?
        public var splits: [Adyen.Checkout.SessionPatchSplit]?

        public init(
            sessionData: String,
            amount: Adyen.Checkout.SessionAmountUpdate? = nil,
            lineItems: [Adyen.Checkout.SessionPatchLineItem]? = nil,
            payable: Bool? = nil,
            returnUrl: String? = nil,
            splits: [Adyen.Checkout.SessionPatchSplit]? = nil
        ) {
            self.sessionData = sessionData
            self.amount = amount
            self.lineItems = lineItems
            self.payable = payable
            self.returnUrl = returnUrl
            self.splits = splits
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Sessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iOS": .iOs
            case "Android": .android
            case "Web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iOs: "iOS"
        case .android: "Android"
        case .web: "Web"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "embedded": .embedded
            case "hosted": .hosted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .embedded: "embedded"
        case .hosted: "hosted"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create.RecurringProcessingModel {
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

extension AdyenCheckoutContracts.API.Sessions.Request.Create.ShopperInteraction {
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

extension AdyenCheckoutContracts.API.Sessions.Request.Create.StoreFiltrationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            case "skipFilter": .skipFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .skipFilter: "skipFilter"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create.StorePaymentMethodMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "askForConsent": .askForConsent
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .askForConsent: "askForConsent"
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iOs
        case android
        case web
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case embedded
        case hosted
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create {
    public enum StoreFiltrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case skipFilter
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Sessions.Request.Create {
    public enum StorePaymentMethodMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case askForConsent
        case disabled
        case enabled
        case other(String)
    }
}
