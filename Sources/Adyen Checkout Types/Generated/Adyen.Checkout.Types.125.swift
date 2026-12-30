import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentResponse: Hashable, Sendable, JSON.Coded {
        public var action: Adyen.Checkout.PaymentResponse.Action?
        @Named("additionalData")
        public var additionalData: [String: String]?
        public var amount: Adyen.Checkout.Amount?
        @Named("donationToken")
        public var donationToken: String?
        @Named("fraudResult")
        public var fraudResult: Adyen.Checkout.FraudResult?
        @Named("merchantReference")
        public var merchantReference: String?
        public var opi: Adyen.Checkout.OpiResponse?
        public var order: Adyen.Checkout.CheckoutOrderResponse?
        @Named("paymentMethod")
        public var paymentMethod: Adyen.Checkout.ResponsePaymentMethod?
        @Named("paymentValidations")
        public var paymentValidations: Adyen.Checkout.PaymentValidationsResponse?
        @Named("pspReference")
        public var pspReference: String?
        @Named("refusalReason")
        public var refusalReason: String?
        @Named("refusalReasonCode")
        public var refusalReasonCode: String?
        @Named("resultCode")
        public var resultCode: Adyen.Checkout.PaymentResponse.ResultCode?
        @Named("threeDS2ResponseData")
        public var threeDs2ResponseData: Adyen.Checkout.ThreeDS2ResponseData?
        @Named("threeDS2Result")
        public var threeDs2Result: Adyen.Checkout.ThreeDS2Result?
        @Named("threeDSPaymentData")
        public var threeDsPaymentData: String?

        @inline(never)
        public init(
            action: Adyen.Checkout.PaymentResponse.Action? = nil,
            additionalData: [String: String]? = nil,
            amount: Adyen.Checkout.Amount? = nil,
            donationToken: String? = nil,
            fraudResult: Adyen.Checkout.FraudResult? = nil,
            merchantReference: String? = nil,
            opi: Adyen.Checkout.OpiResponse? = nil,
            order: Adyen.Checkout.CheckoutOrderResponse? = nil,
            paymentMethod: Adyen.Checkout.ResponsePaymentMethod? = nil,
            paymentValidations: Adyen.Checkout.PaymentValidationsResponse? = nil,
            pspReference: String? = nil,
            refusalReason: String? = nil,
            refusalReasonCode: String? = nil,
            resultCode: Adyen.Checkout.PaymentResponse.ResultCode? = nil,
            threeDs2ResponseData: Adyen.Checkout.ThreeDS2ResponseData? = nil,
            threeDs2Result: Adyen.Checkout.ThreeDS2Result? = nil,
            threeDsPaymentData: String? = nil
        ) {
            self.action = action
            self.additionalData = additionalData
            self.amount = amount
            self.donationToken = donationToken
            self.fraudResult = fraudResult
            self.merchantReference = merchantReference
            self.opi = opi
            self.order = order
            self.paymentMethod = paymentMethod
            self.paymentValidations = paymentValidations
            self.pspReference = pspReference
            self.refusalReason = refusalReason
            self.refusalReasonCode = refusalReasonCode
            self.resultCode = resultCode
            self.threeDs2ResponseData = threeDs2ResponseData
            self.threeDs2Result = threeDs2Result
            self.threeDsPaymentData = threeDsPaymentData
        }
    }
}

