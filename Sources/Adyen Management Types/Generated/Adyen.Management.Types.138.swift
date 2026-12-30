public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.PayoutSettings]?

        public init(data: [Adyen.Management.PayoutSettings]? = nil) {
            self.data = data
        }
    }
}
