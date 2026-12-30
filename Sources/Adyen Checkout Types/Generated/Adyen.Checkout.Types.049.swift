import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentCompletionDetails: Hashable, Sendable, JSON.Coded {
        @Named("MD")
        public var md: String?
        @Named("PaReq")
        public var paReq: String?
        @Named("PaRes")
        public var paRes: String?
        public var authorizationToken: String?
        @Named("billingToken")
        public var billingToken: String?
        @Named("cupsecureplus.smscode")
        public var cupsecureplusSmscode: String?
        @Named("facilitatorAccessToken")
        public var facilitatorAccessToken: String?
        @Named("oneTimePasscode")
        public var oneTimePasscode: String?
        @Named("orderID")
        public var orderId: String?
        @Named("payerID")
        public var payerId: String?
        public var payload: String?
        @Named("paymentID")
        public var paymentId: String?
        @Named("paymentStatus")
        public var paymentStatus: String?
        @Named("redirectResult")
        public var redirectResult: String?
        @Named("resultCode")
        public var resultCode: String?
        @Named("returnUrlQueryString")
        public var returnUrlQueryString: String?
        @Named("threeDSResult")
        public var threeDsResult: String?
        @Named("threeds2.challengeResult")
        public var threeds2ChallengeResult: String?
        @Named("threeds2.fingerprint")
        public var threeds2Fingerprint: String?
        @Named("vaultToken")
        public var vaultToken: String?

        public init(
            md: String? = nil,
            paReq: String? = nil,
            paRes: String? = nil,
            authorizationToken: String? = nil,
            billingToken: String? = nil,
            cupsecureplusSmscode: String? = nil,
            facilitatorAccessToken: String? = nil,
            oneTimePasscode: String? = nil,
            orderId: String? = nil,
            payerId: String? = nil,
            payload: String? = nil,
            paymentId: String? = nil,
            paymentStatus: String? = nil,
            redirectResult: String? = nil,
            resultCode: String? = nil,
            returnUrlQueryString: String? = nil,
            threeDsResult: String? = nil,
            threeds2ChallengeResult: String? = nil,
            threeds2Fingerprint: String? = nil,
            vaultToken: String? = nil
        ) {
            self.md = md
            self.paReq = paReq
            self.paRes = paRes
            self.authorizationToken = authorizationToken
            self.billingToken = billingToken
            self.cupsecureplusSmscode = cupsecureplusSmscode
            self.facilitatorAccessToken = facilitatorAccessToken
            self.oneTimePasscode = oneTimePasscode
            self.orderId = orderId
            self.payerId = payerId
            self.payload = payload
            self.paymentId = paymentId
            self.paymentStatus = paymentStatus
            self.redirectResult = redirectResult
            self.resultCode = resultCode
            self.returnUrlQueryString = returnUrlQueryString
            self.threeDsResult = threeDsResult
            self.threeds2ChallengeResult = threeds2ChallengeResult
            self.threeds2Fingerprint = threeds2Fingerprint
            self.vaultToken = vaultToken
        }
    }
}

extension Adyen.Checkout.PaymentCompletionDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "md": md as Any,
                "paReq": paReq as Any,
                "paRes": paRes as Any,
                "authorizationToken": authorizationToken.map { _ in "hidden" } as Any,
                "billingToken": billingToken.map { _ in "hidden" } as Any,
                "cupsecureplusSmscode": cupsecureplusSmscode.map { _ in "hidden" } as Any,
                "facilitatorAccessToken": facilitatorAccessToken.map { _ in "hidden" } as Any,
                "oneTimePasscode": oneTimePasscode.map { _ in "hidden" } as Any,
                "orderId": orderId as Any,
                "payerId": payerId as Any,
                "payload": payload as Any,
                "paymentId": paymentId as Any,
                "paymentStatus": paymentStatus as Any,
                "redirectResult": redirectResult as Any,
                "resultCode": resultCode as Any,
                "returnUrlQueryString": returnUrlQueryString as Any,
                "threeDsResult": threeDsResult as Any,
                "threeds2ChallengeResult": threeds2ChallengeResult as Any,
                "threeds2Fingerprint": threeds2Fingerprint as Any,
                "vaultToken": vaultToken.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
