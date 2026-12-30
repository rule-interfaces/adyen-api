import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenDetails: Hashable, Sendable, JSON.Coded {
        @Named("tokenData")
        public var tokenData: [String: String]?
        @Named("tokenDataType")
        public var tokenDataType: String?

        public init(tokenData: [String: String]? = nil, tokenDataType: String? = nil) {
            self.tokenData = tokenData
            self.tokenDataType = tokenDataType
        }
    }
}
