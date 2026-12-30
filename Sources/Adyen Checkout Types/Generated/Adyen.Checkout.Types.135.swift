public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCheckoutSessionResponse: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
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
        public var channel: Adyen.Checkout.CreateCheckoutSessionResponse.Channel?
        public var company: Adyen.Checkout.Company?
        @Named("countryCode")
        public var countryCode: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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
        public var mode: Adyen.Checkout.CreateCheckoutSessionResponse.Mode?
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
        public var recurringProcessingModel: Adyen.Checkout.CreateCheckoutSessionResponse.RecurringProcessingModel?
        @Named("redirectFromIssuerMethod")
        public var redirectFromIssuerMethod: String?
        @Named("redirectToIssuerMethod")
        public var redirectToIssuerMethod: String?
        @Named("riskData")
        public var riskData: Adyen.Checkout.RiskData?
        @Named("sessionData")
        public var sessionData: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperIP")
        public var shopperIp: String?
        @Named("shopperInteraction")
        public var shopperInteraction: Adyen.Checkout.CreateCheckoutSessionResponse.ShopperInteraction?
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
        public var storeFiltrationMode: Adyen.Checkout.CreateCheckoutSessionResponse.StoreFiltrationMode?
        @Named("storePaymentMethod")
        public var storePaymentMethod: Bool?
        @Named("storePaymentMethodMode")
        public var storePaymentMethodMode: Adyen.Checkout.CreateCheckoutSessionResponse.StorePaymentMethodMode?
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
        public var url: String?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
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
            channel: Adyen.Checkout.CreateCheckoutSessionResponse.Channel? = nil,
            company: Adyen.Checkout.Company? = nil,
            countryCode: String? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryAddress: Adyen.Checkout.DeliveryAddress? = nil,
            enableOneClick: Bool? = nil,
            enablePayOut: Bool? = nil,
            enableRecurring: Bool? = nil,
            enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData? = nil,
            fundOrigin: Adyen.Checkout.FundOrigin? = nil,
            fundRecipient: Adyen.Checkout.FundRecipient? = nil,
            installmentOptions: [String: Adyen.Checkout.CheckoutSessionInstallmentOption]? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            mandate: Adyen.Checkout.Mandate? = nil,
            mcc: String? = nil,
            merchantOrderReference: String? = nil,
            metadata: [String: String]? = nil,
            mode: Adyen.Checkout.CreateCheckoutSessionResponse.Mode? = nil,
            mpiData: Adyen.Checkout.ThreeDSecureData? = nil,
            payable: Bool? = nil,
            platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic? = nil,
            recurringExpiry: String? = nil,
            recurringFrequency: String? = nil,
            recurringProcessingModel: Adyen.Checkout.CreateCheckoutSessionResponse.RecurringProcessingModel? = nil,
            redirectFromIssuerMethod: String? = nil,
            redirectToIssuerMethod: String? = nil,
            riskData: Adyen.Checkout.RiskData? = nil,
            sessionData: String? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil,
            shopperInteraction: Adyen.Checkout.CreateCheckoutSessionResponse.ShopperInteraction? = nil,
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
            storeFiltrationMode: Adyen.Checkout.CreateCheckoutSessionResponse.StoreFiltrationMode? = nil,
            storePaymentMethod: Bool? = nil,
            storePaymentMethodMode: Adyen.Checkout.CreateCheckoutSessionResponse.StorePaymentMethodMode? = nil,
            taxCalculation: Adyen.Checkout.BrTaxCalculation? = nil,
            telephoneNumber: String? = nil,
            themeId: String? = nil,
            thirdPartyTokenRedundancyInfo: Adyen.Checkout.ThirdPartyTokenRedundancyInfo? = nil,
            threeDs2RequestData: Adyen.Checkout.CheckoutSessionThreeDS2RequestData? = nil,
            threeDsAuthenticationOnly: Bool? = nil,
            trustedShopper: Bool? = nil,
            url: String? = nil
        ) {
            self.amount = amount
            self.expiresAt = expiresAt
            self.id = id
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
            self.sessionData = sessionData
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
            self.url = url
        }
    }
}

extension Adyen.Checkout.CreateCheckoutSessionResponse.Channel {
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

extension Adyen.Checkout.CreateCheckoutSessionResponse.Mode {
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

extension Adyen.Checkout.CreateCheckoutSessionResponse.RecurringProcessingModel {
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

extension Adyen.Checkout.CreateCheckoutSessionResponse.ShopperInteraction {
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

extension Adyen.Checkout.CreateCheckoutSessionResponse.StoreFiltrationMode {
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

extension Adyen.Checkout.CreateCheckoutSessionResponse.StorePaymentMethodMode {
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

extension Adyen.Checkout.CreateCheckoutSessionResponse {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iOs
        case android
        case web
        case other(String)
    }
}

extension Adyen.Checkout.CreateCheckoutSessionResponse {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case embedded
        case hosted
        case other(String)
    }
}

extension Adyen.Checkout.CreateCheckoutSessionResponse {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}

extension Adyen.Checkout.CreateCheckoutSessionResponse {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}

extension Adyen.Checkout.CreateCheckoutSessionResponse {
    public enum StoreFiltrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case skipFilter
        case other(String)
    }
}

extension Adyen.Checkout.CreateCheckoutSessionResponse {
    public enum StorePaymentMethodMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case askForConsent
        case disabled
        case enabled
        case other(String)
    }
}
