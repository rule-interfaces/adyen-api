import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidAppError: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: String?
        @Named("terminalModels")
        public var terminalModels: [String]?

        public init(errorCode: String? = nil, terminalModels: [String]? = nil) {
            self.errorCode = errorCode
            self.terminalModels = terminalModels
        }
    }
}
