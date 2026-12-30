import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudCheckResult: Hashable, Sendable, JSON.Coded {
        @Named("accountScore")
        public var accountScore: Int32
        @Named("checkId")
        public var checkId: Int32
        public var name: String

        public init(accountScore: Int32, checkId: Int32, name: String) {
            self.accountScore = accountScore
            self.checkId = checkId
            self.name = name
        }
    }
}
