public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalProductsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.TerminalProduct]?

        public init(data: [Adyen.Management.TerminalProduct]? = nil) {
            self.data = data
        }
    }
}
