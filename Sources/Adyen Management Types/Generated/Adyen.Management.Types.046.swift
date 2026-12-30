import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Surcharge: Hashable, Sendable, JSON.Coded {
        @Named("askConfirmation")
        public var askConfirmation: Bool?
        public var configurations: [Adyen.Management.Configuration]?
        @Named("disclosureOnPresentCard")
        public var disclosureOnPresentCard: Bool?
        @Named("excludeGratuityFromSurcharge")
        public var excludeGratuityFromSurcharge: Bool?

        public init(askConfirmation: Bool? = nil, configurations: [Adyen.Management.Configuration]? = nil, disclosureOnPresentCard: Bool? = nil, excludeGratuityFromSurcharge: Bool? = nil) {
            self.askConfirmation = askConfirmation
            self.configurations = configurations
            self.disclosureOnPresentCard = disclosureOnPresentCard
            self.excludeGratuityFromSurcharge = excludeGratuityFromSurcharge
        }
    }
}
