public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.TerminalOrder]?

        public init(data: [Adyen.Management.TerminalOrder]? = nil) {
            self.data = data
        }
    }
}
