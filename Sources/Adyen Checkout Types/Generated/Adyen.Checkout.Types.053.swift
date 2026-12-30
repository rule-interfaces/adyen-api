import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnhancedSchemeData: Hashable, Sendable, JSON.Coded {
        public var airline: Adyen.Checkout.Airline?
        @Named("carRental")
        public var carRental: Adyen.Checkout.CarRental?
        public var healthcare: Adyen.Checkout.Healthcare?
        @Named("levelTwoThree")
        public var levelTwoThree: Adyen.Checkout.LevelTwoThree?
        public var lodging: Adyen.Checkout.Lodging?
        @Named("temporaryServices")
        public var temporaryServices: Adyen.Checkout.TemporaryServices?

        @inline(never)
        public init(
            airline: Adyen.Checkout.Airline? = nil,
            carRental: Adyen.Checkout.CarRental? = nil,
            healthcare: Adyen.Checkout.Healthcare? = nil,
            levelTwoThree: Adyen.Checkout.LevelTwoThree? = nil,
            lodging: Adyen.Checkout.Lodging? = nil,
            temporaryServices: Adyen.Checkout.TemporaryServices? = nil
        ) {
            self.airline = airline
            self.carRental = carRental
            self.healthcare = healthcare
            self.levelTwoThree = levelTwoThree
            self.lodging = lodging
            self.temporaryServices = temporaryServices
        }
    }
}
