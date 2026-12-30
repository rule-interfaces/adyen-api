import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geolocation: Hashable, Sendable, JSON.Coded {
        @Named("GeographicCoordinates")
        public var geographicCoordinates: Adyen.Cloud.Device.GeographicCoordinates?
        @Named("UTMCoordinates")
        public var utmCoordinates: Adyen.Cloud.Device.UTMCoordinates?

        public init(geographicCoordinates: Adyen.Cloud.Device.GeographicCoordinates? = nil, utmCoordinates: Adyen.Cloud.Device.UTMCoordinates? = nil) {
            self.geographicCoordinates = geographicCoordinates
            self.utmCoordinates = utmCoordinates
        }
    }
}
