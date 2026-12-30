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
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var details: AdyenCheckoutContracts.API.Payments.Details { get }
            func create(
                _ headers: AdyenCheckoutContracts.API.Payments.Request.CreateHeaders,
                _ request: AdyenCheckoutContracts.API.Payments.Request.Create
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentResponse
            func updateAmount(
                paymentPspReference: String,
                _ headers: AdyenCheckoutContracts.API.Payments.Request.UpdateAmountHeaders,
                _ request: AdyenCheckoutContracts.API.Payments.Request.UpdateAmount
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentAmountUpdateResponse
            func cancel(
                paymentPspReference: String,
                _ headers: AdyenCheckoutContracts.API.Payments.Request.CancelHeaders,
                _ request: AdyenCheckoutContracts.API.Payments.Request.Cancel
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentCancelResponse
            func capture(
                paymentPspReference: String,
                _ headers: AdyenCheckoutContracts.API.Payments.Request.CaptureHeaders,
                _ request: AdyenCheckoutContracts.API.Payments.Request.Capture
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentCaptureResponse
            func refund(
                paymentPspReference: String,
                _ headers: AdyenCheckoutContracts.API.Payments.Request.RefundHeaders,
                _ request: AdyenCheckoutContracts.API.Payments.Request.Refund
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentRefundResponse
            func reverse(
                paymentPspReference: String,
                _ headers: AdyenCheckoutContracts.API.Payments.Request.ReverseHeaders,
                _ request: AdyenCheckoutContracts.API.Payments.Request.Reverse
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentReversalResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Payments: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Payments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/payments"
        HTTP.Header.record(AdyenCheckoutContracts.API.Payments.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Payments.Request.Create.self)
    }
}

extension AdyenCheckoutContracts.API.Payments.UpdateAmount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/payments"
        \.paymentPspReference
        "amountUpdates"
        HTTP.Header.record(AdyenCheckoutContracts.API.Payments.Request.UpdateAmountHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.self)
    }
}

extension AdyenCheckoutContracts.API.Payments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/payments"
        \.paymentPspReference
        "cancels"
        HTTP.Header.record(AdyenCheckoutContracts.API.Payments.Request.CancelHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Payments.Request.Cancel.self)
    }
}

extension AdyenCheckoutContracts.API.Payments.Capture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/payments"
        \.paymentPspReference
        "captures"
        HTTP.Header.record(AdyenCheckoutContracts.API.Payments.Request.CaptureHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Payments.Request.Capture.self)
    }
}

extension AdyenCheckoutContracts.API.Payments.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/payments"
        \.paymentPspReference
        "refunds"
        HTTP.Header.record(AdyenCheckoutContracts.API.Payments.Request.RefundHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Payments.Request.Refund.self)
    }
}

extension AdyenCheckoutContracts.API.Payments.Reverse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/payments"
        \.paymentPspReference
        "reversals"
        HTTP.Header.record(AdyenCheckoutContracts.API.Payments.Request.ReverseHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Payments.Request.Reverse.self)
    }
}

