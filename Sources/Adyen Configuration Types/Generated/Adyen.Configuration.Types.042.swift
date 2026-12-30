import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTokenActivationDataResponse: Hashable, Sendable, JSON.Coded {
        @Named("sdkInput")
        public var sdkInput: String?

        public init(sdkInput: String? = nil) {
            self.sdkInput = sdkInput
        }
    }
}
