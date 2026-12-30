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
    public struct Donations: Donations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AdyenCheckoutContracts.API.Donations.Request.CreateHeaders,
                _ request: AdyenCheckoutContracts.API.Donations.Request.Create
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.DonationPaymentResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Donations: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Donations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/donations"
        HTTP.Header.record(AdyenCheckoutContracts.API.Donations.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Donations.Request.Create.self)
    }
}

extension AdyenCheckoutContracts.API.Donations {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.Donations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Donations.Request {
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
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        @Named("authenticationData")
        public var authenticationData: Adyen.Checkout.AuthenticationData?
        @Named("billingAddress")
        public var billingAddress: Adyen.Checkout.BillingAddress?
        @Named("browserInfo")
        public var browserInfo: Adyen.Checkout.BrowserInfo?
        public var channel: AdyenCheckoutContracts.API.Donations.Request.Create.Channel?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("countryCode")
        public var countryCode: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryAddress")
        public var deliveryAddress: Adyen.Checkout.DeliveryAddress?
        @Named("deviceFingerprint")
        public var deviceFingerprint: String?
        @Named("donationAccount")
        public var donationAccount: String?
        @Named("donationCampaignId")
        public var donationCampaignId: String?
        @Named("donationOriginalPspReference")
        public var donationOriginalPspReference: String?
        @Named("donationToken")
        public var donationToken: String?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        @Named("merchantRiskIndicator")
        public var merchantRiskIndicator: Adyen.Checkout.MerchantRiskIndicator?
        public var metadata: [String: String]?
        @Named("mpiData")
        public var mpiData: Adyen.Checkout.ThreeDSecureData?
        public var origin: String?
        @Named("paymentMethod")
        public var paymentMethod: AdyenCheckoutContracts.API.Donations.Request.Create.PaymentMethod?
        @Named("recurringProcessingModel")
        public var recurringProcessingModel: AdyenCheckoutContracts.API.Donations.Request.Create.RecurringProcessingModel?
        @Named("redirectFromIssuerMethod")
        public var redirectFromIssuerMethod: String?
        @Named("redirectToIssuerMethod")
        public var redirectToIssuerMethod: String?
        @Named("sessionValidity")
        public var sessionValidity: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperIP")
        public var shopperIp: String?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenCheckoutContracts.API.Donations.Request.Create.ShopperInteraction?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("shopperName")
        public var shopperName: Adyen.Checkout.ShopperName?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?
        public var store: String?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("threeDS2RequestData")
        public var threeDs2RequestData: Adyen.Checkout.ThreeDS2RequestFields?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            reference: String,
            returnUrl: String,
            accountInfo: Adyen.Checkout.AccountInfo? = nil,
            applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
            authenticationData: Adyen.Checkout.AuthenticationData? = nil,
            billingAddress: Adyen.Checkout.BillingAddress? = nil,
            browserInfo: Adyen.Checkout.BrowserInfo? = nil,
            channel: AdyenCheckoutContracts.API.Donations.Request.Create.Channel? = nil,
            checkoutAttemptId: String? = nil,
            countryCode: String? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryAddress: Adyen.Checkout.DeliveryAddress? = nil,
            deviceFingerprint: String? = nil,
            donationAccount: String? = nil,
            donationCampaignId: String? = nil,
            donationOriginalPspReference: String? = nil,
            donationToken: String? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            merchantRiskIndicator: Adyen.Checkout.MerchantRiskIndicator? = nil,
            metadata: [String: String]? = nil,
            mpiData: Adyen.Checkout.ThreeDSecureData? = nil,
            origin: String? = nil,
            paymentMethod: AdyenCheckoutContracts.API.Donations.Request.Create.PaymentMethod? = nil,
            recurringProcessingModel: AdyenCheckoutContracts.API.Donations.Request.Create.RecurringProcessingModel? = nil,
            redirectFromIssuerMethod: String? = nil,
            redirectToIssuerMethod: String? = nil,
            sessionValidity: String? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil,
            shopperInteraction: AdyenCheckoutContracts.API.Donations.Request.Create.ShopperInteraction? = nil,
            shopperLocale: String? = nil,
            shopperName: Adyen.Checkout.ShopperName? = nil,
            shopperReference: String? = nil,
            socialSecurityNumber: String? = nil,
            store: String? = nil,
            telephoneNumber: String? = nil,
            threeDs2RequestData: Adyen.Checkout.ThreeDS2RequestFields? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.reference = reference
            self.returnUrl = returnUrl
            self.accountInfo = accountInfo
            self.applicationInfo = applicationInfo
            self.authenticationData = authenticationData
            self.billingAddress = billingAddress
            self.browserInfo = browserInfo
            self.channel = channel
            self.checkoutAttemptId = checkoutAttemptId
            self.countryCode = countryCode
            self.dateOfBirth = dateOfBirth
            self.deliveryAddress = deliveryAddress
            self.deviceFingerprint = deviceFingerprint
            self.donationAccount = donationAccount
            self.donationCampaignId = donationCampaignId
            self.donationOriginalPspReference = donationOriginalPspReference
            self.donationToken = donationToken
            self.lineItems = lineItems
            self.merchantRiskIndicator = merchantRiskIndicator
            self.metadata = metadata
            self.mpiData = mpiData
            self.origin = origin
            self.paymentMethod = paymentMethod
            self.recurringProcessingModel = recurringProcessingModel
            self.redirectFromIssuerMethod = redirectFromIssuerMethod
            self.redirectToIssuerMethod = redirectToIssuerMethod
            self.sessionValidity = sessionValidity
            self.shopperEmail = shopperEmail
            self.shopperIp = shopperIp
            self.shopperInteraction = shopperInteraction
            self.shopperLocale = shopperLocale
            self.shopperName = shopperName
            self.shopperReference = shopperReference
            self.socialSecurityNumber = socialSecurityNumber
            self.store = store
            self.telephoneNumber = telephoneNumber
            self.threeDs2RequestData = threeDs2RequestData
        }
    }
}

