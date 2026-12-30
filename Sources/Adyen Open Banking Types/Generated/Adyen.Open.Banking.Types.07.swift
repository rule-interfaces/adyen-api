import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        @Named("logoURL")
        public var logoUrl: String
        public var name: String

        public init(logoUrl: String, name: String) {
            self.logoUrl = logoUrl
            self.name = name
        }
    }
}
