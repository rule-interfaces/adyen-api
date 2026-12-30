import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes
        @Named("contentType")
        public var contentType: String?
        public var filename: String?
        @Named("pageName")
        public var pageName: String?
        @Named("pageType")
        public var pageType: String?

        public init(content: IETF.RFC.`4648`.Base64.Bytes, contentType: String? = nil, filename: String? = nil, pageName: String? = nil, pageType: String? = nil) {
            self.content = content
            self.contentType = contentType
            self.filename = filename
            self.pageName = pageName
            self.pageType = pageType
        }
    }
}
