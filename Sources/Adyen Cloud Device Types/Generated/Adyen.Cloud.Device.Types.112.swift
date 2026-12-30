import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UTMCoordinates: Hashable, Sendable, JSON.Coded {
        @Named("UTMZone")
        public var utmZone: String
        @Named("UTMEastward")
        public var utmEastward: String
        @Named("UTMNorthward")
        public var utmNorthward: String

        public init(utmZone: String, utmEastward: String, utmNorthward: String) {
            self.utmZone = utmZone
            self.utmEastward = utmEastward
            self.utmNorthward = utmNorthward
        }
    }
}
