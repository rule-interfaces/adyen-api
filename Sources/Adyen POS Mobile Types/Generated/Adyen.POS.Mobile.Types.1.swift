import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.POS.Mobile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSessionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("installationId")
        public var installationId: String?
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("sdkData")
        public var sdkData: String?
        public var store: String?

        public init(id: String? = nil, installationId: String? = nil, merchantAccount: String? = nil, sdkData: String? = nil, store: String? = nil) {
            self.id = id
            self.installationId = installationId
            self.merchantAccount = merchantAccount
            self.sdkData = sdkData
            self.store = store
        }
    }
}
