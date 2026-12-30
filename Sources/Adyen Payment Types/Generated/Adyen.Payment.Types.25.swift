import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDS2ResultResponse: Hashable, Sendable, JSON.Coded {
        @Named("threeDS2Result")
        public var threeDs2Result: Adyen.Payment.ThreeDS2Result?

        public init(threeDs2Result: Adyen.Payment.ThreeDS2Result? = nil) {
            self.threeDs2Result = threeDs2Result
        }
    }
}
