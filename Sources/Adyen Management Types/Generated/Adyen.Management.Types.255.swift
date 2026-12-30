public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalShopperStatement: Hashable, Sendable, JSON.Coded {
        public var script: String
        public var value: String

        public init(script: String, value: String) {
            self.script = script
            self.value = value
        }
    }
}
