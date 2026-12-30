import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedPaymentInstrumentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("hasNext")
        public var hasNext: Bool
        @Named("hasPrevious")
        public var hasPrevious: Bool
        @Named("paymentInstruments")
        public var paymentInstruments: [Adyen.Configuration.PaymentInstrument]

        public init(hasNext: Bool, hasPrevious: Bool, paymentInstruments: [Adyen.Configuration.PaymentInstrument]) {
            self.hasNext = hasNext
            self.hasPrevious = hasPrevious
            self.paymentInstruments = paymentInstruments
        }
    }
}
