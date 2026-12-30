import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefenseDocumentType: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        @Named("defenseDocumentTypeCode")
        public var defenseDocumentTypeCode: String
        @Named("requirementLevel")
        public var requirementLevel: String

        public init(available: Bool, defenseDocumentTypeCode: String, requirementLevel: String) {
            self.available = available
            self.defenseDocumentTypeCode = defenseDocumentTypeCode
            self.requirementLevel = requirementLevel
        }
    }
}
