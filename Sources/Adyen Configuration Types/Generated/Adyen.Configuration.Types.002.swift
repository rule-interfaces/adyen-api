import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaxFormResponse: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes
        @Named("contentType")
        public var contentType: String?

        public init(content: IETF.RFC.`4648`.Base64.Bytes, contentType: String? = nil) {
            self.content = content
            self.contentType = contentType
        }
    }
}
