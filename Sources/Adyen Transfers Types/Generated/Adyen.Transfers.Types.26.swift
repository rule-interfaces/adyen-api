import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        @Named("cardHolder")
        public var cardHolder: Adyen.Transfers.PartyIdentification
        @Named("cardIdentification")
        public var cardIdentification: Adyen.Transfers.CardIdentification

        public init(cardHolder: Adyen.Transfers.PartyIdentification, cardIdentification: Adyen.Transfers.CardIdentification) {
            self.cardHolder = cardHolder
            self.cardIdentification = cardIdentification
        }
    }
}
