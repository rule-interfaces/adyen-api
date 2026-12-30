import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Wallet: Hashable, Sendable, JSON.Coded {
        @Named("accountScore")
        public var accountScore: String?
        public var device: Adyen.Webhooks.Configuration.Device?
        @Named("deviceScore")
        public var deviceScore: String?
        @Named("provisioningMethod")
        public var provisioningMethod: String?
        @Named("recommendationReasons")
        public var recommendationReasons: [Adyen.Webhooks.Configuration.Wallet.RecommendationReasons]?
        public var type: String?

        public init(
            accountScore: String? = nil,
            device: Adyen.Webhooks.Configuration.Device? = nil,
            deviceScore: String? = nil,
            provisioningMethod: String? = nil,
            recommendationReasons: [Adyen.Webhooks.Configuration.Wallet.RecommendationReasons]? = nil,
            type: String? = nil
        ) {
            self.accountScore = accountScore
            self.device = device
            self.deviceScore = deviceScore
            self.provisioningMethod = provisioningMethod
            self.recommendationReasons = recommendationReasons
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Configuration.Wallet.RecommendationReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountCardTooNew": .accountCardTooNew
            case "accountHighRisk": .accountHighRisk
            case "accountRecentlyChanged": .accountRecentlyChanged
            case "accountTooNew": .accountTooNew
            case "accountTooNewSinceLaunch": .accountTooNewSinceLaunch
            case "cardholderPanAssociatedToAccountWithinThresholdDays": .cardholderPanAssociatedToAccountWithinThresholdDays
            case "changesMadeToAccountDataWithinThresholdDays": .changesMadeToAccountDataWithinThresholdDays
            case "deviceProvisioningLocationOutsideOfCardholdersWalletAccountHomeCountry": .deviceProvisioningLocationOutsideOfCardholdersWalletAccountHomeCountry
            case "deviceRecentlyLost": .deviceRecentlyLost

            case "encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithSuccessfulUpfrontAuthentication":
                .encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithSuccessfulUpfrontAuthentication

            case "encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithoutAnyUpfrontAuthentication":
                .encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithoutAnyUpfrontAuthentication

            case "encryptedPaymentInstrumentDataIsPushedToADifferentDeviceThanTheOneThatIssuerApplicationAuthenticated":
                .encryptedPaymentInstrumentDataIsPushedToADifferentDeviceThanTheOneThatIssuerApplicationAuthenticated

            case "encryptedPaymentInstrumentDataIsPushedToADifferentUserThanTheCardHolder": .encryptedPaymentInstrumentDataIsPushedToADifferentUserThanTheCardHolder
            case "hasSuspendedTokens": .hasSuspendedTokens
            case "inactiveAccount": .inactiveAccount
            case "issuerDeferredIDVDecision": .issuerDeferredIdvDecision
            case "issuerEncryptedPaymentInstrumentDataExpired": .issuerEncryptedPaymentInstrumentDataExpired
            case "lowAccountScore": .lowAccountScore
            case "lowDeviceScore": .lowDeviceScore
            case "lowPhoneNumberScore": .lowPhoneNumberScore
            case "numberOfActiveTokensGreaterThanThreshold": .numberOfActiveTokensGreaterThanThreshold
            case "numberOfActiveTokensOnAllDevicesIsGreaterThanThreshold": .numberOfActiveTokensOnAllDevicesIsGreaterThanThreshold
            case "numberOfDaysSinceDeviceWasLastReportedLostIsLessThanThresholdDays": .numberOfDaysSinceDeviceWasLastReportedLostIsLessThanThresholdDays
            case "numberOfDevicesWithSameUseridWithTokenIsGreaterThanThreshold": .numberOfDevicesWithSameUseridWithTokenIsGreaterThanThreshold
            case "numberOfTransactionsInLast12MonthsLessThanThresholdNumber": .numberOfTransactionsInLast12MonthsLessThanThresholdNumber
            case "outSideHomeTerritory": .outSideHomeTerritory
            case "suspendedCardsInTheWALLETAccountIsGreaterThanThreshold": .suspendedCardsInTheWalletAccountIsGreaterThanThreshold
            case "suspiciousActivity": .suspiciousActivity

            case "theNumberOfProvisioningAttemptsAcrossAllCardsOnThisDeviceInTheLast24HoursExceedsTheThreshold":
                .theNumberOfProvisioningAttemptsAcrossAllCardsOnThisDeviceInTheLast24HoursExceedsTheThreshold

            case "theWALLETAccountIntoWhichTheCardIsBeingProvisionedContainDistinctNamesGreaterThanThreshold":
                .theWalletAccountIntoWhichTheCardIsBeingProvisionedContainDistinctNamesGreaterThanThreshold

            case "thisAccountHasNotHadActivityWithinThresholdPeriod": .thisAccountHasNotHadActivityWithinThresholdPeriod
            case "tooManyDifferentCardholders": .tooManyDifferentCardholders
            case "tooManyRecentAttempts": .tooManyRecentAttempts
            case "tooManyRecentTokens": .tooManyRecentTokens
            case "unableToAssess": .unableToAssess
            case "unknown": .unknown
            case "userAccountWasCreatedWithinThresholdDays": .userAccountWasCreatedWithinThresholdDays

            case "userDeviceReceivingEncryptedPaymentInstrumentDataIsDifferentThanTheOneThatIsProvisioningTheToken":
                .userDeviceReceivingEncryptedPaymentInstrumentDataIsDifferentThanTheOneThatIsProvisioningTheToken

            case "usersAccountOnDeviceLessThanThresholdDays": .usersAccountOnDeviceLessThanThresholdDays
            case "walletAccountCreatedWithinThresholdDays": .walletAccountCreatedWithinThresholdDays
            case "walletAccountHolderNameOnFileDoesNotMatchCardholderEnteredName": .walletAccountHolderNameOnFileDoesNotMatchCardholderEnteredName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountCardTooNew: "accountCardTooNew"
        case .accountHighRisk: "accountHighRisk"
        case .accountRecentlyChanged: "accountRecentlyChanged"
        case .accountTooNew: "accountTooNew"
        case .accountTooNewSinceLaunch: "accountTooNewSinceLaunch"
        case .cardholderPanAssociatedToAccountWithinThresholdDays: "cardholderPanAssociatedToAccountWithinThresholdDays"
        case .changesMadeToAccountDataWithinThresholdDays: "changesMadeToAccountDataWithinThresholdDays"
        case .deviceProvisioningLocationOutsideOfCardholdersWalletAccountHomeCountry: "deviceProvisioningLocationOutsideOfCardholdersWalletAccountHomeCountry"
        case .deviceRecentlyLost: "deviceRecentlyLost"

        case .encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithSuccessfulUpfrontAuthentication:
            "encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithSuccessfulUpfrontAuthentication"

        case .encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithoutAnyUpfrontAuthentication:
            "encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithoutAnyUpfrontAuthentication"

        case .encryptedPaymentInstrumentDataIsPushedToADifferentDeviceThanTheOneThatIssuerApplicationAuthenticated:
            "encryptedPaymentInstrumentDataIsPushedToADifferentDeviceThanTheOneThatIssuerApplicationAuthenticated"

        case .encryptedPaymentInstrumentDataIsPushedToADifferentUserThanTheCardHolder: "encryptedPaymentInstrumentDataIsPushedToADifferentUserThanTheCardHolder"
        case .hasSuspendedTokens: "hasSuspendedTokens"
        case .inactiveAccount: "inactiveAccount"
        case .issuerDeferredIdvDecision: "issuerDeferredIDVDecision"
        case .issuerEncryptedPaymentInstrumentDataExpired: "issuerEncryptedPaymentInstrumentDataExpired"
        case .lowAccountScore: "lowAccountScore"
        case .lowDeviceScore: "lowDeviceScore"
        case .lowPhoneNumberScore: "lowPhoneNumberScore"
        case .numberOfActiveTokensGreaterThanThreshold: "numberOfActiveTokensGreaterThanThreshold"
        case .numberOfActiveTokensOnAllDevicesIsGreaterThanThreshold: "numberOfActiveTokensOnAllDevicesIsGreaterThanThreshold"
        case .numberOfDaysSinceDeviceWasLastReportedLostIsLessThanThresholdDays: "numberOfDaysSinceDeviceWasLastReportedLostIsLessThanThresholdDays"
        case .numberOfDevicesWithSameUseridWithTokenIsGreaterThanThreshold: "numberOfDevicesWithSameUseridWithTokenIsGreaterThanThreshold"
        case .numberOfTransactionsInLast12MonthsLessThanThresholdNumber: "numberOfTransactionsInLast12MonthsLessThanThresholdNumber"
        case .outSideHomeTerritory: "outSideHomeTerritory"
        case .suspendedCardsInTheWalletAccountIsGreaterThanThreshold: "suspendedCardsInTheWALLETAccountIsGreaterThanThreshold"
        case .suspiciousActivity: "suspiciousActivity"

        case .theNumberOfProvisioningAttemptsAcrossAllCardsOnThisDeviceInTheLast24HoursExceedsTheThreshold:
            "theNumberOfProvisioningAttemptsAcrossAllCardsOnThisDeviceInTheLast24HoursExceedsTheThreshold"

        case .theWalletAccountIntoWhichTheCardIsBeingProvisionedContainDistinctNamesGreaterThanThreshold: "theWALLETAccountIntoWhichTheCardIsBeingProvisionedContainDistinctNamesGreaterThanThreshold"
        case .thisAccountHasNotHadActivityWithinThresholdPeriod: "thisAccountHasNotHadActivityWithinThresholdPeriod"
        case .tooManyDifferentCardholders: "tooManyDifferentCardholders"
        case .tooManyRecentAttempts: "tooManyRecentAttempts"
        case .tooManyRecentTokens: "tooManyRecentTokens"
        case .unableToAssess: "unableToAssess"
        case .unknown: "unknown"
        case .userAccountWasCreatedWithinThresholdDays: "userAccountWasCreatedWithinThresholdDays"

        case .userDeviceReceivingEncryptedPaymentInstrumentDataIsDifferentThanTheOneThatIsProvisioningTheToken:
            "userDeviceReceivingEncryptedPaymentInstrumentDataIsDifferentThanTheOneThatIsProvisioningTheToken"

        case .usersAccountOnDeviceLessThanThresholdDays: "usersAccountOnDeviceLessThanThresholdDays"
        case .walletAccountCreatedWithinThresholdDays: "walletAccountCreatedWithinThresholdDays"
        case .walletAccountHolderNameOnFileDoesNotMatchCardholderEnteredName: "walletAccountHolderNameOnFileDoesNotMatchCardholderEnteredName"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.Wallet {
    public enum RecommendationReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountCardTooNew
        case accountHighRisk
        case accountRecentlyChanged
        case accountTooNew
        case accountTooNewSinceLaunch
        case cardholderPanAssociatedToAccountWithinThresholdDays
        case changesMadeToAccountDataWithinThresholdDays
        case deviceProvisioningLocationOutsideOfCardholdersWalletAccountHomeCountry
        case deviceRecentlyLost
        case encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithSuccessfulUpfrontAuthentication
        case encryptedPaymentInstrumentDataIsBeingPushedByTheIssuerToTheSameDeviceThatIssuerApplicationAuthenticatedButWithoutAnyUpfrontAuthentication
        case encryptedPaymentInstrumentDataIsPushedToADifferentDeviceThanTheOneThatIssuerApplicationAuthenticated
        case encryptedPaymentInstrumentDataIsPushedToADifferentUserThanTheCardHolder
        case hasSuspendedTokens
        case inactiveAccount
        case issuerDeferredIdvDecision
        case issuerEncryptedPaymentInstrumentDataExpired
        case lowAccountScore
        case lowDeviceScore
        case lowPhoneNumberScore
        case numberOfActiveTokensGreaterThanThreshold
        case numberOfActiveTokensOnAllDevicesIsGreaterThanThreshold
        case numberOfDaysSinceDeviceWasLastReportedLostIsLessThanThresholdDays
        case numberOfDevicesWithSameUseridWithTokenIsGreaterThanThreshold
        case numberOfTransactionsInLast12MonthsLessThanThresholdNumber
        case outSideHomeTerritory
        case suspendedCardsInTheWalletAccountIsGreaterThanThreshold
        case suspiciousActivity
        case theNumberOfProvisioningAttemptsAcrossAllCardsOnThisDeviceInTheLast24HoursExceedsTheThreshold
        case theWalletAccountIntoWhichTheCardIsBeingProvisionedContainDistinctNamesGreaterThanThreshold
        case thisAccountHasNotHadActivityWithinThresholdPeriod
        case tooManyDifferentCardholders
        case tooManyRecentAttempts
        case tooManyRecentTokens
        case unableToAssess
        case unknown
        case userAccountWasCreatedWithinThresholdDays
        case userDeviceReceivingEncryptedPaymentInstrumentDataIsDifferentThanTheOneThatIsProvisioningTheToken
        case usersAccountOnDeviceLessThanThresholdDays
        case walletAccountCreatedWithinThresholdDays
        case walletAccountHolderNameOnFileDoesNotMatchCardholderEnteredName
        case other(String)
    }
}
