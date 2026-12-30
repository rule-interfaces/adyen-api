import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Leg: Hashable, Sendable, JSON.Coded {
        @Named("arrivalAirportCode")
        public var arrivalAirportCode: String?
        @Named("basicFareCode")
        public var basicFareCode: String?
        @Named("carrierCode")
        public var carrierCode: String?
        @Named("departureAirportCode")
        public var departureAirportCode: String?
        @Named("departureDate")
        public var departureDate: String?
        @Named("flightNumber")
        public var flightNumber: String?

        public init(
            arrivalAirportCode: String? = nil,
            basicFareCode: String? = nil,
            carrierCode: String? = nil,
            departureAirportCode: String? = nil,
            departureDate: String? = nil,
            flightNumber: String? = nil
        ) {
            self.arrivalAirportCode = arrivalAirportCode
            self.basicFareCode = basicFareCode
            self.carrierCode = carrierCode
            self.departureAirportCode = departureAirportCode
            self.departureDate = departureDate
            self.flightNumber = flightNumber
        }
    }
}
