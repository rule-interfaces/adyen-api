public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentReference: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var description: String?
        @Named("fileName")
        public var fileName: String?
        public var id: String?
        @Named("modificationDate")
        public var modificationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pages: [Adyen.Legal.Entity.DocumentPage]?
        public var type: String?

        public init(
            active: Bool? = nil,
            description: String? = nil,
            fileName: String? = nil,
            id: String? = nil,
            modificationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pages: [Adyen.Legal.Entity.DocumentPage]? = nil,
            type: String? = nil
        ) {
            self.active = active
            self.description = description
            self.fileName = fileName
            self.id = id
            self.modificationDate = modificationDate
            self.pages = pages
            self.type = type
        }
    }
}