extension AdyenCheckoutContracts.API.Donations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Donations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Donations.Request.Create.Channel {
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

extension AdyenCheckoutContracts.API.Donations.Request.Create.PaymentMethod {
    public static var coder: Adyen.Checkout.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("applepay") { return .applePayDonations(try Adyen.Checkout.ApplePayDonations.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("googlepay") { return .googlePayDonations(try Adyen.Checkout.GooglePayDonations.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paywithgoogle") { return .payWithGoogleDonations(try Adyen.Checkout.PayWithGoogleDonations.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ideal") { return .idealDonations(try Adyen.Checkout.IdealDonations.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sepadirectdebit") { return .sepaDirectDebitDonations(try Adyen.Checkout.SepaDirectDebitDonations.coder.parse(json: json)) }
                if json.isObject && (json["type"] == .string("scheme") || json["type"] == .string("networkToken") || json["type"] == .string("card")) {
                    return .cardDonations(try Adyen.Checkout.CardDonations.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .applePayDonations(let value): try Adyen.Checkout.ApplePayDonations.coder.json(value)
                case .cardDonations(let value): try Adyen.Checkout.CardDonations.coder.json(value)
                case .googlePayDonations(let value): try Adyen.Checkout.GooglePayDonations.coder.json(value)
                case .idealDonations(let value): try Adyen.Checkout.IdealDonations.coder.json(value)
                case .payWithGoogleDonations(let value): try Adyen.Checkout.PayWithGoogleDonations.coder.json(value)
                case .sepaDirectDebitDonations(let value): try Adyen.Checkout.SepaDirectDebitDonations.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AdyenCheckoutContracts.API.Donations.Request.Create.RecurringProcessingModel {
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

extension AdyenCheckoutContracts.API.Donations.Request.Create.ShopperInteraction {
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

extension AdyenCheckoutContracts.API.Donations.Request.Create {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iOs
        case android
        case web
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Donations.Request.Create {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded {
        indirect case applePayDonations(Adyen.Checkout.ApplePayDonations)
        indirect case cardDonations(Adyen.Checkout.CardDonations)
        indirect case googlePayDonations(Adyen.Checkout.GooglePayDonations)
        indirect case idealDonations(Adyen.Checkout.IdealDonations)
        indirect case payWithGoogleDonations(Adyen.Checkout.PayWithGoogleDonations)
        indirect case sepaDirectDebitDonations(Adyen.Checkout.SepaDirectDebitDonations)
        case other(JSON)
    }
}

extension AdyenCheckoutContracts.API.Donations.Request.Create {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Donations.Request.Create {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Donations.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "amount": amount as Any,
                "merchantAccount": merchantAccount as Any,
                "reference": reference as Any,
                "returnUrl": returnUrl as Any,
                "accountInfo": accountInfo as Any,
                "applicationInfo": applicationInfo as Any,
                "authenticationData": authenticationData as Any,
                "billingAddress": billingAddress as Any,
                "browserInfo": browserInfo as Any,
                "channel": channel as Any,
                "checkoutAttemptId": checkoutAttemptId as Any,
                "countryCode": countryCode as Any,
                "dateOfBirth": dateOfBirth as Any,
                "deliveryAddress": deliveryAddress as Any,
                "deviceFingerprint": deviceFingerprint as Any,
                "donationAccount": donationAccount as Any,
                "donationCampaignId": donationCampaignId as Any,
                "donationOriginalPspReference": donationOriginalPspReference as Any,
                "donationToken": donationToken.map { _ in "hidden" } as Any,
                "lineItems": lineItems as Any,
                "merchantRiskIndicator": merchantRiskIndicator as Any,
                "metadata": metadata as Any,
                "mpiData": mpiData as Any,
                "origin": origin as Any,
                "paymentMethod": paymentMethod as Any,
                "recurringProcessingModel": recurringProcessingModel as Any,
                "redirectFromIssuerMethod": redirectFromIssuerMethod as Any,
                "redirectToIssuerMethod": redirectToIssuerMethod as Any,
                "sessionValidity": sessionValidity as Any,
                "shopperEmail": shopperEmail as Any,
                "shopperIp": shopperIp as Any,
                "shopperInteraction": shopperInteraction as Any,
                "shopperLocale": shopperLocale as Any,
                "shopperName": shopperName as Any,
                "shopperReference": shopperReference as Any,
                "socialSecurityNumber": socialSecurityNumber as Any,
                "store": store as Any,
                "telephoneNumber": telephoneNumber as Any,
                "threeDs2RequestData": threeDs2RequestData as Any,
            ],
            displayStyle: .struct
        )
    }
}
