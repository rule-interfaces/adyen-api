import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        @Named("cardHolder")
        public var cardHolder: Adyen.Webhooks.Transfers.PartyIdentification
        @Named("cardIdentification")
        public var cardIdentification: Adyen.Webhooks.Transfers.CardIdentification

        public init(cardHolder: Adyen.Webhooks.Transfers.PartyIdentification, cardIdentification: Adyen.Webhooks.Transfers.CardIdentification) {
            self.cardHolder = cardHolder
            self.cardIdentification = cardIdentification
        }
    }
}
