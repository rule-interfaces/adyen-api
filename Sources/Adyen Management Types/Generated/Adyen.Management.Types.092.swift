import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BcmcInfo: Hashable, Sendable, JSON.Coded {
        @Named("enableBcmcMobile")
        public var enableBcmcMobile: Bool?

        public init(enableBcmcMobile: Bool? = nil) {
            self.enableBcmcMobile = enableBcmcMobile
        }
    }
}
