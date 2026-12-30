import Adyen_Webhooks_Configuration
import Testing

@Suite struct `Adyen.Webhooks.Configuration.Example Tests` {}

extension `Adyen.Webhooks.Configuration.Example Tests` {
    @Test
    func `the examples of Webhooks.Configuration are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.AccountHolderNotificationRequest.self,
                ##"{"data":{"accountHolder":{"capabilities":{"issueCard":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"receiveFromBalanceAccount":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"receiveFromTransferInstrument":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"sendToBalanceAccount":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"sendToTransferInstrument":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"}},"contactDetails":{"address":{"city":"Amsterdam","country":"NL","houseNumberOrName":"23","postalCode":"12345","street":"Main Street 1"},"email":"test@adyen.com","phone":{"number":"0612345678","type":"mobile"}},"description":"Shelly Eller","id":"AH00000000000000000001","legalEntityId":"LE00000000000000000001","reference":"YOUR_REFERENCE-2412C","status":"active"},"balancePlatform":"YOUR_BALANCE_PLATFORM"},"environment":"test","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.accountHolder.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.accountHolder.created-balancePlatform-accountHolder-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.AccountHolderNotificationRequest.self,
                ##"{"data":{"accountHolder":{"capabilities":{"sendToTransferInstrument":{"allowed":false,"enabled":true,"problems":[{"entity":{"id":"LE00000000000000000001","type":"LegalEntity"},"verificationErrors":[{"code":"2_902","message":"Terms Of Service forms are not accepted.","remediatingActions":[{"code":"2_902","message":"Accept TOS"}],"type":"invalidInput"}]},{"entity":{"id":"SE00000000000000000001","type":"BankAccount"},"verificationErrors":[{"code":"2_8037","message":"'bankStatement' was missing.","remediatingActions":[{"code":"1_703","message":"Upload a bank statement"}],"type":"dataMissing"}]},{"entity":{"id":"SE00000000000000000002","type":"BankAccount"},"verificationErrors":[{"code":"2_8037","message":"'bankStatement' was missing.","remediatingActions":[{"code":"1_703","message":"Upload a bank statement"}],"type":"dataMissing"}]},{"entity":{"id":"LE00000000000000000001","type":"LegalEntity"},"verificationErrors":[{"code":"2_8189","message":"'UBO through control' was missing.","remediatingActions":[{"code":"2_151","message":"Add 'organization.entityAssociations' of type 'uboThroughControl' to legal entity"}],"type":"dataMissing"},{"code":"1_50","message":"Organization details couldn't be verified","subErrors":[{"code":"1_5016","message":"The tax ID number couldn't be verified","remediatingActions":[{"code":"1_500","message":"Update organization details"},{"code":"1_501","message":"Upload a registration document"}],"type":"invalidInput"}],"type":"invalidInput"},{"code":"2_8067","message":"'Signatory' was missing.","remediatingActions":[{"code":"2_124","message":"Add 'organization.entityAssociations' of type 'signatory' to legal entity"}],"type":"dataMissing"}]}],"requested":true,"transferInstruments":[{"allowed":false,"enabled":true,"id":"SE00000000000000000001","requested":true,"verificationStatus":"pending"},{"allowed":false,"enabled":true,"id":"SE00000000000000000002","requested":true,"verificationStatus":"pending"}],"verificationStatus":"pending"}},"id":"AH00000000000000000001","legalEntityId":"LE00000000000000000001","reference":"YOUR_REFERENCE-2412C","status":"active"},"balancePlatform":"YOUR_BALANCE_PLATFORM"},"environment":"live","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.accountHolder.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.accountHolder.created-balancePlatform-accountHolder-created-lem-v3"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.AccountHolderNotificationRequest.self,
                ##"{"data":{"accountHolder":{"capabilities":{"sendToTransferInstrument":{"allowed":false,"enabled":true,"problems":[{"entity":{"id":"LE00000000000000000001","type":"BankAccount"},"verificationErrors":[{"code":"2_8037","message":"'bankStatement' was missing.","remediatingActions":[{"code":"1_703","message":"Upload a bank statement"}],"type":"dataMissing"}]}],"requested":true,"verificationStatus":"invalid"}},"description":"Shelly Eller","id":"AH00000000000000000001","legalEntityId":"LE00000000000000000001","reference":"YOUR_REFERENCE-2412C","status":"active"},"balancePlatform":"YOUR_BALANCE_PLATFORM"},"environment":"test","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.accountHolder.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.accountHolder.updated-balancePlatform-accountHolder-updated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.AccountHolderNotificationRequest.self,
                ##"{"data":{"accountHolder":{"capabilities":{"sendToTransferInstrument":{"allowed":false,"enabled":true,"problems":[{"entity":{"id":"LE00000000000000000001","type":"LegalEntity"},"verificationErrors":[{"code":"2_902","message":"Terms Of Service forms are not accepted.","remediatingActions":[{"code":"2_902","message":"Accept TOS"}],"type":"invalidInput"}]},{"entity":{"id":"SE00000000000000000001","type":"BankAccount"},"verificationErrors":[{"code":"2_8037","message":"'bankStatement' was missing.","remediatingActions":[{"code":"1_703","message":"Upload a bank statement"}],"type":"dataMissing"}]},{"entity":{"id":"SE00000000000000000002","type":"BankAccount"},"verificationErrors":[{"code":"2_8037","message":"'bankStatement' was missing.","remediatingActions":[{"code":"1_703","message":"Upload a bank statement"}],"type":"dataMissing"}]},{"entity":{"id":"LE00000000000000000001","type":"LegalEntity"},"verificationErrors":[{"code":"2_8189","message":"'UBO through control' was missing.","remediatingActions":[{"code":"2_151","message":"Add 'organization.entityAssociations' of type 'uboThroughControl' to legal entity"}],"type":"dataMissing"},{"code":"1_50","message":"Organization details couldn't be verified","subErrors":[{"code":"1_5016","message":"The tax ID number couldn't be verified","remediatingActions":[{"code":"1_500","message":"Update organization details"},{"code":"1_501","message":"Upload a registration document"}],"type":"invalidInput"}],"type":"invalidInput"},{"code":"2_8067","message":"'Signatory' was missing.","remediatingActions":[{"code":"2_124","message":"Add 'organization.entityAssociations' of type 'signatory' to legal entity"}],"type":"dataMissing"}]}],"requested":true,"transferInstruments":[{"allowed":false,"enabled":true,"id":"SE00000000000000000001","requested":true,"verificationStatus":"pending"},{"allowed":false,"enabled":true,"id":"SE00000000000000000002","requested":true,"verificationStatus":"pending"}],"verificationStatus":"pending"}},"id":"AH00000000000000000001","legalEntityId":"LE00000000000000000001","reference":"YOUR_REFERENCE-2412C","status":"active"},"balancePlatform":"YOUR_BALANCE_PLATFORM"},"environment":"live","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.accountHolder.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.accountHolder.updated-balancePlatform-accountHolder-updated-lem-v3"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.BalanceAccountNotificationRequest.self,
                ##"{"data":{"balanceAccount":{"accountHolderId":"AH00000000000000000001","defaultCurrencyCode":"EUR","id":"BA00000000000000000001","status":"active"},"balancePlatform":"YOUR_BALANCE_PLATFORM"},"environment":"test","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.balanceAccount.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccount.created-balancePlatform-balanceAccount-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.TopUpConfigurationEventRequest.self,
                ##"{"data":{"accountId":"BA00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2026-04-17T10:30:00+01:00","webhookTopUpConfiguration":{"counterparty":{"transferInstrumentId":"SE00000000000000000001"},"description":"Top up when balance is low","id":"TU4227C224555B5FTD2NT2JV4WN5","mandate":{"creationDate":"2026-04-17T10:30:00+01:00","reference":"MND00000000000000000001"},"referenceForBeneficiary":"TopUpFromSavings","status":"active","topUpAmount":{"fixedAmount":{"currency":"EUR","value":10000}},"trigger":{"schedule":"weekly","threshold":{"currency":"EUR","value":5000}}}},"environment":"test","timestamp":"2026-04-17T10:30:00+01:00","type":"balancePlatform.balanceAccount.recurringTopUp.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccount.recurringTopUp.created-balancePlatform-recurringTopUp-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.BalancePlatformNotificationResponse.self,
                ##"{"notificationResponse":"[accepted]"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccount.recurringTopUp.created-balancePlatform-recurringTopUp-created-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.TopUpConfigurationEventRequest.self,
                ##"{"data":{"accountId":"BA00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2026-04-17T10:30:00+01:00","webhookTopUpConfiguration":{"counterparty":{"transferInstrumentId":"SE00000000000000000001"},"description":"Top up when balance is low","id":"TU4227C224555B5FTD2NT2JV4WN5","mandate":{"creationDate":"2026-04-17T10:30:00+01:00","reference":"MND00000000000000000001"},"referenceForBeneficiary":"TopUpFromSavings","status":"active","topUpAmount":{"fixedAmount":{"currency":"EUR","value":10000}},"trigger":{"schedule":"weekly","threshold":{"currency":"EUR","value":5000}}}},"environment":"test","timestamp":"2026-04-17T16:20:00+01:00","type":"balancePlatform.balanceAccount.recurringTopUp.deleted"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccount.recurringTopUp.deleted-balancePlatform-recurringTopUp-deleted"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.TopUpConfigurationUpdatedEventRequest.self,
                ##"{"data":{"accountId":"BA00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2026-04-17T10:30:00+01:00","webhookTopUpConfiguration":{"counterparty":{"transferInstrumentId":"SE00000000000000000001"},"description":"Top up when balance is low - updated","disabledReason":"counterpartyAccountBlocked","id":"TU4227C224555B5FTD2NT2JV4WN5","mandate":{"creationDate":"2026-04-17T10:30:00+01:00","reference":"MND00000000000000000001"},"reasonDetail":"The counterparty account is blocked.","referenceForBeneficiary":"TopUpFromSavings","status":"inactive","topUpAmount":{"fixedAmount":{"currency":"EUR","value":15000}},"trigger":{"schedule":"monthly","threshold":{"currency":"EUR","value":3000}}}},"environment":"test","timestamp":"2026-04-17T14:45:00+01:00","type":"balancePlatform.balanceAccount.recurringTopUp.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccount.recurringTopUp.updated-balancePlatform-recurringTopUp-updated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.BalanceAccountNotificationRequest.self,
                ##"{"data":{"balanceAccount":{"accountHolderId":"AH00000000000000000001","defaultCurrencyCode":"EUR","id":"BA00000000000000000001","status":"active","timeZone":"Europe/Amsterdam"},"balancePlatform":"YOUR_BALANCE_PLATFORM"},"environment":"test","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.balanceAccount.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccount.updated-balancePlatform-balanceAccount-updated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.SweepConfigurationNotificationRequest.self,
                ##"{"data":{"accountId":"BA00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","sweep":{"counterparty":{"balanceAccountId":"BA00000000000000000002"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN5","schedule":{"type":"weekly"},"status":"active","targetAmount":{"currency":"EUR","value":0},"triggerAmount":{"currency":"EUR","value":0},"type":"push"}},"environment":"test","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.balanceAccountSweep.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccountSweep.created-balancePlatform-sweep-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.SweepConfigurationNotificationRequest.self,
                ##"{"data":{"accountId":"BA00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","sweep":{"counterparty":{"balanceAccountId":"BA00000000000000000002"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN5","schedule":{"type":"weekly"},"status":"active","targetAmount":{"currency":"EUR","value":0},"triggerAmount":{"currency":"EUR","value":0},"type":"push"}},"environment":"test","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.balanceAccountSweep.deleted"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccountSweep.deleted-balancePlatform-sweep-deleted"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.SweepConfigurationNotificationRequest.self,
                ##"{"data":{"accountId":"BA00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","sweep":{"counterparty":{"balanceAccountId":"BA00000000000000000002"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN5","schedule":{"type":"weekly"},"status":"inactive","targetAmount":{"currency":"EUR","value":0},"triggerAmount":{"currency":"EUR","value":0},"type":"push"}},"environment":"test","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.balanceAccountSweep.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccountSweep.updated-balancePlatform-sweep-updated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.SweepExecutionNotificationRequest.self,
                ##"{"data":{"balanceAccountId":"BA00000000000000000001","balanceAccountSweepId":"SWPC4227C224555B5FTD2NT2JV4WN5","balancePlatform":"YOUR_BALANCE_PLATFORM","id":"SWPE00000000000000000000000003","result":"failed","resultDetails":{"reason":"Missing capabilities","reasonCode":"missingCapabilities"},"triggeredAt":"2026-05-11T12:52:00Z"},"environment":"test","timestamp":"2026-05-11T12:52:00.727Z","type":"balancePlatform.balanceAccountSweepExecution.failed"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccountSweepExecution.failed-balancePlatform-sweep-execution-failed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.SweepExecutionNotificationRequest.self,
                ##"{"data":{"balanceAccountId":"BA00000000000000000001","balanceAccountSweepId":"SWPC4227C224555B5FTD2NT2JV4WN5","balancePlatform":"YOUR_BALANCE_PLATFORM","id":"SWPE00000000000000000000000002","result":"skipped","resultDetails":{"reason":"No balance to pay out","reasonCode":"noBalanceToPayOut"},"triggeredAt":"2026-05-11T13:02:00Z"},"environment":"test","timestamp":"2026-05-11T13:02:00.982Z","type":"balancePlatform.balanceAccountSweepExecution.skipped"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccountSweepExecution.skipped-balancePlatform-sweep-execution-skipped"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.SweepExecutionNotificationRequest.self,
                ##"{"data":{"balanceAccountId":"BA00000000000000000001","balanceAccountSweepId":"SWPC4227C224555B5FTD2NT2JV4WN5","balancePlatform":"YOUR_BALANCE_PLATFORM","id":"SWPE00000000000000000000000001","result":"succeeded","resultDetails":{"transferId":"1VVF0D5U66PIUIVP"},"triggeredAt":"2026-05-11T12:57:00Z"},"environment":"test","timestamp":"2026-05-11T12:57:01.346Z","type":"balancePlatform.balanceAccountSweepExecution.succeeded"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.balanceAccountSweepExecution.succeeded-balancePlatform-sweep-execution-succeeded"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.CardOrderNotificationRequest.self,
                ##"{"data":{"card":{"status":"processing"},"cardOrderItemId":"OI00000000000000000000001","paymentInstrumentId":"PI00000000000000000000001","pin":{"status":"processing"},"shippingMethod":"dhlInternationalExpressBulk"},"environment":"test","type":"balancePlatform.cardorder.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.cardorder.created-balancePlatform-cardorder-created-processing"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.CardOrderNotificationRequest.self,
                ##"{"data":{"card":{"errorMessage":"Unknown value in the image field","status":"rejected"},"cardOrderItemId":"OI00000000000000000000001","paymentInstrumentId":"PI00000000000000000000001","pin":{"errorMessage":"Unknown value in the image field","status":"rejected"},"shippingMethod":"dhlInternationalExpressBulk"},"environment":"test","type":"balancePlatform.cardorder.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.cardorder.created-balancePlatform-cardorder-created-rejected"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.CardOrderNotificationRequest.self,
                ##"{"data":{"card":{"status":"produced"},"cardOrderItemId":"OI00000000000000000000001","paymentInstrumentId":"PI00000000000000000000001","pin":{"status":"produced"},"shippingMethod":"dhlInternationalExpressBulk"},"environment":"test","type":"balancePlatform.cardorder.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.cardorder.updated-balancePlatform-cardorder-updated-produced"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.CardOrderNotificationRequest.self,
                ##"{"data":{"card":{"status":"shipped","trackingNumber":"12345ABCDEF"},"cardOrderItemId":"OI00000000000000000000001","paymentInstrumentId":"PI00000000000000000000001","shippingMethod":"laposteLettreVert"},"environment":"test","type":"balancePlatform.cardorder.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.cardorder.updated-balancePlatform-cardorder-updated-shipped-card"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.CardOrderNotificationRequest.self,
                ##"{"data":{"cardOrderItemId":"OI00000000000000000000001","paymentInstrumentId":"PI00000000000000000000001","pin":{"status":"shipped","trackingNumber":"9876543210"},"shippingMethod":"dhlInternationalExpressLetter"},"environment":"test","type":"balancePlatform.cardorder.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.cardorder.updated-balancePlatform-cardorder-updated-shipped-pin"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.PaymentNotificationRequest.self,
                ##"{"data":{"balancePlatform":"YOUR_BALANCE_PLATFORM","paymentInstrument":{"balanceAccountId":"BA00000000000000000001","card":{"bin":"555544","brand":"mc","brandVariant":"mc","cardholderName":"Carl Holden","expiration":{"month":"04","year":"2030"},"formFactor":"virtual","lastFour":"2732","number":"4010100000000000000"},"description":"C. Holden - card","id":"PI00000000000000000001","issuingCountryCode":"GB","status":"active","type":"card"}},"environment":"test","timestamp":"2026-03-24T09:30:12+01:00","type":"balancePlatform.paymentInstrument.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.paymentInstrument.created-01.balancePlatform-paymentInstrument-card-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.PaymentNotificationRequest.self,
                ##"{"data":{"balancePlatform":"YOUR_BALANCE_PLATFORM","paymentInstrument":{"balanceAccountId":"BA00000000000000000001","bankAccount":{"iban":"NL11ADYB00000000","type":"iban"},"id":"PI00000000000000000001","issuingCountryCode":"NL","status":"active","type":"bankAccount"}},"environment":"test","timestamp":"2026-03-24T09:30:12+01:00","type":"balancePlatform.paymentInstrument.created"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.paymentInstrument.created-02.balancePlatform-paymentInstrument-business-account-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.PaymentNotificationRequest.self,
                ##"{"data":{"balancePlatform":"YOUR_BALANCE_PLATFORM","paymentInstrument":{"balanceAccountId":"BA00000000000000000001","card":{"bin":"555544","brand":"mc","brandVariant":"mc","cardholderName":"Carl Holden","expiration":{"month":"04","year":"2024"},"formFactor":"virtual","lastFour":"2732","number":"4010100000000000000"},"description":"C. Holden - card","id":"PI00000000000000000001","issuingCountryCode":"GB","status":"suspended","type":"card"}},"environment":"test","timestamp":"2024-12-15T15:42:03+01:00","type":"balancePlatform.paymentInstrument.updated"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.paymentInstrument.updated-balancePlatform-paymentInstrument-updated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Configuration.ScoreNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S.Hopper - Staff 123","id":"AH00000000000000000000001","reference":"YOUR_ACCOUNT_HOLDER_REFERENCE"},"accountHolderStatus":"Active","automatedActions":["bumpKYCTier"],"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2023-03-16T13:58:31+01:00","id":"V4HZ4RBFJGXXGN82","riskScore":67,"scoreSignalsTriggered":["DistinctAddressUsage","HighNumberOfLegalEntitiesInIdentity","HighNumberOfAccountsInIdentity","AccountAge","LEMCountry","LegalEntityEmailReferral"],"signalSourceTypes":["LegalEntityEmailReferral"]},"environment":"test","timestamp":"2023-03-16T13:58:31+01:00","type":"balancePlatform.score.triggered"}"##
            ),
            "Webhooks.Configuration|post-balancePlatform.score.triggered-balancePlatform-score-triggered"
        )
    }
}
