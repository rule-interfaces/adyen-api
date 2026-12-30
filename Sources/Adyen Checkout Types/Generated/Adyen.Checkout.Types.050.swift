import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var action: Adyen.Checkout.CheckoutThreeDS2Action?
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
        public var resultCode: Adyen.Checkout.PaymentDetailsResponse.ResultCode?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("threeDS2ResponseData")
        public var threeDs2ResponseData: Adyen.Checkout.ThreeDS2ResponseData?
        @Named("threeDS2Result")
        public var threeDs2Result: Adyen.Checkout.ThreeDS2Result?
        @Named("threeDSPaymentData")
        public var threeDsPaymentData: String?

        @inline(never)
        public init(
            action: Adyen.Checkout.CheckoutThreeDS2Action? = nil,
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
            resultCode: Adyen.Checkout.PaymentDetailsResponse.ResultCode? = nil,
            shopperLocale: String? = nil,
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
            self.shopperLocale = shopperLocale
            self.threeDs2ResponseData = threeDs2ResponseData
            self.threeDs2Result = threeDs2Result
            self.threeDsPaymentData = threeDsPaymentData
        }
    }
}

extension Adyen.Checkout.PaymentDetailsResponse.ResultCode {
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

extension Adyen.Checkout.PaymentDetailsResponse {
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

extension Adyen.Checkout.PaymentDetailsResponse: Swift.CustomReflectable {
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
                "shopperLocale": shopperLocale as Any,
                "threeDs2ResponseData": threeDs2ResponseData as Any,
                "threeDs2Result": threeDs2Result as Any,
                "threeDsPaymentData": threeDsPaymentData as Any,
            ],
            displayStyle: .struct
        )
    }
}
