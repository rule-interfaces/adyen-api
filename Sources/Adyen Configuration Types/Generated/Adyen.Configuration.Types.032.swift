import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedGetCardOrderItemResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Configuration.CardOrderItem]
        @Named("hasNext")
        public var hasNext: Bool
        @Named("hasPrevious")
        public var hasPrevious: Bool

        public init(data: [Adyen.Configuration.CardOrderItem], hasNext: Bool, hasPrevious: Bool) {
            self.data = data
            self.hasNext = hasNext
            self.hasPrevious = hasPrevious
        }
    }
}
