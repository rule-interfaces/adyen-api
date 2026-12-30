import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorisationDecisionRequest: Hashable, Sendable, JSON.Coded {
        @Named("reasonCode")
        public var reasonCode: String?
        public var status: String?
        @Named("statusCode")
        public var statusCode: String?

        public init(reasonCode: String? = nil, status: String? = nil, statusCode: String? = nil) {
            self.reasonCode = reasonCode
            self.status = status
            self.statusCode = statusCode
        }
    }
}
