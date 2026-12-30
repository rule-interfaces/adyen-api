public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeAsset: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var type: String
        public var url: String

        public init(model: String, type: String, url: String) {
            self.model = model
            self.type = type
            self.url = url
        }
    }
}
