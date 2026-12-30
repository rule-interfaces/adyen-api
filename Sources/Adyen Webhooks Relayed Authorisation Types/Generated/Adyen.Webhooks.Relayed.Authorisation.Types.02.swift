import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelayedAuthorisationResponse: Hashable, Sendable, JSON.Coded {
        @Named("authorisationDecision")
        public var authorisationDecision: Adyen.Webhooks.Relayed.Authorisation.AuthorisationDecisionResponse?
        public var metadata: [String: String]?
        public var reference: String?

        public init(authorisationDecision: Adyen.Webhooks.Relayed.Authorisation.AuthorisationDecisionResponse? = nil, metadata: [String: String]? = nil, reference: String? = nil) {
            self.authorisationDecision = authorisationDecision
            self.metadata = metadata
            self.reference = reference
        }
    }
}
