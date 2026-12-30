import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StockData: Hashable, Sendable, JSON.Coded {
        @Named("marketIdentifier")
        public var marketIdentifier: String?
        @Named("stockNumber")
        public var stockNumber: String?
        @Named("tickerSymbol")
        public var tickerSymbol: String?

        public init(marketIdentifier: String? = nil, stockNumber: String? = nil, tickerSymbol: String? = nil) {
            self.marketIdentifier = marketIdentifier
            self.stockNumber = stockNumber
            self.tickerSymbol = tickerSymbol
        }
    }
}
