import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDynamicOffersResponse: Hashable, Sendable, JSON.Coded {
        @Named("dynamicOffers")
        public var dynamicOffers: [Adyen.Capital.DynamicOffer]

        public init(dynamicOffers: [Adyen.Capital.DynamicOffer]) {
            self.dynamicOffers = dynamicOffers
        }
    }
}
