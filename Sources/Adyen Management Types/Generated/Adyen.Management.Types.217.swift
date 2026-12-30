import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearpayResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("supportUrl")
        public var supportUrl: String?

        public init(supportUrl: String? = nil) {
            self.supportUrl = supportUrl
        }
    }
}
