import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratePciDescriptionResponse: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes?
        public var language: String?
        @Named("pciTemplateReferences")
        public var pciTemplateReferences: [String]?

        public init(content: IETF.RFC.`4648`.Base64.Bytes? = nil, language: String? = nil, pciTemplateReferences: [String]? = nil) {
            self.content = content
            self.language = language
            self.pciTemplateReferences = pciTemplateReferences
        }
    }
}
