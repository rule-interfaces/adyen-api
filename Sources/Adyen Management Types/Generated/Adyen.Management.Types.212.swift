public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociatedPaymentMethod: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var type: String

        public init(enabled: Bool, id: String, type: String) {
            self.enabled = enabled
            self.id = id
            self.type = type
        }
    }
}
