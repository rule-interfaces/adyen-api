public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwintInfo: Hashable, Sendable, JSON.Coded {
        public var logo: String

        public init(logo: String) {
            self.logo = logo
        }
    }
}
