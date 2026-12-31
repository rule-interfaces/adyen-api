# Notice

The JSON files in this folder whose names end in a version, such as `CheckoutService-v72.json`, are Adyen's descriptions
of its APIs, copied unchanged from the folder `json` of https://github.com/Adyen/adyen-openapi on
`main`. The weekly update (`.github/workflows/update.yml`) copies them again, from the addresses in `source.json`, so the history
of each file says when its copy was made. A newer version of an API has a new file name and is taken by hand.

They are licensed under the MIT License, whose text stands in `LICENSE` beside them as it stands in that repository:
Copyright (c) 2017 Adyen bv; the update stops when that text changes. This package is not affiliated with Adyen.

## Taken

The newest version of each API. Each has a namespace of its own; `profile-<name>.json` holds what the generator is told
about it and `record-<name>.json` the names it gave.

| Namespace | Description | What it is |
|---|---|---|
| `Adyen.Checkout` | `CheckoutService-v72` | Adyen Checkout API |
| `Adyen.Payment` | `PaymentService-v68` | Adyen Payment API |
| `Adyen.Payout` | `PayoutService-v68` | Adyen Payout API |
| `Adyen.Recurring` | `RecurringService-v68` | Adyen Recurring API |
| `Adyen.Bin.Lookup` | `BinLookupService-v54` | Adyen BinLookup API |
| `Adyen.Stored.Value` | `StoredValueService-v46` | Adyen Stored Value API |
| `Adyen.Test.Cards` | `TestCardService-v1` | Adyen Test Cards API |
| `Adyen.Disputes` | `DisputeService-v30` | Disputes API |
| `Adyen.Data.Protection` | `DataProtectionService-v1` | Adyen Data Protection API |
| `Adyen.Document.Collector` | `DocumentCollectorService-v1` | Document Collector API |
| `Adyen.Management` | `ManagementService-v3` | Management API |
| `Adyen.Devices` | `ManagementDevicesService-v1` | Devices API |
| `Adyen.Payments.App` | `PaymentsAppService-v1` | Payments App API |
| `Adyen.POS.Mobile` | `SessionService-v68` | POS Mobile API |
| `Adyen.Soft.POS` | `SoftPOSConfigurationService-v3` | SoftPOS configuration API |
| `Adyen.Cloud.Device` | `CloudDeviceService-v1` | Cloud device API |
| `Adyen.Terminal.Management` | `TfmAPIService-v1` | POS Terminal Management API (deprecated) |
| `Adyen.Configuration` | `BalancePlatformService-v2` | Configuration API |
| `Adyen.Transfers` | `TransferService-v4` | Transfers API |
| `Adyen.Legal.Entity` | `LegalEntityService-v4` | Legal Entity Management API |
| `Adyen.Capital` | `CapitalService-v1` | Capital API |
| `Adyen.Balance.Control` | `BalanceControlService-v2` | Balance Control API |
| `Adyen.Raise.Disputes` | `RaiseDisputesService-v4` | Raise disputes API |
| `Adyen.Foreign.Exchange` | `ForeignExchangeService-v1` | Foreign Exchange API |
| `Adyen.Open.Banking` | `OpenBankingService-v1` | Open Banking API |
| `Adyen.A2A` | `A2APaymentsService-v1` | Account-to-Account (A2A) payments API |
| `Adyen.Session.Authentication` | `SessionAuthenticationService-v1` | Session authentication API |
| `Adyen.Platforms.Account` | `AccountService-v6` | Account API |
| `Adyen.Platforms.Fund` | `FundService-v6` | Fund API |
| `Adyen.Platforms.Onboarding` | `HopService-v6` | Hosted onboarding API |
| `Adyen.Platforms.Notification` | `NotificationConfigurationService-v6` | Notification Configuration API |
| `Adyen.Webhooks.Standard` | `Webhooks-v1` | Webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Accounting` | `BalancePlatformAccountingNotification-v3` | Accounting notifications: what Adyen sends to you, types only |
| `Adyen.Webhooks.Authentication` | `BalancePlatformAcsNotification-v1` | Authentication webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Balance` | `BalancePlatformBalanceNotification-v1` | Balance webhook: what Adyen sends to you, types only |
| `Adyen.Webhooks.Configuration` | `BalancePlatformConfigurationNotification-v2` | Configuration webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Disputes` | `BalancePlatformDisputeNotification-v1` | Dispute webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Capital` | `BalancePlatformGrantNotification-v1` | Capital webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Managed.Risk` | `BalancePlatformManagedRiskNotification-v1` | Managed risk webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Negative.Balance` | `BalancePlatformNegativeBalanceCompensationWarningNotification-v1` | Negative balance compensation warning: what Adyen sends to you, types only |
| `Adyen.Webhooks.Payments` | `BalancePlatformPaymentNotification-v1` | Payment webhooks (deprecated): what Adyen sends to you, types only |
| `Adyen.Webhooks.Relayed.Authorisation` | `BalancePlatformRelayedAuthorisationNotification-v4` | Authorization webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Reports` | `BalancePlatformReportNotification-v1` | Report webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Transactions` | `BalancePlatformTransactionNotification-v4` | Transaction webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Transfers` | `BalancePlatformTransferNotification-v4` | Transfer webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Forward` | `ForwardApiNotification-v1` | Forward API webhook: what Adyen sends to you, types only |
| `Adyen.Webhooks.Management` | `ManagementNotificationService-v3` | Management Webhooks: what Adyen sends to you, types only |
| `Adyen.Webhooks.Platforms` | `MarketPayNotificationService-v6` | Classic Platforms - Notifications: what Adyen sends to you, types only |
| `Adyen.Webhooks.Tokenization` | `TokenizationNotification-v1` | Tokenization webhooks: what Adyen sends to you, types only |

