import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.A2A {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileRegistrationResponse: Hashable, Sendable, JSON.Coded {
        @Named("redirectUrl")
        public var redirectUrl: Adyen.A2A.Href?

        public init(redirectUrl: Adyen.A2A.Href? = nil) {
            self.redirectUrl = redirectUrl
        }
    }
}
