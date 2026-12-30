import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRuleRestrictions: Hashable, Sendable, JSON.Coded {
        @Named("activeNetworkTokens")
        public var activeNetworkTokens: Adyen.Configuration.ActiveNetworkTokensRestriction?
        @Named("brandVariants")
        public var brandVariants: Adyen.Configuration.BrandVariantsRestriction?
        @Named("counterpartyBank")
        public var counterpartyBank: Adyen.Configuration.CounterpartyBankRestriction?
        @Named("counterpartyTypes")
        public var counterpartyTypes: Adyen.Configuration.CounterpartyTypesRestriction?
        public var countries: Adyen.Configuration.CountriesRestriction?
        @Named("dayOfWeek")
        public var dayOfWeek: Adyen.Configuration.DayOfWeekRestriction?
        @Named("differentCurrencies")
        public var differentCurrencies: Adyen.Configuration.DifferentCurrenciesRestriction?
        @Named("entryModes")
        public var entryModes: Adyen.Configuration.EntryModesRestriction?
        @Named("internationalTransaction")
        public var internationalTransaction: Adyen.Configuration.InternationalTransactionRestriction?
        @Named("matchingTransactions")
        public var matchingTransactions: Adyen.Configuration.MatchingTransactionsRestriction?
        @Named("matchingValues")
        public var matchingValues: Adyen.Configuration.MatchingValuesRestriction?
        public var mccs: Adyen.Configuration.MccsRestriction?
        @Named("merchantNames")
        public var merchantNames: Adyen.Configuration.MerchantNamesRestriction?
        public var merchants: Adyen.Configuration.MerchantsRestriction?
        @Named("processingTypes")
        public var processingTypes: Adyen.Configuration.ProcessingTypesRestriction?
        @Named("riskScores")
        public var riskScores: Adyen.Configuration.RiskScoresRestriction?
        @Named("sameAmountRestriction")
        public var sameAmountRestriction: Adyen.Configuration.SameAmountRestriction?
        @Named("sameCounterpartyRestriction")
        public var sameCounterpartyRestriction: Adyen.Configuration.SameCounterpartyRestriction?
        @Named("sourceAccountTypes")
        public var sourceAccountTypes: Adyen.Configuration.SourceAccountTypesRestriction?
        @Named("timeOfDay")
        public var timeOfDay: Adyen.Configuration.TimeOfDayRestriction?
        @Named("tokenRequestors")
        public var tokenRequestors: Adyen.Configuration.TokenRequestorsRestriction?
        @Named("totalAmount")
        public var totalAmount: Adyen.Configuration.TotalAmountRestriction?
        @Named("walletProviderAccountScore")
        public var walletProviderAccountScore: Adyen.Configuration.WalletProviderAccountScoreRestriction?
        @Named("walletProviderDeviceScore")
        public var walletProviderDeviceScore: Adyen.Configuration.WalletProviderDeviceScore?
        @Named("walletProviderDeviceType")
        public var walletProviderDeviceType: Adyen.Configuration.WalletProviderDeviceType?

        @inline(never)
        public init(
            activeNetworkTokens: Adyen.Configuration.ActiveNetworkTokensRestriction? = nil,
            brandVariants: Adyen.Configuration.BrandVariantsRestriction? = nil,
            counterpartyBank: Adyen.Configuration.CounterpartyBankRestriction? = nil,
            counterpartyTypes: Adyen.Configuration.CounterpartyTypesRestriction? = nil,
            countries: Adyen.Configuration.CountriesRestriction? = nil,
            dayOfWeek: Adyen.Configuration.DayOfWeekRestriction? = nil,
            differentCurrencies: Adyen.Configuration.DifferentCurrenciesRestriction? = nil,
            entryModes: Adyen.Configuration.EntryModesRestriction? = nil,
            internationalTransaction: Adyen.Configuration.InternationalTransactionRestriction? = nil,
            matchingTransactions: Adyen.Configuration.MatchingTransactionsRestriction? = nil,
            matchingValues: Adyen.Configuration.MatchingValuesRestriction? = nil,
            mccs: Adyen.Configuration.MccsRestriction? = nil,
            merchantNames: Adyen.Configuration.MerchantNamesRestriction? = nil,
            merchants: Adyen.Configuration.MerchantsRestriction? = nil,
            processingTypes: Adyen.Configuration.ProcessingTypesRestriction? = nil,
            riskScores: Adyen.Configuration.RiskScoresRestriction? = nil,
            sameAmountRestriction: Adyen.Configuration.SameAmountRestriction? = nil,
            sameCounterpartyRestriction: Adyen.Configuration.SameCounterpartyRestriction? = nil,
            sourceAccountTypes: Adyen.Configuration.SourceAccountTypesRestriction? = nil,
            timeOfDay: Adyen.Configuration.TimeOfDayRestriction? = nil,
            tokenRequestors: Adyen.Configuration.TokenRequestorsRestriction? = nil,
            totalAmount: Adyen.Configuration.TotalAmountRestriction? = nil,
            walletProviderAccountScore: Adyen.Configuration.WalletProviderAccountScoreRestriction? = nil,
            walletProviderDeviceScore: Adyen.Configuration.WalletProviderDeviceScore? = nil,
            walletProviderDeviceType: Adyen.Configuration.WalletProviderDeviceType? = nil
        ) {
            self.activeNetworkTokens = activeNetworkTokens
            self.brandVariants = brandVariants
            self.counterpartyBank = counterpartyBank
            self.counterpartyTypes = counterpartyTypes
            self.countries = countries
            self.dayOfWeek = dayOfWeek
            self.differentCurrencies = differentCurrencies
            self.entryModes = entryModes
            self.internationalTransaction = internationalTransaction
            self.matchingTransactions = matchingTransactions
            self.matchingValues = matchingValues
            self.mccs = mccs
            self.merchantNames = merchantNames
            self.merchants = merchants
            self.processingTypes = processingTypes
            self.riskScores = riskScores
            self.sameAmountRestriction = sameAmountRestriction
            self.sameCounterpartyRestriction = sameCounterpartyRestriction
            self.sourceAccountTypes = sourceAccountTypes
            self.timeOfDay = timeOfDay
            self.tokenRequestors = tokenRequestors
            self.totalAmount = totalAmount
            self.walletProviderAccountScore = walletProviderAccountScore
            self.walletProviderDeviceScore = walletProviderDeviceScore
            self.walletProviderDeviceType = walletProviderDeviceType
        }
    }
}
