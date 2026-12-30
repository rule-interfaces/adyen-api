import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientCertificateWithChain: Hashable, Sendable, JSON.Coded {
        @Named("caChain")
        public var caChain: [IETF.RFC.`4648`.Base64.Bytes]
        public var id: String
        public var leaf: IETF.RFC.`4648`.Base64.Bytes
        @Named("serialNumber")
        public var serialNumber: String
        @Named("subjectDN")
        public var subjectDn: String

        public init(caChain: [IETF.RFC.`4648`.Base64.Bytes], id: String, leaf: IETF.RFC.`4648`.Base64.Bytes, serialNumber: String, subjectDn: String) {
            self.caChain = caChain
            self.id = id
            self.leaf = leaf
            self.serialNumber = serialNumber
            self.subjectDn = subjectDn
        }
    }
}
