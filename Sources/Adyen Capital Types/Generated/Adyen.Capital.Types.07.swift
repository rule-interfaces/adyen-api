public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disbursements: Hashable, Sendable, JSON.Coded {
        public var disbursements: [Adyen.Capital.Disbursement]

        public init(disbursements: [Adyen.Capital.Disbursement]) {
            self.disbursements = disbursements
        }
    }
}
