public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passenger: Hashable, Sendable, JSON.Coded {
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("travellerType")
        public var travellerType: String?

        public init(dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, firstName: String? = nil, lastName: String? = nil, phoneNumber: String? = nil, travellerType: String? = nil) {
            self.dateOfBirth = dateOfBirth
            self.firstName = firstName
            self.lastName = lastName
            self.phoneNumber = phoneNumber
            self.travellerType = travellerType
        }
    }
}
