import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationResultResponse: Hashable, Sendable, JSON.Coded {
        @Named("threeDS1Result")
        public var threeDs1Result: Adyen.Payment.ThreeDS1Result?
        @Named("threeDS2Result")
        public var threeDs2Result: Adyen.Payment.ThreeDS2Result?

        public init(threeDs1Result: Adyen.Payment.ThreeDS1Result? = nil, threeDs2Result: Adyen.Payment.ThreeDS2Result? = nil) {
            self.threeDs1Result = threeDs1Result
            self.threeDs2Result = threeDs2Result
        }
    }
}
