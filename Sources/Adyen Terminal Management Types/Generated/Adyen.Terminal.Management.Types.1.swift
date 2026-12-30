public import JSON
public import JSON_Macros

extension Adyen.Terminal.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignTerminalsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [String: String]

        public init(results: [String: String]) {
            self.results = results
        }
    }
}
