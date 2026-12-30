import Adyen_Configuration
import Testing

@Suite struct `Adyen.Configuration.Example Tests` {}

extension `Adyen.Configuration.Example Tests` {
    @Test
    func `the examples of Configuration are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.AccountHolders.Request.Create.self,
                ##"{"description":"Account holder used for international payments and payouts","legalEntityId":"LE322JV223222D5GG42KN6869","reference":"S.Eller-001"}"##
            ),
            "Configuration|post-accountHolders-createAccountHolder"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.AccountHolder.self,
                ##"{"balancePlatform":"YOUR_BALANCE_PLATFORM","capabilities":{"receiveFromBalanceAccount":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"receiveFromPlatformPayments":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"sendToBalanceAccount":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"sendToTransferInstrument":{"allowed":false,"enabled":true,"requested":true,"requestedSettings":{"interval":"daily","maxAmount":{"currency":"EUR","value":0}},"verificationStatus":"pending"}},"description":"Account holder used for international payments and payouts","id":"AH3227C223222H5J4DCLW9VBV","legalEntityId":"LE322JV223222D5GG42KN6869","reference":"S.Eller-001","status":"active"}"##
            ),
            "Configuration|post-accountHolders-createAccountHolder-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.AccountHolder.self,
                ##"{"balancePlatform":"YOUR_BALANCE_PLATFORM","capabilities":{"receiveFromBalanceAccount":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"receiveFromPlatformPayments":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"sendToBalanceAccount":{"allowed":false,"enabled":true,"requested":true,"verificationStatus":"pending"},"sendToTransferInstrument":{"allowed":false,"enabled":true,"requested":true,"transferInstruments":[{"allowed":false,"enabled":true,"id":"SE322KH223222F5GXZFNM3BGP","requested":true,"verificationStatus":"pending"}],"verificationStatus":"pending"}},"description":"Account holder used for international payments and payouts","id":"AH3227C223222C5GXQXF658WB","legalEntityId":"LE322JV223222D5GG42KN6869","reference":"S.Eller-001","status":"active"}"##
            ),
            "Configuration|get-accountHolders-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.AccountHolders.Request.Update.self,
                ##"{"capabilities":{"receivePayments":{"requested":true}},"description":"Account holder used for international payments and payouts","reference":"S.Eller-001"}"##
            ),
            "Configuration|patch-accountHolders-id-requestAccountHolderCapability"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.AccountHolders.Request.Update.self,
                ##"{"status":"closed"}"##
            ),
            "Configuration|patch-accountHolders-id-updateAccountHolderStatus"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.AccountHolder.self,
                ##"{"balancePlatform":"YOUR_BALANCE_PLATFORM","capabilities":{"receivePayments":{"allowed":false,"enabled":false,"requested":true,"verificationStatus":"pending"}},"description":"Account holder used for international payments and payouts","id":"AH3227C223222C5GKR23686TF","legalEntityId":"LE322JV223222F5GKQZZ9DS99","reference":"S.Eller-001","status":"active"}"##
            ),
            "Configuration|patch-accountHolders-id-requestAccountHolderCapability-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.AccountHolder.self,
                ##"{"balancePlatform":"YOUR_BALANCE_PLATFORM","description":"Account holder used for international payments and payouts","id":"AH3227C223222C5GKR23686TF","legalEntityId":"LE322JV223222F5GKQZZ9DS99","reference":"S.Eller-001","status":"closed"}"##
            ),
            "Configuration|patch-accountHolders-id-updateAccountHolderStatus-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaginatedBalanceAccountsResponse.self,
                ##"{"balanceAccounts":[{"accountHolderId":"AH32272223222B5CTBMZT6W2V","defaultCurrencyCode":"EUR","description":"S. Hopper - Main Account","id":"BA32272223222B5CTDNB66W2Z","reference":"YOUR_REFERENCE-X173L","status":"active","timeZone":"Europe/Amsterdam"},{"accountHolderId":"AH32272223222B5CTBMZT6W2V","defaultCurrencyCode":"EUR","description":"S. Hopper - Main Account","id":"BA32272223222B5CTDQPM6W2H","reference":"YOUR_REFERENCE-X173L","status":"active","timeZone":"Europe/Amsterdam"},{"accountHolderId":"AH32272223222B5CTBMZT6W2V","defaultCurrencyCode":"EUR","description":"S. Hopper - Main Account","id":"BA32272223222B5CVF5J63LMW","reference":"YOUR_REFERENCE-X173L","status":"active","timeZone":"Europe/Amsterdam"}],"hasNext":true,"hasPrevious":false}"##
            ),
            "Configuration|get-accountHolders-id-balanceAccounts-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.GetTaxFormResponse.self,
                ##"{"content":"JVBERi0xLjcKJcfsj6IKJSVJbnZvY2F0aW9uOiBwYXRoL2dzd2luNjQuZXhlIC1kRGlzcGxh","contentType":"application/pdf"}"##
            ),
            "Configuration|get-accountHolders-id-taxForms-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Request.Create.self,
                ##"{"accountHolderId":"AH32272223222C5GXTD343TKP","description":"S.Hopper - Main balance account"}"##
            ),
            "Configuration|post-balanceAccounts-createBalanceAccount"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Request.Create.self,
                ##"{"accountHolderId":"AH0000000000000000000001","defaultCurrencyCode":"CAD","description":"CAD Balance Account","timeZone":"America/Toronto"}"##
            ),
            "Configuration|post-balanceAccounts-createBalanceAccountCAD"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Request.Create.self,
                ##"{"accountHolderId":"AH0000000000000000000001","defaultCurrencyCode":"GBP","description":"GBP Balance Account","timeZone":"Europe/London"}"##
            ),
            "Configuration|post-balanceAccounts-createBalanceAccountGBP"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Request.Create.self,
                ##"{"accountHolderId":"AH0000000000000000000001","defaultCurrencyCode":"USD","description":"USD Balance Account","timeZone":"America/Chicago"}"##
            ),
            "Configuration|post-balanceAccounts-createBalanceAccountUSD"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccount.self,
                ##"{"accountHolderId":"AH32272223222C5GXTD343TKP","balances":[{"available":0,"balance":0,"currency":"EUR","reserved":0}],"defaultCurrencyCode":"EUR","description":"S.Hopper - Main balance account","id":"BA3227C223222H5J4DCGQ9V9L","status":"active","timeZone":"Europe/Amsterdam"}"##
            ),
            "Configuration|post-balanceAccounts-createBalanceAccount-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccount.self,
                ##"{"accountHolderId":"AH0000000000000000000001","balances":[{"available":0,"balance":0,"currency":"CAD","pending":0,"reserved":0}],"defaultCurrencyCode":"CAD","description":"CAD Balance Account","id":"BA0000000000000000000001","status":"active","timeZone":"America/Toronto"}"##
            ),
            "Configuration|post-balanceAccounts-createBalanceAccountCAD-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccount.self,
                ##"{"accountHolderId":"AH0000000000000000000001","balances":[{"available":0,"balance":0,"currency":"GBP","pending":0,"reserved":0}],"defaultCurrencyCode":"GBP","description":"GBP Balance Account","id":"BA0000000000000000000001","status":"active","timeZone":"Europe/London"}"##
            ),
            "Configuration|post-balanceAccounts-createBalanceAccountGBP-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccount.self,
                ##"{"accountHolderId":"AH0000000000000000000001","balances":[{"available":0,"balance":0,"currency":"USD","pending":0,"reserved":0}],"defaultCurrencyCode":"USD","description":"USD Balance Account","id":"BA0000000000000000000001","status":"active","timeZone":"America/Chicago"}"##
            ),
            "Configuration|post-balanceAccounts-createBalanceAccountUSD-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceSweepConfigurationsResponse.self,
                ##"{"hasNext":false,"hasPrevious":false,"sweeps":[{"counterparty":{"balanceAccountId":"BA32272223222B5FTD2KR6TJD"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN5","schedule":{"type":"daily"},"status":"active","targetAmount":{"currency":"EUR","value":0},"triggerAmount":{"currency":"EUR","value":0},"type":"push"}]}"##
            ),
            "Configuration|get-balanceAccounts-balanceAccountId-sweeps-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Sweeps.Request.Create.self,
                ##"{"counterparty":{"merchantAccount":"YOUR_MERCHANT_ACCOUNT"},"currency":"EUR","schedule":{"type":"balance"},"status":"active","triggerAmount":{"currency":"EUR","value":50000},"type":"pull"}"##
            ),
            "Configuration|post-balanceAccounts-balanceAccountId-sweeps-createSweep-pull"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Sweeps.Request.Create.self,
                ##"{"counterparty":{"balanceAccountId":"BA32278887611B5FTD2KR6TJD"},"currency":"EUR","schedule":{"type":"weekly"},"status":"active","triggerAmount":{"currency":"EUR","value":50000},"type":"push"}"##
            ),
            "Configuration|post-balanceAccounts-balanceAccountId-sweeps-createSweep-push"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Sweeps.Request.Create.self,
                ##"{"category":"bank","counterparty":{"transferInstrumentId":"SE322JV223222J5HGLCGF2WDV"},"currency":"EUR","priorities":["fast","instant"],"schedule":{"type":"weekly"},"status":"active","triggerAmount":{"currency":"EUR","value":50000},"type":"push"}"##
            ),
            "Configuration|post-balanceAccounts-balanceAccountId-sweeps-createSweep-push-priorities"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.SweepConfigurationV2.self,
                ##"{"counterparty":{"merchantAccount":"YOUR_MERCHANT_ACCOUNT"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN5","schedule":{"type":"balance"},"status":"active","triggerAmount":{"currency":"EUR","value":50000},"type":"pull"}"##
            ),
            "Configuration|post-balanceAccounts-balanceAccountId-sweeps-createSweep-pull-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.SweepConfigurationV2.self,
                ##"{"counterparty":{"balanceAccountId":"BA32278887611B5FTD2KR6TJD"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN5","schedule":{"type":"weekly"},"status":"active","triggerAmount":{"currency":"EUR","value":50000},"type":"push"}"##
            ),
            "Configuration|post-balanceAccounts-balanceAccountId-sweeps-createSweep-push-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.SweepConfigurationV2.self,
                ##"{"category":"bank","counterparty":{"transferInstrumentId":"SE322JV223222J5HGLCGF2WDV"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN9","priorities":["fast","instant"],"schedule":{"type":"weekly"},"status":"active","triggerAmount":{"currency":"EUR","value":50000},"type":"push"}"##
            ),
            "Configuration|post-balanceAccounts-balanceAccountId-sweeps-createSweep-push-priorities-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.SweepConfigurationV2.self,
                ##"{"counterparty":{"balanceAccountId":"BA32272223222B5FTD2KR6TJD"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN5","schedule":{"type":"daily"},"status":"active","targetAmount":{"currency":"EUR","value":0},"triggerAmount":{"currency":"EUR","value":0},"type":"push"}"##
            ),
            "Configuration|get-balanceAccounts-balanceAccountId-sweeps-sweepId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Sweeps.Request.Update.self,
                ##"{"status":"inactive"}"##
            ),
            "Configuration|patch-balanceAccounts-balanceAccountId-sweeps-sweepId-updateSweep-status"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.SweepConfigurationV2.self,
                ##"{"counterparty":{"merchantAccount":"YOUR_MERCHANT_ACCOUNT"},"currency":"EUR","id":"SWPC4227C224555B5FTD2NT2JV4WN5","schedule":{"type":"balance"},"status":"inactive","triggerAmount":{"currency":"EUR","value":50000},"type":"pull"}"##
            ),
            "Configuration|patch-balanceAccounts-balanceAccountId-sweeps-sweepId-updateSweep-status-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccount.self,
                ##"{"accountHolderId":"AH32272223222B59K6RTQBFNZ","balances":[{"available":0,"balance":0,"currency":"EUR","pending":0,"pendingAvailable":0,"reserved":0}],"defaultCurrencyCode":"EUR","id":"BA3227C223222B5BLP6JQC3FD","status":"active","timeZone":"Europe/Amsterdam"}"##
            ),
            "Configuration|get-balanceAccounts-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.Request.Update.self,
                ##"{"timeZone":"Europe/Amsterdam"}"##
            ),
            "Configuration|patch-balanceAccounts-id-updateBalanceAccount"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccount.self,
                ##"{"accountHolderId":"AH32272223222B5GFSNVGFFM7","balances":[{"available":0,"balance":0,"currency":"EUR","reserved":0}],"defaultCurrencyCode":"EUR","id":"BA32272223222B59K6ZXHBFN6","status":"active","timeZone":"Europe/Amsterdam"}"##
            ),
            "Configuration|patch-balanceAccounts-id-updateBalanceAccount-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaginatedPaymentInstrumentsResponse.self,
                ##"{"hasNext":true,"hasPrevious":false,"paymentInstruments":[{"balanceAccountId":"BA32272223222B59CZ3T52DKZ","card":{"bin":"555544","brand":"mc","brandVariant":"mc","cardholderName":"name","expiration":{"month":"12","year":"2022"},"formFactor":"virtual","lastFour":"2357","number":"************2357"},"id":"PI32272223222B59M5TM658DT","issuingCountryCode":"GB","status":"active","type":"card"},{"balanceAccountId":"BA32272223222B59CZ3T52DKZ","card":{"bin":"555544","brand":"mc","brandVariant":"mc","cardholderName":"name","expiration":{"month":"01","year":"2023"},"formFactor":"virtual","lastFour":"8331","number":"************8331"},"id":"PI32272223222B59PXDGQDLSF","issuingCountryCode":"GB","status":"active","type":"card"}]}"##
            ),
            "Configuration|get-balanceAccounts-id-paymentInstruments-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalancePlatform.self,
                ##"{"id":"YOUR_BALANCE_PLATFORM","status":"Active"}"##
            ),
            "Configuration|get-balancePlatforms-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaginatedAccountHoldersResponse.self,
                ##"{"accountHolders":[{"description":"Test-305","id":"AH32272223222B5GFSNSXFFL9","legalEntityId":"LE3227C223222D5D8S5S33M4M","reference":"LegalEntity internal error test","status":"active"},{"description":"Test-751","id":"AH32272223222B5GFSNVGFFM7","legalEntityId":"LE3227C223222D5D8S5TT3SRX","reference":"LegalEntity internal error test","status":"active"},{"description":"Explorer Holder","id":"AH32272223222B5GFWNRFFVR6","legalEntityId":"LE3227C223222D5D8S5TT3SRX","reference":"Account from the Explorer Holder","status":"active"}],"hasNext":true,"hasPrevious":true}"##
            ),
            "Configuration|get-balancePlatforms-id-accountHolders-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaginatedGetCardOrderResponse.self,
                ##"{"cardOrders":[{"beginDate":"2022-12-05T00:00:00+01:00","cardManufacturingProfileId":"UNIQUE_CARD_MANUFACTURER_PROFILE_ID","endDate":"2022-12-06T00:00:00+01:00","id":"UNIQUE_CARD_ORDER_ID","lockDate":"2023-04-14T16:43:02+02:00","serviceCenter":"IDEMIA Sittard","status":"closed"}],"hasNext":true,"hasPrevious":false}"##
            ),
            "Configuration|get-cardorders-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaginatedGetCardOrderItemResponse.self,
                ##"{"data":[{"card":{"status":"shipped"},"cardOrderItemId":"UNIQUE_CARD_ORDER_ITEM_ID","paymentInstrumentId":"UNIQUE_PAYMENT_INSTRUMENT_ID","pin":{"status":"produced"},"shippingMethod":"Cardholder Post Basic National"}],"hasNext":false,"hasPrevious":false}"##
            ),
            "Configuration|get-cardorders-id-items-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstrumentGroups.Request.Create.self,
                ##"{"balancePlatform":"YOUR_BALANCE_PLATFORM","txVariant":"mc"}"##
            ),
            "Configuration|post-paymentInstrumentGroups-createPaymentInstrumentGroups"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrumentGroup.self,
                ##"{"balancePlatform":"YOUR_BALANCE_PLATFORM","id":"PG32272223222H5J4DCRVC9DH","txVariant":"mc"}"##
            ),
            "Configuration|post-paymentInstrumentGroups-createPaymentInstrumentGroups-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrumentGroup.self,
                ##"{"balancePlatform":"YOUR_BALANCE_PLATFORM","id":"PG3227C223222B5CMD3FJFKGZ","txVariant":"mc"}"##
            ),
            "Configuration|get-paymentInstrumentGroups-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRulesResponse.self,
                ##"{"transactionRules":[{"aggregationLevel":"paymentInstrument","description":"Up to 1000 EUR per card for the last 12 hours","entityKey":{"entityReference":"PG3227C223222C5GXR3M5592Q","entityType":"paymentInstrumentGroup"},"id":"TR3227C223222C5GXR3XP596N","interval":{"duration":{"unit":"hours","value":12},"timeZone":"UTC","type":"sliding"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_2918A","requestType":"authorization","ruleRestrictions":{"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":100000}}},"status":"inactive","type":"velocity"},{"aggregationLevel":"paymentInstrument","description":"NL only","entityKey":{"entityReference":"PG3227C223222C5GXR3M5592Q","entityType":"paymentInstrumentGroup"},"id":"TR3227C223222C5GXR3WC595H","interval":{"duration":{"unit":"hours","value":12},"timeZone":"UTC","type":"sliding"},"outcomeType":"hardBlock","reference":"myRule12345","requestType":"authorization","ruleRestrictions":{"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":100000}}},"status":"inactive","type":"velocity"}]}"##
            ),
            "Configuration|get-paymentInstrumentGroups-id-transactionRules-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Create.self,
                ##"{"balanceAccountId":"BA3227C223222B5CTBLR8BWJB","description":"YOUR_DESCRIPTION","issuingCountryCode":"NL","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountNL"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Create.self,
                ##"{"balanceAccountId":"BA3227C223222B5CTBLR8BWJB","bankAccount":{"formFactor":"virtual"},"description":"YOUR_DESCRIPTION","issuingCountryCode":"DE","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountNL-DELocalIBAN"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Create.self,
                ##"{"balanceAccountId":"BA3227C223222B5CTBLR8BWJB","bankAccount":{"formFactor":"virtual"},"description":"YOUR_DESCRIPTION","issuingCountryCode":"FR","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountNL-FRLocalIBAN"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Create.self,
                ##"{"balanceAccountId":"BA328R4223227F5KMH9NJB2S4","description":"YOUR_DESCRIPTION","issuingCountryCode":"GB","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountUK"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Create.self,
                ##"{"balanceAccountId":"BA3227C223222B5CTBLR8BWJB","description":"YOUR_DESCRIPTION","issuingCountryCode":"US","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountUS"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Create.self,
                ##"{"balanceAccountId":"BA32272223222B59CZ3T52DKZ","card":{"brand":"mc","brandVariant":"mcdebit","cardholderName":"Sam Hopper","configuration":{"configurationProfileId":"CP123AB45678C91ABCD2ABCDE"},"deliveryContact":{"address":{"city":"Amsterdam","country":"NL","line1":"Brannan Street","line2":"274","postalCode":"1020CD","stateOrProvince":"NH"},"name":{"firstName":"Sam","lastName":"Hopper"}},"formFactor":"physical"},"description":"S.Hopper - Main card","issuingCountryCode":"NL","status":"inactive","type":"card"}"##
            ),
            "Configuration|post-paymentInstruments-createPhysicalCard"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Create.self,
                ##"{"balanceAccountId":"BA3227C223222B5FG88S28BGN","card":{"brand":"mc","brandVariant":"mcdebit","cardholderName":"Simon Hopper","formFactor":"virtual"},"description":"My test card","issuingCountryCode":"NL","type":"card"}"##
            ),
            "Configuration|post-paymentInstruments-createVirtualCard"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrument.self,
                ##"{"balanceAccountId":"BA3227C223222B5CTBLR8BWJB","bankAccount":{"formFactor":"physical","iban":"NL20ADYB2017000035","type":"iban"},"description":"YOUR_DESCRIPTION","id":"PI322LJ223222B5DJS7CD9LWL","issuingCountryCode":"NL","status":"active","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountNL-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrument.self,
                ##"{"balanceAccountId":"BA3227C223222B5CTBLR8BWJB","bankAccount":{"formFactor":"virtual","iban":"DE20100190002300001206","type":"iban"},"description":"YOUR_DESCRIPTION","id":"PI3227C223226C5JW49ZHBQMS","issuingCountryCode":"DE","status":"active","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountNL-DELocalIBAN-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrument.self,
                ##"{"balanceAccountId":"BA3227C223222B5CTBLR8BWJB","bankAccount":{"formFactor":"virtual","iban":"FR7621733712350230000110741","type":"iban"},"description":"YOUR_DESCRIPTION","id":"PI3227C223226C5JW49ZAHSYD","issuingCountryCode":"FR","status":"active","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountNL-FRLocalIBAN-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrument.self,
                ##"{"balanceAccountId":"BA328R4223227F5KMH9NJB2S4","bankAccount":{"accountNumber":"20010731","formFactor":"physical","iban":"GB68ADYX04295720010731","sortCode":"042957","type":"ukLocal"},"description":"YOUR_DESCRIPTION","id":"PI328Q9223227F5KMH9P92MDG","issuingCountryCode":"GB","status":"active","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountUK-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrument.self,
                ##"{"balanceAccountId":"BA3227C223222B5CTBLR8BWJB","bankAccount":{"accountNumber":"333720756","accountType":"checking","formFactor":"physical","routingNumber":"210000210","type":"usLocal"},"description":"YOUR_DESCRIPTION","id":"PI322LJ223222B5DJS7CD9LWL","issuingCountryCode":"US","status":"active","type":"bankAccount"}"##
            ),
            "Configuration|post-paymentInstruments-createBusinessAccountUS-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrument.self,
                ##"{"balanceAccountId":"BA32272223222B59CZ3T52DKZ","card":{"authentication":{"password":"******","phone":{"number":"+123456789","type":"mobile"}},"bin":"555544","brand":"mc","brandVariant":"mcdebit","cardholderName":"Sam Hopper","configuration":{"configurationProfileId":"CP123AB45678C91ABCD2ABCDE"},"deliveryContact":{"address":{"city":"Amsterdam","country":"NL","line1":"Brannan Street","line2":"274","postalCode":"1020CD","stateOrProvince":"NH"},"name":{"firstName":"Sam","lastName":"Hopper"}},"expiration":{"month":"08","year":"2024"},"formFactor":"physical","lastFour":"2765","number":"************5785"},"description":"S. Hopper - Main card","id":"PI3227C223222B5BPCMFXD2XG","issuingCountryCode":"NL","status":"inactive","type":"card"}"##
            ),
            "Configuration|post-paymentInstruments-createPhysicalCard-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrument.self,
                ##"{"balanceAccountId":"BA3227C223222B5FG88S28BGN","card":{"bin":"555544","brand":"mc","brandVariant":"mcdebit","cardholderName":"Simon Hopper","cvc":"136","expiration":{"month":"11","year":"2025"},"formFactor":"virtual","lastFour":"3703","number":"5555444411213703"},"description":"My test card","id":"PI32272223222C5GXTDWH3TTN","issuingCountryCode":"NL","status":"active","type":"card"}"##
            ),
            "Configuration|post-paymentInstruments-createVirtualCard-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrument.self,
                ##"{"balanceAccountId":"BA32272223222B59CZ3T52DKZ","card":{"bin":"555544","brand":"mc","brandVariant":"mcdebit","cardholderName":"Simon Hopper","expiration":{"month":"01","year":"2024"},"formFactor":"virtual","lastFour":"3548","number":"************3548"},"description":"S. Hopper - Main card","id":"PI32272223222B5CMD3MQ3HXX","issuingCountryCode":"GB","status":"active","type":"card"}"##
            ),
            "Configuration|get-paymentInstruments-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Update.self,
                ##"{"balanceAccountId":"BA32272223222B5CM82WL892M"}"##
            ),
            "Configuration|patch-paymentInstruments-id-updatePaymentInstrumentBalanceAccount"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.PaymentInstruments.Request.Update.self,
                ##"{"status":"suspended"}"##
            ),
            "Configuration|patch-paymentInstruments-id-updatePaymentInstrumentStatus"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.UpdatePaymentInstrument.self,
                ##"{"balanceAccountId":"BA32272223222B5CM82WL892M","card":{"bin":"555544","brand":"mc","brandVariant":"mcdebit","cardholderName":"Simon Hopper","expiration":{"month":"01","year":"2024"},"formFactor":"virtual","lastFour":"5785","number":"************5785"},"description":"S. Hopper - Main card","id":"PI3227C223222B5CMD278FKGS","issuingCountryCode":"GB","status":"inactive","type":"card"}"##
            ),
            "Configuration|patch-paymentInstruments-id-updatePaymentInstrumentBalanceAccount-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.UpdatePaymentInstrument.self,
                ##"{"balanceAccountId":"BA32272223222B59CZ3T52DKZ","card":{"bin":"555544","brand":"mc","brandVariant":"mcdebit","cardholderName":"Simon Hopper","expiration":{"month":"01","year":"2024"},"formFactor":"virtual","lastFour":"5785","number":"************5785"},"description":"S. Hopper - Main card","id":"PI3227C223222B5CMD278FKGS","issuingCountryCode":"GB","status":"suspended","type":"card"}"##
            ),
            "Configuration|patch-paymentInstruments-id-updatePaymentInstrumentStatus-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PaymentInstrumentRevealInfo.self,
                ##"{"cvc":"123","expiration":{"month":"02","year":"2026"},"pan":"5555444411209883"}"##
            ),
            "Configuration|get-paymentInstruments-id-reveal-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRulesResponse.self,
                ##"{"transactionRules":[{"description":"Only allow point-of-sale transactions","entityKey":{"entityReference":"PI3227C223222B5FN65FN5NS9","entityType":"paymentInstrument"},"id":"TR32272223222B5GFSGFLFCHM","interval":{"timeZone":"UTC","type":"perTransaction"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_4F7346","requestType":"authorization","ruleRestrictions":{"processingTypes":{"operation":"noneMatch","value":["pos"]}},"startDate":"2022-08-02T16:07:00.851374+02:00","status":"active","type":"blockList"},{"description":"Set the maximum number of active network tokens to one for this card","entityKey":{"entityReference":"PI3227C223222B5FN65FN5NS9","entityType":"paymentInstrument"},"id":"TR32272223222C5GQJ93L7J8Z","interval":{"timeZone":"UTC","type":"perTransaction"},"outcomeType":"hardBlock","reference":"myRule123","requestType":"authorization","ruleRestrictions":{"activeNetworkTokens":{"operation":"greaterThanOrEqualTo","value":1}},"startDate":"2022-10-03T14:48:28.999314+02:00","status":"active","type":"blockList"}]}"##
            ),
            "Configuration|get-paymentInstruments-id-transactionRules-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.Pins.Change.RequestValues.CallAsFunction.self,
                ##"{"encryptedKey":"75989E8881284D10153ABACF022EEA09F5...","encryptedPinBlock":"63E5060591EF65F48DD1D4FECD0FECD5","paymentInstrumentId":"PI6789678967896789","token":"5555341244441115"}"##
            ),
            "Configuration|post-pins-change-requestPinChange"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PinChangeResponse.self,
                ##"{"status":"completed"}"##
            ),
            "Configuration|post-pins-change-requestPinChange-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.Pins.Reveal.RequestValues.CallAsFunction.self,
                ##"{"encryptedKey":"75989E8881284D10153ABACF022EEA09F5...","paymentInstrumentId":"PI3227C223222B5BPCMFXD2XG"}"##
            ),
            "Configuration|post-pins-reveal-requestPinBlock"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.RevealPinResponse.self,
                ##"{"encryptedPinBlock":"63E5060591EF65F48DD1D4FECD0FECD5","token":"5555341244441115"}"##
            ),
            "Configuration|post-pins-reveal-requestPinBlock-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PublicKeyResponse.self,
                ##"{"publicKey":"MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMII...","publicKeyExpiryDate":"2023-12-12"}"##
            ),
            "Configuration|get-publicKey-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.TransactionRules.Request.Create.self,
                ##"{"description":"Allow only point-of-sale transactions","entityKey":{"entityReference":"PI3227C223222B5FG88SB8BHR","entityType":"paymentInstrument"},"interval":{"type":"perTransaction"},"reference":"YOUR_REFERENCE_4F7346","ruleRestrictions":{"processingTypes":{"operation":"noneMatch","value":["pos"]}},"status":"active","type":"blockList"}"##
            ),
            "Configuration|post-transactionRules-createTransactionRuleAllowPos"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.TransactionRules.Request.Create.self,
                ##"{"description":"Assign score if more than 500 EUR in 2 hours","entityKey":{"entityReference":"PI3227C223222B5FG88SB8BHR","entityType":"paymentInstrument"},"interval":{"duration":{"unit":"hours","value":2},"type":"sliding"},"outcomeType":"scoreBased","reference":"myRule11789","ruleRestrictions":{"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":50000}}},"score":20,"type":"velocity"}"##
            ),
            "Configuration|post-transactionRules-createTransactionRuleIncreaseScore"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.TransactionRules.Request.Create.self,
                ##"{"aggregationLevel":"paymentInstrument","description":"Up to 1000 EUR per card for the last 12 hours","entityKey":{"entityReference":"BA3227C223222B5FN65355NR3","entityType":"balanceAccount"},"interval":{"duration":{"unit":"hours","value":12},"type":"sliding"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_2918A","ruleRestrictions":{"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":100000}}},"status":"active","type":"velocity"}"##
            ),
            "Configuration|post-transactionRules-createTransactionRuleLimitSliding"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.TransactionRules.Request.Create.self,
                ##"{"description":"Up to 50 EUR international transactions","entityKey":{"entityReference":"BA3227C223222B5FN65355NR3","entityType":"balanceAccount"},"interval":{"type":"daily"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_B2634","ruleRestrictions":{"internationalTransaction":{"operation":"equals","value":true},"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":5000}}},"status":"active","type":"velocity"}"##
            ),
            "Configuration|post-transactionRules-createTransactionRuleLimitTransaction"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRule.self,
                ##"{"description":"Allow only point-of-sale transactions","entityKey":{"entityReference":"PI3227C223222B5FG88SB8BHR","entityType":"paymentInstrument"},"id":"TR3227C223222H5J4D9ML9V4D","interval":{"timeZone":"UTC","type":"perTransaction"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_4F7346","requestType":"authorization","ruleRestrictions":{"processingTypes":{"operation":"noneMatch","value":["pos"]}},"startDate":"2023-06-29T22:34:36.173226192+02:00","status":"active","type":"blockList"}"##
            ),
            "Configuration|post-transactionRules-createTransactionRuleAllowPos-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRule.self,
                ##"{"description":"Assign score if more than 500 EUR in 2 hours","entityKey":{"entityReference":"PI3227C223222B5FG88SB8BHR","entityType":"paymentInstrument"},"id":"TR3227C223222H5J4D9S39V59","interval":{"duration":{"unit":"hours","value":2},"timeZone":"UTC","type":"sliding"},"outcomeType":"scoreBased","reference":"myRule11789","requestType":"authorization","ruleRestrictions":{"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":50000}}},"score":20,"status":"inactive","type":"velocity"}"##
            ),
            "Configuration|post-transactionRules-createTransactionRuleIncreaseScore-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRule.self,
                ##"{"aggregationLevel":"paymentInstrument","description":"Up to 1000 EUR per card for the last 12 hours","entityKey":{"entityReference":"BA3227C223222B5FN65355NR3","entityType":"balanceAccount"},"id":"TR32272223222H5J4D9Z8C97H","interval":{"duration":{"unit":"hours","value":12},"timeZone":"UTC","type":"sliding"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_2918A","requestType":"authorization","ruleRestrictions":{"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":100000}}},"startDate":"2023-06-29T22:39:06.887628679+02:00","status":"active","type":"velocity"}"##
            ),
            "Configuration|post-transactionRules-createTransactionRuleLimitSliding-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRule.self,
                ##"{"description":"Up to 50 EUR international transactions","entityKey":{"entityReference":"BA3227C223222B5FN65355NR3","entityType":"balanceAccount"},"id":"TR3227C223222H5J4DB2X9V65","interval":{"timeOfDay":"00:00:00","timeZone":"UTC","type":"daily"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_B2634","requestType":"authorization","ruleRestrictions":{"internationalTransaction":{"operation":"equals","value":true},"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":5000}}},"startDate":"2023-06-29T22:39:54.068487152+02:00","status":"active","type":"velocity"}"##
            ),
            "Configuration|post-transactionRules-createTransactionRuleLimitTransaction-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRuleResponse.self,
                ##"{"transactionRule":{"description":"Only allow point-of-sale transactions","entityKey":{"entityReference":"PI3227C223222B5FN65FN5NS9","entityType":"paymentInstrument"},"id":"TR32272223222B5GFSGFLFCHM","interval":{"timeZone":"UTC","type":"perTransaction"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_4F7346","requestType":"authorization","ruleRestrictions":{"processingTypes":{"operation":"noneMatch","value":["pos"]}},"startDate":"2022-08-02T16:07:00.851374+02:00","status":"active","type":"blockList"}}"##
            ),
            "Configuration|get-transactionRules-transactionRuleId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRule.self,
                ##"{"aggregationLevel":"paymentInstrument","description":"Up to 1000 EUR per card for the last 12 hours","entityKey":{"entityReference":"PG3227C223222C5GXR3M5592Q","entityType":"paymentInstrumentGroup"},"id":"TR3227C223222C5GXT3DD5VCF","interval":{"duration":{"unit":"hours","value":12},"timeZone":"UTC","type":"sliding"},"outcomeType":"hardBlock","reference":"myRule12345","requestType":"authorization","ruleRestrictions":{"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":100000}}},"type":"velocity"}"##
            ),
            "Configuration|delete-transactionRules-transactionRuleId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.TransactionRules.Request.Update.self,
                ##"{"description":"Allow only point-of-sale transactions","entityKey":{"entityReference":"PI3227C223222B5FG88SB8BHR","entityType":"paymentInstrument"},"interval":{"type":"weekly"},"reference":"YOUR_REFERENCE_4F7346","ruleRestrictions":{"processingTypes":{"operation":"noneMatch","value":["pos"]}},"status":"inactive","type":"blockList"}"##
            ),
            "Configuration|patch-transactionRules-transactionRuleId-updateTransactionRuleStatus"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransactionRule.self,
                ##"{"aggregationLevel":"paymentInstrument","description":"Up to 1000 EUR per card for the last 12 hours","entityKey":{"entityReference":"PG3227C223222C5GXR3M5592Q","entityType":"paymentInstrumentGroup"},"id":"TR3227C223222C5GXR3XP596N","interval":{"duration":{"unit":"hours","value":12},"timeZone":"UTC","type":"sliding"},"outcomeType":"hardBlock","reference":"YOUR_REFERENCE_2918A","requestType":"authorization","ruleRestrictions":{"totalAmount":{"operation":"greaterThan","value":{"currency":"EUR","value":100000}}},"startDate":"2022-11-17T00:07:09.10057663+01:00","status":"inactive","type":"velocity"}"##
            ),
            "Configuration|patch-transactionRules-transactionRuleId-updateTransactionRuleStatus-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.self,
                ##"{"balancePlatform":"YOUR_BALANCE_PLATFORM","category":"bank","counterparty":{"bankAccount":{"accountIdentification":{"iban":"NL91ABNA0417164300","type":"iban"}}},"currency":"USD"}"##
            ),
            "Configuration|post-transferRoutes-calculate-transferRoutesCalculate"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransferRouteResponse.self,
                ##"{"transferRoutes":[{"country":"NL","currency":"USD","priority":"crossBorder","requirements":[{"description":"Amount of transfer must be at least 100, and no greater than 99999999999","max":99999999999,"min":100,"type":"amountMinMaxRequirement"},{"description":"Country, street and city is required.","requiredAddressFields":["line1","city","country"],"type":"addressRequirement"},{"bankAccountIdentificationTypes":["iban","numberAndBic"],"description":"Bank account identification type must be iban or numberAndBic","type":"bankAccountIdentificationTypeRequirement"},{"issuingCountryCode":"NL","paymentInstrumentType":"BankAccount","type":"paymentInstrumentRequirement"}]},{"country":"NL","currency":"USD","priority":"wire","requirements":[{"description":"Amount of transfer must be at least 100, and no greater than 99999999999","max":99999999999,"min":100,"type":"amountMinMaxRequirement"},{"description":"Country, street and city is required.","requiredAddressFields":["line1","city","country"],"type":"addressRequirement"},{"bankAccountIdentificationTypes":["iban","numberAndBic"],"description":"Bank account identification type must be iban or numberAndBic","type":"bankAccountIdentificationTypeRequirement"},{"issuingCountryCode":"NL","paymentInstrumentType":"BankAccount","type":"paymentInstrumentRequirement"}]}]}"##
            ),
            "Configuration|post-transferRoutes-calculate-transferRoutesCalculate-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction.self,
                ##"{"accountIdentification":{"iban":"1001001234","type":"iban"}}"##
            ),
            "Configuration|post-validateBankAccountIdentification-validateBankAccountIdentificationIban"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction.self,
                ##"{"accountIdentification":{"accountNumber":"12345JHDhjkf67890","accountType":"checking","routingNumber":"121000567","type":"usLocal"}}"##
            ),
            "Configuration|post-validateBankAccountIdentification-validateBankAccountIdentificationUs"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TaxFormSummaryResponse.self,
                ##"{"data":[{"legalEntityId":"LE123","taxYears":[2023]},{"legalEntityId":"LE987","taxYears":[2024,2025]}]}"##
            ),
            "Configuration|get-tax-form-summary-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.CloseSalesDayResponse.self,
                ##"{"closedSalesDay":"2026-02-16"}"##
            ),
            "Configuration|close-sales-day"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccountConfigurations.self,
                ##"{"balanceAccountPayoutSchedules":[{"balanceAccountId":"BA000000000000000000001","balancePlatformPayoutScheduleId":"PSPC00000000000000000000000001","createdAt":"2024-01-15T10:30:00Z","currency":"EUR","description":"Scheduled payout to merchant bank account","enabled":true,"frequency":"monthly","frequencyValue":1,"id":"PSAC00000000000000000000000001","maxPayoutAmount":100000000,"minPayoutAmount":1000,"reference":"Monthly payout","referenceForBeneficiary":"PAYOUT-REF-001","retainedAmount":10000,"transferInstrumentId":"SE00000000000000000000001"}],"link":{"next":{"href":"/balanceAccounts/BA000000000000000000001/payoutSchedules?limit=10"}}}"##
            ),
            "Configuration|list-payout-schedules"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.PayoutSchedules.Request.Create.self,
                ##"{"balancePlatformPayoutScheduleId":"PSPC00000000000000000000000001","currency":"EUR","description":"Scheduled payout to merchant bank account","enabled":true,"frequency":"monthly","frequencyValue":1,"maxPayoutAmount":100000000,"minPayoutAmount":1000,"reference":"Monthly payout","referenceForBeneficiary":"PAYOUT-REF-001","retainedAmount":10000,"transferInstrumentId":"SE00000000000000000000001"}"##
            ),
            "Configuration|create-payout-schedule"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccountConfiguration.self,
                ##"{"balanceAccountId":"BA000000000000000000001","balancePlatformPayoutScheduleId":"PSPC00000000000000000000000001","createdAt":"2024-01-15T10:30:00Z","currency":"EUR","description":"Scheduled payout to merchant bank account","enabled":true,"frequency":"monthly","frequencyValue":1,"id":"PSAC00000000000000000000000001","maxPayoutAmount":100000000,"minPayoutAmount":1000,"reference":"Monthly payout","referenceForBeneficiary":"PAYOUT-REF-001","retainedAmount":10000,"transferInstrumentId":"SE00000000000000000000001"}"##
            ),
            "Configuration|create-payout-schedule"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.PayoutSchedules.Request.Update.self,
                ##"{"description":"Updated payout description","enabled":false,"retainedAmount":20000}"##
            ),
            "Configuration|update-payout-schedule"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceAccountConfiguration.self,
                ##"{"balanceAccountId":"BA000000000000000000001","balancePlatformPayoutScheduleId":"PSPC00000000000000000000000001","createdAt":"2024-01-15T10:30:00Z","currency":"EUR","description":"Updated payout description","enabled":false,"frequency":"monthly","frequencyValue":1,"id":"PSAC00000000000000000000000001","maxPayoutAmount":100000000,"minPayoutAmount":1000,"reference":"Monthly payout","referenceForBeneficiary":"PAYOUT-REF-001","retainedAmount":20000,"transferInstrumentId":"SE00000000000000000000001","updatedAt":"2024-01-16T14:00:00Z"}"##
            ),
            "Configuration|update-payout-schedule"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PayoutScheduleExecutions.self,
                ##"{"payoutScheduleExecutions":[{"id":"PS0000000000001","result":"failed","resultDetails":{"reason":"Counterparty account blocked","reasonCode":"counterpartyAccountBlocked"},"triggeredAt":"2026-03-11T08:00:00Z"},{"id":"PS0000000000002","result":"succeeded","resultDetails":{"transferId":"A0A0A0A0A0A0A0A0"},"triggeredAt":"2026-03-12T08:00:00Z"}]}"##
            ),
            "Configuration|list-payout-schedule-executions"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.RecurringTopUpsResult.self,
                ##"{"link":{"next":{"href":"/balanceAccounts/balanceAccount1/recurringTopUps?limit=10&cursor=nextCursorToken"},"previous":{"href":"/balanceAccounts/balanceAccount1/recurringTopUps?limit=10&cursor=previousCursorToken"}},"recurringTopUps":[{"counterparty":{"transferInstrumentId":"SE000000000000000000000001"},"description":"My description","id":"TUPC0000000000000000000001","status":"active","topUpAmount":{"fixed":{"currency":"EUR","value":1000}},"trigger":{"schedule":{"type":"weekdays"},"threshold":{"currency":"EUR","value":100}}}]}"##
            ),
            "Configuration|get-recurring-topups-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.RecurringTopUps.Request.Create.self,
                ##"{"counterparty":{"transferInstrumentId":"SE000000000000000000000001"},"description":"My description","topUpAmount":{"fixed":{"currency":"EUR","value":1000}},"trigger":{"schedule":{"type":"weekdays"},"threshold":{"currency":"EUR","value":100}}}"##
            ),
            "Configuration|create-recurring-topup"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.RecurringTopUp.self,
                ##"{"counterparty":{"transferInstrumentId":"SE000000000000000000000001"},"description":"My description","id":"TUPC0000000000000000000001","status":"active","topUpAmount":{"fixed":{"currency":"EUR","value":1000}},"trigger":{"schedule":{"type":"weekdays"},"threshold":{"currency":"EUR","value":100}}}"##
            ),
            "Configuration|create-recurring-topup-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.RecurringTopUps.Request.Update.self,
                ##"{"description":"new description"}"##
            ),
            "Configuration|update-recurring-topup"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.RecurringTopUp.self,
                ##"{"counterparty":{"transferInstrumentId":"SE000000000000000000000001"},"description":"new description","id":"TUPC0000000000000000000001","status":"inactive","topUpAmount":{"fixed":{"currency":"EUR","value":1000}},"trigger":{"schedule":{"type":"weekdays"},"threshold":{"currency":"EUR","value":100}}}"##
            ),
            "Configuration|update-recurring-topup-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.PayoutSweepExecutions.self,
                ##"{"link":{"next":{"href":"https://balanceplatform-api-test.adyen.com/bcl/v2/balanceAccounts/BA000000000000000000001/sweeps/SWPC000000000000000000001/executions?limit=10&cursor=eyJvZmZzZXQiOjEwfQ"}},"sweepExecutions":[{"id":"SWPE12345678901234567890123456","result":"succeeded","resultDetails":{"transferId":"4VXLNP68FCFE5FQ1"},"triggeredAt":"2026-02-16T08:00:00Z"}]}"##
            ),
            "Configuration|list-sweep-executions"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransferLimitListResponse.self,
                ##"{"transferLimits":[{"amount":{"currency":"EUR","value":10000},"endsAt":"2026-08-13T23:00:00+01:00","id":"TRLI00000000000000000000000001","limitStatus":"active","reference":"Your reference for the transfer limit","scaInformation":{"exemption":"initialLimit","status":"notPerformed"},"scope":"perTransaction","startsAt":"2025-08-13T23:00:00+01:00","transferType":"instant"},{"amount":{"currency":"EUR","value":20000},"endsAt":"2026-08-13T23:00:00+01:00","id":"TRLI00000000000000000000000002","limitStatus":"active","reference":"Your reference for the transfer limit","scaInformation":{"exemption":"initialLimit","status":"notPerformed"},"scope":"perTransaction","startsAt":"2025-08-13T23:00:00+01:00","transferType":"all"}]}"##
            ),
            "Configuration|Response code 200: list of transfer limits"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.TransferLimits.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":10000},"endsAt":"2026-08-14T00:00:00+01:00","reference":"Your reference for the transfer limit","scaInformation":{"scaOnApproval":true},"scope":"perTransaction","startsAt":"2025-08-15T06:36:20+01:00","transferType":"all"}"##
            ),
            "Configuration|Create a transfer limit request"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransferLimit.self,
                ##"{"amount":{"currency":"EUR","value":10000},"endsAt":"2026-08-13T23:00:00+01:00","id":"TRLI00000000000000000000000001","limitStatus":"pendingSCA","reference":"Your reference for the transfer limit","scaInformation":{"status":"pending"},"scope":"perTransaction","startsAt":"2025-08-15T06:36:20+01:00","transferType":"all"}"##
            ),
            "Configuration|Create a transfer limit response"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunction.self,
                ##"{"transferLimitIds":["TRLI00000000000000000000000001","TRLI00000000000000000000000002"]}"##
            ),
            "Configuration|Approve pending transfer limits requests"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransferLimitListResponse.self,
                ##"{"transferLimits":[{"amount":{"currency":"EUR","value":10000},"endsAt":"2026-08-13T23:00:00+01:00","id":"TRLI00000000000000000000000001","limitStatus":"active","reference":"Your reference for the transfer limit","scaInformation":{"exemption":"initialLimit","status":"notPerformed"},"scope":"perDay","startsAt":"2025-08-13T23:00:00+01:00","transferType":"instant"}]}"##
            ),
            "Configuration|Response code 200: list of current transfer limits"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.TransferLimit.self,
                ##"{"amount":{"currency":"EUR","value":10000},"endsAt":"2026-08-13T23:00:00+01:00","id":"TRLI00000000000000000000000001","limitStatus":"active","reference":"Your reference for the transfer limit","scaInformation":{"exemption":"initialLimit","status":"notPerformed"},"scope":"perTransaction","startsAt":"2025-08-13T23:00:00+01:00","transferType":"all"}"##
            ),
            "Configuration|Response code 200: transfer limit details"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.WebhookSettings.self,
                ##"{"webhookSettings":[{"conditions":[{"balanceType":"available","conditionType":"lessThan","value":500000}],"currency":"USD","id":"BWHS00000000000000000000000001","status":"active","target":{"id":"YOUR_BALANCE_PLATFORM","type":"balancePlatform"},"type":"balance"},{"conditions":[{"balanceType":"available","conditionType":"greaterThan","value":1000000}],"currency":"USD","id":"BWHS00000000000000000000000002","status":"active","target":{"id":"BA00000000000000000LIABLE","type":"balanceAccount"},"type":"balance"}]}"##
            ),
            "Configuration|get-webhook-settings-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalancePlatforms.Webhooks.Settings.Request.Create.self,
                ##"{"conditions":[{"balanceType":"available","conditionType":"lessThan","value":500000}],"currency":"USD","status":"active","target":{"id":"BA00000000000000000LIABLE","type":"balanceAccount"},"type":"balance"}"##
            ),
            "Configuration|create-webhook-setting"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceWebhookSetting.self,
                ##"{"conditions":[{"balanceType":"available","conditionType":"lessThan","value":500000}],"currency":"USD","id":"BWHS00000000000000000000000001","status":"active","target":{"id":"BA00000000000000000LIABLE","type":"balanceAccount"},"type":"balance"}"##
            ),
            "Configuration|create-webhook-setting"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceWebhookSetting.self,
                ##"{"conditions":[{"balanceType":"available","conditionType":"lessThan","value":500000}],"currency":"USD","id":"BWHS00000000000000000000000001","status":"active","target":{"id":"YOUR_BALANCE_PLATFORM","type":"balancePlatform"},"type":"balance"}"##
            ),
            "Configuration|get-webhook-setting-by-id-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalancePlatforms.Webhooks.Settings.Request.Update.self,
                ##"{"status":"inactive","type":"balance"}"##
            ),
            "Configuration|deactivate-webhook-setting"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalancePlatforms.Webhooks.Settings.Request.Update.self,
                ##"{"conditions":[{"balanceType":"available","conditionType":"lessThan","value":500000},{"balanceType":"balance","conditionType":"greaterThan","value":1000000}],"currency":"USD","status":"active","target":{"id":"BA00000000000000000LIABLE","type":"balanceAccount"},"type":"balance"}"##
            ),
            "Configuration|update-webhook-setting"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceWebhookSetting.self,
                ##"{"conditions":[{"balanceType":"available","conditionType":"lessThan","value":500000},{"balanceType":"balance","conditionType":"greaterThan","value":1000000}],"currency":"USD","id":"BWHS00000000000000000000000001","status":"inactive","target":{"id":"BA00000000000000000LIABLE","type":"balanceAccount"},"type":"balance"}"##
            ),
            "Configuration|deactivate-webhook-setting"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BalanceWebhookSetting.self,
                ##"{"conditions":[{"balanceType":"available","conditionType":"lessThan","value":500000},{"balanceType":"balance","conditionType":"greaterThan","value":1000000}],"currency":"USD","id":"BWHS00000000000000000000000001","status":"active","target":{"id":"BA00000000000000000LIABLE","type":"balanceAccount"},"type":"balance"}"##
            ),
            "Configuration|update-webhook-setting"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.BalancePlatforms.TransferLimits.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":10000},"endsAt":"2026-08-14T00:00:00+01:00","reference":"Your reference for the transfer limit","scaInformation":{"scaOnApproval":true},"scope":"perTransaction","startsAt":"2025-08-15T06:36:20+01:00","transferType":"all"}"##
            ),
            "Configuration|Create a transfer limit request"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.AuthorisedCardUsers.self,
                ##"{"legalEntityIds":["LE328V522322685LV3KTNF35M","LE328SW223226B5LWVWNQ8THN"]}"##
            ),
            "Configuration|authorisedCardUsers"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.AuthorisedCardUsers.self,
                ##"{"legalEntityIds":[]}"##
            ),
            "Configuration|authorisedCardUsers-empty"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.ListAssociationsResponse.self,
                ##"{"_links":{"self":{"href":"https://exampledomain.com/bcl/api/v2/scaAssociations?pageNumber=0&entityType=accountHolder&pageSize=10&entityId=AH3227J223222D5HHM4779X6X"}},"data":[{"createdAt":"2025-09-02T14:39:17.232Z","entityId":"AH00000000000000000000001","entityType":"accountHolder","scaDeviceId":"BSDR11111111111A1AAA1AAAAA1AA1","scaDeviceName":"Device 1","scaDeviceType":"ios","status":"active"},{"createdAt":"2025-09-02T14:39:17.232Z","entityId":"AH00000000000000000000001","entityType":"accountHolder","scaDeviceId":"BSDR22222222222B2BBB2BBBBB2BB2","scaDeviceName":"Device 2","scaDeviceType":"ios","status":"pendingApproval"}],"itemsTotal":2,"pagesTotal":1}"##
            ),
            "Configuration|List SCA Associations Response"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.ScaAssociations.Request.Delete.self,
                ##"{"entityId":"AH00000000000000000000001","entityType":"accountHolder","scaDeviceIds":["BSDR42XV3223223S5N6CDQDGH53M8H"]}"##
            ),
            "Configuration|Remove SCA Association Request"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.ScaAssociations.Request.Update.self,
                ##"{"entityId":"AH00000000000000000000001","entityType":"accountHolder","scaDeviceIds":["BSDR42XV3223223S5N6CDQDGH53M8H"],"status":"active"}"##
            ),
            "Configuration|Approve SCA Association Request"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.ApproveAssociationResponse.self,
                ##"{"scaAssociations":[{"entityId":"AH00000000000000000000001","entityType":"accountHolder","scaDeviceId":"BSDR42XV3223223S5N6CDQDGH53M8H","status":"active"}]}"##
            ),
            "Configuration|Approve SCA Association Response"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.ScaDevices.Request.Create.self,
                ##"{"name":"My Device","sdkOutput":"eyJjaGFsbGVuZ2UiOiJVWEZaTURONGNXWjZUVFExUlhWV2JuaEJPVzVzTm05cVVEUktUbFZtZGtrPSJ9"}"##
            ),
            "Configuration|Begin SCA Device Registration Request"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.BeginScaDeviceRegistrationResponse.self,
                ##"{"scaDevice":{"id":"BSDR42XV3223223S5N6CDQDGH53M8H","name":"My Device","type":"ios"},"sdkInput":"eyJjaGFsbGVuZ2UiOiJVWEZaTURONGNXWjZUVFExUlhWV2JuaEJPVzVzTm05cVVEUktUbFZtZGtrPSJ9"}"##
            ),
            "Configuration|Begin SCA Device Registration Response"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.ScaDevices.Request.Update.self,
                ##"{"sdkOutput":"eyJjaGFsbGVuZ2UiOiJVWEZaTURONGNXWjZUVFExUlhWV2JuaEJPVzVzTm05cVVEUktUbFZtZGtrPSJ9"}"##
            ),
            "Configuration|Finish SCA Device Registration Request"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.FinishScaDeviceRegistrationResponse.self,
                ##"{"scaDevice":{"id":"BSDR42XV3223223S5N6CDQDGH53M8H","name":"Device","type":"ios"}}"##
            ),
            "Configuration|Finish SCA Device Registration Response"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.API.ScaDevices.Request.CreateScaAssociation.self,
                ##"{"entities":[{"id":"AH00000000000000000000001","type":"accountHolder"}]}"##
            ),
            "Configuration|Submit SCA Association Request"
        )
        #expect(
            try Example.keeps(
                Adyen.Configuration.SubmitScaAssociationResponse.self,
                ##"{"scaAssociations":[{"entityId":"AH00000000000000000000001","entityType":"accountHolder","scaDeviceId":"BSDR11111111111A1AAA1AAAAA1AA1","status":"pendingApproval"}]}"##
            ),
            "Configuration|Submit SCA Association Response"
        )
    }
}
