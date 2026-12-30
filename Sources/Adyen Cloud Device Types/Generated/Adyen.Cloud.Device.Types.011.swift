import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiagnosisRequest: Hashable, Sendable, JSON.Coded {
        @Named("POIID")
        public var poiid: String?
        @Named("HostDiagnosisFlag")
        public var hostDiagnosisFlag: Bool?
        @Named("AcquirerID")
        public var acquirerId: [String]?

        public init(poiid: String? = nil, hostDiagnosisFlag: Bool? = nil, acquirerId: [String]? = nil) {
            self.poiid = poiid
            self.hostDiagnosisFlag = hostDiagnosisFlag
            self.acquirerId = acquirerId
        }
    }
}
