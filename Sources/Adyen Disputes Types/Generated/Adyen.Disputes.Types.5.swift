import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefenseDocument: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes
        @Named("contentType")
        public var contentType: String
        @Named("defenseDocumentTypeCode")
        public var defenseDocumentTypeCode: String

        public init(content: IETF.RFC.`4648`.Base64.Bytes, contentType: String, defenseDocumentTypeCode: String) {
            self.content = content
            self.contentType = contentType
            self.defenseDocumentTypeCode = defenseDocumentTypeCode
        }
    }
}
