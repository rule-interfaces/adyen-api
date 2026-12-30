import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreDetailResponse: Hashable, Sendable, JSON.Coded {
        @Named("pspReference")
        public var pspReference: String
        @Named("recurringDetailReference")
        public var recurringDetailReference: String
        @Named("resultCode")
        public var resultCode: String
        @Named("additionalData")
        public var additionalData: [String: String]?

        public init(pspReference: String, recurringDetailReference: String, resultCode: String, additionalData: [String: String]? = nil) {
            self.pspReference = pspReference
            self.recurringDetailReference = recurringDetailReference
            self.resultCode = resultCode
            self.additionalData = additionalData
        }
    }
}