extension AdyenCheckoutContracts.API.Payments {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.Payments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentMethod")
        public var paymentMethod: AdyenCheckoutContracts.API.Payments.Request.Create.PaymentMethod
        public var reference: String
        @Named("returnUrl")
        public var returnUrl: String
        @Named("accountInfo")
        public var accountInfo: Adyen.Checkout.AccountInfo?
        @Named("additionalAmount")
        public var additionalAmount: Adyen.Checkout.Amount?
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        @Named("authenticationData")
        public var authenticationData: Adyen.Checkout.AuthenticationData?
        @Named("bankAccount")
        public var bankAccount: Adyen.Checkout.CheckoutBankAccount?
        @Named("billingAddress")
        public var billingAddress: Adyen.Checkout.BillingAddress?
        @Named("browserInfo")
        public var browserInfo: Adyen.Checkout.BrowserInfo?
        @Named("captureDelayHours")
        public var captureDelayHours: Int32?
        public var channel: AdyenCheckoutContracts.API.Payments.Request.Create.Channel?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        public var company: Adyen.Checkout.Company?
        @Named("countryCode")
        public var countryCode: String?
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dccQuote")
        public var dccQuote: Adyen.Checkout.ForexQuote?
        @Named("deliverAt")
        public var deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deliveryAddress")
        public var deliveryAddress: Adyen.Checkout.DeliveryAddress?
        @Named("deliveryDate")
        public var deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deviceFingerprint")
        public var deviceFingerprint: String?
        @Named("enableOneClick")
        public var enableOneClick: Bool?
        @Named("enablePayOut")
        public var enablePayOut: Bool?
        @Named("enableRecurring")
        public var enableRecurring: Bool?
        @Named("enhancedSchemeData")
        public var enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData?
        @Named("entityType")
        public var entityType: AdyenCheckoutContracts.API.Payments.Request.Create.EntityType?
        @Named("fraudOffset")
        public var fraudOffset: Int32?
        @Named("fundOrigin")
        public var fundOrigin: Adyen.Checkout.FundOrigin?
        @Named("fundRecipient")
        public var fundRecipient: Adyen.Checkout.FundRecipient?
        @Named("industryUsage")
        public var industryUsage: AdyenCheckoutContracts.API.Payments.Request.Create.IndustryUsage?
        public var installments: Adyen.Checkout.Installments?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        @Named("localizedShopperStatement")
        public var localizedShopperStatement: [String: String]?
        public var mandate: Adyen.Checkout.Mandate?
        public var mcc: String?
        @Named("merchantOrderReference")
        public var merchantOrderReference: String?
        @Named("merchantRiskIndicator")
        public var merchantRiskIndicator: Adyen.Checkout.MerchantRiskIndicator?
        public var metadata: [String: String]?
        @Named("mpiData")
        public var mpiData: Adyen.Checkout.ThreeDSecureData?
        public var opi: Adyen.Checkout.OpiRequest?
        public var order: Adyen.Checkout.EncryptedOrderData?
        @Named("orderReference")
        public var orderReference: String?
        public var origin: String?
        @Named("paymentValidations")
        public var paymentValidations: Adyen.Checkout.PaymentValidations?
        @Named("platformChargebackLogic")
        public var platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic?
        @Named("recurringExpiry")
        public var recurringExpiry: String?
        @Named("recurringFrequency")
        public var recurringFrequency: String?
        @Named("recurringProcessingModel")
        public var recurringProcessingModel: AdyenCheckoutContracts.API.Payments.Request.Create.RecurringProcessingModel?
        @Named("redirectFromIssuerMethod")
        public var redirectFromIssuerMethod: String?
        @Named("redirectToIssuerMethod")
        public var redirectToIssuerMethod: String?
        @Named("riskData")
        public var riskData: Adyen.Checkout.RiskData?
        @Named("sessionValidity")
        public var sessionValidity: String?
        @Named("shopperConversionId")
        public var shopperConversionId: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperIP")
        public var shopperIp: String?
        @Named("shopperInteraction")
        public var shopperInteraction: AdyenCheckoutContracts.API.Payments.Request.Create.ShopperInteraction?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("shopperName")
        public var shopperName: Adyen.Checkout.ShopperName?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("shopperStatement")
        public var shopperStatement: String?
        @Named("shopperTaxIdentification")
        public var shopperTaxIdentification: Adyen.Checkout.TokenizedShopperTaxIdentification?
        @Named("shopperTaxInfo")
        public var shopperTaxInfo: Adyen.Checkout.ShopperTaxInfo?
        @Named("socialSecurityNumber")
        public var socialSecurityNumber: String?
        public var splits: [Adyen.Checkout.Split]?
        public var store: String?
        @Named("storePaymentMethod")
        public var storePaymentMethod: Bool?
        @Named("subMerchants")
        public var subMerchants: [Adyen.Checkout.SubMerchantInfo]?
        public var surcharge: Adyen.Checkout.Surcharge?
        @Named("taxCalculation")
        public var taxCalculation: AdyenCheckoutContracts.API.Payments.Request.Create.TaxCalculation?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("thirdPartyTokenRedundancyInfo")
        public var thirdPartyTokenRedundancyInfo: Adyen.Checkout.ThirdPartyTokenRedundancyInfo?
        @Named("threeDS2RequestData")
        public var threeDs2RequestData: Adyen.Checkout.ThreeDS2RequestFields?
        @Named("threeDSAuthenticationOnly")
        public var threeDsAuthenticationOnly: Bool?
        @Named("trustedShopper")
        public var trustedShopper: Bool?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            paymentMethod: AdyenCheckoutContracts.API.Payments.Request.Create.PaymentMethod,
            reference: String,
            returnUrl: String,
            accountInfo: Adyen.Checkout.AccountInfo? = nil,
            additionalAmount: Adyen.Checkout.Amount? = nil,
            additionalData: [String: String]? = nil,
            applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
            authenticationData: Adyen.Checkout.AuthenticationData? = nil,
            bankAccount: Adyen.Checkout.CheckoutBankAccount? = nil,
            billingAddress: Adyen.Checkout.BillingAddress? = nil,
            browserInfo: Adyen.Checkout.BrowserInfo? = nil,
            captureDelayHours: Int32? = nil,
            channel: AdyenCheckoutContracts.API.Payments.Request.Create.Channel? = nil,
            checkoutAttemptId: String? = nil,
            company: Adyen.Checkout.Company? = nil,
            countryCode: String? = nil,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dccQuote: Adyen.Checkout.ForexQuote? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deliveryAddress: Adyen.Checkout.DeliveryAddress? = nil,
            deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deviceFingerprint: String? = nil,
            enableOneClick: Bool? = nil,
            enablePayOut: Bool? = nil,
            enableRecurring: Bool? = nil,
            enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData? = nil,
            entityType: AdyenCheckoutContracts.API.Payments.Request.Create.EntityType? = nil,
            fraudOffset: Int32? = nil,
            fundOrigin: Adyen.Checkout.FundOrigin? = nil,
            fundRecipient: Adyen.Checkout.FundRecipient? = nil,
            industryUsage: AdyenCheckoutContracts.API.Payments.Request.Create.IndustryUsage? = nil,
            installments: Adyen.Checkout.Installments? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            localizedShopperStatement: [String: String]? = nil,
            mandate: Adyen.Checkout.Mandate? = nil,
            mcc: String? = nil,
            merchantOrderReference: String? = nil,
            merchantRiskIndicator: Adyen.Checkout.MerchantRiskIndicator? = nil,
            metadata: [String: String]? = nil,
            mpiData: Adyen.Checkout.ThreeDSecureData? = nil,
            opi: Adyen.Checkout.OpiRequest? = nil,
            order: Adyen.Checkout.EncryptedOrderData? = nil,
            orderReference: String? = nil,
            origin: String? = nil,
            paymentValidations: Adyen.Checkout.PaymentValidations? = nil,
            platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic? = nil,
            recurringExpiry: String? = nil,
            recurringFrequency: String? = nil,
            recurringProcessingModel: AdyenCheckoutContracts.API.Payments.Request.Create.RecurringProcessingModel? = nil,
            redirectFromIssuerMethod: String? = nil,
            redirectToIssuerMethod: String? = nil,
            riskData: Adyen.Checkout.RiskData? = nil,
            sessionValidity: String? = nil,
            shopperConversionId: String? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil,
            shopperInteraction: AdyenCheckoutContracts.API.Payments.Request.Create.ShopperInteraction? = nil,
            shopperLocale: String? = nil,
            shopperName: Adyen.Checkout.ShopperName? = nil,
            shopperReference: String? = nil,
            shopperStatement: String? = nil,
            shopperTaxIdentification: Adyen.Checkout.TokenizedShopperTaxIdentification? = nil,
            shopperTaxInfo: Adyen.Checkout.ShopperTaxInfo? = nil,
            socialSecurityNumber: String? = nil,
            splits: [Adyen.Checkout.Split]? = nil,
            store: String? = nil,
            storePaymentMethod: Bool? = nil,
            subMerchants: [Adyen.Checkout.SubMerchantInfo]? = nil,
            surcharge: Adyen.Checkout.Surcharge? = nil,
            taxCalculation: AdyenCheckoutContracts.API.Payments.Request.Create.TaxCalculation? = nil,
            telephoneNumber: String? = nil,
            thirdPartyTokenRedundancyInfo: Adyen.Checkout.ThirdPartyTokenRedundancyInfo? = nil,
            threeDs2RequestData: Adyen.Checkout.ThreeDS2RequestFields? = nil,
            threeDsAuthenticationOnly: Bool? = nil,
            trustedShopper: Bool? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.paymentMethod = paymentMethod
            self.reference = reference
            self.returnUrl = returnUrl
            self.accountInfo = accountInfo
            self.additionalAmount = additionalAmount
            self.additionalData = additionalData
            self.applicationInfo = applicationInfo
            self.authenticationData = authenticationData
            self.bankAccount = bankAccount
            self.billingAddress = billingAddress
            self.browserInfo = browserInfo
            self.captureDelayHours = captureDelayHours
            self.channel = channel
            self.checkoutAttemptId = checkoutAttemptId
            self.company = company
            self.countryCode = countryCode
            self.dateOfBirth = dateOfBirth
            self.dccQuote = dccQuote
            self.deliverAt = deliverAt
            self.deliveryAddress = deliveryAddress
            self.deliveryDate = deliveryDate
            self.deviceFingerprint = deviceFingerprint
            self.enableOneClick = enableOneClick
            self.enablePayOut = enablePayOut
            self.enableRecurring = enableRecurring
            self.enhancedSchemeData = enhancedSchemeData
            self.entityType = entityType
            self.fraudOffset = fraudOffset
            self.fundOrigin = fundOrigin
            self.fundRecipient = fundRecipient
            self.industryUsage = industryUsage
            self.installments = installments
            self.lineItems = lineItems
            self.localizedShopperStatement = localizedShopperStatement
            self.mandate = mandate
            self.mcc = mcc
            self.merchantOrderReference = merchantOrderReference
            self.merchantRiskIndicator = merchantRiskIndicator
            self.metadata = metadata
            self.mpiData = mpiData
            self.opi = opi
            self.order = order
            self.orderReference = orderReference
            self.origin = origin
            self.paymentValidations = paymentValidations
            self.platformChargebackLogic = platformChargebackLogic
            self.recurringExpiry = recurringExpiry
            self.recurringFrequency = recurringFrequency
            self.recurringProcessingModel = recurringProcessingModel
            self.redirectFromIssuerMethod = redirectFromIssuerMethod
            self.redirectToIssuerMethod = redirectToIssuerMethod
            self.riskData = riskData
            self.sessionValidity = sessionValidity
            self.shopperConversionId = shopperConversionId
            self.shopperEmail = shopperEmail
            self.shopperIp = shopperIp
            self.shopperInteraction = shopperInteraction
            self.shopperLocale = shopperLocale
            self.shopperName = shopperName
            self.shopperReference = shopperReference
            self.shopperStatement = shopperStatement
            self.shopperTaxIdentification = shopperTaxIdentification
            self.shopperTaxInfo = shopperTaxInfo
            self.socialSecurityNumber = socialSecurityNumber
            self.splits = splits
            self.store = store
            self.storePaymentMethod = storePaymentMethod
            self.subMerchants = subMerchants
            self.surcharge = surcharge
            self.taxCalculation = taxCalculation
            self.telephoneNumber = telephoneNumber
            self.thirdPartyTokenRedundancyInfo = thirdPartyTokenRedundancyInfo
            self.threeDs2RequestData = threeDs2RequestData
            self.threeDsAuthenticationOnly = threeDsAuthenticationOnly
            self.trustedShopper = trustedShopper
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    public struct UpdateAmountHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAmount: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("adjustAuthType")
        public var adjustAuthType: AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.AdjustAuthType?
        @Named("adjustAuthorisationData")
        public var adjustAuthorisationData: String?
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        @Named("industryUsage")
        public var industryUsage: AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.IndustryUsage?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        @Named("mpiData")
        public var mpiData: Adyen.Checkout.ThreeDSecureData?
        public var reference: String?
        public var splits: [Adyen.Checkout.Split]?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            adjustAuthType: AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.AdjustAuthType? = nil,
            adjustAuthorisationData: String? = nil,
            applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
            industryUsage: AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.IndustryUsage? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            mpiData: Adyen.Checkout.ThreeDSecureData? = nil,
            reference: String? = nil,
            splits: [Adyen.Checkout.Split]? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.adjustAuthType = adjustAuthType
            self.adjustAuthorisationData = adjustAuthorisationData
            self.applicationInfo = applicationInfo
            self.industryUsage = industryUsage
            self.lineItems = lineItems
            self.mpiData = mpiData
            self.reference = reference
            self.splits = splits
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        public var reference: String?

