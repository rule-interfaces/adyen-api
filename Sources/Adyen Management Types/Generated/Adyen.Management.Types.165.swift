import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UninstallAndroidCertificateDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Management.UninstallAndroidCertificateDetails.TypeValue.uninstallAndroidCertificate)
        public let type: Adyen.Management.UninstallAndroidCertificateDetails.TypeValue
        @Named("certificateId")
        public var certificateId: String?

        public init(certificateId: String? = nil) {
            self.certificateId = certificateId
            self.type = .uninstallAndroidCertificate
        }

        private init(type: Adyen.Management.UninstallAndroidCertificateDetails.TypeValue, certificateId: String?) {
            self.type = type
            self.certificateId = certificateId
        }
    }
}

extension Adyen.Management.UninstallAndroidCertificateDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Management.UninstallAndroidCertificateDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uninstallAndroidCertificate = "UninstallAndroidCertificate"
    }
}
