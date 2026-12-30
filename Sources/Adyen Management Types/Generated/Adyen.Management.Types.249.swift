public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwintResponseInfo: Hashable, Sendable, JSON.Coded {
        public var logo: String?

        public init(logo: String? = nil) {
            self.logo = logo
        }
    }
}
