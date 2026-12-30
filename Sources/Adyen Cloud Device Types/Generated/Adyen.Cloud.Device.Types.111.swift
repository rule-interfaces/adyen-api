import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeographicCoordinates: Hashable, Sendable, JSON.Coded {
        @Named("Latitude")
        public var latitude: String
        @Named("Longitude")
        public var longitude: String

        public init(latitude: String, longitude: String) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}
