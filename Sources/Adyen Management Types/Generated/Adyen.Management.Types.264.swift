public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var name: String

        public init(data: String, name: String) {
            self.data = data
            self.name = name
        }
    }
}
