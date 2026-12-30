public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitConfigurationList: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.SplitConfiguration]?

        public init(data: [Adyen.Management.SplitConfiguration]? = nil) {
            self.data = data
        }
    }
}
