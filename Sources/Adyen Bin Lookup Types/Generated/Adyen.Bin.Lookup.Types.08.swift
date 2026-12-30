import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Bin.Lookup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DSPublicKeyDetail: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        @Named("directoryServerId")
        public var directoryServerId: String?
        @Named("fromSDKVersion")
        public var fromSdkVersion: String?
        @Named("publicKey")
        public var publicKey: IETF.RFC.`4648`.Base64.Bytes?
        @Named("rootCertificates")
        public var rootCertificates: String?

        public init(brand: String? = nil, directoryServerId: String? = nil, fromSdkVersion: String? = nil, publicKey: IETF.RFC.`4648`.Base64.Bytes? = nil, rootCertificates: String? = nil) {
            self.brand = brand
            self.directoryServerId = directoryServerId
            self.fromSdkVersion = fromSdkVersion
            self.publicKey = publicKey
            self.rootCertificates = rootCertificates
        }
    }
}
