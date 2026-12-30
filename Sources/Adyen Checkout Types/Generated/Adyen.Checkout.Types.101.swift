import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PseDetails: Hashable, Sendable, JSON.Coded {
        public var bank: String
        @Named("clientType")
        public var clientType: String
        public var identification: String
        @Named("identificationType")
        public var identificationType: String
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?
        public var type: String?

        public init(bank: String, clientType: String, identification: String, identificationType: String, checkoutAttemptId: String? = nil, sdkData: String? = nil, type: String? = nil) {
            self.bank = bank
            self.clientType = clientType
            self.identification = identification
            self.identificationType = identificationType
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
            self.type = type
        }
    }
}
