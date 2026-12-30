public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTermsOfServiceAcceptanceInfosResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Legal.Entity.TermsOfServiceAcceptanceInfo]?

        public init(data: [Adyen.Legal.Entity.TermsOfServiceAcceptanceInfo]? = nil) {
            self.data = data
        }
    }
}
