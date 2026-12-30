public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterSCAFinalResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?

        public init(success: Bool? = nil) {
            self.success = success
        }
    }
}
