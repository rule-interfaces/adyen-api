public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logo: Hashable, Sendable, JSON.Coded {
        public var data: String?

        public init(data: String? = nil) {
            self.data = data
        }
    }
}

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalModelsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.IdName]?

        public init(data: [Adyen.Management.IdName]? = nil) {
            self.data = data
        }
    }
}
