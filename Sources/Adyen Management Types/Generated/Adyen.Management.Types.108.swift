import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPalInfo: Hashable, Sendable, JSON.Coded {
        @Named("payerId")
        public var payerId: String
        public var subject: String
        @Named("directCapture")
        public var directCapture: Bool?

        public init(payerId: String, subject: String, directCapture: Bool? = nil) {
            self.payerId = payerId
            self.subject = subject
            self.directCapture = directCapture
        }
    }
}
