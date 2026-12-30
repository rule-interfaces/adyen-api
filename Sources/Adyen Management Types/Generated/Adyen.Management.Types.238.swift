import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPalResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("directCapture")
        public var directCapture: Bool?
        @Named("payerId")
        public var payerId: String?
        public var subject: String?

        public init(directCapture: Bool? = nil, payerId: String? = nil, subject: String? = nil) {
            self.directCapture = directCapture
            self.payerId = payerId
            self.subject = subject
        }
    }
}
