import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationDelegatedAuthenticationData: Hashable, Sendable, JSON.Coded {
        @Named("sdkOutput")
        public var sdkOutput: String

        public init(sdkOutput: String) {
            self.sdkOutput = sdkOutput
        }
    }
}
