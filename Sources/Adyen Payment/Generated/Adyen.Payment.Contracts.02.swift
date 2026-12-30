public import Adyen_Payment_Types
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AdyenPaymentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorise: Authorise.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction) async throws(Adyen.Payment.Failure) -> Adyen.Payment.PaymentResult
        }
    }
}

extension AdyenPaymentContracts.API.Authorise: HTTP.Interface {}

extension AdyenPaymentContracts.API.Authorise.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payment/v68/authorise"
        HTTP.Body.json(AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPaymentContracts.API.Authorise {
    public enum RequestValues {}
}

extension AdyenPaymentContracts.API.Authorise.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Payment.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        public var reference: String
        @Named("accountInfo")
        public var accountInfo: Adyen.Payment.AccountInfo?
        @Named("additionalAmount")
        public var additionalAmount: Adyen.Payment.Amount?
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Payment.ApplicationInfo?
        @Named("bankAccount")
        public var bankAccount: Adyen.Payment.BankAccount?
        @Named("billingAddress")
        public var billingAddress: Adyen.Payment.Address?
        @Named("browserInfo")
        public var browserInfo: Adyen.Payment.BrowserInfo?
        @Named("captureDelayHours")
        public var captureDelayHours: Int32?
        public var card: Adyen.Payment.Card?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dccQuote")
        public var dccQuote: Adyen.Payment.ForexQuote?
        @Named("deliveryAddress")
        public var deliveryAddress: Adyen.Payment.Address?
        @Named("deliveryDate")
        public var deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deviceFingerprint")
        public var deviceFingerprint: String?
        @Named("entityType")
        public var entityType: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.EntityType?
        @Named("fraudOffset")
        public var fraudOffset: Int32?
        @Named("fundDestination")
        public var fundDestination: Adyen.Payment.FundDestination?
        @Named("fundSource")
        public var fundSource: Adyen.Payment.FundSource?
        @Named("fundingSource")
        public var fundingSource: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.FundingSource?
        public var installments: Adyen.Payment.Installments?
        @Named("localizedShopperStatement")
        public var localizedShopperStatement: [String: String]?
        public var mandate: Adyen.Payment.Mandate?
        public var mcc: String?
        @Named("merchantOrderReference")
        public var merchantOrderReference: String?
        @Named("merchantRiskIndicator")
        public var merchantRiskIndicator: Adyen.Payment.MerchantRiskIndicator?
        public var metadata: [String: String]?
        @Named("mpiData")
        public var mpiData: Adyen.Payment.ThreeDSecureData?
        public var nationality: String?
        @Named("orderReference")
        public var orderReference: String?
        @Named("platformChargebackLogic")
        public var platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic?
        public var recurring: Adyen.Payment.Recurring?
        @Named("recurringProcessingModel")
        public var recurringProcessingModel: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.RecurringProcessingModel?
        @Named("secureRemoteCommerceCheckoutData")
        public var secureRemoteCommerceCheckoutData: Adyen.Payment.SecureRemoteCommerceCheckoutData?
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
        public var shopperInteraction: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.ShopperInteraction?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("shopperName")
        public var shopperName: Adyen.Payment.Name?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("shopperStatement")
        public var shopperStatement: String?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?
        public var splits: [Adyen.Payment.Split]?
        public var store: String?
        @Named("storeClickToPayProfile")
        public var storeClickToPayProfile: Bool?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("threeDS2RequestData")
        public var threeDs2RequestData: Adyen.Payment.ThreeDS2RequestData?
        @Named("threeDSAuthenticationOnly")
        public var threeDsAuthenticationOnly: Bool?
        @Named("totalsGroup")
        public var totalsGroup: String?
        @Named("trustedShopper")
        public var trustedShopper: Bool?

        @inline(never)
        public init(
            amount: Adyen.Payment.Amount,
            merchantAccount: String,
            reference: String,
            accountInfo: Adyen.Payment.AccountInfo? = nil,
            additionalAmount: Adyen.Payment.Amount? = nil,
            additionalData: [String: String]? = nil,
            applicationInfo: Adyen.Payment.ApplicationInfo? = nil,
            bankAccount: Adyen.Payment.BankAccount? = nil,
            billingAddress: Adyen.Payment.Address? = nil,
            browserInfo: Adyen.Payment.BrowserInfo? = nil,
            captureDelayHours: Int32? = nil,
            card: Adyen.Payment.Card? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dccQuote: Adyen.Payment.ForexQuote? = nil,
            deliveryAddress: Adyen.Payment.Address? = nil,
            deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deviceFingerprint: String? = nil,
            entityType: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.EntityType? = nil,
            fraudOffset: Int32? = nil,
            fundDestination: Adyen.Payment.FundDestination? = nil,
            fundSource: Adyen.Payment.FundSource? = nil,
            fundingSource: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.FundingSource? = nil,
            installments: Adyen.Payment.Installments? = nil,
            localizedShopperStatement: [String: String]? = nil,
            mandate: Adyen.Payment.Mandate? = nil,
            mcc: String? = nil,
            merchantOrderReference: String? = nil,
            merchantRiskIndicator: Adyen.Payment.MerchantRiskIndicator? = nil,
            metadata: [String: String]? = nil,
            mpiData: Adyen.Payment.ThreeDSecureData? = nil,
            nationality: String? = nil,
            orderReference: String? = nil,
            platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
            recurring: Adyen.Payment.Recurring? = nil,
            recurringProcessingModel: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.RecurringProcessingModel? = nil,
            secureRemoteCommerceCheckoutData: Adyen.Payment.SecureRemoteCommerceCheckoutData? = nil,
            selectedBrand: String? = nil,
            selectedRecurringDetailReference: String? = nil,
            sessionId: String? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil,
            shopperInteraction: AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.ShopperInteraction? = nil,
            shopperLocale: String? = nil,
            shopperName: Adyen.Payment.Name? = nil,
            shopperReference: String? = nil,
            shopperStatement: String? = nil,
            socialSecurityNumber: String? = nil,
            splits: [Adyen.Payment.Split]? = nil,
            store: String? = nil,
            storeClickToPayProfile: Bool? = nil,
            telephoneNumber: String? = nil,
            threeDs2RequestData: Adyen.Payment.ThreeDS2RequestData? = nil,
            threeDsAuthenticationOnly: Bool? = nil,
            totalsGroup: String? = nil,
            trustedShopper: Bool? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.reference = reference
            self.accountInfo = accountInfo
            self.additionalAmount = additionalAmount
            self.additionalData = additionalData
            self.applicationInfo = applicationInfo
            self.bankAccount = bankAccount
            self.billingAddress = billingAddress
            self.browserInfo = browserInfo
            self.captureDelayHours = captureDelayHours
            self.card = card
            self.dateOfBirth = dateOfBirth
            self.dccQuote = dccQuote
            self.deliveryAddress = deliveryAddress
            self.deliveryDate = deliveryDate
            self.deviceFingerprint = deviceFingerprint
            self.entityType = entityType
            self.fraudOffset = fraudOffset
            self.fundDestination = fundDestination
            self.fundSource = fundSource
            self.fundingSource = fundingSource
            self.installments = installments
            self.localizedShopperStatement = localizedShopperStatement
            self.mandate = mandate
            self.mcc = mcc
            self.merchantOrderReference = merchantOrderReference
            self.merchantRiskIndicator = merchantRiskIndicator
            self.metadata = metadata
            self.mpiData = mpiData
            self.nationality = nationality
            self.orderReference = orderReference
            self.platformChargebackLogic = platformChargebackLogic
            self.recurring = recurring
            self.recurringProcessingModel = recurringProcessingModel
            self.secureRemoteCommerceCheckoutData = secureRemoteCommerceCheckoutData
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
            self.storeClickToPayProfile = storeClickToPayProfile
            self.telephoneNumber = telephoneNumber
            self.threeDs2RequestData = threeDs2RequestData
            self.threeDsAuthenticationOnly = threeDsAuthenticationOnly
            self.totalsGroup = totalsGroup
            self.trustedShopper = trustedShopper
        }
    }
}

extension AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NaturalPerson": .naturalPerson
            case "CompanyName": .companyName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .naturalPerson: "NaturalPerson"
        case .companyName: "CompanyName"
        case .other(let value): value
        }
    }
}

extension AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.FundingSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .other(let value): value
        }
    }
}

extension AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.RecurringProcessingModel {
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

extension AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction.ShopperInteraction {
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

extension AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case naturalPerson
        case companyName
        case other(String)
    }
}

extension AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}

extension AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}

extension AdyenPaymentContracts.API.Authorise.RequestValues.CallAsFunction {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}
