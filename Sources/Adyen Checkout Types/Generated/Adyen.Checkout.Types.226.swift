import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Room: Hashable, Sendable, JSON.Coded {
        @Named("numberOfNights")
        public var numberOfNights: Int32?
        public var rate: Int64?

        public init(numberOfNights: Int32? = nil, rate: Int64? = nil) {
            self.numberOfNights = numberOfNights
            self.rate = rate
        }
    }
}
