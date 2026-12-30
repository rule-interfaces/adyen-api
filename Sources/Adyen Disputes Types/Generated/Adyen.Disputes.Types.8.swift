import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefenseReason: Hashable, Sendable, JSON.Coded {
        @Named("defenseReasonCode")
        public var defenseReasonCode: String
        public var satisfied: Bool
        @Named("defenseDocumentTypes")
        public var defenseDocumentTypes: [Adyen.Disputes.DefenseDocumentType]?

        public init(defenseReasonCode: String, satisfied: Bool, defenseDocumentTypes: [Adyen.Disputes.DefenseDocumentType]? = nil) {
            self.defenseReasonCode = defenseReasonCode
            self.satisfied = satisfied
            self.defenseDocumentTypes = defenseDocumentTypes
        }
    }
}
