import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Airline: Hashable, Sendable, JSON.Coded {
        public var legs: [Adyen.Transfers.Leg]?
        @Named("ticketNumber")
        public var ticketNumber: String?

        public init(legs: [Adyen.Transfers.Leg]? = nil, ticketNumber: String? = nil) {
            self.legs = legs
            self.ticketNumber = ticketNumber
        }
    }
}