extension Adyen.Checkout.PaymentResponse.Action {
    public static var coder: Adyen.Checkout.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("await") { return .checkoutAwaitAction(try Adyen.Checkout.CheckoutAwaitAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bankTransfer") { return .checkoutBankTransferAction(try Adyen.Checkout.CheckoutBankTransferAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delegatedAuthentication") {
                    return .checkoutDelegatedAuthenticationAction(try Adyen.Checkout.CheckoutDelegatedAuthenticationAction.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("nativeRedirect") { return .checkoutNativeRedirectAction(try Adyen.Checkout.CheckoutNativeRedirectAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("qrCode") { return .checkoutQrCodeAction(try Adyen.Checkout.CheckoutQrCodeAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redirect") { return .checkoutRedirectAction(try Adyen.Checkout.CheckoutRedirectAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("threeDS2") { return .checkoutThreeDs2Action(try Adyen.Checkout.CheckoutThreeDS2Action.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("voucher") { return .checkoutVoucherAction(try Adyen.Checkout.CheckoutVoucherAction.coder.parse(json: json)) }
                if json.isObject && (json["type"] == .string("sdk") || json["type"] == .string("wechatpaySDK")) {
                    return .checkoutSdkAction(try Adyen.Checkout.CheckoutSDKAction.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .checkoutAwaitAction(let value): try Adyen.Checkout.CheckoutAwaitAction.coder.json(value)
                case .checkoutBankTransferAction(let value): try Adyen.Checkout.CheckoutBankTransferAction.coder.json(value)
                case .checkoutDelegatedAuthenticationAction(let value): try Adyen.Checkout.CheckoutDelegatedAuthenticationAction.coder.json(value)
                case .checkoutNativeRedirectAction(let value): try Adyen.Checkout.CheckoutNativeRedirectAction.coder.json(value)
                case .checkoutQrCodeAction(let value): try Adyen.Checkout.CheckoutQrCodeAction.coder.json(value)
                case .checkoutRedirectAction(let value): try Adyen.Checkout.CheckoutRedirectAction.coder.json(value)
                case .checkoutSdkAction(let value): try Adyen.Checkout.CheckoutSDKAction.coder.json(value)
                case .checkoutThreeDs2Action(let value): try Adyen.Checkout.CheckoutThreeDS2Action.coder.json(value)
                case .checkoutVoucherAction(let value): try Adyen.Checkout.CheckoutVoucherAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Checkout.PaymentResponse.ResultCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AuthenticationFinished": .authenticationFinished
            case "AuthenticationNotRequired": .authenticationNotRequired
            case "Authorised": .authorised
            case "Cancelled": .cancelled
            case "ChallengeShopper": .challengeShopper
            case "Error": .error
            case "IdentifyShopper": .identifyShopper
            case "PartiallyAuthorised": .partiallyAuthorised
            case "Pending": .pending
            case "PresentToShopper": .presentToShopper
            case "Received": .received
            case "RedirectShopper": .redirectShopper
            case "Refused": .refused
            case "Success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticationFinished: "AuthenticationFinished"
        case .authenticationNotRequired: "AuthenticationNotRequired"
        case .authorised: "Authorised"
        case .cancelled: "Cancelled"
        case .challengeShopper: "ChallengeShopper"
        case .error: "Error"
        case .identifyShopper: "IdentifyShopper"
        case .partiallyAuthorised: "PartiallyAuthorised"
        case .pending: "Pending"
        case .presentToShopper: "PresentToShopper"
        case .received: "Received"
        case .redirectShopper: "RedirectShopper"
        case .refused: "Refused"
        case .success: "Success"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentResponse {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case checkoutAwaitAction(Adyen.Checkout.CheckoutAwaitAction)
        indirect case checkoutBankTransferAction(Adyen.Checkout.CheckoutBankTransferAction)
        indirect case checkoutDelegatedAuthenticationAction(Adyen.Checkout.CheckoutDelegatedAuthenticationAction)
        indirect case checkoutNativeRedirectAction(Adyen.Checkout.CheckoutNativeRedirectAction)
        indirect case checkoutQrCodeAction(Adyen.Checkout.CheckoutQrCodeAction)
        indirect case checkoutRedirectAction(Adyen.Checkout.CheckoutRedirectAction)
        indirect case checkoutSdkAction(Adyen.Checkout.CheckoutSDKAction)
        indirect case checkoutThreeDs2Action(Adyen.Checkout.CheckoutThreeDS2Action)
        indirect case checkoutVoucherAction(Adyen.Checkout.CheckoutVoucherAction)
        case other(JSON)
    }
}

extension Adyen.Checkout.PaymentResponse {
    public enum ResultCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticationFinished
        case authenticationNotRequired
        case authorised
        case cancelled
        case challengeShopper
        case error
        case identifyShopper
        case partiallyAuthorised
        case pending
        case presentToShopper
        case received
        case redirectShopper
        case refused
        case success
        case other(String)
    }
}

extension Adyen.Checkout.PaymentResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "action": action as Any,
                "additionalData": additionalData as Any,
                "amount": amount as Any,
                "donationToken": donationToken.map { _ in "hidden" } as Any,
                "fraudResult": fraudResult as Any,
                "merchantReference": merchantReference as Any,
                "opi": opi as Any,
                "order": order as Any,
                "paymentMethod": paymentMethod as Any,
                "paymentValidations": paymentValidations as Any,
                "pspReference": pspReference as Any,
                "refusalReason": refusalReason as Any,
                "refusalReasonCode": refusalReasonCode as Any,
                "resultCode": resultCode as Any,
                "threeDs2ResponseData": threeDs2ResponseData as Any,
                "threeDs2Result": threeDs2Result as Any,
                "threeDsPaymentData": threeDsPaymentData as Any,
            ],
            displayStyle: .struct
        )
    }
}
