import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        @Named("actionCode")
        public var actionCode: String
        public var resolved: Bool

        public init(actionCode: String, resolved: Bool) {
            self.actionCode = actionCode
            self.resolved = resolved
        }
    }
}
