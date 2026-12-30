import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffirmResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("publicApiKey")
        public var publicApiKey: String?

        public init(publicApiKey: String? = nil) {
            self.publicApiKey = publicApiKey
        }
    }
}
