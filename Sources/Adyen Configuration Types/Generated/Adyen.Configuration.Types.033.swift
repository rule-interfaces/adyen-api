import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedGetCardOrderResponse: Hashable, Sendable, JSON.Coded {
        @Named("hasNext")
        public var hasNext: Bool
        @Named("hasPrevious")
        public var hasPrevious: Bool
        @Named("cardOrders")
        public var cardOrders: [Adyen.Configuration.CardOrder]?

        public init(hasNext: Bool, hasPrevious: Bool, cardOrders: [Adyen.Configuration.CardOrder]? = nil) {
            self.hasNext = hasNext
            self.hasPrevious = hasPrevious
            self.cardOrders = cardOrders
        }
    }
}
