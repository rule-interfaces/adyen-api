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
    public struct Authorise3ds2: Authorise3ds2.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction) async throws(Adyen.Payment.Failure) -> Adyen.Payment.PaymentResult
        }
    }
}

extension AdyenPaymentContracts.API.Authorise3ds2: HTTP.Interface {}

extension AdyenPaymentContracts.API.Authorise3ds2.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payment/v68/authorise3ds2"
        HTTP.Body.json(AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPaymentContracts.API.Authorise3ds2 {
    public enum RequestValues {}
}

extension AdyenPaymentContracts.API.Authorise3ds2.RequestValues {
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
        @Named("billingAddress")
        public var billingAddress: Adyen.Payment.Address?
        @Named("browserInfo")
        public var browserInfo: Adyen.Payment.BrowserInfo?
        @Named("captureDelayHours")
        public var captureDelayHours: Int32?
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
        @Named("fraudOffset")
        public var fraudOffset: Int32?
        public var installments: Adyen.Payment.Installments?
        @Named("localizedShopperStatement")
        public var localizedShopperStatement: [String: String]?
        public var mcc: String?
        @Named("merchantOrderReference")
        public var merchantOrderReference: String?
        @Named("merchantRiskIndicator")
        public var merchantRiskIndicator: Adyen.Payment.MerchantRiskIndicator?
        public var metadata: [String: String]?
        @Named("orderReference")
        public var orderReference: String?
        public var recurring: Adyen.Payment.Recurring?
        @Named("recurringProcessingModel")
        public var recurringProcessingModel: AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.RecurringProcessingModel?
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
        public var shopperInteraction: AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.ShopperInteraction?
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
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("threeDS2RequestData")
        public var threeDs2RequestData: Adyen.Payment.ThreeDS2RequestData?
        @Named("threeDS2Result")
        public var threeDs2Result: Adyen.Payment.ThreeDS2Result?
        @Named("threeDS2Token")
        public var threeDs2Token: String?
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
            billingAddress: Adyen.Payment.Address? = nil,
            browserInfo: Adyen.Payment.BrowserInfo? = nil,
            captureDelayHours: Int32? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dccQuote: Adyen.Payment.ForexQuote? = nil,
            deliveryAddress: Adyen.Payment.Address? = nil,
            deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deviceFingerprint: String? = nil,
            fraudOffset: Int32? = nil,
            installments: Adyen.Payment.Installments? = nil,
            localizedShopperStatement: [String: String]? = nil,
            mcc: String? = nil,
            merchantOrderReference: String? = nil,
            merchantRiskIndicator: Adyen.Payment.MerchantRiskIndicator? = nil,
            metadata: [String: String]? = nil,
            orderReference: String? = nil,
            recurring: Adyen.Payment.Recurring? = nil,
            recurringProcessingModel: AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.RecurringProcessingModel? = nil,
            selectedBrand: String? = nil,
            selectedRecurringDetailReference: String? = nil,
            sessionId: String? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil,
            shopperInteraction: AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.ShopperInteraction? = nil,
            shopperLocale: String? = nil,
            shopperName: Adyen.Payment.Name? = nil,
            shopperReference: String? = nil,
            shopperStatement: String? = nil,
            socialSecurityNumber: String? = nil,
            splits: [Adyen.Payment.Split]? = nil,
            store: String? = nil,
            telephoneNumber: String? = nil,
            threeDs2RequestData: Adyen.Payment.ThreeDS2RequestData? = nil,
            threeDs2Result: Adyen.Payment.ThreeDS2Result? = nil,
            threeDs2Token: String? = nil,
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
            self.threeDs2Result = threeDs2Result
            self.threeDs2Token = threeDs2Token
            self.threeDsAuthenticationOnly = threeDsAuthenticationOnly
            self.totalsGroup = totalsGroup
            self.trustedShopper = trustedShopper
        }
    }
}

extension AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.RecurringProcessingModel {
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

extension AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.ShopperInteraction {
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

extension AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}

extension AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}

extension AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "amount": amount as Any,
                "merchantAccount": merchantAccount as Any,
                "reference": reference as Any,
                "accountInfo": accountInfo as Any,
                "additionalAmount": additionalAmount as Any,
                "additionalData": additionalData as Any,
                "applicationInfo": applicationInfo as Any,
                "billingAddress": billingAddress as Any,
                "browserInfo": browserInfo as Any,
                "captureDelayHours": captureDelayHours as Any,
                "dateOfBirth": dateOfBirth as Any,
                "dccQuote": dccQuote as Any,
                "deliveryAddress": deliveryAddress as Any,
                "deliveryDate": deliveryDate as Any,
                "deviceFingerprint": deviceFingerprint as Any,
                "fraudOffset": fraudOffset as Any,
                "installments": installments as Any,
                "localizedShopperStatement": localizedShopperStatement as Any,
                "mcc": mcc as Any,
                "merchantOrderReference": merchantOrderReference as Any,
                "merchantRiskIndicator": merchantRiskIndicator as Any,
                "metadata": metadata as Any,
                "orderReference": orderReference as Any,
                "recurring": recurring as Any,
                "recurringProcessingModel": recurringProcessingModel as Any,
                "selectedBrand": selectedBrand as Any,
                "selectedRecurringDetailReference": selectedRecurringDetailReference as Any,
                "sessionId": sessionId as Any,
                "shopperEmail": shopperEmail as Any,
                "shopperIp": shopperIp as Any,
                "shopperInteraction": shopperInteraction as Any,
                "shopperLocale": shopperLocale as Any,
                "shopperName": shopperName as Any,
                "shopperReference": shopperReference as Any,
                "shopperStatement": shopperStatement as Any,
                "socialSecurityNumber": socialSecurityNumber as Any,
                "splits": splits as Any,
                "store": store as Any,
                "telephoneNumber": telephoneNumber as Any,
                "threeDs2RequestData": threeDs2RequestData as Any,
                "threeDs2Result": threeDs2Result as Any,
                "threeDs2Token": threeDs2Token.map { _ in "hidden" } as Any,
                "threeDsAuthenticationOnly": threeDsAuthenticationOnly as Any,
                "totalsGroup": totalsGroup as Any,
                "trustedShopper": trustedShopper as Any,
            ],
            displayStyle: .struct
        )
    }
}
