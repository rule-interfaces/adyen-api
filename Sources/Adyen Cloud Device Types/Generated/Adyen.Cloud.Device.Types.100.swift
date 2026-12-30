import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapturedSignature: Hashable, Sendable, JSON.Coded {
        @Named("AreaSize")
        public var areaSize: Adyen.Cloud.Device.AreaSize?
        @Named("SignaturePoint")
        public var signaturePoint: [Adyen.Cloud.Device.Point]?

        public init(areaSize: Adyen.Cloud.Device.AreaSize? = nil, signaturePoint: [Adyen.Cloud.Device.Point]? = nil) {
            self.areaSize = areaSize
            self.signaturePoint = signaturePoint
        }
    }
}
