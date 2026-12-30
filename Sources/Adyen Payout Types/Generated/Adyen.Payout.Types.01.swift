import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifyResponse: Hashable, Sendable, JSON.Coded {
        @Named("pspReference")
        public var pspReference: String
        public var response: String
        @Named("additionalData")
        public var additionalData: [String: String]?

        public init(pspReference: String, response: String, additionalData: [String: String]? = nil) {
            self.pspReference = pspReference
            self.response = response
            self.additionalData = additionalData
        }
    }
}
