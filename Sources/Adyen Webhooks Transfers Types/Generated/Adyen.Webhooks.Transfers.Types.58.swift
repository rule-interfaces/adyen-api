import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Airline: Hashable, Sendable, JSON.Coded {
        public var legs: [Adyen.Webhooks.Transfers.Leg]?
        @Named("ticketNumber")
        public var ticketNumber: String?

        public init(legs: [Adyen.Webhooks.Transfers.Leg]? = nil, ticketNumber: String? = nil) {
            self.legs = legs
            self.ticketNumber = ticketNumber
        }
    }
}
