public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Airline: Hashable, Sendable, JSON.Coded {
        @Named("passengerName")
        public var passengerName: String
        public var agency: Adyen.Checkout.Agency?
        @Named("boardingFee")
        public var boardingFee: Int64?
        public var code: String?
        @Named("computerizedReservationSystem")
        public var computerizedReservationSystem: String?
        @Named("customerReferenceNumber")
        public var customerReferenceNumber: String?
        @Named("designatorCode")
        public var designatorCode: String?
        @Named("documentType")
        public var documentType: String?
        @Named("flightDate")
        public var flightDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var legs: [Adyen.Checkout.Leg]?
        public var passengers: [Adyen.Checkout.Passenger]?
        public var ticket: Adyen.Checkout.Ticket?
        @Named("travelAgency")
        public var travelAgency: Adyen.Checkout.TravelAgency?

        public init(
            passengerName: String,
            agency: Adyen.Checkout.Agency? = nil,
            boardingFee: Int64? = nil,
            code: String? = nil,
            computerizedReservationSystem: String? = nil,
            customerReferenceNumber: String? = nil,
            designatorCode: String? = nil,
            documentType: String? = nil,
            flightDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            legs: [Adyen.Checkout.Leg]? = nil,
            passengers: [Adyen.Checkout.Passenger]? = nil,
            ticket: Adyen.Checkout.Ticket? = nil,
            travelAgency: Adyen.Checkout.TravelAgency? = nil
        ) {
            self.passengerName = passengerName
            self.agency = agency
            self.boardingFee = boardingFee
            self.code = code
            self.computerizedReservationSystem = computerizedReservationSystem
            self.customerReferenceNumber = customerReferenceNumber
            self.designatorCode = designatorCode
            self.documentType = documentType
            self.flightDate = flightDate
            self.legs = legs
            self.passengers = passengers
            self.ticket = ticket
            self.travelAgency = travelAgency
        }
    }
}
