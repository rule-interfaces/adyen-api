public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidCertificate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        public var `extension`: String?
        public var name: String?
        @Named("notAfter")
        public var notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("notBefore")
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?

        public init(
            id: String,
            description: String? = nil,
            extension: String? = nil,
            name: String? = nil,
            notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil
        ) {
            self.id = id
            self.description = description
            self.`extension` = `extension`
            self.name = name
            self.notAfter = notAfter
            self.notBefore = notBefore
            self.status = status
        }
    }
}
