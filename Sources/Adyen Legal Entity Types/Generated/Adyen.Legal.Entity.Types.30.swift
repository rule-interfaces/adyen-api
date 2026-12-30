import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnboardingLinkSettings: Hashable, Sendable, JSON.Coded {
        @Named("acceptedCountries")
        public var acceptedCountries: [String]?
        @Named("allowBankAccountFormatSelection")
        public var allowBankAccountFormatSelection: Bool?
        @Named("allowDebugUi")
        public var allowDebugUi: Bool?
        @Named("allowIntraRegionCrossBorderPayout")
        public var allowIntraRegionCrossBorderPayout: Bool?
        @Named("changeLegalEntityType")
        public var changeLegalEntityType: Bool?
        @Named("editPrefilledCountry")
        public var editPrefilledCountry: Bool?
        @Named("enforceLegalAge")
        public var enforceLegalAge: Bool?
        @Named("hideOnboardingIntroductionIndividual")
        public var hideOnboardingIntroductionIndividual: Bool?
        @Named("hideOnboardingIntroductionOrganization")
        public var hideOnboardingIntroductionOrganization: Bool?
        @Named("hideOnboardingIntroductionSoleProprietor")
        public var hideOnboardingIntroductionSoleProprietor: Bool?
        @Named("hideOnboardingIntroductionTrust")
        public var hideOnboardingIntroductionTrust: Bool?
        @Named("instantBankVerification")
        public var instantBankVerification: Bool?
        @Named("requirePciSignEcomMoto")
        public var requirePciSignEcomMoto: Bool?
        @Named("requirePciSignEcommerce")
        public var requirePciSignEcommerce: Bool?
        @Named("requirePciSignPos")
        public var requirePciSignPos: Bool?
        @Named("requirePciSignPosMoto")
        public var requirePciSignPosMoto: Bool?
        @Named("transferInstrumentLimit")
        public var transferInstrumentLimit: Int32?

        public init(
            acceptedCountries: [String]? = nil,
            allowBankAccountFormatSelection: Bool? = nil,
            allowDebugUi: Bool? = nil,
            allowIntraRegionCrossBorderPayout: Bool? = nil,
            changeLegalEntityType: Bool? = nil,
            editPrefilledCountry: Bool? = nil,
            enforceLegalAge: Bool? = nil,
            hideOnboardingIntroductionIndividual: Bool? = nil,
            hideOnboardingIntroductionOrganization: Bool? = nil,
            hideOnboardingIntroductionSoleProprietor: Bool? = nil,
            hideOnboardingIntroductionTrust: Bool? = nil,
            instantBankVerification: Bool? = nil,
            requirePciSignEcomMoto: Bool? = nil,
            requirePciSignEcommerce: Bool? = nil,
            requirePciSignPos: Bool? = nil,
            requirePciSignPosMoto: Bool? = nil,
            transferInstrumentLimit: Int32? = nil
        ) {
            self.acceptedCountries = acceptedCountries
            self.allowBankAccountFormatSelection = allowBankAccountFormatSelection
            self.allowDebugUi = allowDebugUi
            self.allowIntraRegionCrossBorderPayout = allowIntraRegionCrossBorderPayout
            self.changeLegalEntityType = changeLegalEntityType
            self.editPrefilledCountry = editPrefilledCountry
            self.enforceLegalAge = enforceLegalAge
            self.hideOnboardingIntroductionIndividual = hideOnboardingIntroductionIndividual
            self.hideOnboardingIntroductionOrganization = hideOnboardingIntroductionOrganization
            self.hideOnboardingIntroductionSoleProprietor = hideOnboardingIntroductionSoleProprietor
            self.hideOnboardingIntroductionTrust = hideOnboardingIntroductionTrust
            self.instantBankVerification = instantBankVerification
            self.requirePciSignEcomMoto = requirePciSignEcomMoto
            self.requirePciSignEcommerce = requirePciSignEcommerce
            self.requirePciSignPos = requirePciSignPos
            self.requirePciSignPosMoto = requirePciSignPosMoto
            self.transferInstrumentLimit = transferInstrumentLimit
        }
    }
}
