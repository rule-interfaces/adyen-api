import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecure: Hashable, Sendable, JSON.Coded {
        @Named("acsTransactionId")
        public var acsTransactionId: String?
        @Named("authenticationResult")
        public var authenticationResult: String?
        @Named("authenticationType")
        public var authenticationType: String?
        @Named("dsTransactionId")
        public var dsTransactionId: String?

        public init(acsTransactionId: String? = nil, authenticationResult: String? = nil, authenticationType: String? = nil, dsTransactionId: String? = nil) {
            self.acsTransactionId = acsTransactionId
            self.authenticationResult = authenticationResult
            self.authenticationType = authenticationType
            self.dsTransactionId = dsTransactionId
        }
    }
}
