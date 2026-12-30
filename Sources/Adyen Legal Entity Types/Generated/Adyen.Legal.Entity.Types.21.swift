import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Individual: Hashable, Sendable, JSON.Coded {
        public var name: Adyen.Legal.Entity.Name
        @Named("residentialAddress")
        public var residentialAddress: Adyen.Legal.Entity.Address
        @Named("birthData")
        public var birthData: Adyen.Legal.Entity.BirthData?
        public var email: String?
        @Named("identificationData")
        public var identificationData: Adyen.Legal.Entity.IdentificationData?
        public var nationality: String?
        public var phone: Adyen.Legal.Entity.PhoneNumber?
        public var support: Adyen.Legal.Entity.Support?
        @Named("taxInformation")
        public var taxInformation: [Adyen.Legal.Entity.TaxInformation]?
        @Named("webData")
        public var webData: Adyen.Legal.Entity.WebData?

        public init(
            name: Adyen.Legal.Entity.Name,
            residentialAddress: Adyen.Legal.Entity.Address,
            birthData: Adyen.Legal.Entity.BirthData? = nil,
            email: String? = nil,
            identificationData: Adyen.Legal.Entity.IdentificationData? = nil,
            nationality: String? = nil,
            phone: Adyen.Legal.Entity.PhoneNumber? = nil,
            support: Adyen.Legal.Entity.Support? = nil,
            taxInformation: [Adyen.Legal.Entity.TaxInformation]? = nil,
            webData: Adyen.Legal.Entity.WebData? = nil
        ) {
            self.name = name
            self.residentialAddress = residentialAddress
            self.birthData = birthData
            self.email = email
            self.identificationData = identificationData
            self.nationality = nationality
            self.phone = phone
            self.support = support
            self.taxInformation = taxInformation
            self.webData = webData
        }
    }
}
