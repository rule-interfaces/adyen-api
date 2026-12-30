import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SofortResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        public var logo: String?

        public init(currencyCode: String? = nil, logo: String? = nil) {
            self.currencyCode = currencyCode
            self.logo = logo
        }
    }
}
