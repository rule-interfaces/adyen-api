import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaleSoftware: Hashable, Sendable, JSON.Coded {
        @Named("ManufacturerID")
        public var manufacturerId: String
        @Named("ApplicationName")
        public var applicationName: String
        @Named("SoftwareVersion")
        public var softwareVersion: String
        @Named("CertificationCode")
        public var certificationCode: String

        public init(manufacturerId: String, applicationName: String, softwareVersion: String, certificationCode: String) {
            self.manufacturerId = manufacturerId
            self.applicationName = applicationName
            self.softwareVersion = softwareVersion
            self.certificationCode = certificationCode
        }
    }
}
