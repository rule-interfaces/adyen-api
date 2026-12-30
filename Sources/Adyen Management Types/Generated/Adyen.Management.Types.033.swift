import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Moto: Hashable, Sendable, JSON.Coded {
        @Named("enableMoto")
        public var enableMoto: Bool?
        @Named("maxAmount")
        public var maxAmount: Int32?

        public init(enableMoto: Bool? = nil, maxAmount: Int32? = nil) {
            self.enableMoto = enableMoto
            self.maxAmount = maxAmount
        }
    }
}
