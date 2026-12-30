import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatoryContact: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Platforms.ViasAddress?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("jobTitle")
        public var jobTitle: String?
        public var name: Adyen.Webhooks.Platforms.ViasName?
        @Named("personalData")
        public var personalData: Adyen.Webhooks.Platforms.ViasPersonalData?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber?
        @Named("signatoryCode")
        public var signatoryCode: String?
        @Named("signatoryReference")
        public var signatoryReference: String?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Webhooks.Platforms.ViasAddress? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            jobTitle: String? = nil,
            name: Adyen.Webhooks.Platforms.ViasName? = nil,
            personalData: Adyen.Webhooks.Platforms.ViasPersonalData? = nil,
            phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber? = nil,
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
