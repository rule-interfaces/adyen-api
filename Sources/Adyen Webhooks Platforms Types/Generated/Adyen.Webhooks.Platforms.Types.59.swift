import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndividualDetails: Hashable, Sendable, JSON.Coded {
        public var name: Adyen.Webhooks.Platforms.ViasName?
        @Named("personalData")
        public var personalData: Adyen.Webhooks.Platforms.ViasPersonalData?

        public init(name: Adyen.Webhooks.Platforms.ViasName? = nil, personalData: Adyen.Webhooks.Platforms.ViasPersonalData? = nil) {
            self.name = name
            self.personalData = personalData
        }
    }
}
