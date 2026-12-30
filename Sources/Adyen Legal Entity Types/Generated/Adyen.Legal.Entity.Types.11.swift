import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PciSigningResponse: Hashable, Sendable, JSON.Coded {
        @Named("pciQuestionnaireIds")
        public var pciQuestionnaireIds: [String]?
        @Named("signedBy")
        public var signedBy: String?

        public init(pciQuestionnaireIds: [String]? = nil, signedBy: String? = nil) {
            self.pciQuestionnaireIds = pciQuestionnaireIds
            self.signedBy = signedBy
        }
    }
}
