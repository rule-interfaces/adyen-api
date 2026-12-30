import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantOffers: Hashable, Sendable, JSON.Coded {
        @Named("grantOffers")
        public var grantOffers: [Adyen.Configuration.GrantOffer]

        public init(grantOffers: [Adyen.Configuration.GrantOffer]) {
            self.grantOffers = grantOffers
        }
    }
}
