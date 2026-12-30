import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViasPersonalData: Hashable, Sendable, JSON.Coded {
        @Named("dateOfBirth")
        public var dateOfBirth: String?
        @Named("documentData")
        public var documentData: [Adyen.Webhooks.Platforms.PersonalDocumentData]?
        public var nationality: String?

        public init(dateOfBirth: String? = nil, documentData: [Adyen.Webhooks.Platforms.PersonalDocumentData]? = nil, nationality: String? = nil) {
            self.dateOfBirth = dateOfBirth
            self.documentData = documentData
            self.nationality = nationality
        }
    }
}
