# adyen-api

An unofficial interface for the Adyen API. Not affiliated with or endorsed by Adyen.

An unofficial Swift interface to the Adyen APIs, generated from Adyen's OpenAPI descriptions.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/adyen-api", branch: "main")`
- `.product(name: "Adyen", package: "adyen-api")`
- `.product(name: "Adyen Checkout", package: "adyen-api")`
- `.product(name: "Adyen Payment", package: "adyen-api")`
- `.product(name: "Adyen Payout", package: "adyen-api")`
- `.product(name: "Adyen Recurring", package: "adyen-api")`
- `.product(name: "Adyen Bin Lookup", package: "adyen-api")`
- `.product(name: "Adyen Stored Value", package: "adyen-api")`
- `.product(name: "Adyen Test Cards", package: "adyen-api")`
- `.product(name: "Adyen Disputes", package: "adyen-api")`
- `.product(name: "Adyen Data Protection", package: "adyen-api")`
- `.product(name: "Adyen Document Collector", package: "adyen-api")`
- `.product(name: "Adyen Management", package: "adyen-api")`
- `.product(name: "Adyen Devices", package: "adyen-api")`
- `.product(name: "Adyen Payments App", package: "adyen-api")`
- `.product(name: "Adyen POS Mobile", package: "adyen-api")`
- `.product(name: "Adyen Soft POS", package: "adyen-api")`
- `.product(name: "Adyen Cloud Device", package: "adyen-api")`
- `.product(name: "Adyen Terminal Management", package: "adyen-api")`
- `.product(name: "Adyen Configuration", package: "adyen-api")`
- `.product(name: "Adyen Transfers", package: "adyen-api")`
- `.product(name: "Adyen Legal Entity", package: "adyen-api")`
- `.product(name: "Adyen Capital", package: "adyen-api")`
- `.product(name: "Adyen Balance Control", package: "adyen-api")`
- `.product(name: "Adyen Raise Disputes", package: "adyen-api")`
- `.product(name: "Adyen Foreign Exchange", package: "adyen-api")`
- `.product(name: "Adyen Open Banking", package: "adyen-api")`
- `.product(name: "Adyen A2A", package: "adyen-api")`
- `.product(name: "Adyen Session Authentication", package: "adyen-api")`
- `.product(name: "Adyen Platforms Account", package: "adyen-api")`
- `.product(name: "Adyen Platforms Fund", package: "adyen-api")`
- `.product(name: "Adyen Platforms Onboarding", package: "adyen-api")`
- `.product(name: "Adyen Platforms Notification", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Standard", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Accounting", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Authentication", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Balance", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Configuration", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Disputes", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Capital", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Managed Risk", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Negative Balance", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Payments", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Relayed Authorisation", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Reports", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Transactions", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Transfers", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Forward", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Management", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Platforms", package: "adyen-api")`
- `.product(name: "Adyen Webhooks Tokenization", package: "adyen-api")`
- `.product(name: "Adyen HTTP Client", package: "adyen-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Adyen Test Support", package: "adyen-api")`

## Products

