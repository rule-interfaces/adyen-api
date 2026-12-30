public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayResponseInfo: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?

        public init(domains: [String]? = nil) {
            self.domains = domains
        }
    }
}