`TerminalAPI-v1` describes the messages to a payment terminal. Its paths (`/payment`, `/login` and the like) are no
addresses: a message goes to `sync` or `async` of the Cloud device API. So its types stand in `Adyen.Cloud.Device`.

## Not taken

- `TransactionService`, every version: it carries the title and the addresses of the Raise disputes API, which
  `RaiseDisputesService-v4` describes with more fields.
- The older versions of an API whose newer one is taken:
  - `AccountService`: v3, v4, v5
  - `BalanceControlService`: v1
  - `BalancePlatformAccountingNotification`: v1
  - `BalancePlatformConfigurationNotification`: v1
  - `BalancePlatformRelayedAuthorisationNotification`: v1, v2
  - `BalancePlatformService`: v1
  - `BalancePlatformTransferNotification`: v3
  - `BinLookupService`: v40, v50, v52, v53
  - `CheckoutService`: v37, v40, v41, v46, v49, v50, v51, v52, v53, v64, v65, v66, v67, v68, v69, v70, v71
  - `FundService`: v3, v5
  - `HopService`: v1, v5
  - `LegalEntityService`: v1, v2, v3
  - `ManagementNotificationService`: v1
  - `ManagementService`: v1
  - `MarketPayNotificationService`: v3, v4, v5
  - `NotificationConfigurationService`: v1, v2, v3, v4, v5
  - `PaymentService`: v25, v30, v40, v46, v49, v50, v51, v52, v64, v67
  - `PayoutService`: v30, v40, v50, v51, v52, v64, v67
  - `RaiseDisputesService`: v1, v2, v3
  - `RecurringService`: v25, v30, v40, v49, v67
  - `TransactionService`: v1, v2, v3
  - `TransferService`: v1, v2, v3

## Corrections

The generator reads the descriptions with the corrections of the profiles.

| Correction | Source |
|---|---|
| `sync` of `Adyen.Cloud.Device` takes a `TerminalAPIRequest` and gives a `TerminalAPIResponse`; the description says text | the words of the same operation, `TerminalAPI-v1`, and `cloudDeviceApi.ts` of github.com/Adyen/adyen-node-api-library |
| `async` takes the same request and is answered with the plain text `ok` | `cloudDeviceApi.ts` of the same library |
| a status 204 beside a 200 or 201 that has a body is taken out | the library, whose calls always give the body; the description repeats one general sentence there |
| a path parameter that two operations name in two ways (`id` and `balanceAccountId`) has one name | the same place in the address |
| the header `Idempotency-Key` of a reply is taken out: it repeats what the call sent | its description |
| `additionalData` of a standard webhook is a map of texts, as in the Checkout description | its examples hold fields the description does not list, such as `metadata.company`, `order-1-pspReference` and `hmacSignature` |
| not required: `counterparty` of a transfer (`Webhooks.Accounting`), `environment` and `type` of a relayed authentication, `executingUserKey` and `eventDate` of a classic platform notification, `address` of an account holder (`Platforms.Account`) | Adyen's own examples leave them out |
| a deprecated call says what takes its place | `x-deprecatedMessage` of the operation |
| amounts, percentages and rates that are a `number` are read as decimals | they are money, and a floating-point number is not exact |
| card numbers, security codes, PINs, passwords, keys and payment tokens are marked sensitive, so they do not print | their descriptions |

## Examples

The tests read and write 800 examples of the descriptions. These do not fit Adyen's own schemas (text that is no valid
Base64 or JSON, a number written as text, the fields of another event) and are left out:

- `Platforms.Account: post-checkAccountHolder-basic`
- `Disputes: post-supplyDefenseDocument-supply-defense-document`
- `Balance.Control: Response code 200: balances overview for company account`
- `Balance.Control: Response code 200: balances overview for merchant account`
- `Webhooks.Platforms: post-ACCOUNT_FUNDS_BELOW_THRESHOLD-accountFundsBelowThreshold`
- `Legal.Entity: post-documents-uploadDocument`
- `Legal.Entity: post-documents-uploadDocument-200`
- `Legal.Entity: patch-documents-id-updateDocument-200`
- `Webhooks.Platforms: post-DIRECT_DEBIT_INITIATED-directDebitInitiated`
- `Webhooks.Platforms: post-REFUND_FUNDS_TRANSFER-refundFundsTransfer`
- `Legal.Entity: post-legalEntities-id-pciQuestionnaires-generatePciTemplates-createPciQuestionnaire-200`
- `Legal.Entity: get-legalEntities-id-pciQuestionnaires-pciid-success-200`
- `Legal.Entity: post-legalEntities-id-termsOfService-createTermsofService-200`
