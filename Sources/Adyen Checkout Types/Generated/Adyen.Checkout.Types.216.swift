public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Leg: Hashable, Sendable, JSON.Coded {
        @Named("carrierCode")
        public var carrierCode: String?
        @Named("classOfTravel")
        public var classOfTravel: String?
        @Named("dateOfTravel")
        public var dateOfTravel: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("departureAirportCode")
        public var departureAirportCode: String?
        @Named("departureTax")
        public var departureTax: Int64?
        @Named("destinationAirportCode")
        public var destinationAirportCode: String?
        @Named("fareBasisCode")
        public var fareBasisCode: String?
        @Named("flightNumber")
        public var flightNumber: String?
        @Named("stopOverCode")
        public var stopOverCode: String?

        public init(
            carrierCode: String? = nil,
            classOfTravel: String? = nil,
            dateOfTravel: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            departureAirportCode: String? = nil,
            departureTax: Int64? = nil,
            destinationAirportCode: String? = nil,
            fareBasisCode: String? = nil,
            flightNumber: String? = nil,
            stopOverCode: String? = nil
        ) {
            self.carrierCode = carrierCode
            self.classOfTravel = classOfTravel
            self.dateOfTravel = dateOfTravel
            self.departureAirportCode = departureAirportCode
            self.departureTax = departureTax
            self.destinationAirportCode = destinationAirportCode
            self.fareBasisCode = fareBasisCode
            self.flightNumber = flightNumber
            self.stopOverCode = stopOverCode
        }
    }
}
