import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreDetailAndSubmitResponse: Hashable, Sendable, JSON.Coded {
        @Named("pspReference")
        public var pspReference: String
        @Named("resultCode")
        public var resultCode: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("refusalReason")
        public var refusalReason: String?

        public init(pspReference: String, resultCode: String, additionalData: [String: String]? = nil, refusalReason: String? = nil) {
            self.pspReference = pspReference
            self.resultCode = resultCode
            self.additionalData = additionalData
            self.refusalReason = refusalReason
        }
    }
}