        public init(merchantAccount: String, applicationInfo: Adyen.Checkout.ApplicationInfo? = nil, reference: String? = nil) {
            self.merchantAccount = merchantAccount
            self.applicationInfo = applicationInfo
            self.reference = reference
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    public struct CaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capture: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        @Named("enhancedSchemeData")
        public var enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        @Named("platformChargebackLogic")
        public var platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic?
        public var reference: String?
        public var splits: [Adyen.Checkout.Split]?
        @Named("subMerchants")
        public var subMerchants: [Adyen.Checkout.SubMerchantInfo]?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
            enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            platformChargebackLogic: Adyen.Checkout.PlatformChargebackLogic? = nil,
            reference: String? = nil,
            splits: [Adyen.Checkout.Split]? = nil,
            subMerchants: [Adyen.Checkout.SubMerchantInfo]? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.applicationInfo = applicationInfo
            self.enhancedSchemeData = enhancedSchemeData
            self.lineItems = lineItems
            self.platformChargebackLogic = platformChargebackLogic
            self.reference = reference
            self.splits = splits
            self.subMerchants = subMerchants
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    public struct RefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        @Named("capturePspReference")
        public var capturePspReference: String?
        @Named("enhancedSchemeData")
        public var enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData?
        @Named("lineItems")
        public var lineItems: [Adyen.Checkout.LineItem]?
        @Named("merchantRefundReason")
        public var merchantRefundReason: AdyenCheckoutContracts.API.Payments.Request.Refund.MerchantRefundReason?
        public var reference: String?
        public var splits: [Adyen.Checkout.Split]?
        public var store: String?

        @inline(never)
        public init(
            amount: Adyen.Checkout.Amount,
            merchantAccount: String,
            applicationInfo: Adyen.Checkout.ApplicationInfo? = nil,
            capturePspReference: String? = nil,
            enhancedSchemeData: Adyen.Checkout.EnhancedSchemeData? = nil,
            lineItems: [Adyen.Checkout.LineItem]? = nil,
            merchantRefundReason: AdyenCheckoutContracts.API.Payments.Request.Refund.MerchantRefundReason? = nil,
            reference: String? = nil,
            splits: [Adyen.Checkout.Split]? = nil,
            store: String? = nil
        ) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.applicationInfo = applicationInfo
            self.capturePspReference = capturePspReference
            self.enhancedSchemeData = enhancedSchemeData
            self.lineItems = lineItems
            self.merchantRefundReason = merchantRefundReason
            self.reference = reference
            self.splits = splits
            self.store = store
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    public struct ReverseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reverse: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        public var reference: String?

        public init(merchantAccount: String, applicationInfo: Adyen.Checkout.ApplicationInfo? = nil, reference: String? = nil) {
            self.merchantAccount = merchantAccount
            self.applicationInfo = applicationInfo
            self.reference = reference
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Payments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create.Channel {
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

extension AdyenCheckoutContracts.API.Payments.Request.Create.EntityType {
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

extension AdyenCheckoutContracts.API.Payments.Request.Create.IndustryUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delayedCharge": .delayedCharge
            case "installment": .installment
            case "noShow": .noShow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delayedCharge: "delayedCharge"
        case .installment: "installment"
        case .noShow: "noShow"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create.PaymentMethod {
    public static var coder: Adyen.Checkout.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("externalToken") && json["subtype"] == .string("hilton") {
                    return .externalTokenDetails(try Adyen.Checkout.ExternalTokenDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("fastlane") { return .fastlaneDetails(try Adyen.Checkout.FastlaneDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mbway") { return .mbwayDetails(try Adyen.Checkout.MbwayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("applepay") { return .applePayDetails(try Adyen.Checkout.ApplePayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("directdebit_AU") { return .directDebitAuDetails(try Adyen.Checkout.DirectDebitAuDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ebanking_FI") { return .eBankingFinlandDetails(try Adyen.Checkout.EBankingFinlandDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("googlepay") { return .googlePayDetails(try Adyen.Checkout.GooglePayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("klarna_network") { return .klarnaNetworkDetails(try Adyen.Checkout.KlarnaNetworkDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("masterpass") { return .masterpassDetails(try Adyen.Checkout.MasterpassDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paybybank_AIS_DD") { return .payByBankAisDirectDebitDetails(try Adyen.Checkout.PayByBankAISDirectDebitDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paybybank_ca") { return .payByBankCaDirectDebitDetails(try Adyen.Checkout.PayByBankCADirectDebitDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paybybank") { return .payByBankDetails(try Adyen.Checkout.PayByBankDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paypal") { return .payPalDetails(try Adyen.Checkout.PayPalDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("payu_IN_upi") { return .payUUpiDetails(try Adyen.Checkout.PayUUpiDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paywithgoogle") { return .payWithGoogleDetails(try Adyen.Checkout.PayWithGoogleDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("samsungpay") { return .samsungPayDetails(try Adyen.Checkout.SamsungPayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("upi_collect") { return .upiCollectDetails(try Adyen.Checkout.UpiCollectDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("upi_intent") { return .upiIntentDetails(try Adyen.Checkout.UpiIntentDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("upi_qr") { return .upiQrDetails(try Adyen.Checkout.UpiQrDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vipps") { return .vippsDetails(try Adyen.Checkout.VippsDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("visacheckout") { return .visaCheckoutDetails(try Adyen.Checkout.VisaCheckoutDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("affirm") { return .affirmDetails(try Adyen.Checkout.AffirmDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("amazonpay") { return .amazonPayDetails(try Adyen.Checkout.AmazonPayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("androidpay") { return .androidPayDetails(try Adyen.Checkout.AndroidPayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("aupay") { return .auPayDetails(try Adyen.Checkout.AuPayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("directdebit_GB") { return .bacsDirectDebitDetails(try Adyen.Checkout.BacsDirectDebitDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cashapp") { return .cashAppDetails(try Adyen.Checkout.CashAppDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cellulant") { return .cellulantDetails(try Adyen.Checkout.CellulantDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dbarai") { return .dBaraiDetails(try Adyen.Checkout.DBaraiDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("eft_directdebit_CA") { return .eftDetails(try Adyen.Checkout.EftDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ideal") { return .idealDetails(try Adyen.Checkout.IdealDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mobilepay") { return .mobilePayDetails(try Adyen.Checkout.MobilePayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paypay") { return .payPayDetails(try Adyen.Checkout.PayPayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("payto") { return .payToDetails(try Adyen.Checkout.PayToDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paybybank_pix") { return .pixPayByBankDetails(try Adyen.Checkout.PixPayByBankDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rakutenpay") { return .rakutenPayDetails(try Adyen.Checkout.RakutenPayDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("wechatpayMiniProgram") { return .weChatPayMiniProgramDetails(try Adyen.Checkout.WeChatPayMiniProgramDetails.coder.parse(json: json)) }
                if json.isObject
                    && (json["type"] == .string("econtext_seven_eleven")
                        || json["type"] == .string("econtext_online")
                        || json["type"] == .string("econtext")
                        || json["type"] == .string("econtext_stores")
                        || json["type"] == .string("econtext_atm"))
                {
                    return .econtextVoucherDetails(try Adyen.Checkout.EcontextVoucherDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("doku")
                        || json["type"] == .string("doku_wallet")
                        || json["type"] == .string("doku_ovo")
                        || json["type"] == .string("doku_permata_lite_atm")
                        || json["type"] == .string("doku_permata_atm")
                        || json["type"] == .string("doku_alfamart")
                        || json["type"] == .string("doku_indomaret")
                        || json["type"] == .string("doku_sinarmas_va")
                        || json["type"] == .string("doku_bca_va")
                        || json["type"] == .string("doku_mandiri_va")
                        || json["type"] == .string("doku_cimb_va")
                        || json["type"] == .string("doku_danamon_va")
                        || json["type"] == .string("doku_bri_va")
                        || json["type"] == .string("doku_bni_va")
                        || json["type"] == .string("doku_bni")
                        || json["type"] == .string("doku_paymentmethods")
                        || json["type"] == .string("doku_atm_mandiri_va")
                        || json["type"] == .string("doku_briepay")
                        || json["type"] == .string("doku_mandiri_multipayment_lite")
                        || json["type"] == .string("doku_card")
                        || json["type"] == .string("doku_atm_mandiri_va_lite")
                        || json["type"] == .string("doku_bca_klikpay")
                        || json["type"] == .string("doku_mandiri_multipayment")
                        || json["type"] == .string("doku_mandiri_clickpay"))
                {
                    return .dokuDetails(try Adyen.Checkout.DokuDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("pse_payulatam") { return .pseDetails(try Adyen.Checkout.PseDetails.coder.parse(json: json)) }
                if json.isObject && (json["type"] == .string("billdesk_online") || json["type"] == .string("billdesk_wallet")) {
                    return .billDeskDetails(try Adyen.Checkout.BillDeskDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("dragonpay_ebanking")
                        || json["type"] == .string("dragonpay_otc_banking")
                        || json["type"] == .string("dragonpay_otc_non_banking")
                        || json["type"] == .string("dragonpay_otc_philippines"))
                {
                    return .dragonpayDetails(try Adyen.Checkout.DragonpayDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("onlineBanking_PL")
                        || json["type"] == .string("eps")
                        || json["type"] == .string("onlineBanking_SK")
                        || json["type"] == .string("onlineBanking_CZ")
                        || json["type"] == .string("onlinebanking_IN"))
                {
                    return .genericIssuerPaymentMethodDetails(try Adyen.Checkout.GenericIssuerPaymentMethodDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("molpay_ebanking_fpx_MY")
                        || json["type"] == .string("molpay_ebanking_TH")
                        || json["type"] == .string("molpay_krungsribank")
                        || json["type"] == .string("molpay_krungthaibank")
                        || json["type"] == .string("molpay_siamcommercialbank")
                        || json["type"] == .string("molpay_bangkokbank")
                        || json["type"] == .string("molpay_kbank"))
                {
                    return .molPayDetails(try Adyen.Checkout.MolPayDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("afterpay_default")
                        || json["type"] == .string("afterpaytouch")
                        || json["type"] == .string("afterpaytouch_US")
                        || json["type"] == .string("afterpaytouch_pos")
                        || json["type"] == .string("clearpay")
                        || json["type"] == .string("afterpay_b2b"))
                {
                    return .afterpayDetails(try Adyen.Checkout.AfterpayDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("klarna")
                        || json["type"] == .string("klarnapayments")
                        || json["type"] == .string("klarnapayments_account")
                        || json["type"] == .string("klarnapayments_b2b")
                        || json["type"] == .string("klarna_paynow")
                        || json["type"] == .string("klarna_account")
                        || json["type"] == .string("klarna_b2b"))
                {
                    return .klarnaDetails(try Adyen.Checkout.KlarnaDetails.coder.parse(json: json))
                }
                if json.isObject && (json["type"] == .string("ratepay") || json["type"] == .string("ratepay_directdebit")) {
                    return .ratepayDetails(try Adyen.Checkout.RatepayDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("riverty_account")
                        || json["type"] == .string("riverty")
                        || json["type"] == .string("riverty_installments")
                        || json["type"] == .string("sepadirectdebit_riverty"))
                {
                    return .rivertyDetails(try Adyen.Checkout.RivertyDetails.coder.parse(json: json))
                }
                if json.isObject && (json["type"] == .string("ach") || json["type"] == .string("ach_plaid")) { return .achDetails(try Adyen.Checkout.AchDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("alma") { return .almaDetails(try Adyen.Checkout.AlmaDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ancv") { return .ancvDetails(try Adyen.Checkout.AncvDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("blik") { return .blikDetails(try Adyen.Checkout.BlikDetails.coder.parse(json: json)) }
                if json.isObject
                    && (json["type"] == .string("bcmc")
                        || json["type"] == .string("scheme")
                        || json["type"] == .string("networkToken")
                        || json["type"] == .string("altId")
                        || json["type"] == .string("giftcard")
                        || json["type"] == .string("alliancedata")
                        || json["type"] == .string("card"))
                {
                    return .cardDetails(try Adyen.Checkout.CardDetails.coder.parse(json: json))
                }
                if json.isObject && (json["type"] == .string("openinvoice") || json["type"] == .string("afterpay_directdebit") || json["type"] == .string("atome_pos")) {
                    return .openInvoiceDetails(try Adyen.Checkout.OpenInvoiceDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("alipay")
                        || json["type"] == .string("multibanco")
                        || json["type"] == .string("bankTransfer")
                        || json["type"] == .string("bankTransfer_IBAN")
                        || json["type"] == .string("paynow")
                        || json["type"] == .string("affirm_pos")
                        || json["type"] == .string("iris")
                        || json["type"] == .string("wero")
                        || json["type"] == .string("trustly")
                        || json["type"] == .string("trustlyvector")
                        || json["type"] == .string("oney")
                        || json["type"] == .string("facilypay")
                        || json["type"] == .string("facilypay_3x")
                        || json["type"] == .string("facilypay_4x")
                        || json["type"] == .string("facilypay_6x")
                        || json["type"] == .string("facilypay_10x")
                        || json["type"] == .string("facilypay_12x")
                        || json["type"] == .string("unionpay")
                        || json["type"] == .string("kcp_banktransfer")
                        || json["type"] == .string("kcp_payco")
                        || json["type"] == .string("kcp_creditcard")
                        || json["type"] == .string("wechatpaySDK")
                        || json["type"] == .string("wechatpayQR")
                        || json["type"] == .string("wechatpayWeb")
                        || json["type"] == .string("molpay_boost")
                        || json["type"] == .string("wallet_IN")
                        || json["type"] == .string("payu_IN_cashcard")
                        || json["type"] == .string("payu_IN_nb")
                        || json["type"] == .string("paytm")
                        || json["type"] == .string("molpay_ebanking_VN")
                        || json["type"] == .string("molpay_ebanking_MY")
                        || json["type"] == .string("molpay_ebanking_direct_MY")
                        || json["type"] == .string("swish")
                        || json["type"] == .string("bizum")
                        || json["type"] == .string("walley")
                        || json["type"] == .string("walley_b2b")
                        || json["type"] == .string("paypo")
                        || json["type"] == .string("satispay")
                        || json["type"] == .string("scalapay")
                        || json["type"] == .string("scalapay_3x")
                        || json["type"] == .string("scalapay_4x")
                        || json["type"] == .string("molpay_fpx")
                        || json["type"] == .string("payme")
                        || json["type"] == .string("payme_pos")
                        || json["type"] == .string("konbini")
                        || json["type"] == .string("directEbanking")
                        || json["type"] == .string("boletobancario")
                        || json["type"] == .string("cashticket")
                        || json["type"] == .string("ikano")
                        || json["type"] == .string("karenmillen")
                        || json["type"] == .string("oasis")
                        || json["type"] == .string("warehouse")
                        || json["type"] == .string("primeiropay_boleto")
                        || json["type"] == .string("mada")
                        || json["type"] == .string("benefit")
                        || json["type"] == .string("knet")
                        || json["type"] == .string("omannet")
                        || json["type"] == .string("kcp_naverpay")
                        || json["type"] == .string("fawry")
                        || json["type"] == .string("atome")
                        || json["type"] == .string("naps")
                        || json["type"] == .string("nordea")
                        || json["type"] == .string("boletobancario_bradesco")
                        || json["type"] == .string("boletobancario_itau")
                        || json["type"] == .string("boletobancario_santander")
                        || json["type"] == .string("boletobancario_bancodobrasil")
                        || json["type"] == .string("boletobancario_hsbc")
                        || json["type"] == .string("molpay_maybank2u")
                        || json["type"] == .string("molpay_cimb")
                        || json["type"] == .string("molpay_rhb")
                        || json["type"] == .string("molpay_amb")
                        || json["type"] == .string("molpay_hlb")
                        || json["type"] == .string("molpay_affin_epg")
                        || json["type"] == .string("molpay_bankislam")
                        || json["type"] == .string("molpay_publicbank")
                        || json["type"] == .string("fpx_agrobank")
                        || json["type"] == .string("touchngo")
                        || json["type"] == .string("maybank2u_mae")
                        || json["type"] == .string("duitnow")
                        || json["type"] == .string("promptpay")
                        || json["type"] == .string("twint_pos")
                        || json["type"] == .string("alipay_hk")
                        || json["type"] == .string("alipay_hk_web")
                        || json["type"] == .string("alipay_hk_wap")
                        || json["type"] == .string("alipay_wap")
                        || json["type"] == .string("balanceplatform"))
                {
                    return .paymentDetails(try Adyen.Checkout.PaymentDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("pix") { return .pixDetails(try Adyen.Checkout.PixDetails.coder.parse(json: json)) }
                if json.isObject && (json["type"] == .string("sepadirectdebit") || json["type"] == .string("sepadirectdebit_amazonpay")) {
                    return .sepaDirectDebitDetails(try Adyen.Checkout.SepaDirectDebitDetails.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("alipay_plus")
                        || json["type"] == .string("alipay_plus_alipay_cn")
                        || json["type"] == .string("alipay_plus_alipay_hk")
                        || json["type"] == .string("alipay_plus_dana")
                        || json["type"] == .string("alipay_plus_gcash")
                        || json["type"] == .string("alipay_plus_kakaopay")
                        || json["type"] == .string("alipay_plus_kplus")
                        || json["type"] == .string("alipay_plus_naverpay")
                        || json["type"] == .string("alipay_plus_rabbitlinepay")
                        || json["type"] == .string("alipay_plus_tosspay")
                        || json["type"] == .string("alipay_plus_touchngo")
                        || json["type"] == .string("alipay_plus_truemoney")
                        || json["type"] == .string("bcmc_mobile")
                        || json["type"] == .string("bcmc_mobile_QR")
                        || json["type"] == .string("bcmc_mobile_app")
                        || json["type"] == .string("momo_wallet")
                        || json["type"] == .string("momo_wallet_app")
                        || json["type"] == .string("revolutpay")
                        || json["type"] == .string("paymaya_wallet")
                        || json["type"] == .string("grabpay_SG")
                        || json["type"] == .string("grabpay_MY")
                        || json["type"] == .string("grabpay_TH")
                        || json["type"] == .string("grabpay_ID")
                        || json["type"] == .string("grabpay_VN")
                        || json["type"] == .string("grabpay_PH")
                        || json["type"] == .string("oxxo")
                        || json["type"] == .string("gcash")
                        || json["type"] == .string("dana")
                        || json["type"] == .string("kakaopay")
                        || json["type"] == .string("truemoney")
                        || json["type"] == .string("paysafecard")
                        || json["type"] == .string("gopay_wallet"))
                {
                    return .storedPaymentMethodDetails(try Adyen.Checkout.StoredPaymentMethodDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("twint") { return .twintDetails(try Adyen.Checkout.TwintDetails.coder.parse(json: json)) }
                if json.isObject && (json["type"] == .string("wechatpay") || json["type"] == .string("wechatpay_pos")) {
                    return .weChatPayDetails(try Adyen.Checkout.WeChatPayDetails.coder.parse(json: json))
                }
                if json.isObject && (json["type"] == .string("zip") || json["type"] == .string("zip_pos")) { return .zipDetails(try Adyen.Checkout.ZipDetails.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .achDetails(let value): try Adyen.Checkout.AchDetails.coder.json(value)
                case .affirmDetails(let value): try Adyen.Checkout.AffirmDetails.coder.json(value)
                case .afterpayDetails(let value): try Adyen.Checkout.AfterpayDetails.coder.json(value)
                case .almaDetails(let value): try Adyen.Checkout.AlmaDetails.coder.json(value)
                case .amazonPayDetails(let value): try Adyen.Checkout.AmazonPayDetails.coder.json(value)
                case .ancvDetails(let value): try Adyen.Checkout.AncvDetails.coder.json(value)
                case .androidPayDetails(let value): try Adyen.Checkout.AndroidPayDetails.coder.json(value)
                case .applePayDetails(let value): try Adyen.Checkout.ApplePayDetails.coder.json(value)
                case .auPayDetails(let value): try Adyen.Checkout.AuPayDetails.coder.json(value)
                case .bacsDirectDebitDetails(let value): try Adyen.Checkout.BacsDirectDebitDetails.coder.json(value)
                case .billDeskDetails(let value): try Adyen.Checkout.BillDeskDetails.coder.json(value)
                case .blikDetails(let value): try Adyen.Checkout.BlikDetails.coder.json(value)
                case .cardDetails(let value): try Adyen.Checkout.CardDetails.coder.json(value)
                case .cashAppDetails(let value): try Adyen.Checkout.CashAppDetails.coder.json(value)
                case .cellulantDetails(let value): try Adyen.Checkout.CellulantDetails.coder.json(value)
                case .dBaraiDetails(let value): try Adyen.Checkout.DBaraiDetails.coder.json(value)
                case .directDebitAuDetails(let value): try Adyen.Checkout.DirectDebitAuDetails.coder.json(value)
                case .dokuDetails(let value): try Adyen.Checkout.DokuDetails.coder.json(value)
                case .dragonpayDetails(let value): try Adyen.Checkout.DragonpayDetails.coder.json(value)
                case .eBankingFinlandDetails(let value): try Adyen.Checkout.EBankingFinlandDetails.coder.json(value)
                case .econtextVoucherDetails(let value): try Adyen.Checkout.EcontextVoucherDetails.coder.json(value)
                case .eftDetails(let value): try Adyen.Checkout.EftDetails.coder.json(value)
                case .externalTokenDetails(let value): try Adyen.Checkout.ExternalTokenDetails.coder.json(value)
                case .fastlaneDetails(let value): try Adyen.Checkout.FastlaneDetails.coder.json(value)
                case .genericIssuerPaymentMethodDetails(let value): try Adyen.Checkout.GenericIssuerPaymentMethodDetails.coder.json(value)
                case .googlePayDetails(let value): try Adyen.Checkout.GooglePayDetails.coder.json(value)
                case .idealDetails(let value): try Adyen.Checkout.IdealDetails.coder.json(value)
                case .klarnaDetails(let value): try Adyen.Checkout.KlarnaDetails.coder.json(value)
                case .klarnaNetworkDetails(let value): try Adyen.Checkout.KlarnaNetworkDetails.coder.json(value)
                case .masterpassDetails(let value): try Adyen.Checkout.MasterpassDetails.coder.json(value)
                case .mbwayDetails(let value): try Adyen.Checkout.MbwayDetails.coder.json(value)
                case .mobilePayDetails(let value): try Adyen.Checkout.MobilePayDetails.coder.json(value)
                case .molPayDetails(let value): try Adyen.Checkout.MolPayDetails.coder.json(value)
                case .openInvoiceDetails(let value): try Adyen.Checkout.OpenInvoiceDetails.coder.json(value)
                case .payByBankAisDirectDebitDetails(let value): try Adyen.Checkout.PayByBankAISDirectDebitDetails.coder.json(value)
                case .payByBankCaDirectDebitDetails(let value): try Adyen.Checkout.PayByBankCADirectDebitDetails.coder.json(value)
                case .payByBankDetails(let value): try Adyen.Checkout.PayByBankDetails.coder.json(value)
                case .payPalDetails(let value): try Adyen.Checkout.PayPalDetails.coder.json(value)
                case .payPayDetails(let value): try Adyen.Checkout.PayPayDetails.coder.json(value)
                case .payToDetails(let value): try Adyen.Checkout.PayToDetails.coder.json(value)
                case .payUUpiDetails(let value): try Adyen.Checkout.PayUUpiDetails.coder.json(value)
                case .payWithGoogleDetails(let value): try Adyen.Checkout.PayWithGoogleDetails.coder.json(value)
                case .paymentDetails(let value): try Adyen.Checkout.PaymentDetails.coder.json(value)
                case .pixDetails(let value): try Adyen.Checkout.PixDetails.coder.json(value)
                case .pixPayByBankDetails(let value): try Adyen.Checkout.PixPayByBankDetails.coder.json(value)
                case .pseDetails(let value): try Adyen.Checkout.PseDetails.coder.json(value)
                case .rakutenPayDetails(let value): try Adyen.Checkout.RakutenPayDetails.coder.json(value)
                case .ratepayDetails(let value): try Adyen.Checkout.RatepayDetails.coder.json(value)
                case .rivertyDetails(let value): try Adyen.Checkout.RivertyDetails.coder.json(value)
                case .samsungPayDetails(let value): try Adyen.Checkout.SamsungPayDetails.coder.json(value)
                case .sepaDirectDebitDetails(let value): try Adyen.Checkout.SepaDirectDebitDetails.coder.json(value)
                case .storedPaymentMethodDetails(let value): try Adyen.Checkout.StoredPaymentMethodDetails.coder.json(value)
                case .twintDetails(let value): try Adyen.Checkout.TwintDetails.coder.json(value)
                case .upiCollectDetails(let value): try Adyen.Checkout.UpiCollectDetails.coder.json(value)
                case .upiIntentDetails(let value): try Adyen.Checkout.UpiIntentDetails.coder.json(value)
                case .upiQrDetails(let value): try Adyen.Checkout.UpiQrDetails.coder.json(value)
                case .vippsDetails(let value): try Adyen.Checkout.VippsDetails.coder.json(value)
                case .visaCheckoutDetails(let value): try Adyen.Checkout.VisaCheckoutDetails.coder.json(value)
                case .weChatPayDetails(let value): try Adyen.Checkout.WeChatPayDetails.coder.json(value)
                case .weChatPayMiniProgramDetails(let value): try Adyen.Checkout.WeChatPayMiniProgramDetails.coder.json(value)
                case .zipDetails(let value): try Adyen.Checkout.ZipDetails.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create.RecurringProcessingModel {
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

extension AdyenCheckoutContracts.API.Payments.Request.Create.ShopperInteraction {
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

extension AdyenCheckoutContracts.API.Payments.Request.Create.TaxCalculation {
    public static var coder: Adyen.Checkout.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["taxCountryCode"] == .string("BR") { return .brTaxCalculation(try Adyen.Checkout.BrTaxCalculation.coder.parse(json: json)) }
                if json.isObject && json["taxCountryCode"] == .string("IN") { return .tokenizedTaxCalculation(try Adyen.Checkout.TokenizedTaxCalculation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .brTaxCalculation(let value): try Adyen.Checkout.BrTaxCalculation.coder.json(value)
                case .tokenizedTaxCalculation(let value): try Adyen.Checkout.TokenizedTaxCalculation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iOs
        case android
        case web
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case naturalPerson
        case companyName
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create {
    public enum IndustryUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delayedCharge
        case installment
        case noShow
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded {
        indirect case achDetails(Adyen.Checkout.AchDetails)
        indirect case affirmDetails(Adyen.Checkout.AffirmDetails)
        indirect case afterpayDetails(Adyen.Checkout.AfterpayDetails)
        indirect case almaDetails(Adyen.Checkout.AlmaDetails)
        indirect case amazonPayDetails(Adyen.Checkout.AmazonPayDetails)
        indirect case ancvDetails(Adyen.Checkout.AncvDetails)
        indirect case androidPayDetails(Adyen.Checkout.AndroidPayDetails)
        indirect case applePayDetails(Adyen.Checkout.ApplePayDetails)
        indirect case auPayDetails(Adyen.Checkout.AuPayDetails)
        indirect case bacsDirectDebitDetails(Adyen.Checkout.BacsDirectDebitDetails)
        indirect case billDeskDetails(Adyen.Checkout.BillDeskDetails)
        indirect case blikDetails(Adyen.Checkout.BlikDetails)
        indirect case cardDetails(Adyen.Checkout.CardDetails)
        indirect case cashAppDetails(Adyen.Checkout.CashAppDetails)
        indirect case cellulantDetails(Adyen.Checkout.CellulantDetails)
        indirect case dBaraiDetails(Adyen.Checkout.DBaraiDetails)
        indirect case directDebitAuDetails(Adyen.Checkout.DirectDebitAuDetails)
        indirect case dokuDetails(Adyen.Checkout.DokuDetails)
        indirect case dragonpayDetails(Adyen.Checkout.DragonpayDetails)
        indirect case eBankingFinlandDetails(Adyen.Checkout.EBankingFinlandDetails)
        indirect case econtextVoucherDetails(Adyen.Checkout.EcontextVoucherDetails)
        indirect case eftDetails(Adyen.Checkout.EftDetails)
        indirect case externalTokenDetails(Adyen.Checkout.ExternalTokenDetails)
        indirect case fastlaneDetails(Adyen.Checkout.FastlaneDetails)
        indirect case genericIssuerPaymentMethodDetails(Adyen.Checkout.GenericIssuerPaymentMethodDetails)
        indirect case googlePayDetails(Adyen.Checkout.GooglePayDetails)
        indirect case idealDetails(Adyen.Checkout.IdealDetails)
        indirect case klarnaDetails(Adyen.Checkout.KlarnaDetails)
        indirect case klarnaNetworkDetails(Adyen.Checkout.KlarnaNetworkDetails)
        indirect case masterpassDetails(Adyen.Checkout.MasterpassDetails)
        indirect case mbwayDetails(Adyen.Checkout.MbwayDetails)
        indirect case mobilePayDetails(Adyen.Checkout.MobilePayDetails)
        indirect case molPayDetails(Adyen.Checkout.MolPayDetails)
        indirect case openInvoiceDetails(Adyen.Checkout.OpenInvoiceDetails)
        indirect case payByBankAisDirectDebitDetails(Adyen.Checkout.PayByBankAISDirectDebitDetails)
        indirect case payByBankCaDirectDebitDetails(Adyen.Checkout.PayByBankCADirectDebitDetails)
        indirect case payByBankDetails(Adyen.Checkout.PayByBankDetails)
        indirect case payPalDetails(Adyen.Checkout.PayPalDetails)
        indirect case payPayDetails(Adyen.Checkout.PayPayDetails)
        indirect case payToDetails(Adyen.Checkout.PayToDetails)
        indirect case payUUpiDetails(Adyen.Checkout.PayUUpiDetails)
        indirect case payWithGoogleDetails(Adyen.Checkout.PayWithGoogleDetails)
        indirect case paymentDetails(Adyen.Checkout.PaymentDetails)
        indirect case pixDetails(Adyen.Checkout.PixDetails)
        indirect case pixPayByBankDetails(Adyen.Checkout.PixPayByBankDetails)
        indirect case pseDetails(Adyen.Checkout.PseDetails)
        indirect case rakutenPayDetails(Adyen.Checkout.RakutenPayDetails)
        indirect case ratepayDetails(Adyen.Checkout.RatepayDetails)
        indirect case rivertyDetails(Adyen.Checkout.RivertyDetails)
        indirect case samsungPayDetails(Adyen.Checkout.SamsungPayDetails)
        indirect case sepaDirectDebitDetails(Adyen.Checkout.SepaDirectDebitDetails)
        indirect case storedPaymentMethodDetails(Adyen.Checkout.StoredPaymentMethodDetails)
        indirect case twintDetails(Adyen.Checkout.TwintDetails)
        indirect case upiCollectDetails(Adyen.Checkout.UpiCollectDetails)
        indirect case upiIntentDetails(Adyen.Checkout.UpiIntentDetails)
        indirect case upiQrDetails(Adyen.Checkout.UpiQrDetails)
        indirect case vippsDetails(Adyen.Checkout.VippsDetails)
        indirect case visaCheckoutDetails(Adyen.Checkout.VisaCheckoutDetails)
        indirect case weChatPayDetails(Adyen.Checkout.WeChatPayDetails)
        indirect case weChatPayMiniProgramDetails(Adyen.Checkout.WeChatPayMiniProgramDetails)
        indirect case zipDetails(Adyen.Checkout.ZipDetails)
        case other(JSON)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case contAuth
        case moto
        case pos
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Create {
    public enum TaxCalculation: Hashable, Sendable, JSON.Coded {
        indirect case brTaxCalculation(Adyen.Checkout.BrTaxCalculation)
        indirect case tokenizedTaxCalculation(Adyen.Checkout.TokenizedTaxCalculation)
        case other(JSON)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.UpdateAmountHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Payments.Request.UpdateAmountHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.AdjustAuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cardholderInitiatedTransaction": .cardholderInitiatedTransaction
            case "merchantInitiatedTransaction": .merchantInitiatedTransaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardholderInitiatedTransaction: "cardholderInitiatedTransaction"
        case .merchantInitiatedTransaction: "merchantInitiatedTransaction"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.UpdateAmount.IndustryUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delayedCharge": .delayedCharge
            case "installment": .installment
            case "noShow": .noShow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delayedCharge: "delayedCharge"
        case .installment: "installment"
        case .noShow: "noShow"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.UpdateAmount {
    public enum AdjustAuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardholderInitiatedTransaction
        case merchantInitiatedTransaction
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.UpdateAmount {
    public enum IndustryUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delayedCharge
        case installment
        case noShow
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Payments.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.CaptureHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Payments.Request.CaptureHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.RefundHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Payments.Request.RefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Refund.MerchantRefundReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FRAUD": .fraud
            case "CUSTOMER REQUEST": .customerRequest
            case "RETURN": .`return`
            case "DUPLICATE": .duplicate
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fraud: "FRAUD"
        case .customerRequest: "CUSTOMER REQUEST"
        case .`return`: "RETURN"
        case .duplicate: "DUPLICATE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.Refund {
    public enum MerchantRefundReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraud
        case customerRequest
        case `return`
        case duplicate
        case other
        case otherValue(String)
    }
}

extension AdyenCheckoutContracts.API.Payments.Request.ReverseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Payments.Request.ReverseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
