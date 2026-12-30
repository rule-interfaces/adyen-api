import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSessionPatchSessionResponse: Hashable, Sendable, JSON.Coded {
        @Named("sessionData")
        public var sessionData: String?

        public init(sessionData: String? = nil) {
            self.sessionData = sessionData
        }
    }
}
