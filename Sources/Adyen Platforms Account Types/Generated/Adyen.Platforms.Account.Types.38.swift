import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatoryContact: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Platforms.Account.ViasAddress?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("jobTitle")
        public var jobTitle: String?
        public var name: Adyen.Platforms.Account.ViasName?
        @Named("personalData")
        public var personalData: Adyen.Platforms.Account.ViasPersonalData?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber?
        @Named("signatoryCode")
        public var signatoryCode: String?
        @Named("signatoryReference")
        public var signatoryReference: String?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Platforms.Account.ViasAddress? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            jobTitle: String? = nil,
            name: Adyen.Platforms.Account.ViasName? = nil,
            personalData: Adyen.Platforms.Account.ViasPersonalData? = nil,
            phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber? = nil,
            signatoryCode: String? = nil,
            signatoryReference: String? = nil,
            webAddress: String? = nil
        ) {
            self.address = address
            self.email = email
            self.fullPhoneNumber = fullPhoneNumber
            self.jobTitle = jobTitle
            self.name = name
            self.personalData = personalData
            self.phoneNumber = phoneNumber
            self.signatoryCode = signatoryCode
            self.signatoryReference = signatoryReference
            self.webAddress = webAddress
        }
    }
}
