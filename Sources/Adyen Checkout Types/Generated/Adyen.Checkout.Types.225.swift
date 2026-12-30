import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folio: Hashable, Sendable, JSON.Coded {
        @Named("cashAdvances")
        public var cashAdvances: Int64?
        public var number: String?

        public init(cashAdvances: Int64? = nil, number: String? = nil) {
            self.cashAdvances = cashAdvances
            self.number = number
        }
    }
}
