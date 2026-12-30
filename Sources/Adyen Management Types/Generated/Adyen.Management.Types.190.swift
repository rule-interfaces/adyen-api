import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        @Named("authType")
        public var authType: String
        @Named("bssType")
        public var bssType: String
        public var ssid: String
        public var wsec: String
        @Named("autoWifi")
        public var autoWifi: Bool?
        public var channel: Int32?
        @Named("defaultProfile")
        public var defaultProfile: Bool?
        @Named("domainSuffix")
        public var domainSuffix: String?
        public var eap: String?
        @Named("eapCaCert")
        public var eapCaCert: Adyen.Management.File?
        @Named("eapClientCert")
        public var eapClientCert: Adyen.Management.File?
        @Named("eapClientKey")
        public var eapClientKey: Adyen.Management.File?
        @Named("eapClientPwd")
        public var eapClientPwd: String?
        @Named("eapIdentity")
        public var eapIdentity: String?
        @Named("eapIntermediateCert")
        public var eapIntermediateCert: Adyen.Management.File?
        @Named("eapPwd")
        public var eapPwd: String?
        @Named("hiddenSsid")
        public var hiddenSsid: Bool?
        public var name: String?
        public var psk: String?

        public init(
            authType: String,
            bssType: String,
            ssid: String,
            wsec: String,
            autoWifi: Bool? = nil,
            channel: Int32? = nil,
            defaultProfile: Bool? = nil,
            domainSuffix: String? = nil,
            eap: String? = nil,
            eapCaCert: Adyen.Management.File? = nil,
            eapClientCert: Adyen.Management.File? = nil,
            eapClientKey: Adyen.Management.File? = nil,
            eapClientPwd: String? = nil,
            eapIdentity: String? = nil,
            eapIntermediateCert: Adyen.Management.File? = nil,
            eapPwd: String? = nil,
            hiddenSsid: Bool? = nil,
            name: String? = nil,
            psk: String? = nil
        ) {
            self.authType = authType
            self.bssType = bssType
            self.ssid = ssid
            self.wsec = wsec
            self.autoWifi = autoWifi
            self.channel = channel
            self.defaultProfile = defaultProfile
            self.domainSuffix = domainSuffix
            self.eap = eap
            self.eapCaCert = eapCaCert
            self.eapClientCert = eapClientCert
            self.eapClientKey = eapClientKey
            self.eapClientPwd = eapClientPwd
            self.eapIdentity = eapIdentity
            self.eapIntermediateCert = eapIntermediateCert
            self.eapPwd = eapPwd
            self.hiddenSsid = hiddenSsid
            self.name = name
            self.psk = psk
        }
    }
}
