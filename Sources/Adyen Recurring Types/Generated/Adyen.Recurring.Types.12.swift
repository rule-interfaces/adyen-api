import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermitResult: Hashable, Sendable, JSON.Coded {
        @Named("resultKey")
        public var resultKey: String?
        public var token: String?

        public init(resultKey: String? = nil, token: String? = nil) {
            self.resultKey = resultKey
            self.token = token
        }
    }
}
