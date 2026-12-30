import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViasPersonalData: Hashable, Sendable, JSON.Coded {
        @Named("dateOfBirth")
        public var dateOfBirth: String?
        @Named("documentData")
        public var documentData: [Adyen.Platforms.Account.PersonalDocumentData]?
        public var nationality: String?

        public init(dateOfBirth: String? = nil, documentData: [Adyen.Platforms.Account.PersonalDocumentData]? = nil, nationality: String? = nil) {
            self.dateOfBirth = dateOfBirth
            self.documentData = documentData
            self.nationality = nationality
        }
    }
}
