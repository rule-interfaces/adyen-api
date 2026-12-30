import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeServiceResult: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        @Named("errorMessage")
        public var errorMessage: String?

        public init(success: Bool, errorMessage: String? = nil) {
            self.success = success
            self.errorMessage = errorMessage
        }
    }
}
