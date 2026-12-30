import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearpayInfo: Hashable, Sendable, JSON.Coded {
        @Named("supportUrl")
        public var supportUrl: String

        public init(supportUrl: String) {
            self.supportUrl = supportUrl
        }
    }
}
