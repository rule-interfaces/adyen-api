public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PciDocumentInfo: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("validUntil")
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.validUntil = validUntil
        }
    }
}
