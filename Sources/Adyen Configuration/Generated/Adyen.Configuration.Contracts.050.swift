public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenConfigurationContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accountHolders: AdyenConfigurationContracts.API.AccountHolders { get }
            var balanceAccounts: AdyenConfigurationContracts.API.BalanceAccounts { get }
            var cardorders: AdyenConfigurationContracts.API.Cardorders { get }
            var grantAccounts: AdyenConfigurationContracts.API.GrantAccounts { get }
            var grantOffers: AdyenConfigurationContracts.API.GrantOffers { get }
            var networkTokens: AdyenConfigurationContracts.API.NetworkTokens { get }
            var paymentInstrumentGroups: AdyenConfigurationContracts.API.PaymentInstrumentGroups { get }
            var paymentInstruments: AdyenConfigurationContracts.API.PaymentInstruments { get }
            var pins: AdyenConfigurationContracts.API.Pins { get }
            var publicKey: AdyenConfigurationContracts.API.PublicKey { get }
            var registeredDevices: AdyenConfigurationContracts.API.RegisteredDevices { get }
            var transactionRules: AdyenConfigurationContracts.API.TransactionRules { get }
            var transferRoutes: AdyenConfigurationContracts.API.TransferRoutes { get }
            var validateBankAccountIdentification: AdyenConfigurationContracts.API.ValidateBankAccountIdentification { get }
            var balancePlatforms: AdyenConfigurationContracts.API.BalancePlatforms { get }
            var mandates: AdyenConfigurationContracts.API.Mandates { get }
            var scaAssociations: AdyenConfigurationContracts.API.ScaAssociations { get }
            var scaDevices: AdyenConfigurationContracts.API.ScaDevices { get }
        }
    }
}

extension AdyenConfigurationContracts.API: HTTP.Interface {}
