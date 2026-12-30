public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountIdentifiers: Hashable, Sendable, JSON.Coded {
        public var ach: Adyen.Open.Banking.ACHAccountIdentifier?
        public var bacs: Adyen.Open.Banking.BACSAccountIdentifier?
        public var bsb: Adyen.Open.Banking.BSBAccountIdentifier?
        public var eft: Adyen.Open.Banking.EFTAccountIdentifier?
        public var iban: Adyen.Open.Banking.IBANAccountIdentifier?
        public var rix: Adyen.Open.Banking.RIXAccountIdentifier?

        public init(
            ach: Adyen.Open.Banking.ACHAccountIdentifier? = nil,
            bacs: Adyen.Open.Banking.BACSAccountIdentifier? = nil,
            bsb: Adyen.Open.Banking.BSBAccountIdentifier? = nil,
            eft: Adyen.Open.Banking.EFTAccountIdentifier? = nil,
            iban: Adyen.Open.Banking.IBANAccountIdentifier? = nil,
            rix: Adyen.Open.Banking.RIXAccountIdentifier? = nil
        ) {
            self.ach = ach
            self.bacs = bacs
            self.bsb = bsb
            self.eft = eft
            self.iban = iban
            self.rix = rix
        }
    }
}
