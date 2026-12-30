public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinkResponse: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        public var id: String
        @Named("merchantAccount")
        public var merchantAccount: String
        public var reference: String
        public var status: Adyen.Checkout.PaymentLinkResponse.Status
        public var url: String
        @Named("allowedPaymentMethods")
        public var allowedPaymentMethods: [String]?
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        @Named("billingAddress")
        public var billingAddress: Adyen.Checkout.Address?
        @Named("blockedPaymentMethods")
        public var blockedPaymentMethods: [String]?
        @Named("captureDelayHours")
        public var captureDelayHours: Int32?
        @Named("countryCode")
        public var countryCode: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("deliverAt")
        public var deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryAddress")
        public var deliveryAddress: Adyen.Checkout.Address?
        public var description: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fundOrigin")
        public var fundOrigin: Adyen.Checkout.FundOrigin?
        @Named("fundRecipient")
        public var fundRecipient: Adyen.Checkout.FundRecipient?
        @Named("installmentOptions")
        public var installmentOptions: [String: Adyen.Checkout.InstallmentOption]?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        @Named("manualCapture")
        public var manualCapture: Bool?
        public var mcc: String?
        @Named("merchantOrderReference")
        public var merchantOrderReference: String?
        public var metadata: [String: String]?
        @Named("platformChargebackLogic")
        public var platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic?
        @Named("recurringProcessingModel")
        public var recurringProcessingModel: Adyen.Checkout.PaymentLinkResponse.RecurringProcessingModel?
        @Named("requiredShopperFields")
        public var requiredShopperFields: [Adyen.Checkout.PaymentLinkResponse.RequiredShopperFields]?
        @Named("returnUrl")
        public var returnUrl: String?
        public var reusable: Bool?
        @Named("riskData")
        public var riskData: Adyen.Checkout.RiskData?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("shopperName")
        public var shopperName: Adyen.Checkout.Name?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("shopperStatement")
        public var shopperStatement: String?
        @Named("showRemovePaymentMethodButton")
        public var showRemovePaymentMethodButton: Bool?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?
        @Named("splitCardFundingSources")
        public var splitCardFundingSources: Bool?
        public var splits: [Adyen.Checkout.Split]?
        public var store: String?
        @Named("storePaymentMethodMode")
        public var storePaymentMethodMode: Adyen.Checkout.PaymentLinkResponse.StorePaymentMethodMode?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("themeId")
        public var themeId: String?
        @Named("threeDS2RequestData")
        public var threeDs2RequestData: Adyen.Checkout.CheckoutSessionThreeDS2RequestData?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            id: String,
            merchantAccount: String,
            reference: String,
            status: Adyen.Checkout.PaymentLinkResponse.Status,
            url: String,
            allowedPaymentMethods: [String]? = nil,
            applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
            billingAddress: Adyen.Checkout.Address? = nil,
            blockedPaymentMethods: [String]? = nil,
            captureDelayHours: Int32? = nil,
            countryCode: String? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryAddress: Adyen.Checkout.Address? = nil,
            description: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fundOrigin: Adyen.Checkout.FundOrigin? = nil,
            fundRecipient: Adyen.Checkout.FundRecipient? = nil,
            installmentOptions: [String: Adyen.Checkout.InstallmentOption]? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            manualCapture: Bool? = nil,
            mcc: String? = nil,
            merchantOrderReference: String? = nil,
            metadata: [String: String]? = nil,
            platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic? = nil,
            recurringProcessingModel: Adyen.Checkout.PaymentLinkResponse.RecurringProcessingModel? = nil,
            requiredShopperFields: [Adyen.Checkout.PaymentLinkResponse.RequiredShopperFields]? = nil,
            returnUrl: String? = nil,
            reusable: Bool? = nil,
            riskData: Adyen.Checkout.RiskData? = nil,
            shopperEmail: String? = nil,
            shopperLocale: String? = nil,
            shopperName: Adyen.Checkout.Name? = nil,
            shopperReference: String? = nil,
            shopperStatement: String? = nil,
            showRemovePaymentMethodButton: Bool? = nil,
            socialSecurityNumber: String? = nil,
            splitCardFundingSources: Bool? = nil,
            splits: [Adyen.Checkout.Split]? = nil,
            store: String? = nil,
            storePaymentMethodMode: Adyen.Checkout.PaymentLinkResponse.StorePaymentMethodMode? = nil,
            telephoneNumber: String? = nil,
            themeId: String? = nil,
            threeDs2RequestData: Adyen.Checkout.CheckoutSessionThreeDS2RequestData? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.amount = amount
            self.id = id
            self.merchantAccount = merchantAccount
            self.reference = reference
            self.status = status
            self.url = url
            self.allowedPaymentMethods = allowedPaymentMethods
            self.applicationInfo = applicationInfo
            self.billingAddress = billingAddress
            self.blockedPaymentMethods = blockedPaymentMethods
            self.captureDelayHours = captureDelayHours
            self.countryCode = countryCode
            self.dateOfBirth = dateOfBirth
            self.deliverAt = deliverAt
            self.deliveryAddress = deliveryAddress
            self.description = description
            self.expiresAt = expiresAt
            self.fundOrigin = fundOrigin
            self.fundRecipient = fundRecipient
            self.installmentOptions = installmentOptions
            self.lineItems = lineItems
            self.manualCapture = manualCapture
            self.mcc = mcc
            self.merchantOrderReference = merchantOrderReference
            self.metadata = metadata
            self.platformChargebackLogic = platformChargebackLogic
            self.recurringProcessingModel = recurringProcessingModel
            self.requiredShopperFields = requiredShopperFields
            self.returnUrl = returnUrl
            self.reusable = reusable
            self.riskData = riskData
            self.shopperEmail = shopperEmail
            self.shopperLocale = shopperLocale
            self.shopperName = shopperName
            self.shopperReference = shopperReference
            self.shopperStatement = shopperStatement
            self.showRemovePaymentMethodButton = showRemovePaymentMethodButton
            self.socialSecurityNumber = socialSecurityNumber
            self.splitCardFundingSources = splitCardFundingSources
            self.splits = splits
            self.store = store
            self.storePaymentMethodMode = storePaymentMethodMode
            self.telephoneNumber = telephoneNumber
            self.themeId = themeId
            self.threeDs2RequestData = threeDs2RequestData
            self.updatedAt = updatedAt
        }
    }
}

