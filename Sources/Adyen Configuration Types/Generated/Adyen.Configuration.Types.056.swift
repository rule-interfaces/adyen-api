import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterSCAResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        @Named("sdkInput")
        public var sdkInput: String?
        public var success: Bool?

        public init(id: String? = nil, paymentInstrumentId: String? = nil, sdkInput: String? = nil, success: Bool? = nil) {
            self.id = id
            self.paymentInstrumentId = paymentInstrumentId
            self.sdkInput = sdkInput
            self.success = success
        }
    }
}
