public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScores: Hashable, Sendable, JSON.Coded {
        public var mastercard: Int32?
        public var visa: Int32?

        public init(mastercard: Int32? = nil, visa: Int32? = nil) {
            self.mastercard = mastercard
            self.visa = visa
        }
    }
}
