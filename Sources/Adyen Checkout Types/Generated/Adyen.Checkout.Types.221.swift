import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RentalSurcharges: Hashable, Sendable, JSON.Coded {
        public var fuel: Int64?
        public var insurance: Int64?
        @Named("oneWayDropOff")
        public var oneWayDropOff: Int64?

        public init(fuel: Int64? = nil, insurance: Int64? = nil, oneWayDropOff: Int64? = nil) {
            self.fuel = fuel
            self.insurance = insurance
            self.oneWayDropOff = oneWayDropOff
        }
    }
}
