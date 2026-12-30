import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallAndroidCertificateDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Management.InstallAndroidCertificateDetails.TypeValue.installAndroidCertificate)
        public let type: Adyen.Management.InstallAndroidCertificateDetails.TypeValue
        @Named("certificateId")
        public var certificateId: String?

        public init(certificateId: String? = nil) {
            self.certificateId = certificateId
            self.type = .installAndroidCertificate
        }

        private init(type: Adyen.Management.InstallAndroidCertificateDetails.TypeValue, certificateId: String?) {
            self.type = type
            self.certificateId = certificateId
        }
    }
}

extension Adyen.Management.InstallAndroidCertificateDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Management.InstallAndroidCertificateDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case installAndroidCertificate = "InstallAndroidCertificate"
    }
}
