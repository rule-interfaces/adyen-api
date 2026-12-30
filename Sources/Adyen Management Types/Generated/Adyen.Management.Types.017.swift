public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExternalTerminalActionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.ExternalTerminalAction]?

        public init(data: [Adyen.Management.ExternalTerminalAction]? = nil) {
            self.data = data
        }
    }
}
