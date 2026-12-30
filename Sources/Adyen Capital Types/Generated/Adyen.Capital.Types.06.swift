import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantOffers: Hashable, Sendable, JSON.Coded {
        @Named("grantOffers")
        public var grantOffers: [Adyen.Capital.GrantOffer]

        public init(grantOffers: [Adyen.Capital.GrantOffer]) {
            self.grantOffers = grantOffers
        }
    }
}
