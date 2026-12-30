import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateApiKeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String

        public init(apiKey: String) {
            self.apiKey = apiKey
        }
    }
}

extension Adyen.Management.GenerateApiKeyResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiKey": "hidden"
            ],
            displayStyle: .struct
        )
    }
}