extension Adyen.Checkout.PaymentLinkResponse.RecurringProcessingModel {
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

extension Adyen.Checkout.PaymentLinkResponse.RequiredShopperFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billingAddress": .billingAddress
            case "deliveryAddress": .deliveryAddress
            case "shopperEmail": .shopperEmail
            case "shopperName": .shopperName
            case "telephoneNumber": .telephoneNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billingAddress: "billingAddress"
        case .deliveryAddress: "deliveryAddress"
        case .shopperEmail: "shopperEmail"
        case .shopperName: "shopperName"
        case .telephoneNumber: "telephoneNumber"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentLinkResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "completed": .completed
            case "expired": .expired
            case "paid": .paid
            case "paymentPending": .paymentPending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .completed: "completed"
        case .expired: "expired"
        case .paid: "paid"
        case .paymentPending: "paymentPending"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentLinkResponse.StorePaymentMethodMode {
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

extension Adyen.Checkout.PaymentLinkResponse {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}

extension Adyen.Checkout.PaymentLinkResponse {
    public enum RequiredShopperFields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billingAddress
        case deliveryAddress
        case shopperEmail
        case shopperName
        case telephoneNumber
        case other(String)
    }
}

extension Adyen.Checkout.PaymentLinkResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case completed
        case expired
        case paid
        case paymentPending
        case other(String)
    }
}

extension Adyen.Checkout.PaymentLinkResponse {
    public enum StorePaymentMethodMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case askForConsent
        case disabled
        case enabled
        case other(String)
    }
}