- `Adyen` (library)
- `Adyen Checkout` (library)
- `Adyen Payment` (library)
- `Adyen Payout` (library)
- `Adyen Recurring` (library)
- `Adyen Bin Lookup` (library)
- `Adyen Stored Value` (library)
- `Adyen Test Cards` (library)
- `Adyen Disputes` (library)
- `Adyen Data Protection` (library)
- `Adyen Document Collector` (library)
- `Adyen Management` (library)
- `Adyen Devices` (library)
- `Adyen Payments App` (library)
- `Adyen POS Mobile` (library)
- `Adyen Soft POS` (library)
- `Adyen Cloud Device` (library)
- `Adyen Terminal Management` (library)
- `Adyen Configuration` (library)
- `Adyen Transfers` (library)
- `Adyen Legal Entity` (library)
- `Adyen Capital` (library)
- `Adyen Balance Control` (library)
- `Adyen Raise Disputes` (library)
- `Adyen Foreign Exchange` (library)
- `Adyen Open Banking` (library)
- `Adyen A2A` (library)
- `Adyen Session Authentication` (library)
- `Adyen Platforms Account` (library)
- `Adyen Platforms Fund` (library)
- `Adyen Platforms Onboarding` (library)
- `Adyen Platforms Notification` (library)
- `Adyen Webhooks Standard` (library)
- `Adyen Webhooks Accounting` (library)
- `Adyen Webhooks Authentication` (library)
- `Adyen Webhooks Balance` (library)
- `Adyen Webhooks Configuration` (library)
- `Adyen Webhooks Disputes` (library)
- `Adyen Webhooks Capital` (library)
- `Adyen Webhooks Managed Risk` (library)
- `Adyen Webhooks Negative Balance` (library)
- `Adyen Webhooks Payments` (library)
- `Adyen Webhooks Relayed Authorisation` (library)
- `Adyen Webhooks Reports` (library)
- `Adyen Webhooks Transactions` (library)
- `Adyen Webhooks Transfers` (library)
- `Adyen Webhooks Forward` (library)
- `Adyen Webhooks Management` (library)
- `Adyen Webhooks Platforms` (library)
- `Adyen Webhooks Tokenization` (library)
- `Adyen HTTP Client` (library)
- `Adyen Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `AdyenA2AContracts.API.Ideal.Profile.AuthLink`

- `create(_:)`: `POST /a2aissuer-api/v1/ideal/profile/auth-link`

### `AdyenA2AContracts.API.Ideal.Profile.Authenticate`

- `callAsFunction(_:)`: `POST /a2aissuer-api/v1/ideal/profile/authenticate`

### `AdyenA2AContracts.API.Ideal.Profile.Register`

- `callAsFunction(_:)`: `POST /a2aissuer-api/v1/ideal/profile/register`

### `AdyenA2AContracts.API.Payments.Cancel`

- `callAsFunction(_:)`: `POST /a2aissuer-api/v1/payments/cancel`

### `AdyenA2AContracts.API.Payments.Confirm`

- `callAsFunction(_:_:)`: `POST /a2aissuer-api/v1/payments/confirm`

### `AdyenA2AContracts.API.Payments.Details`

- `create(_:)`: `POST /a2aissuer-api/v1/payments/details`

### `AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances`

- `list(companyAccountCode:_:)`: `GET /balance-control/api/v2/balanceOverview/companies/{companyAccountCode}/balances`

### `AdyenBalanceControlContracts.API.BalanceOverview.Merchants.Balances`

- `list(merchantAccountCode:_:)`: `GET /balance-control/api/v2/balanceOverview/merchants/{merchantAccountCode}/balances`

### `AdyenBalanceControlContracts.API.BalanceTransfers`

- `create(_:)`: `POST /balance-control/api/v2/balanceTransfers`

### `AdyenBinLookupContracts.API.Get3dsAvailability`

- `callAsFunction(_:)`: `POST /pal/servlet/BinLookup/v54/get3dsAvailability`

### `AdyenBinLookupContracts.API.GetCostEstimate`

- `callAsFunction(_:)`: `POST /pal/servlet/BinLookup/v54/getCostEstimate`

### `AdyenCapitalContracts.API.DynamicOffers`

- `list(_:)`: `GET /capital/v1/dynamicOffers`
- `calculate(id:_:)`: `POST /capital/v1/dynamicOffers/{id}/calculate`
- `grantOffer(id:_:)`: `POST /capital/v1/dynamicOffers/{id}/grantOffer`

### `AdyenCapitalContracts.API.GrantAccounts`

- `get(id:)`: `GET /capital/v1/grantAccounts/{id}`

### `AdyenCapitalContracts.API.GrantOffers`

- `list(_:)`: `GET /capital/v1/grantOffers`
- `get(id:)`: `GET /capital/v1/grantOffers/{id}`

### `AdyenCapitalContracts.API.Grants`

- `list(_:)`: `GET /capital/v1/grants`
- `create(_:)`: `POST /capital/v1/grants`
- `get(grantId:)`: `GET /capital/v1/grants/{grantId}`

### `AdyenCapitalContracts.API.Grants.Disbursements`

- `list(grantId:)`: `GET /capital/v1/grants/{grantId}/disbursements`
- `get(grantId:disbursementId:)`: `GET /capital/v1/grants/{grantId}/disbursements/{disbursementId}`
- `update(grantId:disbursementId:_:)`: `PATCH /capital/v1/grants/{grantId}/disbursements/{disbursementId}`

### `AdyenCheckoutContracts.API.ApplePay.Sessions`

- `create(_:_:)`: `POST /v72/applePay/sessions`

### `AdyenCheckoutContracts.API.CalculateTax`

- `callAsFunction(_:)`: `POST /v72/calculateTax`

### `AdyenCheckoutContracts.API.Cancels`

- `create(_:_:)`: `POST /v72/cancels`

### `AdyenCheckoutContracts.API.CardDetails`

- `get(_:_:)`: `POST /v72/cardDetails`

### `AdyenCheckoutContracts.API.DonationCampaigns`

- `list(_:_:)`: `POST /v72/donationCampaigns`

### `AdyenCheckoutContracts.API.Donations`

- `create(_:_:)`: `POST /v72/donations`

### `AdyenCheckoutContracts.API.Forward`

- `callAsFunction(_:_:)`: `POST /v72/forward`

### `AdyenCheckoutContracts.API.Orders`

- `create(_:_:)`: `POST /v72/orders`

### `AdyenCheckoutContracts.API.Orders.Cancel`

- `callAsFunction(_:_:)`: `POST /v72/orders/cancel`

### `AdyenCheckoutContracts.API.OriginKeys`

- `create(_:_:)`: `POST /v72/originKeys`

### `AdyenCheckoutContracts.API.PaymentLinks`

- `create(_:_:)`: `POST /v72/paymentLinks`
- `get(linkId:)`: `GET /v72/paymentLinks/{linkId}`
- `update(linkId:_:)`: `PATCH /v72/paymentLinks/{linkId}`

### `AdyenCheckoutContracts.API.PaymentMethods`

- `list(_:_:)`: `POST /v72/paymentMethods`

### `AdyenCheckoutContracts.API.PaymentMethods.Balance`

- `get(_:_:)`: `POST /v72/paymentMethods/balance`

### `AdyenCheckoutContracts.API.Payments`

- `create(_:_:)`: `POST /v72/payments`
- `updateAmount(paymentPspReference:_:_:)`: `POST /v72/payments/{paymentPspReference}/amountUpdates`
- `cancel(paymentPspReference:_:_:)`: `POST /v72/payments/{paymentPspReference}/cancels`
- `capture(paymentPspReference:_:_:)`: `POST /v72/payments/{paymentPspReference}/captures`
- `refund(paymentPspReference:_:_:)`: `POST /v72/payments/{paymentPspReference}/refunds`
- `reverse(paymentPspReference:_:_:)`: `POST /v72/payments/{paymentPspReference}/reversals`

### `AdyenCheckoutContracts.API.Payments.Details`

- `submit(_:_:)`: `POST /v72/payments/details`

### `AdyenCheckoutContracts.API.Paypal.UpdateOrder`

- `callAsFunction(_:_:)`: `POST /v72/paypal/updateOrder`

### `AdyenCheckoutContracts.API.Sessions`

- `create(_:_:)`: `POST /v72/sessions`
- `get(sessionId:_:)`: `GET /v72/sessions/{sessionId}`
- `update(sessionId:_:)`: `PATCH /v72/sessions/{sessionId}`

### `AdyenCheckoutContracts.API.StoredPaymentMethods`

- `list(_:)`: `GET /v72/storedPaymentMethods`
- `create(_:_:)`: `POST /v72/storedPaymentMethods`
- `delete(storedPaymentMethodId:_:)`: `DELETE /v72/storedPaymentMethods/{storedPaymentMethodId}`

### `AdyenCheckoutContracts.API.ValidateShopperId`

- `callAsFunction(_:)`: `POST /v72/validateShopperId`

### `AdyenCheckoutContracts.API.VerifyShopperTaxIdentification`

- `callAsFunction(_:)`: `POST /v72/verifyShopperTaxIdentification`

### `AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices`

- `list(merchantAccount:_:)`: `GET /v1/merchants/{merchantAccount}/connectedDevices`

### `AdyenCloudDeviceContracts.API.Merchants.Devices`

- `async(merchantAccount:deviceId:_:)`: `POST /v1/merchants/{merchantAccount}/devices/{deviceId}/async`
- `sync(merchantAccount:deviceId:_:)`: `POST /v1/merchants/{merchantAccount}/devices/{deviceId}/sync`

### `AdyenCloudDeviceContracts.API.Merchants.Devices.Status`

- `get(merchantAccount:deviceId:)`: `GET /v1/merchants/{merchantAccount}/devices/{deviceId}/status`

### `AdyenConfigurationContracts.API.AccountHolders`

- `create(_:)`: `POST /bcl/v2/accountHolders`
- `get(id:)`: `GET /bcl/v2/accountHolders/{id}`
- `update(id:_:)`: `PATCH /bcl/v2/accountHolders/{id}`

### `AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts`

- `list(id:_:)`: `GET /bcl/v2/accountHolders/{id}/balanceAccounts`

### `AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary`

- `get(id:_:)`: `GET /bcl/v2/accountHolders/{id}/taxFormSummary`

### `AdyenConfigurationContracts.API.AccountHolders.TaxForms`

- `get(id:_:)`: `GET /bcl/v2/accountHolders/{id}/taxForms`

### `AdyenConfigurationContracts.API.AccountHolders.TransactionRules`

- `list(id:)`: `GET /bcl/v2/accountHolders/{id}/transactionRules`

### `AdyenConfigurationContracts.API.BalanceAccounts`

- `create(_:)`: `POST /bcl/v2/balanceAccounts`
- `closeSalesDay(balanceAccountId:)`: `POST /bcl/v2/balanceAccounts/{balanceAccountId}/closeSalesDay`
- `get(balanceAccountId:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}`
- `update(balanceAccountId:_:)`: `PATCH /bcl/v2/balanceAccounts/{balanceAccountId}`

### `AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments`

- `list(balanceAccountId:_:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/paymentInstruments`

### `AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules`

- `list(balanceAccountId:_:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/payoutSchedules`
- `create(balanceAccountId:_:)`: `POST /bcl/v2/balanceAccounts/{balanceAccountId}/payoutSchedules`
- `get(balanceAccountId:id:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/payoutSchedules/{id}`
- `update(balanceAccountId:id:_:)`: `PATCH /bcl/v2/balanceAccounts/{balanceAccountId}/payoutSchedules/{id}`
- `delete(balanceAccountId:id:)`: `DELETE /bcl/v2/balanceAccounts/{balanceAccountId}/payoutSchedules/{id}`

### `AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions`

- `list(balanceAccountId:id:_:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/payoutSchedules/{id}/executions`

### `AdyenConfigurationContracts.API.BalanceAccounts.RecurringTopUps`

- `list(balanceAccountId:_:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/recurringTopUps`
- `create(balanceAccountId:_:)`: `POST /bcl/v2/balanceAccounts/{balanceAccountId}/recurringTopUps`
- `update(balanceAccountId:topUpId:_:)`: `PATCH /bcl/v2/balanceAccounts/{balanceAccountId}/recurringTopUps/{topUpId}`
- `delete(balanceAccountId:topUpId:)`: `DELETE /bcl/v2/balanceAccounts/{balanceAccountId}/recurringTopUps/{topUpId}`

### `AdyenConfigurationContracts.API.BalanceAccounts.Sweeps`

- `list(balanceAccountId:_:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/sweeps`
- `create(balanceAccountId:_:)`: `POST /bcl/v2/balanceAccounts/{balanceAccountId}/sweeps`
- `get(balanceAccountId:sweepId:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/sweeps/{sweepId}`
- `update(balanceAccountId:sweepId:_:)`: `PATCH /bcl/v2/balanceAccounts/{balanceAccountId}/sweeps/{sweepId}`
- `delete(balanceAccountId:sweepId:)`: `DELETE /bcl/v2/balanceAccounts/{balanceAccountId}/sweeps/{sweepId}`

### `AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions`

- `list(balanceAccountId:sweepId:_:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/sweeps/{sweepId}/executions`

### `AdyenConfigurationContracts.API.BalanceAccounts.TransactionRules`

- `list(balanceAccountId:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/transactionRules`

### `AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits`

- `list(balanceAccountId:_:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/transferLimits`
- `create(balanceAccountId:_:_:)`: `POST /bcl/v2/balanceAccounts/{balanceAccountId}/transferLimits`
- `get(balanceAccountId:transferLimitId:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/transferLimits/{transferLimitId}`
- `delete(balanceAccountId:transferLimitId:)`: `DELETE /bcl/v2/balanceAccounts/{balanceAccountId}/transferLimits/{transferLimitId}`

### `AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve`

- `callAsFunction(balanceAccountId:_:_:)`: `POST /bcl/v2/balanceAccounts/{balanceAccountId}/transferLimits/approve`

### `AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current`

- `list(balanceAccountId:_:)`: `GET /bcl/v2/balanceAccounts/{balanceAccountId}/transferLimits/current`

### `AdyenConfigurationContracts.API.BalancePlatforms`

- `get(balancePlatformId:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}`

### `AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders`

- `list(balancePlatformId:_:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}/accountHolders`

### `AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules`

- `list(balancePlatformId:_:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}/payoutSchedules`
- `get(balancePlatformId:id:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}/payoutSchedules/{id}`

### `AdyenConfigurationContracts.API.BalancePlatforms.TransactionRules`

- `list(balancePlatformId:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}/transactionRules`

### `AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits`

- `list(balancePlatformId:_:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}/transferLimits`
- `create(balancePlatformId:_:)`: `POST /bcl/v2/balancePlatforms/{balancePlatformId}/transferLimits`
- `get(balancePlatformId:transferLimitId:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}/transferLimits/{transferLimitId}`
- `delete(balancePlatformId:transferLimitId:)`: `DELETE /bcl/v2/balancePlatforms/{balancePlatformId}/transferLimits/{transferLimitId}`

### `AdyenConfigurationContracts.API.BalancePlatforms.Webhooks.Settings`

- `list(balancePlatformId:webhookId:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}/webhooks/{webhookId}/settings`
- `create(balancePlatformId:webhookId:_:)`: `POST /bcl/v2/balancePlatforms/{balancePlatformId}/webhooks/{webhookId}/settings`
- `get(balancePlatformId:webhookId:settingId:)`: `GET /bcl/v2/balancePlatforms/{balancePlatformId}/webhooks/{webhookId}/settings/{settingId}`
- `update(balancePlatformId:webhookId:settingId:_:)`: `PATCH /bcl/v2/balancePlatforms/{balancePlatformId}/webhooks/{webhookId}/settings/{settingId}`
- `delete(balancePlatformId:webhookId:settingId:)`: `DELETE /bcl/v2/balancePlatforms/{balancePlatformId}/webhooks/{webhookId}/settings/{settingId}`

### `AdyenConfigurationContracts.API.Cardorders`

- `list(_:)`: `GET /bcl/v2/cardorders`

### `AdyenConfigurationContracts.API.Cardorders.Items`

- `list(id:_:)`: `GET /bcl/v2/cardorders/{id}/items`

### `AdyenConfigurationContracts.API.GrantAccounts`

- `get(id:)`: `GET /bcl/v2/grantAccounts/{id}`

### `AdyenConfigurationContracts.API.GrantOffers`

- `list(_:)`: `GET /bcl/v2/grantOffers`
- `get(grantOfferId:)`: `GET /bcl/v2/grantOffers/{grantOfferId}`

### `AdyenConfigurationContracts.API.Mandates`

- `list(_:)`: `GET /bcl/v2/mandates`
- `get(mandateId:)`: `GET /bcl/v2/mandates/{mandateId}`
- `update(mandateId:_:)`: `PATCH /bcl/v2/mandates/{mandateId}`
- `cancel(mandateId:)`: `POST /bcl/v2/mandates/{mandateId}/cancel`

### `AdyenConfigurationContracts.API.NetworkTokens`

- `get(networkTokenId:)`: `GET /bcl/v2/networkTokens/{networkTokenId}`
- `update(networkTokenId:_:)`: `PATCH /bcl/v2/networkTokens/{networkTokenId}`

### `AdyenConfigurationContracts.API.PaymentInstrumentGroups`

- `create(_:)`: `POST /bcl/v2/paymentInstrumentGroups`
- `get(id:)`: `GET /bcl/v2/paymentInstrumentGroups/{id}`

### `AdyenConfigurationContracts.API.PaymentInstrumentGroups.TransactionRules`

- `list(id:)`: `GET /bcl/v2/paymentInstrumentGroups/{id}/transactionRules`

### `AdyenConfigurationContracts.API.PaymentInstruments`

- `create(_:)`: `POST /bcl/v2/paymentInstruments`
- `get(paymentInstrumentId:)`: `GET /bcl/v2/paymentInstruments/{paymentInstrumentId}`
- `update(paymentInstrumentId:_:)`: `PATCH /bcl/v2/paymentInstruments/{paymentInstrumentId}`

### `AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers`

- `list(paymentInstrumentId:)`: `GET /bcl/v2/paymentInstruments/{paymentInstrumentId}/authorisedCardUsers`
- `create(paymentInstrumentId:_:)`: `POST /bcl/v2/paymentInstruments/{paymentInstrumentId}/authorisedCardUsers`
- `update(paymentInstrumentId:_:)`: `PATCH /bcl/v2/paymentInstruments/{paymentInstrumentId}/authorisedCardUsers`
- `delete(paymentInstrumentId:)`: `DELETE /bcl/v2/paymentInstruments/{paymentInstrumentId}/authorisedCardUsers`

### `AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData`

- `get(paymentInstrumentId:)`: `GET /bcl/v2/paymentInstruments/{paymentInstrumentId}/networkTokenActivationData`
- `create(paymentInstrumentId:_:)`: `POST /bcl/v2/paymentInstruments/{paymentInstrumentId}/networkTokenActivationData`

### `AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokens`

- `list(paymentInstrumentId:)`: `GET /bcl/v2/paymentInstruments/{paymentInstrumentId}/networkTokens`

### `AdyenConfigurationContracts.API.PaymentInstruments.Reveal`

- `callAsFunction(_:)`: `POST /bcl/v2/paymentInstruments/reveal`
- `get(paymentInstrumentId:)`: `GET /bcl/v2/paymentInstruments/{paymentInstrumentId}/reveal`

### `AdyenConfigurationContracts.API.PaymentInstruments.TransactionRules`

- `list(paymentInstrumentId:)`: `GET /bcl/v2/paymentInstruments/{paymentInstrumentId}/transactionRules`

### `AdyenConfigurationContracts.API.Pins.Change`

- `callAsFunction(_:)`: `POST /bcl/v2/pins/change`

### `AdyenConfigurationContracts.API.Pins.Reveal`

- `callAsFunction(_:)`: `POST /bcl/v2/pins/reveal`

### `AdyenConfigurationContracts.API.PublicKey`

- `get(_:)`: `GET /bcl/v2/publicKey`

### `AdyenConfigurationContracts.API.RegisteredDevices`

- `list(_:)`: `GET /bcl/v2/registeredDevices`
- `create(_:)`: `POST /bcl/v2/registeredDevices`
- `update(deviceId:_:)`: `PATCH /bcl/v2/registeredDevices/{deviceId}`
- `delete(deviceId:_:)`: `DELETE /bcl/v2/registeredDevices/{deviceId}`

### `AdyenConfigurationContracts.API.RegisteredDevices.Associations`

- `create(deviceId:_:)`: `POST /bcl/v2/registeredDevices/{deviceId}/associations`
- `update(deviceId:_:)`: `PATCH /bcl/v2/registeredDevices/{deviceId}/associations`

### `AdyenConfigurationContracts.API.ScaAssociations`

- `list(_:)`: `GET /bcl/v2/scaAssociations`
- `update(_:_:)`: `PATCH /bcl/v2/scaAssociations`
- `delete(_:_:)`: `DELETE /bcl/v2/scaAssociations`

### `AdyenConfigurationContracts.API.ScaDevices`

- `create(_:)`: `POST /bcl/v2/scaDevices`
- `update(deviceId:_:)`: `PATCH /bcl/v2/scaDevices/{deviceId}`
- `delete(deviceId:)`: `DELETE /bcl/v2/scaDevices/{deviceId}`
- `createScaAssociation(deviceId:_:)`: `POST /bcl/v2/scaDevices/{deviceId}/scaAssociations`

### `AdyenConfigurationContracts.API.TransactionRules`

- `create(_:)`: `POST /bcl/v2/transactionRules`
- `get(transactionRuleId:)`: `GET /bcl/v2/transactionRules/{transactionRuleId}`
- `update(transactionRuleId:_:)`: `PATCH /bcl/v2/transactionRules/{transactionRuleId}`
- `delete(transactionRuleId:)`: `DELETE /bcl/v2/transactionRules/{transactionRuleId}`

### `AdyenConfigurationContracts.API.TransferRoutes.Calculate`

- `callAsFunction(_:)`: `POST /bcl/v2/transferRoutes/calculate`

### `AdyenConfigurationContracts.API.ValidateBankAccountIdentification`

- `callAsFunction(_:)`: `POST /bcl/v2/validateBankAccountIdentification`

### `AdyenDataProtectionContracts.API.RequestSubjectErasure`

- `callAsFunction(_:)`: `POST /ca/services/DataProtectionService/v1/requestSubjectErasure`

### `AdyenDevicesContracts.API.Devices`

- `list(_:)`: `GET /v1/devices`

### `AdyenDisputesContracts.API.AcceptDispute`

- `callAsFunction(_:)`: `POST /ca/services/DisputeService/v30/acceptDispute`

### `AdyenDisputesContracts.API.DefendDispute`

- `callAsFunction(_:)`: `POST /ca/services/DisputeService/v30/defendDispute`

### `AdyenDisputesContracts.API.DeleteDisputeDefenseDocument`

- `callAsFunction(_:)`: `POST /ca/services/DisputeService/v30/deleteDisputeDefenseDocument`

### `AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons`

- `callAsFunction(_:)`: `POST /ca/services/DisputeService/v30/retrieveApplicableDefenseReasons`

### `AdyenDisputesContracts.API.SupplyDefenseDocument`

- `callAsFunction(_:)`: `POST /ca/services/DisputeService/v30/supplyDefenseDocument`

### `AdyenDocumentCollectorContracts.API.CrossBorderInvoices`

- `create(_:)`: `POST /v1/crossBorderInvoices`

### `AdyenForeignExchangeContracts.API.Rates.Calculate`

- `callAsFunction(_:)`: `POST /fx/api/v1/rates/calculate`

### `AdyenLegalEntityContracts.API.BusinessLines`

- `create(_:)`: `POST /lem/v4/businessLines`
- `get(id:)`: `GET /lem/v4/businessLines/{id}`
- `update(id:_:)`: `PATCH /lem/v4/businessLines/{id}`
- `delete(id:)`: `DELETE /lem/v4/businessLines/{id}`

### `AdyenLegalEntityContracts.API.Documents`

- `create(_:_:)`: `POST /lem/v4/documents`
- `get(id:_:)`: `GET /lem/v4/documents/{id}`
- `update(id:_:_:)`: `PATCH /lem/v4/documents/{id}`
- `delete(id:)`: `DELETE /lem/v4/documents/{id}`

### `AdyenLegalEntityContracts.API.LegalEntities`

- `create(_:_:)`: `POST /lem/v4/legalEntities`
- `get(id:)`: `GET /lem/v4/legalEntities/{id}`
- `update(id:_:_:)`: `PATCH /lem/v4/legalEntities/{id}`
- `checkTaxElectronicDeliveryConsent(id:)`: `POST /lem/v4/legalEntities/{id}/checkTaxElectronicDeliveryConsent`
- `checkVerificationErrors(id:)`: `POST /lem/v4/legalEntities/{id}/checkVerificationErrors`
- `confirmDataReview(id:)`: `POST /lem/v4/legalEntities/{id}/confirmDataReview`
- `createOnboardingLink(id:_:)`: `POST /lem/v4/legalEntities/{id}/onboardingLinks`
- `setTaxElectronicDeliveryConsent(id:_:)`: `POST /lem/v4/legalEntities/{id}/setTaxElectronicDeliveryConsent`
- `requestPeriodicReview(id:)`: `POST /lem/v4/legalEntities/{id}/requestPeriodicReview`

### `AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument`

- `get(id:termsofserviceacceptancereference:_:)`: `GET /lem/v4/legalEntities/{id}/acceptedTermsOfServiceDocument/{termsofserviceacceptancereference}`

### `AdyenLegalEntityContracts.API.LegalEntities.BusinessLines`

- `list(id:)`: `GET /lem/v4/legalEntities/{id}/businessLines`

### `AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires`

- `list(id:)`: `GET /lem/v4/legalEntities/{id}/pciQuestionnaires`
- `get(id:pciid:)`: `GET /lem/v4/legalEntities/{id}/pciQuestionnaires/{pciid}`

### `AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates`

- `callAsFunction(id:_:)`: `POST /lem/v4/legalEntities/{id}/pciQuestionnaires/generatePciTemplates`

### `AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates`

- `callAsFunction(id:_:)`: `POST /lem/v4/legalEntities/{id}/pciQuestionnaires/signPciTemplates`

### `AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired`

- `create(id:_:)`: `POST /lem/v4/legalEntities/{id}/pciQuestionnaires/signingRequired`

### `AdyenLegalEntityContracts.API.LegalEntities.TermsOfService`

- `create(id:_:)`: `POST /lem/v4/legalEntities/{id}/termsOfService`
- `update(id:termsofservicedocumentid:_:)`: `PATCH /lem/v4/legalEntities/{id}/termsOfService/{termsofservicedocumentid}`

### `AdyenLegalEntityContracts.API.LegalEntities.TermsOfServiceAcceptanceInfos`

- `list(id:)`: `GET /lem/v4/legalEntities/{id}/termsOfServiceAcceptanceInfos`

### `AdyenLegalEntityContracts.API.LegalEntities.TermsOfServiceStatus`

- `get(id:)`: `GET /lem/v4/legalEntities/{id}/termsOfServiceStatus`

### `AdyenLegalEntityContracts.API.Themes`

- `list()`: `GET /lem/v4/themes`
- `get(id:)`: `GET /lem/v4/themes/{id}`

### `AdyenLegalEntityContracts.API.TransferInstruments`

- `create(_:_:)`: `POST /lem/v4/transferInstruments`
- `get(id:)`: `GET /lem/v4/transferInstruments/{id}`
- `update(id:_:_:)`: `PATCH /lem/v4/transferInstruments/{id}`
- `delete(id:)`: `DELETE /lem/v4/transferInstruments/{id}`

### `AdyenManagementContracts1.Companies`

- `list(_:)`: `GET /v3/companies`
- `get(companyId:)`: `GET /v3/companies/{companyId}`
- `createNonprofit(companyId:_:_:)`: `POST /v3/companies/{companyId}/nonprofits`

### `AdyenManagementContracts1.Companies.AndroidApps`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/androidApps`
- `create(companyId:)`: `POST /v3/companies/{companyId}/androidApps`
- `get(companyId:id:)`: `GET /v3/companies/{companyId}/androidApps/{id}`
- `update(companyId:id:)`: `PATCH /v3/companies/{companyId}/androidApps/{id}`

### `AdyenManagementContracts1.Companies.AndroidCertificates`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/androidCertificates`
- `create(companyId:)`: `POST /v3/companies/{companyId}/androidCertificates`

### `AdyenManagementContracts1.Companies.ApiCredentials`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/apiCredentials`
- `create(companyId:_:)`: `POST /v3/companies/{companyId}/apiCredentials`
- `get(companyId:apiCredentialId:)`: `GET /v3/companies/{companyId}/apiCredentials/{apiCredentialId}`
- `update(companyId:apiCredentialId:_:)`: `PATCH /v3/companies/{companyId}/apiCredentials/{apiCredentialId}`
- `generateApiKey(companyId:apiCredentialId:)`: `POST /v3/companies/{companyId}/apiCredentials/{apiCredentialId}/generateApiKey`
- `generateClientKey(companyId:apiCredentialId:)`: `POST /v3/companies/{companyId}/apiCredentials/{apiCredentialId}/generateClientKey`

### `AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins`

- `list(companyId:apiCredentialId:)`: `GET /v3/companies/{companyId}/apiCredentials/{apiCredentialId}/allowedOrigins`
- `create(companyId:apiCredentialId:_:)`: `POST /v3/companies/{companyId}/apiCredentials/{apiCredentialId}/allowedOrigins`
- `get(companyId:apiCredentialId:originId:)`: `GET /v3/companies/{companyId}/apiCredentials/{apiCredentialId}/allowedOrigins/{originId}`
- `delete(companyId:apiCredentialId:originId:)`: `DELETE /v3/companies/{companyId}/apiCredentials/{apiCredentialId}/allowedOrigins/{originId}`

### `AdyenManagementContracts1.Companies.BillingEntities`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/billingEntities`

### `AdyenManagementContracts1.Companies.CampaignManagement`

- `create(companyId:_:)`: `POST /v3/companies/{companyId}/campaignManagement`
- `update(companyId:donationCampaignId:_:)`: `PATCH /v3/companies/{companyId}/campaignManagement/{donationCampaignId}`
- `delete(companyId:donationCampaignId:)`: `DELETE /v3/companies/{companyId}/campaignManagement/{donationCampaignId}`

### `AdyenManagementContracts1.Companies.CampaignManagement.AccountHolders`

- `get(companyId:accountHolderId:_:)`: `GET /v3/companies/{companyId}/campaignManagement/accountHolders/{accountHolderId}`

### `AdyenManagementContracts1.Companies.CampaignManagement.Status`

- `update(companyId:donationCampaignId:status:)`: `POST /v3/companies/{companyId}/campaignManagement/{donationCampaignId}/status/{status}`

### `AdyenManagementContracts1.Companies.ClientCertificates`

- `list(companyId:)`: `GET /v3/companies/{companyId}/clientCertificates`
- `create(companyId:_:)`: `POST /v3/companies/{companyId}/clientCertificates`

### `AdyenManagementContracts1.Companies.Merchants`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/merchants`

### `AdyenManagementContracts1.Companies.ShippingLocations`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/shippingLocations`
- `create(companyId:_:)`: `POST /v3/companies/{companyId}/shippingLocations`

### `AdyenManagementContracts1.Companies.TerminalActions`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/terminalActions`
- `get(companyId:actionId:)`: `GET /v3/companies/{companyId}/terminalActions/{actionId}`

### `AdyenManagementContracts1.Companies.TerminalLogos`

- `get(companyId:_:)`: `GET /v3/companies/{companyId}/terminalLogos`
- `update(companyId:_:_:)`: `PATCH /v3/companies/{companyId}/terminalLogos`

### `AdyenManagementContracts1.Companies.TerminalModels`

- `list(companyId:)`: `GET /v3/companies/{companyId}/terminalModels`

### `AdyenManagementContracts1.Companies.TerminalOrders`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/terminalOrders`
- `create(companyId:_:)`: `POST /v3/companies/{companyId}/terminalOrders`
- `get(companyId:orderId:)`: `GET /v3/companies/{companyId}/terminalOrders/{orderId}`
- `update(companyId:orderId:_:)`: `PATCH /v3/companies/{companyId}/terminalOrders/{orderId}`
- `cancel(companyId:orderId:)`: `POST /v3/companies/{companyId}/terminalOrders/{orderId}/cancel`

### `AdyenManagementContracts1.Companies.TerminalProducts`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/terminalProducts`

### `AdyenManagementContracts1.Companies.TerminalSettings`

- `get(companyId:)`: `GET /v3/companies/{companyId}/terminalSettings`
- `update(companyId:_:)`: `PATCH /v3/companies/{companyId}/terminalSettings`

### `AdyenManagementContracts1.Companies.TerminalThemes`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/terminalThemes`
- `create(companyId:_:)`: `POST /v3/companies/{companyId}/terminalThemes`
- `get(companyId:id:)`: `GET /v3/companies/{companyId}/terminalThemes/{id}`
- `update(companyId:id:_:)`: `PATCH /v3/companies/{companyId}/terminalThemes/{id}`
- `delete(companyId:id:)`: `DELETE /v3/companies/{companyId}/terminalThemes/{id}`
- `apply(companyId:id:)`: `POST /v3/companies/{companyId}/terminalThemes/{id}/apply`

### `AdyenManagementContracts1.Companies.TerminalThemes.Assets`

- `create(companyId:id:_:_:)`: `POST /v3/companies/{companyId}/terminalThemes/{id}/assets`
- `delete(companyId:id:_:)`: `DELETE /v3/companies/{companyId}/terminalThemes/{id}/assets`

### `AdyenManagementContracts1.Companies.TerminalThemes.Assets.Replace`

- `callAsFunction(companyId:id:_:_:)`: `POST /v3/companies/{companyId}/terminalThemes/{id}/assets/replace`

### `AdyenManagementContracts1.Companies.TerminalThemes.Unapply`

- `callAsFunction(companyId:)`: `POST /v3/companies/{companyId}/terminalThemes/unapply`

### `AdyenManagementContracts1.Companies.Users`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/users`
- `create(companyId:_:)`: `POST /v3/companies/{companyId}/users`
- `get(companyId:userId:)`: `GET /v3/companies/{companyId}/users/{userId}`
- `update(companyId:userId:_:)`: `PATCH /v3/companies/{companyId}/users/{userId}`

### `AdyenManagementContracts1.Companies.Webhooks`

- `list(companyId:_:)`: `GET /v3/companies/{companyId}/webhooks`
- `create(companyId:_:)`: `POST /v3/companies/{companyId}/webhooks`
- `get(companyId:webhookId:)`: `GET /v3/companies/{companyId}/webhooks/{webhookId}`
- `update(companyId:webhookId:_:)`: `PATCH /v3/companies/{companyId}/webhooks/{webhookId}`
- `delete(companyId:webhookId:)`: `DELETE /v3/companies/{companyId}/webhooks/{webhookId}`
- `generateHmac(companyId:webhookId:)`: `POST /v3/companies/{companyId}/webhooks/{webhookId}/generateHmac`
- `test(companyId:webhookId:_:)`: `POST /v3/companies/{companyId}/webhooks/{webhookId}/test`

### `AdyenManagementContracts1.Me`

- `get()`: `GET /v3/me`

### `AdyenManagementContracts1.Me.AllowedOrigins`

- `list()`: `GET /v3/me/allowedOrigins`
- `create(_:)`: `POST /v3/me/allowedOrigins`
- `get(originId:)`: `GET /v3/me/allowedOrigins/{originId}`
- `delete(originId:)`: `DELETE /v3/me/allowedOrigins/{originId}`

### `AdyenManagementContracts1.Me.GenerateClientKey`

- `callAsFunction()`: `POST /v3/me/generateClientKey`

### `AdyenManagementContracts2.Merchants`

- `list(_:)`: `GET /v3/merchants`
- `create(_:)`: `POST /v3/merchants`
- `get(merchantId:)`: `GET /v3/merchants/{merchantId}`
- `activate(merchantId:)`: `POST /v3/merchants/{merchantId}/activate`

### `AdyenManagementContracts2.Merchants.ApiCredentials`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/apiCredentials`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/apiCredentials`
- `get(merchantId:apiCredentialId:)`: `GET /v3/merchants/{merchantId}/apiCredentials/{apiCredentialId}`
- `update(merchantId:apiCredentialId:_:)`: `PATCH /v3/merchants/{merchantId}/apiCredentials/{apiCredentialId}`
- `generateApiKey(merchantId:apiCredentialId:)`: `POST /v3/merchants/{merchantId}/apiCredentials/{apiCredentialId}/generateApiKey`
- `generateClientKey(merchantId:apiCredentialId:)`: `POST /v3/merchants/{merchantId}/apiCredentials/{apiCredentialId}/generateClientKey`

### `AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins`

- `list(merchantId:apiCredentialId:)`: `GET /v3/merchants/{merchantId}/apiCredentials/{apiCredentialId}/allowedOrigins`
- `create(merchantId:apiCredentialId:_:)`: `POST /v3/merchants/{merchantId}/apiCredentials/{apiCredentialId}/allowedOrigins`
- `get(merchantId:apiCredentialId:originId:)`: `GET /v3/merchants/{merchantId}/apiCredentials/{apiCredentialId}/allowedOrigins/{originId}`
- `delete(merchantId:apiCredentialId:originId:)`: `DELETE /v3/merchants/{merchantId}/apiCredentials/{apiCredentialId}/allowedOrigins/{originId}`

### `AdyenManagementContracts2.Merchants.BillingEntities`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/billingEntities`

### `AdyenManagementContracts2.Merchants.PaymentMethodSettings`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/paymentMethodSettings`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/paymentMethodSettings`
- `get(merchantId:paymentMethodId:)`: `GET /v3/merchants/{merchantId}/paymentMethodSettings/{paymentMethodId}`
- `update(merchantId:paymentMethodId:_:)`: `PATCH /v3/merchants/{merchantId}/paymentMethodSettings/{paymentMethodId}`
- `addApplePayDomains(merchantId:paymentMethodId:_:)`: `POST /v3/merchants/{merchantId}/paymentMethodSettings/{paymentMethodId}/addApplePayDomains`

### `AdyenManagementContracts2.Merchants.PaymentMethodSettings.GetApplePayDomains`

- `callAsFunction(merchantId:paymentMethodId:)`: `GET /v3/merchants/{merchantId}/paymentMethodSettings/{paymentMethodId}/getApplePayDomains`

### `AdyenManagementContracts2.Merchants.PayoutSettings`

- `list(merchantId:)`: `GET /v3/merchants/{merchantId}/payoutSettings`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/payoutSettings`
- `get(merchantId:payoutSettingsId:)`: `GET /v3/merchants/{merchantId}/payoutSettings/{payoutSettingsId}`
- `update(merchantId:payoutSettingsId:_:)`: `PATCH /v3/merchants/{merchantId}/payoutSettings/{payoutSettingsId}`
- `delete(merchantId:payoutSettingsId:)`: `DELETE /v3/merchants/{merchantId}/payoutSettings/{payoutSettingsId}`

### `AdyenManagementContracts2.Merchants.ShippingLocations`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/shippingLocations`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/shippingLocations`

### `AdyenManagementContracts2.Merchants.SplitConfigurations`

- `list(merchantId:)`: `GET /v3/merchants/{merchantId}/splitConfigurations`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/splitConfigurations`
- `get(merchantId:splitConfigurationId:)`: `GET /v3/merchants/{merchantId}/splitConfigurations/{splitConfigurationId}`
- `createRule(merchantId:splitConfigurationId:_:)`: `POST /v3/merchants/{merchantId}/splitConfigurations/{splitConfigurationId}`
- `update(merchantId:splitConfigurationId:_:)`: `PATCH /v3/merchants/{merchantId}/splitConfigurations/{splitConfigurationId}`
- `delete(merchantId:splitConfigurationId:)`: `DELETE /v3/merchants/{merchantId}/splitConfigurations/{splitConfigurationId}`

### `AdyenManagementContracts2.Merchants.SplitConfigurations.Rules`

- `update(merchantId:splitConfigurationId:ruleId:_:)`: `PATCH /v3/merchants/{merchantId}/splitConfigurations/{splitConfigurationId}/rules/{ruleId}`
- `delete(merchantId:splitConfigurationId:ruleId:)`: `DELETE /v3/merchants/{merchantId}/splitConfigurations/{splitConfigurationId}/rules/{ruleId}`

### `AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic`

- `update(merchantId:splitConfigurationId:ruleId:splitLogicId:_:)`: `PATCH /v3/merchants/{merchantId}/splitConfigurations/{splitConfigurationId}/rules/{ruleId}/splitLogic/{splitLogicId}`

### `AdyenManagementContracts2.Merchants.Stores`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/stores`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/stores`
- `get(merchantId:storeId:)`: `GET /v3/merchants/{merchantId}/stores/{storeId}`
- `update(merchantId:storeId:_:)`: `PATCH /v3/merchants/{merchantId}/stores/{storeId}`

### `AdyenManagementContracts2.Merchants.Stores.TerminalLogos`

- `get(merchantId:reference:_:)`: `GET /v3/merchants/{merchantId}/stores/{reference}/terminalLogos`
- `update(merchantId:reference:_:_:)`: `PATCH /v3/merchants/{merchantId}/stores/{reference}/terminalLogos`

### `AdyenManagementContracts2.Merchants.Stores.TerminalSettings`

- `get(merchantId:reference:)`: `GET /v3/merchants/{merchantId}/stores/{reference}/terminalSettings`
- `update(merchantId:reference:_:)`: `PATCH /v3/merchants/{merchantId}/stores/{reference}/terminalSettings`

### `AdyenManagementContracts2.Merchants.TerminalLogos`

- `get(merchantId:_:)`: `GET /v3/merchants/{merchantId}/terminalLogos`
- `update(merchantId:_:_:)`: `PATCH /v3/merchants/{merchantId}/terminalLogos`

### `AdyenManagementContracts2.Merchants.TerminalModels`

- `list(merchantId:)`: `GET /v3/merchants/{merchantId}/terminalModels`

### `AdyenManagementContracts2.Merchants.TerminalOrders`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/terminalOrders`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/terminalOrders`
- `get(merchantId:orderId:)`: `GET /v3/merchants/{merchantId}/terminalOrders/{orderId}`
- `update(merchantId:orderId:_:)`: `PATCH /v3/merchants/{merchantId}/terminalOrders/{orderId}`
- `cancel(merchantId:orderId:)`: `POST /v3/merchants/{merchantId}/terminalOrders/{orderId}/cancel`

### `AdyenManagementContracts2.Merchants.TerminalProducts`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/terminalProducts`

### `AdyenManagementContracts2.Merchants.TerminalSettings`

- `get(merchantId:)`: `GET /v3/merchants/{merchantId}/terminalSettings`
- `update(merchantId:_:)`: `PATCH /v3/merchants/{merchantId}/terminalSettings`

### `AdyenManagementContracts2.Merchants.TerminalThemes`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/terminalThemes`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/terminalThemes`
- `get(merchantId:id:)`: `GET /v3/merchants/{merchantId}/terminalThemes/{id}`
- `update(merchantId:id:_:)`: `PATCH /v3/merchants/{merchantId}/terminalThemes/{id}`
- `delete(merchantId:id:)`: `DELETE /v3/merchants/{merchantId}/terminalThemes/{id}`
- `apply(merchantId:id:)`: `POST /v3/merchants/{merchantId}/terminalThemes/{id}/apply`

### `AdyenManagementContracts2.Merchants.TerminalThemes.Assets`

- `create(merchantId:id:_:_:)`: `POST /v3/merchants/{merchantId}/terminalThemes/{id}/assets`
- `delete(merchantId:id:_:)`: `DELETE /v3/merchants/{merchantId}/terminalThemes/{id}/assets`

### `AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Replace`

- `callAsFunction(merchantId:id:_:_:)`: `POST /v3/merchants/{merchantId}/terminalThemes/{id}/assets/replace`

### `AdyenManagementContracts2.Merchants.TerminalThemes.Unapply`

- `callAsFunction(merchantId:)`: `POST /v3/merchants/{merchantId}/terminalThemes/unapply`

### `AdyenManagementContracts2.Merchants.Users`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/users`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/users`
- `get(merchantId:userId:)`: `GET /v3/merchants/{merchantId}/users/{userId}`
- `update(merchantId:userId:_:)`: `PATCH /v3/merchants/{merchantId}/users/{userId}`

### `AdyenManagementContracts2.Merchants.Webhooks`

- `list(merchantId:_:)`: `GET /v3/merchants/{merchantId}/webhooks`
- `create(merchantId:_:)`: `POST /v3/merchants/{merchantId}/webhooks`
- `get(merchantId:webhookId:)`: `GET /v3/merchants/{merchantId}/webhooks/{webhookId}`
- `update(merchantId:webhookId:_:)`: `PATCH /v3/merchants/{merchantId}/webhooks/{webhookId}`
- `delete(merchantId:webhookId:)`: `DELETE /v3/merchants/{merchantId}/webhooks/{webhookId}`
- `generateHmac(merchantId:webhookId:)`: `POST /v3/merchants/{merchantId}/webhooks/{webhookId}/generateHmac`
- `test(merchantId:webhookId:_:)`: `POST /v3/merchants/{merchantId}/webhooks/{webhookId}/test`

### `AdyenManagementContracts3.Stores`

- `list(_:)`: `GET /v3/stores`
- `create(_:)`: `POST /v3/stores`
- `get(storeId:)`: `GET /v3/stores/{storeId}`
- `update(storeId:_:)`: `PATCH /v3/stores/{storeId}`

### `AdyenManagementContracts3.Stores.TerminalLogos`

- `get(storeId:_:)`: `GET /v3/stores/{storeId}/terminalLogos`
- `update(storeId:_:_:)`: `PATCH /v3/stores/{storeId}/terminalLogos`

### `AdyenManagementContracts3.Stores.TerminalSettings`

- `get(storeId:)`: `GET /v3/stores/{storeId}/terminalSettings`
- `update(storeId:_:)`: `PATCH /v3/stores/{storeId}/terminalSettings`

### `AdyenManagementContracts3.Stores.TerminalThemes`

- `apply(storeId:id:)`: `POST /v3/stores/{storeId}/terminalThemes/{id}/apply`

### `AdyenManagementContracts3.Stores.TerminalThemes.Unapply`

- `callAsFunction(storeId:)`: `POST /v3/stores/{storeId}/terminalThemes/unapply`

### `AdyenManagementContracts3.Terminals`

- `list(_:)`: `GET /v3/terminals`
- `reassign(terminalId:_:)`: `POST /v3/terminals/{terminalId}/reassign`

### `AdyenManagementContracts3.Terminals.ScheduleActions`

- `callAsFunction(_:)`: `POST /v3/terminals/scheduleActions`

### `AdyenManagementContracts3.Terminals.TerminalLogos`

- `get(terminalId:)`: `GET /v3/terminals/{terminalId}/terminalLogos`
- `update(terminalId:_:)`: `PATCH /v3/terminals/{terminalId}/terminalLogos`

### `AdyenManagementContracts3.Terminals.TerminalSettings`

- `get(terminalId:)`: `GET /v3/terminals/{terminalId}/terminalSettings`
- `update(terminalId:_:)`: `PATCH /v3/terminals/{terminalId}/terminalSettings`

### `AdyenManagementContracts3.Terminals.TerminalThemes`

- `apply(terminalId:id:)`: `POST /v3/terminals/{terminalId}/terminalThemes/{id}/apply`

### `AdyenManagementContracts3.Terminals.TerminalThemes.Unapply`

- `callAsFunction(terminalId:)`: `POST /v3/terminals/{terminalId}/terminalThemes/unapply`

### `AdyenOpenBankingContracts.API.AccountVerification.Reports`

- `get(code:)`: `GET /obgateway/v1/accountVerification/reports/{code}`

### `AdyenOpenBankingContracts.API.AccountVerification.Routes`

- `create(_:)`: `POST /obgateway/v1/accountVerification/routes`

### `AdyenPOSMobileContracts.API.Sessions`

- `create(_:)`: `POST /checkout/possdk/v68/sessions`

### `AdyenPaymentContracts.API.AdjustAuthorisation`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/adjustAuthorisation`

### `AdyenPaymentContracts.API.Authorise`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/authorise`

### `AdyenPaymentContracts.API.Authorise3d`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/authorise3d`

### `AdyenPaymentContracts.API.Authorise3ds2`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/authorise3ds2`

### `AdyenPaymentContracts.API.Cancel`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/cancel`

### `AdyenPaymentContracts.API.CancelOrRefund`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/cancelOrRefund`

### `AdyenPaymentContracts.API.Capture`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/capture`

### `AdyenPaymentContracts.API.Donate`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/donate`

### `AdyenPaymentContracts.API.GetAuthenticationResult`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/getAuthenticationResult`

### `AdyenPaymentContracts.API.Refund`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/refund`

### `AdyenPaymentContracts.API.Retrieve3ds2Result`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/retrieve3ds2Result`

### `AdyenPaymentContracts.API.TechnicalCancel`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/technicalCancel`

### `AdyenPaymentContracts.API.VoidPendingRefund`

- `callAsFunction(_:)`: `POST /pal/servlet/Payment/v68/voidPendingRefund`

### `AdyenPaymentsAppContracts.API.Merchants`

- `generatePaymentsAppBoardingToken(merchantId:_:)`: `POST /v1/merchants/{merchantId}/generatePaymentsAppBoardingToken`

### `AdyenPaymentsAppContracts.API.Merchants.PaymentsApps`

- `list(merchantId:_:)`: `GET /v1/merchants/{merchantId}/paymentsApps`
- `revoke(merchantId:installationId:)`: `POST /v1/merchants/{merchantId}/paymentsApps/{installationId}/revoke`

### `AdyenPaymentsAppContracts.API.Merchants.Stores`

- `generatePaymentsAppBoardingToken(merchantId:storeId:_:)`: `POST /v1/merchants/{merchantId}/stores/{storeId}/generatePaymentsAppBoardingToken`

### `AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps`

- `list(merchantId:storeId:_:)`: `GET /v1/merchants/{merchantId}/stores/{storeId}/paymentsApps`

### `AdyenPayoutContracts.API.ConfirmThirdParty`

- `callAsFunction(_:)`: `POST /pal/servlet/Payout/v68/confirmThirdParty`

### `AdyenPayoutContracts.API.DeclineThirdParty`

- `callAsFunction(_:)`: `POST /pal/servlet/Payout/v68/declineThirdParty`

### `AdyenPayoutContracts.API.Payout`

- `callAsFunction(_:)`: `POST /pal/servlet/Payout/v68/payout`

### `AdyenPayoutContracts.API.StoreDetail`

- `callAsFunction(_:)`: `POST /pal/servlet/Payout/v68/storeDetail`

### `AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty`

- `callAsFunction(_:)`: `POST /pal/servlet/Payout/v68/storeDetailAndSubmitThirdParty`

### `AdyenPayoutContracts.API.SubmitThirdParty`

- `callAsFunction(_:)`: `POST /pal/servlet/Payout/v68/submitThirdParty`

### `AdyenPlatformsAccountContracts.API.CheckAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/checkAccountHolder`

### `AdyenPlatformsAccountContracts.API.CloseAccount`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/closeAccount`

### `AdyenPlatformsAccountContracts.API.CloseAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/closeAccountHolder`

### `AdyenPlatformsAccountContracts.API.CloseStores`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/closeStores`

### `AdyenPlatformsAccountContracts.API.CreateAccount`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/createAccount`

### `AdyenPlatformsAccountContracts.API.CreateAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/createAccountHolder`

### `AdyenPlatformsAccountContracts.API.DeleteBankAccounts`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/deleteBankAccounts`

### `AdyenPlatformsAccountContracts.API.DeleteLegalArrangements`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/deleteLegalArrangements`

### `AdyenPlatformsAccountContracts.API.DeletePayoutMethods`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/deletePayoutMethods`

### `AdyenPlatformsAccountContracts.API.DeleteShareholders`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/deleteShareholders`

### `AdyenPlatformsAccountContracts.API.DeleteSignatories`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/deleteSignatories`

### `AdyenPlatformsAccountContracts.API.GetAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/getAccountHolder`

### `AdyenPlatformsAccountContracts.API.GetTaxForm`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/getTaxForm`

### `AdyenPlatformsAccountContracts.API.GetUploadedDocuments`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/getUploadedDocuments`

### `AdyenPlatformsAccountContracts.API.SuspendAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/suspendAccountHolder`

### `AdyenPlatformsAccountContracts.API.UnSuspendAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/unSuspendAccountHolder`

### `AdyenPlatformsAccountContracts.API.UpdateAccount`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/updateAccount`

### `AdyenPlatformsAccountContracts.API.UpdateAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/updateAccountHolder`

### `AdyenPlatformsAccountContracts.API.UpdateAccountHolderState`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/updateAccountHolderState`

### `AdyenPlatformsAccountContracts.API.UploadDocument`

- `callAsFunction(_:)`: `POST /cal/services/Account/v6/uploadDocument`

### `AdyenPlatformsFundContracts.API.AccountHolderBalance`

- `get(_:)`: `POST /cal/services/Fund/v6/accountHolderBalance`

### `AdyenPlatformsFundContracts.API.AccountHolderTransactionList`

- `list(_:)`: `POST /cal/services/Fund/v6/accountHolderTransactionList`

### `AdyenPlatformsFundContracts.API.DebitAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Fund/v6/debitAccountHolder`

### `AdyenPlatformsFundContracts.API.PayoutAccountHolder`

- `callAsFunction(_:)`: `POST /cal/services/Fund/v6/payoutAccountHolder`

### `AdyenPlatformsFundContracts.API.RefundFundsTransfer`

- `callAsFunction(_:)`: `POST /cal/services/Fund/v6/refundFundsTransfer`

### `AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers`

- `callAsFunction(_:)`: `POST /cal/services/Fund/v6/refundNotPaidOutTransfers`

### `AdyenPlatformsFundContracts.API.SetupBeneficiary`

- `callAsFunction(_:)`: `POST /cal/services/Fund/v6/setupBeneficiary`

### `AdyenPlatformsFundContracts.API.TransferFunds`

- `callAsFunction(_:)`: `POST /cal/services/Fund/v6/transferFunds`

### `AdyenPlatformsNotificationContracts.API.CreateNotificationConfiguration`

- `callAsFunction(_:)`: `POST /cal/services/Notification/v6/createNotificationConfiguration`

### `AdyenPlatformsNotificationContracts.API.DeleteNotificationConfigurations`

- `callAsFunction(_:)`: `POST /cal/services/Notification/v6/deleteNotificationConfigurations`

### `AdyenPlatformsNotificationContracts.API.GetNotificationConfiguration`

- `callAsFunction(_:)`: `POST /cal/services/Notification/v6/getNotificationConfiguration`

### `AdyenPlatformsNotificationContracts.API.GetNotificationConfigurationList`

- `callAsFunction(_:)`: `POST /cal/services/Notification/v6/getNotificationConfigurationList`

### `AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration`

- `callAsFunction(_:)`: `POST /cal/services/Notification/v6/testNotificationConfiguration`

### `AdyenPlatformsNotificationContracts.API.UpdateNotificationConfiguration`

- `callAsFunction(_:)`: `POST /cal/services/Notification/v6/updateNotificationConfiguration`

### `AdyenPlatformsOnboardingContracts.API.GetOnboardingUrl`

- `callAsFunction(_:)`: `POST /cal/services/Hop/v6/getOnboardingUrl`

### `AdyenPlatformsOnboardingContracts.API.GetPciQuestionnaireUrl`

- `callAsFunction(_:)`: `POST /cal/services/Hop/v6/getPciQuestionnaireUrl`

### `AdyenRaiseDisputesContracts.API.Disputes`

- `list(_:)`: `GET /btl/api/v4/disputes`
- `create(_:)`: `POST /btl/api/v4/disputes`
- `get(disputeId:)`: `GET /btl/api/v4/disputes/{disputeId}`
- `update(disputeId:_:)`: `PATCH /btl/api/v4/disputes/{disputeId}`

### `AdyenRaiseDisputesContracts.API.Disputes.Attachments`

- `list(disputeId:)`: `GET /btl/api/v4/disputes/{disputeId}/attachments`
- `create(disputeId:_:)`: `POST /btl/api/v4/disputes/{disputeId}/attachments`
- `get(disputeId:attachmentId:)`: `GET /btl/api/v4/disputes/{disputeId}/attachments/{attachmentId}`
- `delete(disputeId:attachmentId:)`: `DELETE /btl/api/v4/disputes/{disputeId}/attachments/{attachmentId}`

### `AdyenRecurringContracts.API.CreatePermit`

- `callAsFunction(_:)`: `POST /pal/servlet/Recurring/v68/createPermit`

### `AdyenRecurringContracts.API.Disable`

- `callAsFunction(_:)`: `POST /pal/servlet/Recurring/v68/disable`

### `AdyenRecurringContracts.API.DisablePermit`

- `callAsFunction(_:)`: `POST /pal/servlet/Recurring/v68/disablePermit`

### `AdyenRecurringContracts.API.ListRecurringDetails`

- `callAsFunction(_:)`: `POST /pal/servlet/Recurring/v68/listRecurringDetails`

### `AdyenRecurringContracts.API.NotifyShopper`

- `callAsFunction(_:)`: `POST /pal/servlet/Recurring/v68/notifyShopper`

### `AdyenRecurringContracts.API.ScheduleAccountUpdater`

- `callAsFunction(_:)`: `POST /pal/servlet/Recurring/v68/scheduleAccountUpdater`

### `AdyenSessionAuthenticationContracts.API.Sessions`

- `create(_:)`: `POST /authe/api/v1/sessions`

### `AdyenSoftPOSContracts.API.Auth.Certificate`

- `create(_:)`: `POST /softposconfig/v3/auth/certificate`

### `AdyenStoredValueContracts.API.ChangeStatus`

- `callAsFunction(_:)`: `POST /pal/servlet/StoredValue/v46/changeStatus`

### `AdyenStoredValueContracts.API.CheckBalance`

- `callAsFunction(_:)`: `POST /pal/servlet/StoredValue/v46/checkBalance`

### `AdyenStoredValueContracts.API.Issue`

- `callAsFunction(_:)`: `POST /pal/servlet/StoredValue/v46/issue`

### `AdyenStoredValueContracts.API.Load`

- `callAsFunction(_:)`: `POST /pal/servlet/StoredValue/v46/load`

### `AdyenStoredValueContracts.API.MergeBalance`

- `callAsFunction(_:)`: `POST /pal/servlet/StoredValue/v46/mergeBalance`

### `AdyenStoredValueContracts.API.VoidTransaction`

- `callAsFunction(_:)`: `POST /pal/servlet/StoredValue/v46/voidTransaction`

### `AdyenTerminalManagementContracts.API.AssignTerminals`

- `callAsFunction(_:)`: `POST /postfmapi/terminal/v1/assignTerminals`

### `AdyenTerminalManagementContracts.API.FindTerminal`

- `callAsFunction(_:)`: `POST /postfmapi/terminal/v1/findTerminal`

### `AdyenTerminalManagementContracts.API.GetStoresUnderAccount`

- `callAsFunction(_:)`: `POST /postfmapi/terminal/v1/getStoresUnderAccount`

### `AdyenTerminalManagementContracts.API.GetTerminalDetails`

- `callAsFunction(_:)`: `POST /postfmapi/terminal/v1/getTerminalDetails`

### `AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount`

- `callAsFunction(_:)`: `POST /postfmapi/terminal/v1/getTerminalsUnderAccount`

### `AdyenTestCardsContracts.API.CreateTestCardRanges`

- `callAsFunction(_:)`: `POST /pal/services/TestCard/v1/createTestCardRanges`

### `AdyenTransfersContracts.API.Cashouts`

- `create(_:)`: `POST /btl/v4/cashouts`

### `AdyenTransfersContracts.API.Grants`

- `list(_:)`: `GET /btl/v4/grants`
- `create(_:_:)`: `POST /btl/v4/grants`
- `get(id:)`: `GET /btl/v4/grants/{id}`

### `AdyenTransfersContracts.API.Transactions`

- `list(_:)`: `GET /btl/v4/transactions`
- `get(id:)`: `GET /btl/v4/transactions/{id}`

### `AdyenTransfersContracts.API.Transfers`

- `list(_:)`: `GET /btl/v4/transfers`
- `create(_:_:)`: `POST /btl/v4/transfers`
- `returnFunds(transferId:_:_:)`: `POST /btl/v4/transfers/{transferId}/returns`
- `get(transferId:)`: `GET /btl/v4/transfers/{transferId}`

### `AdyenTransfersContracts.API.Transfers.Approve`

- `callAsFunction(_:_:)`: `POST /btl/v4/transfers/approve`

### `AdyenTransfersContracts.API.Transfers.Cancel`

- `callAsFunction(_:_:)`: `POST /btl/v4/transfers/cancel`

## Laws

- `Adyen.A2A.API.Laws.reads(_:)`
- `Adyen.Balance.Control.API.Laws.reads(_:)`
- `Adyen.Bin.Lookup.API.Laws.reads(_:)`
- `Adyen.Capital.API.Laws.reads(_:)`
- `Adyen.Checkout.API.Laws.reads(_:)`
- `Adyen.Cloud.Device.API.Laws.reads(_:)`
- `Adyen.Configuration.API.Laws.reads(_:)`
- `Adyen.Data.Protection.API.Laws.reads(_:)`
- `Adyen.Devices.API.Laws.reads(_:)`
- `Adyen.Disputes.API.Laws.reads(_:)`
- `Adyen.Document.Collector.API.Laws.reads(_:)`
- `Adyen.Foreign.Exchange.API.Laws.reads(_:)`
- `Adyen.Legal.Entity.API.Laws.reads(_:)`
- `Adyen.Management.API.Laws.reads(_:)`
- `Adyen.Open.Banking.API.Laws.reads(_:)`
- `Adyen.POS.Mobile.API.Laws.reads(_:)`
- `Adyen.Payment.API.Laws.reads(_:)`
- `Adyen.Payments.App.API.Laws.reads(_:)`
- `Adyen.Payout.API.Laws.reads(_:)`
- `Adyen.Platforms.Account.API.Laws.reads(_:)`
- `Adyen.Platforms.Fund.API.Laws.reads(_:)`
- `Adyen.Platforms.Notification.API.Laws.reads(_:)`
- `Adyen.Platforms.Onboarding.API.Laws.reads(_:)`
- `Adyen.Raise.Disputes.API.Laws.reads(_:)`
- `Adyen.Recurring.API.Laws.reads(_:)`
- `Adyen.Session.Authentication.API.Laws.reads(_:)`
- `Adyen.Soft.POS.API.Laws.reads(_:)`
- `Adyen.Stored.Value.API.Laws.reads(_:)`
- `Adyen.Terminal.Management.API.Laws.reads(_:)`
- `Adyen.Test.Cards.API.Laws.reads(_:)`
- `Adyen.Transfers.API.Laws.reads(_:)`

## Left out

- Older versions of an API whose newer version is here, and Adyen's `TransactionService`, an earlier description of the Raise disputes API. `Tests/Fixtures/NOTICE.md` lists each file that is taken and each that is not.
- Checking the HMAC signature of a webhook, and answering one. The products `Adyen Webhooks …` hold what Adyen sends, as types that read and write.
- Talking to a payment terminal over the local network, and encrypting its messages. `Adyen.Cloud.Device` sends through Adyen's cloud.
- Encrypting a card in the browser or the app, which Adyen's own components do. The encrypted fields are taken as text.
- Signing in with a user name and a password. The client sends an API key.
- Following the pages of a list by itself.

## Notice

The descriptions in `Tests/Fixtures` are Adyen's own, copied unchanged from [Adyen/adyen-openapi](https://github.com/Adyen/adyen-openapi/tree/80459a281fe4e41a5d81e5ff4545196fac04a3f6/json). They keep their own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Adyen, which neither makes nor endorses it.

Each API has a product, a module and a namespace of its own: `import Adyen_Checkout` builds no other API.

```swift
import Adyen_Checkout
import Adyen_HTTP_Client

let client = try Adyen.client(at: Adyen.origin(of: Adyen.Checkout.host, in: .test), key: "…", over: http)
let checkout = Adyen.Checkout.Path(Adyen.Checkout.API(over: client))
let payment = try await checkout.payments.create(
    amount: .init(currency: "EUR", value: 1000),
    merchantAccount: "YourMerchantAccount",
    paymentMethod: .idealDetails(.init(type: .ideal)),
    reference: "order 1",
    returnUrl: "https://shop.example/return"
)
```

`.live(prefix:region:)` is where calls move real money. `prefix` is the one Adyen gives your company, and it stands in the address of `Adyen.Host.checkout` and `Adyen.Host.payment` alone; `region` stands in those of `device` and `softPOS`. A key for test is refused in live, and the other way round.

Card numbers, security codes, PINs, passwords, keys and payment tokens show as `hidden` in a description or a dump, and `Adyen.Failure` hides a long run of digits in Adyen's words. The values themselves, once taken out of their type, print as any text, and so do free text (`additionalData`, a payment method of a type the description does not have), names, addresses and bank account numbers: do not log those.

`Adyen.Failure.refused` gives Adyen's error code, words and reference (`pspReference` or `requestId`). A 401 of the balance platform that asks for strong customer authentication gives its `WWW-Authenticate` header as `challenge`.

`swift run --traits Generator "Adyen Generator" generate --description Tests/Fixtures/CheckoutService-v72.json --profile Tests/Fixtures/profile-checkout.json --record Tests/Fixtures/record-checkout.json` writes the code of one API again, and `coverage` in the place of `generate`, without `--record`, lists what is missing.
