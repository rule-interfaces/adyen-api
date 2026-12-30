import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Onboarding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOnboardingUrlResponse: Hashable, Sendable, JSON.Coded {
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Onboarding.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("redirectUrl")
        public var redirectUrl: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(invalidFields: [Adyen.Platforms.Onboarding.ErrorFieldType]? = nil, pspReference: String? = nil, redirectUrl: String? = nil, resultCode: String? = nil) {
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.redirectUrl = redirectUrl
            self.resultCode = resultCode
        }
    }
}
