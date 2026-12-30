import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalculatePciStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("signingRequired")
        public var signingRequired: Bool?

        public init(signingRequired: Bool? = nil) {
            self.signingRequired = signingRequired
        }
    }
}
