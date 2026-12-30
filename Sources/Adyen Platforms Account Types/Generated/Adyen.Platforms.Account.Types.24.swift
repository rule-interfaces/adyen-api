import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndividualDetails: Hashable, Sendable, JSON.Coded {
        public var name: Adyen.Platforms.Account.ViasName?
        @Named("personalData")
        public var personalData: Adyen.Platforms.Account.ViasPersonalData?

        public init(name: Adyen.Platforms.Account.ViasName? = nil, personalData: Adyen.Platforms.Account.ViasPersonalData? = nil) {
            self.name = name
            self.personalData = personalData
        }
    }
}
