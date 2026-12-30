import Adyen_Management
import Testing

@Suite struct `Adyen.Management.Example Tests` {}

extension `Adyen.Management.Example Tests` {
    @Test
    func `the examples of Management are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Management.ListCompanyResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/companies?pageNumber=1&pageSize=10"},"last":{"href":"https://management-test.adyen.com/v1/companies?pageNumber=1&pageSize=10"},"self":{"href":"https://management-test.adyen.com/v1/companies?pageNumber=1&pageSize=10"}},"data":[{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"users":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks"}},"dataCenters":[{"livePrefix":"","name":"default"}],"id":"YOUR_COMPANY_ACCOUNT","name":"YOUR_COMPANY_NAME","status":"Active"}],"itemsTotal":1,"pagesTotal":1}"##
            ),
            "Management|get-companies-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Company.self,
                ##"{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"users":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks"}},"dataCenters":[{"livePrefix":"","name":"default"}],"id":"YOUR_COMPANY_ACCOUNT","name":"YOUR_SHOP_NAME","status":"Active"}"##
            ),
            "Management|get-companies-companyId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AndroidAppsResponse.self,
                ##"{"data":[{"description":"POS2","id":"ANDA422LZ223223K5F694GCCF732K8","label":"POS system","packageName":"com.your_company.posapp","status":"ready","versionCode":7700203,"versionName":"7.7"},{"description":"POS1","id":"ANDA422LZ223223K5F694FWCF738PL","label":"POS system","packageName":"com.your_company.posapp","status":"ready","versionCode":7602003,"versionName":"7.6"}]}"##
            ),
            "Management|get-companies-companyId-androidApps-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AndroidCertificatesResponse.self,
                ##"{"data":[{"description":"","extension":".crt","id":"ANDC422LZ223223K5F78NVN9SL4VPH","name":"mycert","notAfter":"2038-04-12T00:00:00+02:00","notBefore":"2008-04-20T00:00:00+02:00","status":"ready"},{"description":"","extension":".pem","id":"ANDC533MA33433L689OWO0TM5WQI","name":"mynewcert","notAfter":"2048-04-12T00:00:00+02:00","notBefore":"2008-04-20T00:00:00+02:00","status":"ready"}]}"##
            ),
            "Management|get-companies-companyId-androidCertificates-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListCompanyApiCredentialsResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials?pageNumber=1&pageSize=10"},"last":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials?pageNumber=3&pageSize=10"},"next":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials?pageNumber=2&pageSize=10"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials?pageNumber=1&pageSize=10"}},"data":[{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_1/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_1/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_1/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_1"}},"active":true,"allowedIpAddresses":[],"allowedOrigins":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_1/allowedOrigins/YOUR_ALLOWED_ORIGIN_1"}},"domain":"http://localhost","id":"YOUR_ALLOWED_ORIGIN_1"},{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_1/allowedOrigins/YOUR_ALLOWED_ORIGIN_2"}},"domain":"http://localhost:3000","id":"YOUR_ALLOWED_ORIGIN_2"}],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY_1","id":"YOUR_API_CREDENTIAL_1","roles":["Checkout encrypted cardholder data","Merchant Recurring role","Checkout webservice role"],"username":"YOUR_USERNAME_1"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_2/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_2/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_2/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_2"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY_2","id":"YOUR_API_CREDENTIAL_2","roles":["Checkout encrypted cardholder data","Merchant Recurring role","Checkout webservice role"],"username":"YOUR_USERNAME_2"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY_3","id":"YOUR_API_CREDENTIAL_3","roles":["API Supply MPI data with Payments","Checkout encrypted cardholder data","Merchant Recurring role","API PCI Payments role","Checkout webservice role","API 3DS 2.0 to retrieve the ThreeDS2Result for authentication only"],"username":"YOUR_USERNAME_3"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_4/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_4/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_4/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_4"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT_1"],"clientKey":"YOUR_CLIENT_KEY_4","id":"YOUR_API_CREDENTIAL_4","roles":["Checkout encrypted cardholder data","Checkout webservice role"],"username":"YOUR_USERNAME_4"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_5/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_5/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_5/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_5"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY_5","id":"YOUR_API_CREDENTIAL_5","roles":["Checkout encrypted cardholder data","Merchant Recurring role","API Authorise Referred Payments","API PCI Payments role","Checkout webservice role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_5"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_6/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_6/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_6/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_6"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY_6","id":"YOUR_API_CREDENTIAL_6","roles":["Merchant Report Download role"],"username":"YOUR_USERNAME_6"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_7/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_7/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_7/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_7"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT_2","YOUR_MERCHANT_ACCOUNT_3"],"clientKey":"YOUR_CLIENT_KEY_7","id":"YOUR_API_CREDENTIAL_7","roles":["Merchant Report Download role"],"username":"YOUR_USERNAME_7"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_8/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_8/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_8/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_8"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY_8","id":"YOUR_API_CREDENTIAL_8","roles":["Merchant Report Download role"],"username":"YOUR_USERNAME_8"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_9/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_9/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_9/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_9"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT_4","YOUR_MERCHANT_ACCOUNT_5"],"clientKey":"YOUR_CLIENT_KEY_9","id":"YOUR_API_CREDENTIAL_9","roles":["Merchant Report Download role"],"username":"YOUR_USERNAME_9"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_10/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_10/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_10/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_10"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY_10","id":"YOUR_API_CREDENTIAL_10","roles":["Merchant Report Download role"],"username":"YOUR_USERNAME_10"}],"itemsTotal":25,"pagesTotal":3}"##
            ),
            "Management|get-companies-companyId-apiCredentials-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.ApiCredentials.Request.Create.self,
                ##"{"allowedOrigins":["https://www.mystore.com"],"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT_AU","YOUR_MERCHANT_ACCOUNT_EU","YOUR_MERCHANT_ACCOUNT_US"],"roles":["Checkout webservice role"]}"##
            ),
            "Management|post-companies-companyId-apiCredentials-post-company-credential"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CreateCompanyApiCredentialResponse.self,
                ##"{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL"}},"active":true,"allowedIpAddresses":[],"allowedOrigins":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN"}},"domain":"https://www.mystore.com","id":"YOUR_ALLOWED_ORIGIN"}],"apiKey":"YOUR_API_KEY","associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT_AU","YOUR_MERCHANT_ACCOUNT_EU","YOUR_MERCHANT_ACCOUNT_US"],"clientKey":"YOUR_CLIENT_KEY","id":"YOUR_API_CREDENTIAL","password":"YOUR_PASSWORD","roles":["Checkout webservice role"],"username":"YOUR_USERNAME"}"##
            ),
            "Management|post-companies-companyId-apiCredentials-post-company-credential-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CompanyApiCredential.self,
                ##"{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL"}},"active":true,"allowedIpAddresses":[],"allowedOrigins":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN_1"}},"domain":"http://localhost","id":"YOUR_ALLOWED_ORIGIN_1"},{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN_2"}},"domain":"http://localhost:3000","id":"YOUR_ALLOWED_ORIGIN_2"}],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY","id":"YOUR_API_CREDENTIAL","roles":["Checkout encrypted cardholder data","Merchant Recurring role","Checkout webservice role"],"username":"YOUR_USERNAME"}"##
            ),
            "Management|get-companies-companyId-apiCredentials-apiCredentialId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.ApiCredentials.Request.Update.self,
                ##"{"active":true}"##
            ),
            "Management|patch-companies-companyId-apiCredentials-apiCredentialId-patch-company-credential"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CompanyApiCredential.self,
                ##"{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins"},"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateClientKey"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL"}},"active":true,"allowedIpAddresses":[],"associatedMerchantAccounts":[],"clientKey":"YOUR_CLIENT_KEY","id":"YOUR_API_CREDENTIAL","roles":["Management API - Accounts read","Management API - Webhooks read","Management API - API credentials read and write","Management API - Stores read","Management API — Payment methods read","Management API - Stores read and write","Management API - Webhooks read and write","Merchant Recurring role","Data Protection API","Management API - Payout Account Settings Read","Checkout webservice role","Management API - Accounts read and write","Merchant PAL Webservice role"],"username":"YOUR_USERNAME"}"##
            ),
            "Management|patch-companies-companyId-apiCredentials-apiCredentialId-patch-company-credential-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AllowedOriginsResponse.self,
                ##"{"data":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN_1"}},"domain":"https://www.eu.mystore.com","id":"YOUR_ALLOWED_ORIGIN_1"},{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN_2"}},"domain":"https://www.us.mystore.com","id":"YOUR_ALLOWED_ORIGIN_2"}]}"##
            ),
            "Management|get-companies-companyId-apiCredentials-apiCredentialId-allowedOrigins-get-allowed-origins-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AllowedOrigin.self,
                ##"{"domain":"https://www.eu.mystore.com"}"##
            ),
            "Management|post-companies-companyId-apiCredentials-apiCredentialId-allowedOrigins-add-allowed-origin"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AllowedOrigin.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN"}},"domain":"https://www.eu.mystore.com","id":"YOUR_ALLOWED_ORIGIN"}"##
            ),
            "Management|post-companies-companyId-apiCredentials-apiCredentialId-allowedOrigins-add-allowed-origin-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AllowedOrigin.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN"}},"domain":"https://www.us.mystore.com","id":"YOUR_ALLOWED_ORIGIN"}"##
            ),
            "Management|get-companies-companyId-apiCredentials-apiCredentialId-allowedOrigins-originId-get-allowed-origin-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.BillingEntitiesResponse.self,
                ##"{"data":[{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat 6-50"},"email":"Paul.Green@company.com","id":"Company.YOUR_COMPANY","name":"YOUR_COMPANY","taxId":"NL1234567890"},{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43, 7"},"email":"Pablo.Mengano@company.com","id":"MerchantAccount.YOUR_MERCHANT_ACCOUNT","name":"YOUR_MERCHANT_ACCOUNT","taxId":"ES1234567890"}]}"##
            ),
            "Management|get-companies-companyId-billingEntities-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListMerchantResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/merchants?pageNumber=1&pageSize=10"},"last":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/merchants?pageNumber=3&pageSize=10"},"next":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/merchants?pageNumber=2&pageSize=10"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/merchants?pageNumber=1&pageSize=10"}},"data":[{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_1/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_1"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_1/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_1/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_1","merchantCity":"Amsterdam","name":"YOUR_MERCHANT_NAME_1","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_1","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_2/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_2"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_2/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_2/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"POS","id":"YOUR_MERCHANT_ACCOUNT_2","merchantCity":"","name":"YOUR_MERCHANT_NAME_2","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_2","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_3/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_3"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_3/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_3/webhooks"}},"id":"YOUR_MERCHANT_ACCOUNT_3","merchantCity":"Amsterdam","primarySettlementCurrency":"EUR","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_4/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_4"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_4/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_4/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_4","merchantCity":"Sao Paulo","name":"YOUR_MERCHANT_NAME_4","primarySettlementCurrency":"BRL","shopWebAddress":"YOUR_SHOP_URL_4","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_5/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_5"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_5/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_5/webhooks"}},"captureDelay":"3","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_5","name":"YOUR_MERCHANT_NAME_5","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_5","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_6/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_6"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_6/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_6/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_6","merchantCity":"Zagreb","name":"YOUR_MERCHANT_NAME_6","primarySettlementCurrency":"BRL","shopWebAddress":"YOUR_SHOP_URL_6","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_7/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_7"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_7/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_7/webhooks"}},"captureDelay":"manual","defaultShopperInteraction":"Moto","id":"YOUR_MERCHANT_ACCOUNT_7","merchantCity":"Amsterdam","name":"YOUR_MERCHANT_NAME_7","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_7","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_8/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_8"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_8/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_8/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_8","merchantCity":"Amsterdam","name":"YOUR_MERCHANT_NAME_8","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_8","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_9/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_9"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_9/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_9/webhooks"}},"captureDelay":"3","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_9","merchantCity":"","name":"YOUR_MERCHANT_NAME_9","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_9","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_10/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_10"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_10/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_10/webhooks"}},"captureDelay":"manual","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_10","merchantCity":"Paris","name":"YOUR_MERCHANT_NAME_10","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_10","status":"Active"}],"itemsTotal":22,"pagesTotal":3}"##
            ),
            "Management|get-companies-companyId-merchants-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ShippingLocationsResponse.self,
                ##"{"data":[{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat","streetAddress2":"6-50"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green"},"id":"S2-232A6D2967356F424F4369432B3F486B6A6D","name":"YOUR_COMPANY HQ - POS Ops"},{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43","streetAddress2":"7 piso"},"contact":{"email":"Pablo.Mengano@company.com","firstName":"Pablo","lastName":"Mengano","phoneNumber":"+34911234567"},"id":"S2-6A6C2E3432747D4F2F2C3455485E3836457D","name":"YOUR_COMPANY Spain"}]}"##
            ),
            "Management|get-companies-companyId-shippingLocations-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ShippingLocation.self,
                ##"{"address":{"city":"Amsterdam","companyName":"YOUR_COMPANY","country":"NL","postalCode":"1012 KS","stateOrProvince":"","streetAddress":"Rokin 21"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green","phoneNumber":"+31 020 1234567"},"name":"YOUR_COMPANY Rokin depot"}"##
            ),
            "Management|post-companies-companyId-shippingLocations-create-shipping-location"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ShippingLocation.self,
                ##"{"address":{"city":"Amsterdam","companyName":"YOUR_COMPANY","postalCode":"1012 KS","stateOrProvince":"","streetAddress":"Rokin 21"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green","phoneNumber":"+31 020 1234567"},"id":"S2-7973536B20662642215526704F302044452F714622375D476169","name":"YOUR_COMPANY Rokin depot"}"##
            ),
            "Management|post-companies-companyId-shippingLocations-create-shipping-location-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListExternalTerminalActionsResponse.self,
                ##"{"data":[{"actionType":"InstallAndroidApp","config":"{\"apps\":\"com.adyen.android.calculator:103\"}","confirmedAt":"2021-11-10T00:00:00+01:00","id":"TRAC422T2223223K5GFMQHM6WQ4KB6","result":"Cancelled manually by user USER@Psp.AdyenPspService","scheduledAt":"2021-11-10T14:53:05+01:00","status":"cancelled","terminalId":"S1E-000150183300032"}]}"##
            ),
            "Management|get-companies-companyId-terminalActions-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ExternalTerminalAction.self,
                ##"{"actionType":"InstallAndroidCertificate","config":"{\"certificates\":\"5dff6b...\"}","confirmedAt":"2022-06-27T17:44:54+02:00","id":"TRAC4224Z223223K5GD89RLBWQ6CWT","result":"Ok","scheduledAt":"2022-06-27T15:44:07+02:00","status":"successful","terminalId":"S1F2-000150183300034"}"##
            ),
            "Management|get-companies-companyId-terminalActions-actionId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Logo.self,
                ##"{"data":"BASE-64_ENCODED_STRING"}"##
            ),
            "Management|get-companies-companyId-terminalLogos-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Logo.self,
                ##"{"data":""}"##
            ),
            "Management|patch-companies-companyId-terminalLogos-remove-logo"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Logo.self,
                ##"{"data":"LOGO_FILE_CONVERTED_TO_A_BASE-64_ENCODED_STRING"}"##
            ),
            "Management|patch-companies-companyId-terminalLogos-upload-logo"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Logo.self,
                ##"{"data":"LOGO_INHERITED_FROM_HIGHER_LEVEL_BASE-64_ENCODED_STRING"}"##
            ),
            "Management|patch-companies-companyId-terminalLogos-remove-logo-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Logo.self,
                ##"{"data":"BASE-64_ENCODED_STRING_FROM_THE_REQUEST"}"##
            ),
            "Management|patch-companies-companyId-terminalLogos-upload-logo-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalModelsResponse.self,
                ##"{"data":[{"id":"Verifone.e315","name":"Verifone e315"},{"id":"Verifone.e315M","name":"Verifone e315M"},{"id":"Verifone.E355","name":"Verifone E355"},{"id":"Verifone.M400","name":"Verifone M400"},{"id":"Verifone.MX915","name":"Verifone MX915"},{"id":"Verifone.MX925","name":"Verifone MX925"},{"id":"Verifone.P400","name":"Verifone P400"},{"id":"Verifone.P400Plus","name":"Verifone P400Plus"},{"id":"Verifone.P400Eth","name":"Verifone P400Eth"},{"id":"Verifone.V240m","name":"Verifone V240m"},{"id":"Verifone.V240mPlus","name":"Verifone V240mPlus"},{"id":"Verifone.UX300","name":"Verifone UX300"},{"id":"Verifone.V200cPlus","name":"Verifone V200cPlus"},{"id":"Verifone.V400cPlus","name":"Verifone V400cPlus"},{"id":"Verifone.V400m","name":"Verifone V400m"},{"id":"Verifone.V210mPlus","name":"Verifone V210mPlus"},{"id":"Verifone.VX520","name":"Verifone VX520"},{"id":"Verifone.VX6753G","name":"Verifone VX6753G"},{"id":"Verifone.VX675WIFIBT","name":"Verifone VX675WIFIBT"},{"id":"Verifone.VX680","name":"Verifone VX680"},{"id":"Verifone.VX6803G","name":"Verifone VX6803G"},{"id":"Verifone.VX690","name":"Verifone VX690"},{"id":"Verifone.VX700","name":"Verifone VX700"},{"id":"Verifone.VX810","name":"Verifone VX810"},{"id":"Verifone.VX820","name":"Verifone VX820"},{"id":"Verifone.VX825","name":"Verifone VX825"},{"id":"Verifone.e285","name":"Verifone e285"},{"id":"Verifone.E285","name":"Verifone E285"},{"id":"Verifone.e285p","name":"Verifone e285p"},{"id":"Verifone.e280","name":"Verifone e280"},{"id":"Verifone.UX410","name":"Verifone UX410"},{"id":"Castles.S1E","name":"Castles S1E"},{"id":"Castles.S1EL","name":"Castles S1EL"},{"id":"Castles.S1F","name":"Castles S1F"},{"id":"Castles.S1F2","name":"Castles S1F2"},{"id":"Castles.S1F2L","name":"Castles S1F2L"},{"id":"Castles.S1E2","name":"Castles S1E2"},{"id":"Castles.S1E2L","name":"Castles S1E2L"}]}"##
            ),
            "Management|get-companies-companyId-terminalModels-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrdersResponse.self,
                ##"{"data":[{"billingEntity":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat 6-50"},"email":"Paul.Green@company.com","id":"Company.YOUR_COMPANY","name":"YOUR_COMPANY","taxId":"NL1234567890"},"customerOrderReference":"YOUR_REFERENCE_C2","id":"5265677890100681","items":[{"id":"TBOX-MX925-422-EU","name":"MX925 Package","quantity":1}],"orderDate":"2020-06-10T17:03:11.000Z","shippingLocation":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat","streetAddress2":"6-50"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green"},"id":"S2-232A6D2967356F424F4369432B3F486B6A6D","name":"YOUR_COMPANY HQ - POS Ops"},"status":"Placed"},{"billingEntity":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat 6-50"},"email":"Paul.Green@company.com","id":"Company.YOUR_COMPANY","name":"YOUR_COMPANY","taxId":"NL1234567890"},"customerOrderReference":"YOUR_REFERENCE_C1","id":"9415936144678634","items":[{"id":"TBOX-V400m-774-EU","name":"V400m Package","quantity":5}],"orderDate":"2022-01-03T16:41:07.000Z","shippingLocation":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat","streetAddress2":"6-50"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green"},"id":"S2-232A6D2967356F424F4369432B3F486B6A6D","name":"YOUR_COMPANY HQ - POS Ops"},"status":"Cancelled"}]}"##
            ),
            "Management|get-companies-companyId-terminalOrders-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.TerminalOrders.Request.Create.self,
                ##"{"billingEntityId":"Company.YOUR_COMPANY","customerOrderReference":"YOUR_REFERENCE","items":[{"id":"TBOX-V400m-684-EU","name":"V400m Package","quantity":1},{"id":"PART-175746-EU","name":"Adyen Test Card","quantity":1}],"shippingLocationId":"S2-6A6C2E3432747D4F2F2C3455485E3836457D"}"##
            ),
            "Management|post-companies-companyId-terminalOrders-create-order"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrder.self,
                ##"{"billingEntity":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat 6-50"},"email":"Paul.Green@company.com","id":"Company.YOUR_COMPANY","name":"YOUR_COMPANY","taxId":"NL1234567890"},"customerOrderReference":"YOUR_REFERENCE","id":"5265677890100681","items":[{"id":"TBOX-V400m-684-EU","name":"V400m Package","quantity":1},{"id":"PART-175746-EU","name":"Adyen Test Card","quantity":1}],"orderDate":"2022-01-20T14:12:33Z","shippingLocation":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat","streetAddress2":"6-50"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green"},"id":"S2-232A6D2967356F424F4369432B3F486B6A6D","name":"YOUR_COMPANY HQ - POS Ops"},"status":"Placed"}"##
            ),
            "Management|post-companies-companyId-terminalOrders-create-order-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrder.self,
                ##"{"billingEntity":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat 6-50"},"email":"Paul.Green@company.com","id":"Company.YOUR_COMPANY","name":"YOUR_COMPANY","taxId":"NL1234567890"},"customerOrderReference":"YOUR_REFERENCE_1","id":"5265677890100681","items":[{"id":"TBOX-V400m-684-EU","name":"V400m Package","quantity":1},{"id":"PART-175746-EU","name":"Adyen Test Card","quantity":1}],"orderDate":"2022-01-20T14:12:33Z","shippingLocation":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat","streetAddress2":"6-50"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green"},"id":"S2-232A6D2967356F424F4369432B3F486B6A6D","name":"YOUR_COMPANY HQ - POS Ops"},"status":"Placed"}"##
            ),
            "Management|get-companies-companyId-terminalOrders-orderId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.TerminalOrders.Request.Update.self,
                ##"{"items":[{"id":"TBOX-V400m-684-EU","name":"V400m Package","quantity":1},{"id":"PART-175746-EU","name":"Adyen Test Card","quantity":1},{"id":"PART-620222-EU","name":"Receipt Roll","quantity":5}]}"##
            ),
            "Management|patch-companies-companyId-terminalOrders-orderId-update-order"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrder.self,
                ##"{"billingEntity":{"address":{"city":"Amsterdam","country":"NL","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat 6-50"},"email":"Paul.Green@company.com","id":"Company.YOUR_COMPANY","name":"YOUR_COMPANY","taxId":"NL1234567890"},"customerOrderReference":"YOUR_REFERENCE_1","id":"5265677890100681","items":[{"id":"TBOX-V400m-684-EU","name":"V400m Package","quantity":1},{"id":"PART-175746-EU","name":"Adyen Test Card","quantity":1},{"id":"PART-620222-EU","name":"Receipt Roll","quantity":5}],"orderDate":"2022-01-20T14:12:33Z","shippingLocation":{"address":{"city":"Amsterdam","companyName":"YOUR_COMPANY","country":"NL","postalCode":"1012 KS","stateOrProvince":"","streetAddress":"Rokin 21"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green","phoneNumber":"+31 020 1234567"},"id":"S2-7973536B20662642215526704F302044452F714622375D476169","name":"YOUR_COMPANY Rokin depot"},"status":"Placed"}"##
            ),
            "Management|patch-companies-companyId-terminalOrders-orderId-update-order-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrder.self,
                ##"{"billingEntity":{"address":{"city":"Amsterdam","country":"Netherlands","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat 6-50"},"email":"Paul.Green@company.com","id":"Company.YOUR_COMPANY","name":"YOUR_COMPANY","taxId":"NL1234567890"},"customerOrderReference":"YOUR_REFERENCE","id":"5265677890100681","items":[{"id":"TBOX-V400m-684-EU","name":"V400m Package","quantity":1},{"id":"PART-175746-EU","name":"Adyen Test Card","quantity":1}],"orderDate":"2022-01-20T14:12:33Z","shippingLocation":{"address":{"city":"Amsterdam","country":"Netherlands","postalCode":"1011 DJ","streetAddress":"Simon Carmiggeltstraat","streetAddress2":"6-50"},"contact":{"email":"Paul.Green@company.com","firstName":"Paul","lastName":"Green"},"id":"S2-232A6D2967356F424F4369432B3F486B6A6D","name":"YOUR_COMPANY HQ - POS Ops"},"status":"Cancelled"}"##
            ),
            "Management|post-companies-companyId-terminalOrders-orderId-cancel-cancel-order-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalProductsResponse.self,
                ##"{"data":[{"id":"PART-620222-EU","name":"Receipt Roll","price":{"currency":"EUR","value":0.0}},{"id":"PART-175746-EU","name":"Adyen Test Card","price":{"currency":"EUR","value":0.0}},{"id":"PART-327486-EU","name":"Battery - V400m","price":{"currency":"EUR","value":0.0}},{"id":"PART-287001-EU","name":"Bluetooth Charging Base - V400m","price":{"currency":"EUR","value":0.0}},{"id":"PART-745984-EU","name":"Power Supply EU - V400m","price":{"currency":"EUR","value":0.0}},{"description":"Includes an EU Power Supply, SIM Card and battery","id":"TBOX-V400m-684-EU","itemsIncluded":["Receipt Roll","Terminal Device V400m EU/GB"],"name":"V400m Package","price":{"currency":"EUR","value":0.0}}]}"##
            ),
            "Management|get-companies-companyId-terminalProducts-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"passcodes":{"adminMenuPin":"1234","screenLockPin":"1234","txMenuPin":"1234"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"storeAndForward":{"maxAmount":[{"amount":10000,"currencyCode":"EUR"}],"maxPayments":10,"supportedCardTypes":{"credit":true,"debit":true,"deferredDebit":true,"prepaid":true,"unknown":false}},"terminalInstructions":{"adyenAppRestart":true},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"hiddenSsid":false,"name":"Guest Wi-Fi","psk":"4R8R2R3V456X","ssid":"G470P37660D4G","wsec":"ccmp"}],"settings":{"band":"All","roaming":true}}}"##
            ),
            "Management|get-companies-companyId-terminalSettings-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"peap","eapCaCert":{"data":"MD1rKS05M2JqRVFNQ...RTtLH1tLWo=","name":"eap-peap-ca.pem"},"eapIdentity":"admin","eapIntermediateCert":{"data":"PD3tUS1CRDdJTiGDR...EFoLS0tLQg=","name":"eap-peap-client.pem"},"eapPwd":"EAP_PEAP_PASSWORD","hiddenSsid":false,"name":"Profile-eap-peap-1","ssid":"your-network","wsec":"ccmp"},{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":false,"hiddenSsid":false,"name":"Profile-guest-wifi","psk":"WIFI_PASSWORD","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-companies-companyId-terminalSettings-add-eap-peap-and-psk-wifi-profiles"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"tls","eapCaCert":{"data":"LS0tLS05M2JqRVFNQ...EUtLS0tLQo=","name":"eap-tls-ca.pem"},"eapClientCert":{"data":"LS0tLS1CRUdJTiBDR...EUtLS0tLQo=","name":"eap-tls-client.pem"},"eapClientKey":{"data":"AAAB3NzaC1...Rtah3KLFwPU=","name":"rsa-private.key"},"eapClientPwd":"","eapIdentity":"admin","hiddenSsid":false,"name":"Profile-eap-tls-1","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-companies-companyId-terminalSettings-add-eap-tls-wifi-profile"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"peap","eapCaCert":{"data":"MD1rKS05M2JqRVFNQ...RTtLH1tLWo=","name":"eap-peap-ca.pem"},"eapIdentity":"admin","eapIntermediateCert":{"data":"PD3tUS1CRDdJTiGDR...EFoLS0tLQg=","name":"eap-peap-client.pem"},"eapPwd":"EAP_PEAP_PASSWORD","hiddenSsid":false,"name":"Profile-eap-peap-1","ssid":"your-network","wsec":"ccmp"},{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":false,"hiddenSsid":false,"name":"Profile-guest-wifi","psk":"WIFI_PASSWORD","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-companies-companyId-terminalSettings-add-eap-peap-and-psk-wifi-profiles-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"tls","eapCaCert":{"data":"LS0tLS05M2JqRVFNQ...EUtLS0tLQo=","name":"eap-tls-ca.pem"},"eapClientCert":{"data":"LS0tLS1CRUdJTiBDR...EUtLS0tLQo=","name":"eap-tls-client.pem"},"eapClientKey":{"data":"AAAB3NzaC1...Rtah3KLFwPU=","name":"rsa-private.key"},"eapClientPwd":"","eapIdentity":"admin","hiddenSsid":false,"name":"Profile-eap-tls-1","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-companies-companyId-terminalSettings-add-eap-tls-wifi-profile-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Users.Request.Create.self,
                ##"{"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT"],"email":"john.smith@example.com","loginMethod":"Email","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role","Merchant admin"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|post-companies-companyId-users-create-email-user"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Users.Request.Create.self,
                ##"{"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT"],"email":"john.smith@example.com","loginMethod":"SSO","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role","Merchant admin"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|post-companies-companyId-users-create-sso-user"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Users.Request.Create.self,
                ##"{"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT"],"email":"john.smith@example.com","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role","Merchant admin"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|post-companies-companyId-users-create-user"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CreateCompanyUserResponse.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/users/S2-5C334C6770"}},"active":true,"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT"],"email":"john.smith@example.com","id":"S2-5C334C6770","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role","Merchant admin"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|post-companies-companyId-users-create-user-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Users.Request.Update.self,
                ##"{"accountAccess":{"accountGroups":["YOUR_ACCOUNT_GROUP"],"company":false,"merchantAccounts":[]}}"##
            ),
            "Management|patch-companies-companyId-users-userId-replace-access-account-group-only"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Users.Request.Update.self,
                ##"{"accountAccess":{"accountGroups":[],"company":true,"merchantAccounts":["YOUR_MERCHANT_ACCOUNT"]}}"##
            ),
            "Management|patch-companies-companyId-users-userId-replace-access-company-and-merchant"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Users.Request.Update.self,
                ##"{"accountAccess":{"accountGroups":[],"company":true,"merchantAccounts":[]}}"##
            ),
            "Management|patch-companies-companyId-users-userId-replace-access-company-only"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Users.Request.Update.self,
                ##"{"accountAccess":{"accountGroups":[],"company":false,"merchantAccounts":["YOUR_MERCHANT_ACCOUNT"]}}"##
            ),
            "Management|patch-companies-companyId-users-userId-replace-access-merchant-only"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CompanyUser.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/users/S2-5C334C6770"}},"accountAccess":{"accountGroups":["YOUR_ACCOUNT_GROUP"],"company":false,"merchantAccounts":[]},"accountGroups":["YOUR_ACCOUNT_GROUP"],"active":true,"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT"],"email":"john.smith@example.com","id":"S2-5C334C6770","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role","Merchant admin"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|patch-companies-companyId-users-userId-replace-access-account-group-only-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CompanyUser.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/users/S2-5C334C6770"}},"accountAccess":{"accountGroups":[],"company":true,"merchantAccounts":["YOUR_MERCHANT_ACCOUNT"]},"active":true,"associatedMerchantAccounts":[],"email":"john.smith@example.com","id":"S2-5C334C6770","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role","Merchant admin"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|patch-companies-companyId-users-userId-replace-access-company-and-merchant-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CompanyUser.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/users/S2-5C334C6770"}},"accountAccess":{"accountGroups":[],"company":true,"merchantAccounts":[]},"active":true,"associatedMerchantAccounts":[],"email":"john.smith@example.com","id":"S2-5C334C6770","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role","Merchant admin"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|patch-companies-companyId-users-userId-replace-access-company-only-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CompanyUser.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/users/S2-5C334C6770"}},"accountAccess":{"accountGroups":[],"company":false,"merchantAccounts":["YOUR_MERCHANT_ACCOUNT"]},"active":true,"associatedMerchantAccounts":["YOUR_MERCHANT_ACCOUNT"],"email":"john.smith@example.com","id":"S2-5C334C6770","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role","Merchant admin"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|patch-companies-companyId-users-userId-replace-access-merchant-only-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListWebhooksResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks?pageNumber=1&pageSize=10"},"last":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks?pageNumber=1&pageSize=10"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks?pageNumber=1&pageSize=10"}},"data":[{"_links":{"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateHmac":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46/generateHmac"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46"},"testWebhook":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46/test"}},"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":false,"acceptsUntrustedRootCertificate":false,"active":true,"additionalSettings":{"properties":{"addAcquirerResult":false,"addCaptureReferenceToDisputeNotification":false,"addPaymentAccountReference":false,"addRawAcquirerResult":false,"includeARN":false,"includeAcquirerErrorDetails":false,"includeAcquirerReference":false,"includeAirlineData":false,"includeAliasInfo":false,"includeAuthAmountForDynamicZeroAuth":false,"includeBankAccountDetails":false,"includeBankVerificationResults":false,"includeCaptureDelayHours":false,"includeCardBin":false,"includeCardBinDetails":false,"includeCardHolderName":false,"includeCardInfoForRecurringContractNotification":false,"includeCoBrandedWith":false,"includeContactlessWalletTokenInformation":false,"includeCustomRoutingFlagging":false,"includeDeliveryAddress":false,"includeDeviceAndBrowserInfo":false,"includeDunningProjectData":false,"includeExtraCosts":false,"includeFundingSource":false,"includeGrossCurrencyChargebackDetails":false,"includeInstallmentsInfo":false,"includeIssuerCountry":false,"includeMandateDetails":false,"includeMetadataIn3DSecurePaymentNotification":false,"includeNfcTokenInformation":false,"includeNotesInManualReviewNotifications":false,"includeOriginalMerchantReferenceCancelOrRefundNotification":false,"includeOriginalReferenceForChargebackReversed":false,"includePayPalDetails":false,"includePayULatamDetails":false,"includePaymentResultInOrderClosedNotification":false,"includePosDetails":false,"includePosTerminalInfo":false,"includeRawThreeDSecureDetailsResult":false,"includeRawThreeDSecureResult":false,"includeRealtimeAccountUpdaterStatus":false,"includeRetryAttempts":false,"includeRiskData":false,"includeRiskExperimentReference":false,"includeRiskProfile":false,"includeRiskProfileReference":false,"includeShopperCountry":false,"includeShopperDetail":false,"includeShopperInteraction":false,"includeSoapSecurityHeader":false,"includeStore":false,"includeSubvariant":false,"includeThreeDS2ChallengeInformation":false,"includeThreeDSVersion":false,"includeThreeDSecureResult":false,"includeTokenisedPaymentMetaData":false,"includeUpiMetadata":false,"includeUpiVpa":false,"includeWeChatPayOpenid":false,"includeZeroAuthFlag":false,"returnAvsData":false}},"communicationFormat":"json","description":"Webhook for YOUR_COMPANY_ACCOUNT - YOUR_COMPANY_CODE","filterMerchantAccountType":"allAccounts","hasError":false,"hasPassword":true,"id":"S2-4A3B33202A46","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":"adyen"}],"itemsTotal":1,"pagesTotal":1}"##
            ),
            "Management|get-companies-companyId-webhooks-get-company-webhooks-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Webhooks.Request.Create.self,
                ##"{"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":true,"acceptsUntrustedRootCertificate":true,"active":true,"communicationFormat":"soap","filterMerchantAccountType":"includeAccounts","filterMerchantAccounts":["YOUR_MERCHANT_ACCOUNT"],"password":"YOUR_PASSWORD","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":"YOUR_USER"}"##
            ),
            "Management|post-companies-companyId-webhooks-post-company-webhook"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Webhook.self,
                ##"{"_links":{"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateHmac":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-6933523D2772/generateHmac"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-6933523D2772"},"testWebhook":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-6933523D2772/test"}},"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":true,"acceptsUntrustedRootCertificate":true,"active":true,"additionalSettings":{"properties":{"addAcquirerResult":false,"addCaptureReferenceToDisputeNotification":false,"addPaymentAccountReference":false,"addRawAcquirerResult":false,"includeARN":false,"includeAcquirerErrorDetails":false,"includeAcquirerReference":false,"includeAirlineData":false,"includeAliasInfo":false,"includeAuthAmountForDynamicZeroAuth":false,"includeBankAccountDetails":false,"includeBankVerificationResults":false,"includeCaptureDelayHours":false,"includeCardBin":false,"includeCardBinDetails":false,"includeCardHolderName":false,"includeCardInfoForRecurringContractNotification":false,"includeCoBrandedWith":false,"includeContactlessWalletTokenInformation":false,"includeCustomRoutingFlagging":false,"includeDeliveryAddress":false,"includeDeviceAndBrowserInfo":false,"includeDunningProjectData":false,"includeExtraCosts":false,"includeFundingSource":false,"includeGrossCurrencyChargebackDetails":false,"includeInstallmentsInfo":false,"includeIssuerCountry":false,"includeMandateDetails":false,"includeMetadataIn3DSecurePaymentNotification":false,"includeNfcTokenInformation":false,"includeNotesInManualReviewNotifications":false,"includeOriginalMerchantReferenceCancelOrRefundNotification":false,"includeOriginalReferenceForChargebackReversed":false,"includePayPalDetails":false,"includePayULatamDetails":false,"includePaymentResultInOrderClosedNotification":false,"includePosDetails":false,"includePosTerminalInfo":false,"includeRawThreeDSecureDetailsResult":false,"includeRawThreeDSecureResult":false,"includeRealtimeAccountUpdaterStatus":false,"includeRetryAttempts":false,"includeRiskData":false,"includeRiskExperimentReference":false,"includeRiskProfile":false,"includeRiskProfileReference":false,"includeShopperCountry":false,"includeShopperDetail":false,"includeShopperInteraction":false,"includeSoapSecurityHeader":false,"includeStore":false,"includeSubvariant":false,"includeThreeDS2ChallengeInformation":false,"includeThreeDSVersion":false,"includeThreeDSecureResult":false,"includeTokenisedPaymentMetaData":false,"includeUpiMetadata":false,"includeUpiVpa":false,"includeWeChatPayOpenid":false,"includeZeroAuthFlag":false,"returnAvsData":false}},"certificateAlias":"signed-test.adyen.com_2024","communicationFormat":"soap","description":"Webhook for YOUR_COMPANY_ACCOUNT - YOUR_COMPANY_CODE","filterMerchantAccountType":"includeAccounts","filterMerchantAccounts":["YOUR_MERCHANT_ACCOUNT"],"hasError":false,"hasPassword":true,"id":"S2-6933523D2772","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":"myuser"}"##
            ),
            "Management|post-companies-companyId-webhooks-post-company-webhook-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Webhook.self,
                ##"{"_links":{"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateHmac":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46/generateHmac"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46"},"testWebhook":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46/test"}},"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":false,"acceptsUntrustedRootCertificate":false,"active":true,"additionalSettings":{"properties":{"addAcquirerResult":false,"addCaptureReferenceToDisputeNotification":false,"addPaymentAccountReference":false,"addRawAcquirerResult":false,"includeARN":false,"includeAcquirerErrorDetails":false,"includeAcquirerReference":false,"includeAirlineData":false,"includeAliasInfo":false,"includeAuthAmountForDynamicZeroAuth":false,"includeBankAccountDetails":false,"includeBankVerificationResults":false,"includeCaptureDelayHours":false,"includeCardBin":false,"includeCardBinDetails":false,"includeCardHolderName":false,"includeCardInfoForRecurringContractNotification":false,"includeCoBrandedWith":false,"includeContactlessWalletTokenInformation":false,"includeCustomRoutingFlagging":false,"includeDeliveryAddress":false,"includeDeviceAndBrowserInfo":false,"includeDunningProjectData":false,"includeExtraCosts":false,"includeFundingSource":false,"includeGrossCurrencyChargebackDetails":false,"includeInstallmentsInfo":false,"includeIssuerCountry":false,"includeMandateDetails":false,"includeMetadataIn3DSecurePaymentNotification":false,"includeNfcTokenInformation":false,"includeNotesInManualReviewNotifications":false,"includeOriginalMerchantReferenceCancelOrRefundNotification":false,"includeOriginalReferenceForChargebackReversed":false,"includePayPalDetails":false,"includePayULatamDetails":false,"includePaymentResultInOrderClosedNotification":false,"includePosDetails":false,"includePosTerminalInfo":false,"includeRawThreeDSecureDetailsResult":false,"includeRawThreeDSecureResult":false,"includeRealtimeAccountUpdaterStatus":false,"includeRetryAttempts":false,"includeRiskData":false,"includeRiskExperimentReference":false,"includeRiskProfile":false,"includeRiskProfileReference":false,"includeShopperCountry":false,"includeShopperDetail":false,"includeShopperInteraction":false,"includeSoapSecurityHeader":false,"includeStore":false,"includeSubvariant":false,"includeThreeDS2ChallengeInformation":false,"includeThreeDSVersion":false,"includeThreeDSecureResult":false,"includeTokenisedPaymentMetaData":false,"includeUpiMetadata":false,"includeUpiVpa":false,"includeWeChatPayOpenid":false,"includeZeroAuthFlag":false,"returnAvsData":false}},"communicationFormat":"json","description":"Webhook for YOUR_COMPANY_ACCOUNT - YOUR_COMPANY_CODE","filterMerchantAccountType":"allAccounts","hasError":false,"hasPassword":true,"id":"S2-4A3B33202A46","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":"adyen"}"##
            ),
            "Management|get-companies-companyId-webhooks-webhookId-get-company-webhook-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Webhooks.Request.Update.self,
                ##"{"active":true}"##
            ),
            "Management|patch-companies-companyId-webhooks-webhookId-patch-company-webhook"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Webhook.self,
                ##"{"_links":{"company":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT"},"generateHmac":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46/generateHmac"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46"},"testWebhook":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/webhooks/S2-4A3B33202A46/test"}},"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":false,"acceptsUntrustedRootCertificate":false,"active":true,"additionalSettings":{"properties":{"addAcquirerResult":false,"addCaptureReferenceToDisputeNotification":false,"addPaymentAccountReference":false,"addRawAcquirerResult":false,"includeARN":false,"includeAcquirerErrorDetails":false,"includeAcquirerReference":false,"includeAirlineData":false,"includeAliasInfo":false,"includeAuthAmountForDynamicZeroAuth":false,"includeBankAccountDetails":false,"includeBankVerificationResults":false,"includeCaptureDelayHours":false,"includeCardBin":false,"includeCardBinDetails":false,"includeCardHolderName":false,"includeCardInfoForRecurringContractNotification":false,"includeCoBrandedWith":false,"includeContactlessWalletTokenInformation":false,"includeCustomRoutingFlagging":false,"includeDeliveryAddress":false,"includeDeviceAndBrowserInfo":false,"includeDunningProjectData":false,"includeExtraCosts":false,"includeFundingSource":false,"includeGrossCurrencyChargebackDetails":false,"includeInstallmentsInfo":false,"includeIssuerCountry":false,"includeMandateDetails":false,"includeMetadataIn3DSecurePaymentNotification":false,"includeNfcTokenInformation":false,"includeNotesInManualReviewNotifications":false,"includeOriginalMerchantReferenceCancelOrRefundNotification":false,"includeOriginalReferenceForChargebackReversed":false,"includePayPalDetails":false,"includePayULatamDetails":false,"includePaymentResultInOrderClosedNotification":false,"includePosDetails":false,"includePosTerminalInfo":false,"includeRawThreeDSecureDetailsResult":false,"includeRawThreeDSecureResult":false,"includeRealtimeAccountUpdaterStatus":false,"includeRetryAttempts":false,"includeRiskData":false,"includeRiskExperimentReference":false,"includeRiskProfile":false,"includeRiskProfileReference":false,"includeShopperCountry":false,"includeShopperDetail":false,"includeShopperInteraction":false,"includeSoapSecurityHeader":false,"includeStore":false,"includeSubvariant":false,"includeThreeDS2ChallengeInformation":false,"includeThreeDSVersion":false,"includeThreeDSecureResult":false,"includeTokenisedPaymentMetaData":false,"includeUpiMetadata":false,"includeUpiVpa":false,"includeWeChatPayOpenid":false,"includeZeroAuthFlag":false,"returnAvsData":false}},"communicationFormat":"json","description":"Webhook for YOUR_COMPANY_ACCOUNT - YOUR_COMPANY_CODE","filterMerchantAccountType":"allAccounts","hasError":false,"hasPassword":false,"id":"S2-4A3B33202A46","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":""}"##
            ),
            "Management|patch-companies-companyId-webhooks-webhookId-patch-company-webhook-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.GenerateHmacKeyResponse.self,
                ##"{"hmacKey":"7052E6804F0AF40DCC390464C817F4F963516FA42AC8816D518DC5D39F41E902"}"##
            ),
            "Management|post-companies-companyId-webhooks-webhookId-generateHmac-post-company-webhook-generateHmac-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Webhooks.Request.Test.self,
                ##"{"merchantIds":["YOUR_MERCHANT_ACCOUNT"],"types":["AUTHORISATION"]}"##
            ),
            "Management|post-companies-companyId-webhooks-webhookId-test-post-company-webhook-test"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.Webhooks.Request.Test.self,
                ##"{"merchantIds":["YOUR_MERCHANT_ACCOUNT_AU","YOUR_MERCHANT_ACCOUNT_EU","YOUR_MERCHANT_ACCOUNT_US"],"notification":{"amount":{"currency":"EUR","value":2000},"eventCode":"AUTHORISATION","paymentMethod":"visa","reason":"Authorize visa payment","success":true},"types":["CUSTOM"]}"##
            ),
            "Management|post-companies-companyId-webhooks-webhookId-test-post-company-webhook-test-custom"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TestWebhookResponse.self,
                ##"{"data":[{"merchantId":"YOUR_MERCHANT_ACCOUNT_AU","output":"","requestSent":"{\"live\":\"false\",\"notificationItems\":[{\"NotificationRequestItem\":{\"amount\":{\"currency\":\"EUR\",\"value\":100},\"eventCode\":\"AUTHORISATION\",\"eventDate\":\"2022-05-10T16:57:19+02:00\",\"merchantAccountCode\":\"YOUR_MERCHANT_ACCOUNT_AU\",\"merchantReference\":\"6GZBF5ML\",\"operations\":[\"CANCEL\",\"CAPTURE\",\"REFUND\"],\"paymentMethod\":\"visa\",\"pspReference\":\"KDN7UP7S1JIK6XES\",\"reason\":\"\",\"success\":\"true\"}}]}","responseCode":"200","responseTime":"657 ms","status":"success"}]}"##
            ),
            "Management|post-companies-companyId-webhooks-webhookId-test-post-company-webhook-test-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TestWebhookResponse.self,
                ##"{"data":[{"merchantId":"YOUR_MERCHANT_ACCOUNT_AU","output":"","requestSent":"{\"live\":\"false\",\"notificationItems\":[{\"NotificationRequestItem\":{\"amount\":{\"currency\":\"EUR\",\"value\":100},\"eventCode\":\"AUTHORISATION\",\"eventDate\":\"2022-05-10T16:57:19+02:00\",\"merchantAccountCode\":\"YOUR_MERCHANT_ACCOUNT_AU\",\"merchantReference\":\"6GZBF5ML\",\"operations\":[\"CANCEL\",\"CAPTURE\",\"REFUND\"],\"paymentMethod\":\"visa\",\"pspReference\":\"KDN7UP7S1JIK6XES\",\"reason\":\"\",\"success\":\"true\"}}]}","responseCode":"200","responseTime":"657 ms","status":"success"},{"merchantId":"YOUR_MERCHANT_ACCOUNT_EU","output":"","requestSent":"{\"live\":\"false\",\"notificationItems\":[{\"NotificationRequestItem\":{\"amount\":{\"currency\":\"EUR\",\"value\":100},\"eventCode\":\"AUTHORISATION\",\"eventDate\":\"2022-05-10T16:57:19+02:00\",\"merchantAccountCode\":\"YOUR_MERCHANT_ACCOUNT_EU\",\"merchantReference\":\"6GZBF5ML\",\"operations\":[\"CANCEL\",\"CAPTURE\",\"REFUND\"],\"paymentMethod\":\"visa\",\"pspReference\":\"KDN7UP7S1JIK6XES\",\"reason\":\"\",\"success\":\"true\"}}]}","responseCode":"200","responseTime":"590 ms","status":"success"},{"merchantId":"YOUR_MERCHANT_ACCOUNT_US","output":"","requestSent":"{\"live\":\"false\",\"notificationItems\":[{\"NotificationRequestItem\":{\"amount\":{\"currency\":\"EUR\",\"value\":100},\"eventCode\":\"AUTHORISATION\",\"eventDate\":\"2022-05-10T16:57:19+02:00\",\"merchantAccountCode\":\"YOUR_MERCHANT_ACCOUNT_US\",\"merchantReference\":\"6GZBF5ML\",\"operations\":[\"CANCEL\",\"CAPTURE\",\"REFUND\"],\"paymentMethod\":\"visa\",\"pspReference\":\"KDN7UP7S1JIK6XES\",\"reason\":\"\",\"success\":\"true\"}}]}","responseCode":"200","responseTime":"248 ms","status":"success"}]}"##
            ),
            "Management|post-companies-companyId-webhooks-webhookId-test-post-company-webhook-test-custom-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListMerchantResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/merchants?pageNumber=1&pageSize=10"},"last":{"href":"https://management-test.adyen.com/v1/merchants?pageNumber=3&pageSize=10"},"next":{"href":"https://management-test.adyen.com/v1/merchants?pageNumber=2&pageSize=10"},"self":{"href":"https://management-test.adyen.com/v1/merchants?pageNumber=1&pageSize=10"}},"data":[{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_1/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_1"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_1/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_1/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_1","merchantCity":"Amsterdam","name":"YOUR_MERCHANT_NAME_1","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_1","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_2/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_2"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_2/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_2/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"POS","id":"YOUR_MERCHANT_ACCOUNT_2","merchantCity":"","name":"YOUR_MERCHANT_NAME_2","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_2","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_3/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_3"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_3/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_3/webhooks"}},"id":"YOUR_MERCHANT_ACCOUNT_3","merchantCity":"Amsterdam","primarySettlementCurrency":"EUR","status":"YOUR_MERCHANT_NAME_3"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_4/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_4"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_4/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_4/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_4","merchantCity":"Sao Paulo","name":"YOUR_MERCHANT_NAME_4","primarySettlementCurrency":"BRL","shopWebAddress":"YOUR_SHOP_URL_4","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_5/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_5"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_5/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_5/webhooks"}},"captureDelay":"3","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_5","name":"YOUR_MERCHANT_NAME_5","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_5","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_NAME_6/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_NAME_6"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_NAME_6/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_NAME_6/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_6","merchantCity":"Zagreb","name":"YOUR_MERCHANT_NAME_6","primarySettlementCurrency":"BRL","shopWebAddress":"YOUR_SHOP_URL_6","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_7/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_7"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_7/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_7/webhooks"}},"captureDelay":"manual","defaultShopperInteraction":"Moto","id":"YOUR_MERCHANT_ACCOUNT_7","merchantCity":"Amsterdam","name":"YOUR_MERCHANT_NAME_7","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_7","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_8/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_8"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_8/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_8/webhooks"}},"captureDelay":"immediate","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_8","merchantCity":"Amsterdam","name":"YOUR_MERCHANT_NAME_8","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_8","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_9/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_9"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_9/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_9/webhooks"}},"captureDelay":"3","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_9","merchantCity":"","name":"YOUR_MERCHANT_NAME_9","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_9","status":"Active"},{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_10/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_10"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_10/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_10/webhooks"}},"captureDelay":"manual","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT_10","merchantCity":"Paris","name":"YOUR_MERCHANT_NAME_10","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL_10","status":"Active"}],"itemsTotal":23,"pagesTotal":3}"##
            ),
            "Management|get-merchants-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Request.Create.self,
                ##"{"businessLineId":"YOUR_BUSINESS_LINE_ID","companyId":"YOUR_COMPANY_ACCOUNT","description":"YOUR_DESCRIPTION","legalEntityId":"YOUR_LEGAL_ENTITY_ID","reference":"YOUR_OWN_REFERENCE"}"##
            ),
            "Management|post-merchants-post-merchants"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CreateMerchantResponse.self,
                ##"{"businessLineId":"YOUR_BUSINESS_LINE_ID","companyId":"YOUR_COMPANY_ACCOUNT","description":"YOUR_DESCRIPTION","id":"YOUR_OWN_REFERENCE","legalEntityId":"YOUR_LEGAL_ENTITY_ID","reference":"YOUR_OWN_REFERENCE"}"##
            ),
            "Management|post-merchants-post-merchants-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Merchant.self,
                ##"{"_links":{"apiCredentials":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"users":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/users"},"webhooks":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks"}},"captureDelay":"manual","defaultShopperInteraction":"Ecommerce","id":"YOUR_MERCHANT_ACCOUNT","merchantCity":"Amsterdam","name":"YOUR_MERCHANT_NAME","primarySettlementCurrency":"EUR","shopWebAddress":"YOUR_SHOP_URL","status":"Active"}"##
            ),
            "Management|get-merchants-merchantId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListMerchantApiCredentialsResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials?pageNumber=1&pageSize=10"},"last":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials?pageNumber=2&pageSize=10"},"next":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials?pageNumber=2&pageSize=10"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials?pageNumber=1&pageSize=10"}},"data":[{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_CREDENTIAL_1/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_CREDENTIAL_1/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_CREDENTIAL_1/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_CREDENTIAL_1"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_1","id":"YOUR_API_CREDENTIAL_1","roles":["Merchant Report Download role"],"username":"YOUR_USERNAME_1"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_2/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_2/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_2/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_2"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_2","id":"YOUR_API_CREDENTIAL_2","roles":["Merchant Rss feed role"],"username":"YOUR_USERNAME_2"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3"}},"active":true,"allowedIpAddresses":[],"allowedOrigins":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3/allowedOrigins/YOUR_ALLOWED_ORIGIN_1"}},"domain":"YOUR_DOMAIN_1","id":"YOUR_ALLOWED_ORIGIN_1"},{"_links":{"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_3/allowedOrigins/YOUR_ALLOWED_ORIGIN_2"}},"domain":"YOUR_DOMAIN_2","id":"YOUR_ALLOWED_ORIGIN_2"}],"clientKey":"YOUR_CLIENT_KEY_3","id":"YOUR_API_CREDENTIAL_3","roles":["Merchant iDeal-API Webservice role","Management API - Accounts read","Management API - API credentials read and write","Management API — Payment methods read","Merchant PAL Donation role","Merchant PAL Charity role","Checkout encrypted cardholder data","Checkout webservice role","Store payout detail and submit payout - withdrawal","Management API - Accounts read and write","Management API - Webhooks read","Merchant Payout role","API tokenise payment details","General API Payments role","API Supply MPI data with Payments","API Authorise Referred Payments","API PCI Payments role","Management API - Stores read","API Payment RefundWithData","API Clientside Encryption Payments role","API to retrieve authentication data","Management API - Stores read and write","Management API - Webhooks read and write","Mastercard inControl service","Merchant Recurring role","Management API - Payout Account Settings Read","API surcharge cost estimation and regulatory information","Store payout detail","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_3"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_4/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_4/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_4/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_4"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_4","id":"YOUR_API_CREDENTIAL_4","roles":["API Clientside Encryption Payments role","API tokenise payment details","General API Payments role","Checkout encrypted cardholder data","Merchant Recurring role","API PCI Payments role","Checkout webservice role","ThreeDSecure WebService Role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_4"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_5/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_5/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_5/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_5"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_5","id":"YOUR_API_CREDENTIAL_5","roles":["Merchant iDeal-API Webservice role","General API Payments role","Checkout encrypted cardholder data","Merchant Recurring role","Checkout webservice role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_5"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_6/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_6/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_6/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_6"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_6","id":"YOUR_API_CREDENTIAL_6","roles":["Checkout encrypted cardholder data","Merchant Recurring role","API PCI Payments role","Checkout webservice role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_6"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_7/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_7/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_7/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_7"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_7","id":"YOUR_API_CREDENTIAL_7","roles":["Checkout encrypted cardholder data","Checkout webservice role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_7"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_8/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_8/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_8/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_8"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_8","id":"YOUR_API_CREDENTIAL_8","roles":["Checkout encrypted cardholder data","Merchant Recurring role","Checkout webservice role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_8"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_9/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_9/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_9/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_9"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_9","id":"YOUR_API_CREDENTIAL_9","roles":["Checkout encrypted cardholder data","Merchant Recurring role","API PCI Payments role","Checkout webservice role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_9"},{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_10/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_10/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_10/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL_10"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY_10","id":"YOUR_API_CREDENTIAL_10","roles":["Checkout encrypted cardholder data","Merchant Recurring role","Checkout webservice role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME_10"}],"itemsTotal":11,"pagesTotal":2}"##
            ),
            "Management|get-merchants-merchantId-apiCredentials-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.ApiCredentials.Request.Create.self,
                ##"{"allowedOrigins":["https://www.mystore.com"],"roles":["Checkout webservice role"]}"##
            ),
            "Management|post-merchants-merchantId-apiCredentials-post-merchant-credential"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CreateApiCredentialResponse.self,
                ##"{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL"}},"active":true,"allowedIpAddresses":[],"allowedOrigins":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN"}},"domain":"https://www.mystore.com","id":"YOUR_ALLOWED_ORIGIN"}],"apiKey":"YOUR_API_KEY","clientKey":"YOUR_CLIENT_KEY","id":"YOUR_API_CREDENTIAL","password":"YOUR_PASSWORD","roles":["Checkout webservice role"],"username":"YOUR_USERNAME"}"##
            ),
            "Management|post-merchants-merchantId-apiCredentials-post-merchant-credential-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ApiCredential.self,
                ##"{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_CREDENTIAL/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_CREDENTIAL/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_CREDENTIAL/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_CREDENTIAL"}},"active":true,"allowedIpAddresses":[],"clientKey":"YOUR_CLIENT_KEY","id":"YOUR_API_CREDENTIAL","roles":["Merchant Report Download role"],"username":"YOUR_USERNAME"}"##
            ),
            "Management|get-merchants-merchantId-apiCredentials-apiCredentialId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.ApiCredentials.Request.Update.self,
                ##"{"active":true}"##
            ),
            "Management|patch-merchants-merchantId-apiCredentials-apiCredentialId-patch-merchant-credential"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ApiCredential.self,
                ##"{"_links":{"allowedOrigins":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins"},"generateApiKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateApiKey"},"generateClientKey":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/generateClientKey"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL"}},"active":true,"allowedIpAddresses":[],"allowedOrigins":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/companies/YOUR_COMPANY_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN"}},"domain":"https://www.mystore.com","id":"YOUR_ALLOWED_ORIGIN"}],"clientKey":"YOUR_CLIENT_KEY","id":"YOUR_API_CREDENTIAL","roles":["Checkout webservice role","Merchant PAL Webservice role"],"username":"YOUR_USERNAME"}"##
            ),
            "Management|patch-merchants-merchantId-apiCredentials-apiCredentialId-patch-merchant-credential-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AllowedOriginsResponse.self,
                ##"{"data":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN_1"}},"domain":"https://www.eu.mystore.com","id":"YOUR_ALLOWED_ORIGIN_1"},{"_links":{"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN_2"}},"domain":"https://www.us.mystore.com","id":"YOUR_ALLOWED_ORIGIN_2"}]}"##
            ),
            "Management|get-merchants-merchantId-apiCredentials-apiCredentialId-allowedOrigins-get-allowed-origin-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AllowedOrigin.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN"}},"domain":"https://www.eu.mystore.com"}"##
            ),
            "Management|post-merchants-merchantId-apiCredentials-apiCredentialId-allowedOrigins-add-allowed-origin-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.AllowedOrigin.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/apiCredentials/YOUR_API_CREDENTIAL/allowedOrigins/YOUR_ALLOWED_ORIGIN"}},"domain":"https://www.eu.mystore.com","id":"YOUR_ALLOWED_ORIGIN"}"##
            ),
            "Management|get-merchants-merchantId-apiCredentials-apiCredentialId-allowedOrigins-originId-get-allowed-origins-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.BillingEntitiesResponse.self,
                ##"{"data":[{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43, 7"},"email":"Pablo.Mengano@company.com","id":"MerchantAccount.YOUR_MERCHANT_ACCOUNT","name":"YOUR_MERCHANT_ACCOUNT","taxId":"ES1234567890"}]}"##
            ),
            "Management|get-merchants-merchantId-billingEntities-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.PaymentMethodSettings.Request.Create.self,
                ##"{"countries":["US"],"currencies":["USD"],"type":"visa"}"##
            ),
            "Management|post-merchants-merchantId-paymentMethodSettings-add-payment-method"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.PaymentMethodSettings.Request.Create.self,
                ##"{"businessLineId":"BL322KV223222D5F8H2J4BQ6C","countries":["SE"],"currencies":["SEK"],"swish":{"swishNumber":"1231111111"},"type":"swish"}"##
            ),
            "Management|post-merchants-merchantId-paymentMethodSettings-add-payment-method-partner-model"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.PaymentMethod.self,
                ##"{"countries":["US"],"currencies":["USD"],"id":"PM3227C223224K5FH84M8CBNH","type":"visa"}"##
            ),
            "Management|post-merchants-merchantId-paymentMethodSettings-add-payment-method-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.PaymentMethod.self,
                ##"{"businessLineId":"BL322KV223222D5F8H2J4BQ6C","countries":["SE"],"currencies":["SEK"],"id":"PM3227C223224K5FH84M8CBNH","swish":{"swishNumber":"1231111111"},"type":"swish"}"##
            ),
            "Management|post-merchants-merchantId-paymentMethodSettings-add-payment-method-partner-model-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.PaymentMethodSettings.Request.Update.self,
                ##"{"countries":["NL"],"currencies":["EUR"]}"##
            ),
            "Management|patch-merchants-merchantId-paymentMethodSettings-paymentMethodId-update-payment-method"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.PaymentMethod.self,
                ##"{"countries":["NL"],"currencies":["EUR"],"customRoutingFlags":[],"enabled":true,"id":"PM322DZ243226G5LKBTGM7FBQ","mc":{"transactionDescription":{"doingBusinessAsName":"YOUR_BUSINESS_NAME","type":"fixed"}},"type":"mc"}"##
            ),
            "Management|patch-merchants-merchantId-paymentMethodSettings-paymentMethodId-update-payment-method-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ApplePayInfo.self,
                ##"{"domains":["https://example.com"]}"##
            ),
            "Management|post-merchants-merchantId-paymentMethodSettings-paymentMethodId-addApplePayDomains-add-applepay-domain"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ShippingLocationsResponse.self,
                ##"{"data":[{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43","streetAddress2":"7 piso"},"contact":{"email":"Pablo.Mengano@company.com","firstName":"Pablo","lastName":"Mengano","phoneNumber":"+34911234567"},"id":"S2-6A6C2E3432747D4F2F2C3455485E3836457D","name":"YOUR_COMPANY Spain"}]}"##
            ),
            "Management|get-merchants-merchantId-shippingLocations-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ShippingLocation.self,
                ##"{"address":{"city":"Barcelona","companyName":"YOUR_COMPANY","country":"ES","postalCode":"08012","stateOrProvince":"","streetAddress":"El quinto pino 42"},"contact":{"email":"Rita.Perengano@company.com","firstName":"Rita","lastName":"Perengano","phoneNumber":"+34 93 1234567"},"name":"YOUR_MERCHANT_ACCOUNT Barcelona depot"}"##
            ),
            "Management|post-merchants-merchantId-shippingLocations-create-shipping-location"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ShippingLocation.self,
                ##"{"address":{"city":"Barcelona","companyName":"YOUR_COMPANY","postalCode":"08012","stateOrProvince":"","streetAddress":"El quinto pino 42"},"contact":{"email":"Rita.Perengano@company.com","firstName":"Rita","lastName":"Perengano","phoneNumber":"+34931234567"},"id":"S2-73536B20665526704F30792642212044452F714622375D477270","name":"YOUR_MERCHANT_ACCOUNT Barcelona depot"}"##
            ),
            "Management|post-merchants-merchantId-shippingLocations-create-shipping-location-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.SplitConfigurationList.self,
                ##"{"data":[{"description":"Your description for the split configuration","rules":[{"currency":"GBP","fundingSource":"ANY","paymentMethod":"ANY","ruleId":"SCRL4224P22322585HP89PPCST6BCZ","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":100,"variablePercentage":100},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":200,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToOneBalanceAccount","splitLogicId":"SCLG4224P22322585HP89PPCSV27VP","tip":"addToOneBalanceAccount"}}],"splitConfigurationId":"SCNF4224P22322585HP89PPCSS24MF"},{"description":"Your description for the second split configuration","rules":[{"currency":"ANY","fundingSource":"ANY","paymentMethod":"ANY","ruleId":"SCRL4224P22322585HPCX384JW65VW","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToOneBalanceAccount","splitLogicId":"SCLG4224P22322585HPCX384JX52M2","tip":"addToOneBalanceAccount"}},{"currency":"EUR","fundingSource":"ANY","paymentMethod":"visa","ruleId":"SCRL4224P22322585HPCX5V4KV6L2R","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":100,"variablePercentage":0},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":100,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToLiableAccount","splitLogicId":"SCLG4224P22322585HPCX5V4KW26C9","tip":"addToLiableAccount"}}],"splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"}]}"##
            ),
            "Management|get-merchants-merchantId-splitConfigurations-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.SplitConfiguration.self,
                ##"{"description":"Your description for the split configuration","rules":[{"currency":"ANY","fundingSource":"ANY","paymentMethod":"ANY","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToOneBalanceAccount","tip":"addToOneBalanceAccount"}}]}"##
            ),
            "Management|post-merchants-merchantId-splitConfigurations-post-splitConfiguration"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.SplitConfiguration.self,
                ##"{"description":"Your description for the split configuration","rules":[{"currency":"ANY","fundingSource":"ANY","paymentMethod":"ANY","ruleId":"SCRL4224P22322585HPCX384JW65VW","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToOneBalanceAccount","splitLogicId":"SCLG4224P22322585HPCX384JX52M2","tip":"addToOneBalanceAccount"}}],"splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"}"##
            ),
            "Management|post-merchants-merchantId-splitConfigurations-post-splitConfiguration-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.SplitConfiguration.self,
                ##"{"description":"Your description for the split configuration","rules":[{"currency":"ANY","fundingSource":"ANY","paymentMethod":"ANY","ruleId":"SCRL4224P22322585HPCX384JW65VW","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToOneBalanceAccount","splitLogicId":"SCLG4224P22322585HPCX384JX52M2","tip":"addToOneBalanceAccount"}},{"currency":"EUR","fundingSource":"ANY","paymentMethod":"visa","ruleId":"SCRL4224P22322585HPCX5V4KV6L2R","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":100,"variablePercentage":0},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":100,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToLiableAccount","splitLogicId":"SCLG4224P22322585HPCX5V4KW26C9","tip":"addToLiableAccount"}}],"splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"}"##
            ),
            "Management|get-merchants-merchantId-splitConfigurations-splitConfigurationId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.SplitConfigurationRule.self,
                ##"{"currency":"USD","fundingSource":"ANY","paymentMethod":"visa","shopperInteraction":"POS","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToLiableAccount","tip":"addToOneBalanceAccount"}}"##
            ),
            "Management|post-merchants-merchantId-splitConfigurations-splitConfigurationId-post-splitConfiguration-rule"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.SplitConfiguration.self,
                ##"{"description":"My first split configuration","rules":[{"currency":"ANY","fundingSource":"ANY","paymentMethod":"ANY","ruleId":"SCRL4224P22322585HPCX384JW65VW","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToOneBalanceAccount","splitLogicId":"SCLG4224P22322585HPCX384JX52M2","tip":"addToOneBalanceAccount"}},{"currency":"USD","fundingSource":"ANY","paymentMethod":"visa","ruleId":"SCRL4224P22322585HPCX5V4KV6L2R","shopperInteraction":"POS","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToLiableAccount","splitLogicId":"SCLG4224P22322585HPCX5V4KW26C9","tip":"addToOneBalanceAccount"}}],"splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"}"##
            ),
            "Management|post-merchants-merchantId-splitConfigurations-splitConfigurationId-post-splitConfiguration-rule-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.SplitConfigurations.Request.Update.self,
                ##"{"description":"Updated description for the split configuration"}"##
            ),
            "Management|patch-merchants-merchantId-splitConfigurations-splitConfigurationId-patch-splitConfiguration-description"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.SplitConfiguration.self,
                ##"{"description":"Updated description for the split configuration","rules":[{"currency":"ANY","fundingSource":"ANY","paymentMethod":"ANY","ruleId":"SCRL4224P22322585HPCX384JW65VW","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToOneBalanceAccount","splitLogicId":"SCLG4224P22322585HPCX384JX52M2","tip":"addToOneBalanceAccount"}},{"currency":"EUR","fundingSource":"ANY","paymentMethod":"visa","ruleId":"SCRL4224P22322585HPCX5V4KV6L2R","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":100,"variablePercentage":0},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":100,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToLiableAccount","splitLogicId":"SCLG4224P22322585HPCX5V4KW26C9","tip":"addToLiableAccount"}}],"splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"}"##
            ),
            "Management|patch-merchants-merchantId-splitConfigurations-splitConfigurationId-patch-splitConfiguration-description-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.SplitConfigurations.Rules.Request.Update.self,
                ##"{"currency":"EUR","fundingSource":"ANY","paymentMethod":"visa","shopperInteraction":"ANY"}"##
            ),
            "Management|patch-merchants-merchantId-splitConfigurations-splitConfigurationId-rules-ruleId-patch-splitConfiguration-rule"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.SplitConfiguration.self,
                ##"{"description":"Your description for the split configuration","rules":[{"currency":"ANY","fundingSource":"ANY","paymentMethod":"ANY","ruleId":"SCRL4224P22322585HPCX384JW65VW","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToOneBalanceAccount","splitLogicId":"SCLG4224P22322585HPCX384JX52M2","tip":"addToOneBalanceAccount"}},{"currency":"EUR","fundingSource":"ANY","paymentMethod":"visa","ruleId":"SCRL4224P22322585HPCX5V4KV6L2R","shopperInteraction":"ANY","splitLogic":{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":10,"variablePercentage":50},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":10,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToLiableAccount","splitLogicId":"SCLG4224P22322585HPCX5V4KW26C9","tip":"addToOneBalanceAccount"}}],"splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"}"##
            ),
            "Management|patch-merchants-merchantId-splitConfigurations-splitConfigurationId-rules-ruleId-patch-splitConfiguration-rule-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.self,
                ##"{"additionalCommission":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","fixedAmount":100,"variablePercentage":0},"chargeback":"deductFromLiableAccount","commission":{"fixedAmount":100,"variablePercentage":100},"paymentFee":"deductFromLiableAccount","remainder":"addToLiableAccount","tip":"addToLiableAccount"}"##
            ),
            "Management|patch-merchants-merchantId-splitConfigurations-splitConfigurationId-rules-ruleId-splitLogic-splitLogicId-patch-splitConfiguration-rule-splitLogic"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListStoresResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_ID/stores?pageNumber=1&pageSize=1"},"last":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_ID/stores?pageNumber=2&pageSize=1"},"next":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_ID/stores?pageNumber=2&pageSize=1"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_ID/stores?pageNumber=1&pageSize=1"}},"data":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/ST322LJ223223K5F4SQNR9XL5"}},"address":{"city":"Springfield","country":"US","line1":"200 Main Street","line2":"Building 5A","line3":"Suite 3","postalCode":"20250","stateOrProvince":"NY"},"description":"City centre store","id":"ST322LJ223223K5F4SQNR9XL5","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+13123456789","reference":"Springfield Shop","status":"active"},{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/ST322LJ223223K5F4SQNR9XL6"}},"address":{"city":"North Madison","country":"US","line1":"1492 Townline Road","line2":"Rowland Business Park","postalCode":"20577","stateOrProvince":"NY"},"description":"West location","id":"ST322LJ223223K5F4SQNR9XL6","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+1211992213193020","reference":"Second Madison store","status":"active"}],"itemsTotal":2,"pagesTotal":1}"##
            ),
            "Management|get-merchants-merchantId-stores-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Stores.Request.Create.self,
                ##"{"address":{"city":"Springfield","country":"US","line1":"200 Main Street","line2":"Building 5A","line3":"Suite 3","postalCode":"20250","stateOrProvince":"NY"},"description":"City centre store","phoneNumber":"13123456789","reference":"Spring_store_2","shopperStatement":"Springfield Shop"}"##
            ),
            "Management|post-merchants-merchantId-stores-post-stores"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Store.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/YOUR_STORE_ID"}},"address":{"city":"Springfield","country":"US","line1":"200 Main Street","line2":"Building 5A","line3":"Suite 3","postalCode":"20250","stateOrProvince":"NY"},"description":"City centre store","id":"YOUR_STORE_ID","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"13123456789","reference":"Spring_store_2","shopperStatement":"Springfield Shop","status":"active"}"##
            ),
            "Management|post-merchants-merchantId-stores-post-stores-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"nexoEventUrls":["https://your-event-notifications-endpoint.com"]},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"passcodes":{"adminMenuPin":"1234","screenLockPin":"1234","txMenuPin":"1234"},"receiptOptions":{},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"storeAndForward":{"maxAmount":[{"amount":10000,"currencyCode":"EUR"}],"maxPayments":10,"supportedCardTypes":{"credit":true,"debit":true,"deferredDebit":true,"prepaid":true,"unknown":false}},"terminalInstructions":{"adyenAppRestart":true},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"name":"Guest Wi-Fi","psk":"4R8R2R3V456X","ssid":"G470P37660D4G","wsec":"ccmp"}],"settings":{"band":"All","roaming":true}}}"##
            ),
            "Management|get-merchants-merchantId-stores-reference-terminalSettings-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"peap","eapCaCert":{"data":"MD1rKS05M2JqRVFNQ...RTtLH1tLWo=","name":"eap-peap-ca.pem"},"eapIdentity":"admin","eapIntermediateCert":{"data":"PD3tUS1CRDdJTiGDR...EFoLS0tLQg=","name":"eap-peap-client.pem"},"eapPwd":"EAP_PEAP_PASSWORD","name":"Profile-eap-peap-1","ssid":"your-network","wsec":"ccmp"},{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":false,"name":"Profile-guest-wifi","psk":"WIFI_PASSWORD","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-merchants-merchantId-stores-reference-terminalSettings-add-eap-peap-and-psk-wifi-profiles"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"tls","eapCaCert":{"data":"LS0tLS05M2JqRVFNQ...EUtLS0tLQo=","name":"eap-tls-ca.pem"},"eapClientCert":{"data":"LS0tLS1CRUdJTiBDR...EUtLS0tLQo=","name":"eap-tls-client.pem"},"eapClientKey":{"data":"AAAB3NzaC1...Rtah3KLFwPU=","name":"rsa-private.key"},"eapClientPwd":"","eapIdentity":"admin","name":"Profile-eap-tls-1","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-merchants-merchantId-stores-reference-terminalSettings-add-eap-tls-wifi-profile"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"peap","eapCaCert":{"data":"MD1rKS05M2JqRVFNQ...RTtLH1tLWo=","name":"eap-peap-ca.pem"},"eapIdentity":"admin","eapIntermediateCert":{"data":"PD3tUS1CRDdJTiGDR...EFoLS0tLQg=","name":"eap-peap-client.pem"},"eapPwd":"EAP_PEAP_PASSWORD","name":"Profile-eap-peap-1","ssid":"your-network","wsec":"ccmp"},{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":false,"name":"Profile-guest-wifi","psk":"WIFI_PASSWORD","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-merchants-merchantId-stores-reference-terminalSettings-add-eap-peap-and-psk-wifi-profiles-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"tls","eapCaCert":{"data":"LS0tLS05M2JqRVFNQ...EUtLS0tLQo=","name":"eap-tls-ca.pem"},"eapClientCert":{"data":"LS0tLS1CRUdJTiBDR...EUtLS0tLQo=","name":"eap-tls-client.pem"},"eapClientKey":{"data":"AAAB3NzaC1...Rtah3KLFwPU=","name":"rsa-private.key"},"eapClientPwd":"","eapIdentity":"admin","name":"Profile-eap-tls-1","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-merchants-merchantId-stores-reference-terminalSettings-add-eap-tls-wifi-profile-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Store.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/ST322LJ223223K5F4SQNR9XL5"}},"address":{"city":"Springfield","country":"US","line1":"200 Main Street","line2":"Building 5A","line3":"Suite 3","postalCode":"20250","stateOrProvince":"NY"},"description":"City centre store","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+13123456789","reference":"Springfield Shop","status":"active"}"##
            ),
            "Management|get-merchants-merchantId-stores-storeId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Stores.Request.Update.self,
                ##"{"address":{"line1":"1776 West Pinewood Avenue","line2":"Heartland Building","line3":"","postalCode":"20251"}}"##
            ),
            "Management|patch-merchants-merchantId-stores-storeId-patch-stores"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Stores.Request.Update.self,
                ##"{"splitConfiguration":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"}}"##
            ),
            "Management|patch-merchants-merchantId-stores-storeId-patch-stores-splitConfiguration"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Stores.Request.Update.self,
                ##"{"subMerchantData":{"email":"test@email.com","id":"12345","mcc":"7999","name":"Test Merchant"}}"##
            ),
            "Management|patch-merchants-merchantId-stores-storeId-patch-stores-subMerchantData"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Store.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/YOUR_STORE_ID"}},"address":{"city":"Springfield","country":"US","line1":"1776 West Pinewood Avenue","line2":"Heartland Building","line3":"","postalCode":"20251","stateOrProvince":"NY"},"description":"City centre store","id":"YOUR_STORE_ID","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+13123456789","reference":"Spring_store_2","shopperStatement":"Springfield Shop","status":"active"}"##
            ),
            "Management|patch-merchants-merchantId-stores-storeId-patch-stores-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Store.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/YOUR_STORE_ID"}},"address":{"city":"Springfield","country":"US","line1":"1776 West Pinewood Avenue","line2":"Heartland Building","line3":"","postalCode":"20251","stateOrProvince":"NY"},"description":"City centre store","id":"YOUR_STORE_ID","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+13123456789","reference":"Spring_store_2","shopperStatement":"Springfield Shop","splitConfiguration":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"},"status":"active"}"##
            ),
            "Management|patch-merchants-merchantId-stores-storeId-patch-stores-splitConfiguration-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Store.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/YOUR_STORE_ID"}},"address":{"city":"Springfield","country":"US","line1":"1776 West Pinewood Avenue","line2":"Heartland Building","line3":"","postalCode":"20251","stateOrProvince":"NY"},"description":"City centre store","id":"YOUR_STORE_ID","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+13123456789","reference":"Spring_store_2","shopperStatement":"Springfield Shop","status":"active","subMerchantData":{"email":"test@email.com","id":"12345","mcc":"7999","name":"Test Merchant"}}"##
            ),
            "Management|patch-merchants-merchantId-stores-storeId-patch-stores-subMerchantData-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrdersResponse.self,
                ##"{"data":[{"billingEntity":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43, 7"},"email":"Pablo.Mengano@company.com","id":"MerchantAccount.YOUR_MERCHANT_ACCOUNT","name":"YOUR_MERCHANT_ACCOUNT","taxId":"ES1234567890"},"customerOrderReference":"YOUR_REFERENCE_M2","id":"4154567890100682","items":[{"id":"PART-287001-EU","name":"Bluetooth Charging Base - V400m","quantity":2},{"id":"PART-620222-EU","name":"Receipt Roll","quantity":20}],"orderDate":"2022-01-21T16:12:33Z","shippingLocation":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43","streetAddress2":"7 piso"},"contact":{"email":"Pablo.Mengano@company.com","firstName":"Pablo","lastName":"Mengano","phoneNumber":"+34911234567"},"id":"S2-6A6C2E3432747D4F2F2C3455485E3836457D","name":"YOUR_COMPANY Spain"},"status":"Placed"},{"billingEntity":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43, 7"},"email":"Pablo.Mengano@company.com","id":"MerchantAccount.YOUR_MERCHANT_ACCOUNT","name":"YOUR_MERCHANT_ACCOUNT","taxId":"ES1234567890"},"customerOrderReference":"YOUR_REFERENCE_M1","id":"8315943674501996","items":[{"id":"TBOX-V400m-774-EU","name":"V400m Package","quantity":1}],"orderDate":"2022-01-04T09:41:07.000Z","shippingLocation":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43","streetAddress2":"7 piso"},"contact":{"email":"Pablo.Mengano@company.com","firstName":"Pablo","lastName":"Mengano","phoneNumber":"+34911234567"},"id":"S2-6A6C2E3432747D4F2F2C3455485E3836457D","name":"YOUR_COMPANY Spain"},"status":"Cancelled"}]}"##
            ),
            "Management|get-merchants-merchantId-terminalOrders-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.TerminalOrders.Request.Create.self,
                ##"{"billingEntityId":"MerchantAccount.YOUR_MERCHANT_ACCOUNT","customerOrderReference":"YOUR_REFERENCE","items":[{"id":"PART-287001-EU","name":"Bluetooth Charging Base - V400m","quantity":2},{"id":"PART-620222-EU","name":"Receipt Roll","quantity":20}],"shippingLocationId":"S2-6A6C2E3432747D4F2F2C3455485E3836457D"}"##
            ),
            "Management|post-merchants-merchantId-terminalOrders-create-order"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrder.self,
                ##"{"billingEntity":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43, 7"},"email":"Pablo.Mengano@company.com","id":"MerchantAccount.YOUR_MERCHANT_ACCOUNT","name":"YOUR_MERCHANT_ACCOUNT","taxId":"ES1234567890"},"customerOrderReference":"YOUR_REFERENCE","id":"4154567890100682","items":[{"id":"PART-287001-EU","name":"Bluetooth Charging Base - V400m","quantity":2},{"id":"PART-620222-EU","name":"Receipt Roll","quantity":20}],"orderDate":"2022-01-21T16:12:33Z","shippingLocation":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43","streetAddress2":"7 piso"},"contact":{"email":"Pablo.Mengano@company.com","firstName":"Pablo","lastName":"Mengano","phoneNumber":"+34911234567"},"id":"S2-6A6C2E3432747D4F2F2C3455485E3836457D","name":"YOUR_COMPANY Spain"},"status":"Placed"}"##
            ),
            "Management|post-merchants-merchantId-terminalOrders-create-order-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.TerminalOrders.Request.Update.self,
                ##"{"items":[{"id":"TBOX-V400m-684-EU","name":"V400m Package","quantity":1},{"id":"PART-287001-EU","name":"Bluetooth Charging Base - V400m","quantity":2},{"id":"PART-620222-EU","name":"Receipt Roll","quantity":20}]}"##
            ),
            "Management|patch-merchants-merchantId-terminalOrders-orderId-update-order"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrder.self,
                ##"{"billingEntity":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43, 7"},"email":"Pablo.Mengano@company.com","id":"MerchantAccount.YOUR_MERCHANT_ACCOUNT","name":"YOUR_MERCHANT_ACCOUNT","taxId":"ES1234567890"},"customerOrderReference":"YOUR_REFERENCE","id":"4154567890100682","items":[{"id":"TBOX-V400m-684-EU","name":"V400m Package","quantity":1},{"id":"PART-287001-EU","name":"Bluetooth Charging Base - V400m","quantity":2},{"id":"PART-620222-EU","name":"Receipt Roll","quantity":20}],"orderDate":"2022-01-21T16:12:33Z","shippingLocation":{"address":{"city":"Barcelona","companyName":"YOUR_COMPANY","country":"ES","postalCode":"08012","stateOrProvince":"","streetAddress":"El quinto pino 42"},"contact":{"email":"Rita.Perengano@company.com","firstName":"Rita","lastName":"Perengano","phoneNumber":"+34931234567"},"id":"S2-73536B20665526704F30792642212044452F714622375D477270","name":"YOUR_MERCHANT_ACCOUNT Barcelona depot"},"status":"Placed"}"##
            ),
            "Management|patch-merchants-merchantId-terminalOrders-orderId-update-order-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalOrder.self,
                ##"{"billingEntity":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43, 7"},"email":"Pablo.Mengano@company.com","id":"MerchantAccount.YOUR_MERCHANT_ACCOUNT","name":"YOUR_MERCHANT_ACCOUNT","taxId":"ES1234567890"},"customerOrderReference":"YOUR_REFERENCE","id":"4154567890100682","items":[{"id":"PART-287001-EU","name":"Bluetooth Charging Base - V400m","quantity":2},{"id":"PART-620222-EU","name":"Receipt Roll","quantity":20}],"orderDate":"2022-01-21T16:12:33Z","shippingLocation":{"address":{"city":"Madrid","country":"ES","postalCode":"28046","streetAddress":"Paseo de la Castellana 43","streetAddress2":"7 piso"},"contact":{"email":"Pablo.Mengano@company.com","firstName":"Pablo","lastName":"Mengano","phoneNumber":"+34911234567"},"id":"S2-6A6C2E3432747D4F2F2C3455485E3836457D","name":"YOUR_COMPANY Spain"},"status":"Cancelled"}"##
            ),
            "Management|post-merchants-merchantId-terminalOrders-orderId-cancel-cancel-order-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"hiddenSsid":false,"name":"Guest Wi-Fi","psk":"4R8R2R3V456X","ssid":"G470P37660D4G","wsec":"ccmp"}],"settings":{"band":"All","roaming":true}}}"##
            ),
            "Management|get-merchants-merchantId-terminalSettings-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"nexoEventUrls":["https://your-event-notifications-endpoint.com"]},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"peap","eapCaCert":{"data":"MD1rKS05M2JqRVFNQ...RTtLH1tLWo=","name":"eap-peap-ca.pem"},"eapIdentity":"admin","eapIntermediateCert":{"data":"PD3tUS1CRDdJTiGDR...EFoLS0tLQg=","name":"eap-peap-client.pem"},"eapPwd":"EAP_PEAP_PASSWORD","hiddenSsid":false,"name":"Profile-eap-peap-1","ssid":"your-network","wsec":"ccmp"},{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":false,"hiddenSsid":false,"name":"Profile-guest-wifi","psk":"WIFI_PASSWORD","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-merchants-merchantId-terminalSettings-add-eap-peap-and-psk-wifi-profiles-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75},"nexo":{"nexoEventUrls":["https://your-event-notifications-endpoint.com"]},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"tls","eapCaCert":{"data":"LS0tLS05M2JqRVFNQ...EUtLS0tLQo=","name":"eap-tls-ca.pem"},"eapClientCert":{"data":"LS0tLS1CRUdJTiBDR...EUtLS0tLQo=","name":"eap-tls-client.pem"},"eapClientKey":{"data":"AAAB3NzaC1...Rtah3KLFwPU=","name":"rsa-private.key"},"eapClientPwd":"","eapIdentity":"admin","hiddenSsid":false,"name":"Profile-eap-tls-1","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-merchants-merchantId-terminalSettings-add-eap-tls-wifi-profile-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Users.Request.Create.self,
                ##"{"email":"john.smith@example.com","loginMethod":"Email","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|post-merchants-merchantId-users-create-email-user"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Users.Request.Create.self,
                ##"{"email":"john.smith@example.com","loginMethod":"SSO","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|post-merchants-merchantId-users-create-sso-user"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Users.Request.Create.self,
                ##"{"email":"john.smith@example.com","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|post-merchants-merchantId-users-create-user"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CreateUserResponse.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/users/S2-3B3C3C3B22"}},"active":true,"email":"john.smith@example.com","id":"S2-3B3C3C3B22","name":{"firstName":"John","lastName":"Smith"},"roles":["Merchant standard role"],"timeZoneCode":"Europe/Amsterdam","username":"johnsmith"}"##
            ),
            "Management|post-merchants-merchantId-users-create-user-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListWebhooksResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks?pageNumber=1&pageSize=10"},"last":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks?pageNumber=1&pageSize=10"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks?pageNumber=1&pageSize=10"}},"data":[{"_links":{"generateHmac":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-3E5E42476641/generateHmac"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-3E5E42476641"},"testWebhook":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-3E5E42476641/test"}},"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":false,"acceptsUntrustedRootCertificate":false,"active":true,"additionalSettings":{"properties":{"addAcquirerResult":false,"addCaptureReferenceToDisputeNotification":false,"addPaymentAccountReference":false,"addRawAcquirerResult":false,"includeARN":false,"includeAcquirerErrorDetails":false,"includeAcquirerReference":false,"includeAirlineData":false,"includeAliasInfo":false,"includeAuthAmountForDynamicZeroAuth":false,"includeBankAccountDetails":false,"includeBankVerificationResults":false,"includeCaptureDelayHours":false,"includeCardBin":false,"includeCardBinDetails":false,"includeCardHolderName":false,"includeCardInfoForRecurringContractNotification":false,"includeCoBrandedWith":false,"includeContactlessWalletTokenInformation":false,"includeCustomRoutingFlagging":false,"includeDeliveryAddress":false,"includeDeviceAndBrowserInfo":false,"includeDunningProjectData":false,"includeExtraCosts":false,"includeFundingSource":false,"includeGrossCurrencyChargebackDetails":false,"includeInstallmentsInfo":false,"includeIssuerCountry":false,"includeMandateDetails":false,"includeMetadataIn3DSecurePaymentNotification":false,"includeNfcTokenInformation":false,"includeNotesInManualReviewNotifications":false,"includeOriginalMerchantReferenceCancelOrRefundNotification":false,"includeOriginalReferenceForChargebackReversed":false,"includePayPalDetails":false,"includePayULatamDetails":false,"includePaymentResultInOrderClosedNotification":false,"includePosDetails":false,"includePosTerminalInfo":false,"includeRawThreeDSecureDetailsResult":false,"includeRawThreeDSecureResult":false,"includeRealtimeAccountUpdaterStatus":false,"includeRetryAttempts":false,"includeRiskData":false,"includeRiskExperimentReference":false,"includeRiskProfile":false,"includeRiskProfileReference":false,"includeShopperCountry":false,"includeShopperDetail":false,"includeShopperInteraction":false,"includeSoapSecurityHeader":false,"includeStore":false,"includeSubvariant":false,"includeThreeDS2ChallengeInformation":false,"includeThreeDSVersion":false,"includeThreeDSecureResult":false,"includeTokenisedPaymentMetaData":false,"includeUpiMetadata":false,"includeUpiVpa":false,"includeWeChatPayOpenid":false,"includeZeroAuthFlag":false,"returnAvsData":false}},"communicationFormat":"json","description":"Webhook for YOUR_MERCHANT_ACCOUNT - YOUR_MERCHANT_CODE","hasError":false,"hasPassword":false,"id":"S2-3E5E42476641","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":""}],"itemsTotal":1,"pagesTotal":1}"##
            ),
            "Management|get-merchants-merchantId-webhooks-get-merchant-webhooks-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Webhooks.Request.Create.self,
                ##"{"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":true,"acceptsUntrustedRootCertificate":true,"active":true,"communicationFormat":"json","password":"YOUR_PASSWORD","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":"YOUR_USER"}"##
            ),
            "Management|post-merchants-merchantId-webhooks-post-merchant-webhook"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Webhook.self,
                ##"{"_links":{"generateHmac":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-31433949437F/generateHmac"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-31433949437F"},"testWebhook":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-31433949437F/test"}},"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":true,"acceptsUntrustedRootCertificate":true,"active":true,"additionalSettings":{"properties":{"addAcquirerResult":false,"addCaptureReferenceToDisputeNotification":false,"addPaymentAccountReference":false,"addRawAcquirerResult":false,"includeARN":false,"includeAcquirerErrorDetails":false,"includeAcquirerReference":false,"includeAirlineData":false,"includeAliasInfo":false,"includeAuthAmountForDynamicZeroAuth":false,"includeBankAccountDetails":false,"includeBankVerificationResults":false,"includeCaptureDelayHours":false,"includeCardBin":false,"includeCardBinDetails":false,"includeCardHolderName":false,"includeCardInfoForRecurringContractNotification":false,"includeCoBrandedWith":false,"includeContactlessWalletTokenInformation":false,"includeCustomRoutingFlagging":false,"includeDeliveryAddress":false,"includeDeviceAndBrowserInfo":false,"includeDunningProjectData":false,"includeExtraCosts":false,"includeFundingSource":false,"includeGrossCurrencyChargebackDetails":false,"includeInstallmentsInfo":false,"includeIssuerCountry":false,"includeMandateDetails":false,"includeMetadataIn3DSecurePaymentNotification":false,"includeNfcTokenInformation":false,"includeNotesInManualReviewNotifications":false,"includeOriginalMerchantReferenceCancelOrRefundNotification":false,"includeOriginalReferenceForChargebackReversed":false,"includePayPalDetails":false,"includePayULatamDetails":false,"includePaymentResultInOrderClosedNotification":false,"includePosDetails":false,"includePosTerminalInfo":false,"includeRawThreeDSecureDetailsResult":false,"includeRawThreeDSecureResult":false,"includeRealtimeAccountUpdaterStatus":false,"includeRetryAttempts":false,"includeRiskData":false,"includeRiskExperimentReference":false,"includeRiskProfile":false,"includeRiskProfileReference":false,"includeShopperCountry":false,"includeShopperDetail":false,"includeShopperInteraction":false,"includeSoapSecurityHeader":false,"includeStore":false,"includeSubvariant":false,"includeThreeDS2ChallengeInformation":false,"includeThreeDSVersion":false,"includeThreeDSecureResult":false,"includeTokenisedPaymentMetaData":false,"includeUpiMetadata":false,"includeUpiVpa":false,"includeWeChatPayOpenid":false,"includeZeroAuthFlag":false,"returnAvsData":false}},"certificateAlias":"signed-test.adyen.com_2024","communicationFormat":"json","description":"Webhook for YOUR_MERCHANT_ACCOUNT - YOUR_MERCHANT_CODE","hasError":false,"hasPassword":true,"id":"S2-31433949437F","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":"myuser"}"##
            ),
            "Management|post-merchants-merchantId-webhooks-post-merchant-webhook-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Webhook.self,
                ##"{"_links":{"generateHmac":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-3E5E42476641/generateHmac"},"merchant":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-3E5E42476641"},"testWebhook":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT/webhooks/S2-3E5E42476641/test"}},"acceptsExpiredCertificate":false,"acceptsSelfSignedCertificate":false,"acceptsUntrustedRootCertificate":false,"active":true,"additionalSettings":{"properties":{"addAcquirerResult":false,"addCaptureReferenceToDisputeNotification":false,"addPaymentAccountReference":false,"addRawAcquirerResult":false,"includeARN":false,"includeAcquirerErrorDetails":false,"includeAcquirerReference":false,"includeAirlineData":false,"includeAliasInfo":false,"includeAuthAmountForDynamicZeroAuth":false,"includeBankAccountDetails":false,"includeBankVerificationResults":false,"includeCaptureDelayHours":false,"includeCardBin":false,"includeCardBinDetails":false,"includeCardHolderName":false,"includeCardInfoForRecurringContractNotification":false,"includeCoBrandedWith":false,"includeContactlessWalletTokenInformation":false,"includeCustomRoutingFlagging":false,"includeDeliveryAddress":false,"includeDeviceAndBrowserInfo":false,"includeDunningProjectData":false,"includeExtraCosts":false,"includeFundingSource":false,"includeGrossCurrencyChargebackDetails":false,"includeInstallmentsInfo":false,"includeIssuerCountry":false,"includeMandateDetails":false,"includeMetadataIn3DSecurePaymentNotification":false,"includeNfcTokenInformation":false,"includeNotesInManualReviewNotifications":false,"includeOriginalMerchantReferenceCancelOrRefundNotification":false,"includeOriginalReferenceForChargebackReversed":false,"includePayPalDetails":false,"includePayULatamDetails":false,"includePaymentResultInOrderClosedNotification":false,"includePosDetails":false,"includePosTerminalInfo":false,"includeRawThreeDSecureDetailsResult":false,"includeRawThreeDSecureResult":false,"includeRealtimeAccountUpdaterStatus":false,"includeRetryAttempts":false,"includeRiskData":false,"includeRiskExperimentReference":false,"includeRiskProfile":false,"includeRiskProfileReference":false,"includeShopperCountry":false,"includeShopperDetail":false,"includeShopperInteraction":false,"includeSoapSecurityHeader":false,"includeStore":false,"includeSubvariant":false,"includeThreeDS2ChallengeInformation":false,"includeThreeDSVersion":false,"includeThreeDSecureResult":false,"includeTokenisedPaymentMetaData":false,"includeUpiMetadata":false,"includeUpiVpa":false,"includeWeChatPayOpenid":false,"includeZeroAuthFlag":false,"returnAvsData":false}},"communicationFormat":"json","description":"Webhook for YOUR_MERCHANT_ACCOUNT - YOUR_MERCHANT_CODE","hasError":false,"hasPassword":false,"id":"S2-3E5E42476641","populateSoapActionHeader":false,"type":"standard","url":"YOUR_WEBHOOK_URL","username":""}"##
            ),
            "Management|get-merchants-merchantId-webhooks-webhookId-get-merchant-webhook-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Webhooks.Request.Update.self,
                ##"{"active":true}"##
            ),
            "Management|patch-merchants-merchantId-webhooks-webhookId-patch-merchant-webhook"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Webhooks.Request.Test.self,
                ##"{"types":["AUTHORISATION"]}"##
            ),
            "Management|post-merchants-merchantId-webhooks-webhookId-test-post-merchant-webhook-test"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.Webhooks.Request.Test.self,
                ##"{"notification":{"amount":{"currency":"HUF","value":1000},"eventCode":"AUTHORISATION","paymentMethod":"visa","reason":"Authorize visa payment","success":true},"types":["CUSTOM"]}"##
            ),
            "Management|post-merchants-merchantId-webhooks-webhookId-test-post-merchant-webhook-test-custom"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TestWebhookResponse.self,
                ##"{"data":[{"merchantId":"YOUR_MERCHANT_ACCOUNT","output":"","requestSent":"{\"live\":\"false\",\"notificationItems\":[{\"NotificationRequestItem\":{\"amount\":{\"currency\":\"EUR\",\"value\":21000},\"eventCode\":\"AUTHORISATION\",\"eventDate\":\"2022-05-10T17:02:03+02:00\",\"merchantAccountCode\":\"YOUR_MERCHANT_ACCOUNT\",\"merchantReference\":\"4TZLD23Y\",\"operations\":[\"CANCEL\",\"CAPTURE\",\"REFUND\"],\"paymentMethod\":\"visa\",\"pspReference\":\"E05WW50L6IOBRGA0\",\"reason\":\"\",\"success\":\"true\"}}]}","responseCode":"200","responseTime":"532 ms","status":"success"}]}"##
            ),
            "Management|post-merchants-merchantId-webhooks-webhookId-test-post-merchant-webhook-test-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TestWebhookResponse.self,
                ##"{"data":[{"merchantId":"YOUR_MERCHANT_ACCOUNT","output":"","requestSent":"{\"live\":\"false\",\"notificationItems\":[{\"NotificationRequestItem\":{\"amount\":{\"currency\":\"HUF\",\"value\":100},\"eventCode\":\"AUTHORISATION\",\"eventDate\":\"2022-05-10T17:02:03+02:00\",\"merchantAccountCode\":\"YOUR_MERCHANT_ACCOUNT\",\"merchantReference\":\"4TZLD23Y\",\"operations\":[\"CANCEL\",\"CAPTURE\",\"REFUND\"],\"paymentMethod\":\"visa\",\"pspReference\":\"E05WW50L6IOBRGA0\",\"reason\":\"\",\"success\":\"true\"}}]}","responseCode":"200","responseTime":"532 ms","status":"success"}]}"##
            ),
            "Management|post-merchants-merchantId-webhooks-webhookId-test-post-merchant-webhook-test-custom-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListStoresResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_ID/stores?pageNumber=1&pageSize=1"},"last":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_ID/stores?pageNumber=2&pageSize=1"},"next":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_ID/stores?pageNumber=2&pageSize=1"},"self":{"href":"https://management-test.adyen.com/v1/merchants/YOUR_MERCHANT_ACCOUNT_ID/stores?pageNumber=1&pageSize=1"}},"data":[{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/ST322LJ223223K5F4SQNR9XL5"}},"address":{"city":"Springfield","country":"US","line1":"200 Main Street","line2":"Building 5A","line3":"Suite 3","postalCode":"20250","stateOrProvince":"NY"},"description":"City centre store","id":"ST322LJ223223K5F4SQNR9XL5","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+1312345678","reference":"Springfield Shop","status":"active"},{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/ST322LJ223223K5F4SQNR9XL6"}},"address":{"city":"North Madison","country":"US","line1":"1492 Townline Road","line2":"Rowland Business Park","postalCode":"20577","stateOrProvince":"NY"},"description":"West location","id":"ST322LJ223223K5F4SQNR9XL6","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+1211992213193020","reference":"Second Madison store","status":"active"}],"itemsTotal":2,"pagesTotal":1}"##
            ),
            "Management|get-stores-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Stores.Request.Create.self,
                ##"{"address":{"city":"Springfield","country":"US","line1":"200 Main Street","line2":"Building 5A","line3":"Suite 3","postalCode":"20250","stateOrProvince":"NY"},"description":"City centre store","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+13123456789","reference":"Spring_store_2","shopperStatement":"Springfield Shop"}"##
            ),
            "Management|post-stores-post-stores"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Store.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/YOUR_STORE_ID"}},"address":{"city":"Springfield","country":"US","line1":"200 Main Street","line2":"Building 5A","line3":"Suite 3","postalCode":"20250","stateOrProvince":"NY"},"description":"City centre store","id":"YOUR_STORE_ID","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+13123456789","reference":"Spring_store_2","shopperStatement":"Springfield Shop","status":"active"}"##
            ),
            "Management|post-stores-post-stores-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.Store.self,
                ##"{"_links":{"self":{"href":"https://management-test.adyen.com/v1/stores/ST322LJ223223K5F4SQNR9XL5"}},"address":{"city":"Springfield","country":"US","line1":"200 Main Street","line2":"Building 5A","line3":"Suite 3","postalCode":"20250","stateOrProvince":"NY"},"description":"City centre store","id":"ST322LJ223223K5F4SQNR9XL5","merchantId":"YOUR_MERCHANT_ACCOUNT_ID","phoneNumber":"+13123456789","reference":"Springfield Shop","status":"active"}"##
            ),
            "Management|get-stores-storeId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Stores.Request.Update.self,
                ##"{"address":{"line1":"1776 West Pinewood Avenue","line2":"Heartland Building","line3":"","postalCode":"20251"}}"##
            ),
            "Management|patch-stores-storeId-patch-stores"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Stores.Request.Update.self,
                ##"{"splitConfiguration":{"balanceAccountId":"BA3227C223222H5HQ2XX77VVH","splitConfigurationId":"SCNF4224P22322585HPCX384JV6JGX"}}"##
            ),
            "Management|patch-stores-storeId-patch-stores-splitConfiguration"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Stores.Request.Update.self,
                ##"{"subMerchantData":{"email":"test@email.com","id":"12345","mcc":"7999","name":"Test Merchant"}}"##
            ),
            "Management|patch-stores-storeId-patch-stores-subMerchantData"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListTerminalsResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v3/terminals?pageNumber=1&pageSize=20"},"last":{"href":"https://management-test.adyen.com/v3/terminals?pageNumber=1&pageSize=20"},"next":{"href":"https://management-test.adyen.com/v3/terminals?pageNumber=1&pageSize=20"},"self":{"href":"https://management-test.adyen.com/v3/terminals?pageNumber=0&pageSize=20"}},"data":[{"assignment":{"companyId":"YOUR_COMPANY_ACCOUNT","merchantId":"YOUR_MERCHANT_ACCOUNT","reassignmentTarget":{"inventory":true},"status":"reassignmentInProgress","storeId":"YOUR_STORE_ID"},"connectivity":{"cellular":{"iccid":"6006491286999921374"},"wifi":{"ipAddress":"198.51.100.1","macAddress":"C4:6E:33:26:36:E4"}},"firmwareVersion":"Castles_Android 1.89.4","id":"AMS1-000150183300032","model":"AMS1","serialNumber":"000150183300032"}],"itemsTotal":1,"pagesTotal":1}"##
            ),
            "Management|get-terminals-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Terminals.ScheduleActions.RequestValues.CallAsFunction.self,
                ##"{"actionDetails":{"appId":"ANDA422LZ223223K5F694GCCF732K8","type":"InstallAndroidApp"},"scheduledAt":"2021-12-12T20:21:22-0100","storeId":"","terminalIds":["S1E-000150183300032","S1E-000150183300033","S1F2-000150183300034"]}"##
            ),
            "Management|post-terminals-scheduleActions-install-app"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Terminals.ScheduleActions.RequestValues.CallAsFunction.self,
                ##"{"actionDetails":{"certificateId":"ANDC422LZ223223K5F78NVN9SL4VPH","type":"UninstallAndroidCertificate"},"scheduledAt":"2021-12-12T20:21:22-0100","storeId":"","terminalIds":["S1E-000150183300032","S1E-000150183300033","S1F2-000150183300034"]}"##
            ),
            "Management|post-terminals-scheduleActions-uninstall-cert"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Terminals.ScheduleActions.RequestValues.CallAsFunction.self,
                ##"{"actionDetails":{"appId":"ANDA422LZ223223K5F694GCCF621J7","type":"InstallAndroidApp"},"scheduledAt":"2021-12-11T20:21:22-0100","storeId":"","terminalIds":["S1E-000150183300032","S1E-000150183300033","S1F2-000150183300034"]}"##
            ),
            "Management|post-terminals-scheduleActions-verification-error"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ScheduleTerminalActionsResponse.self,
                ##"{"actionDetails":{"appId":"ANDA422LZ223223K5F694GCCF732K8","type":"InstallAndroidApp"},"items":[{"id":"TRAC422T2223223K5GFMQHM6WQ4KB6","terminalId":"S1E-000150183300032"},{"id":"TRAC4224X22338VQ5GD4CQJCQT5PC2","terminalId":"S1E-000150183300033"},{"id":"TRAC4224Z223223K5GD89RLBWQ6CWT","terminalId":"S1F2-000150183300034"}],"scheduledAt":"2021-12-12T20:21:22-0100","storeId":"","terminalsWithErrors":{},"totalErrors":0,"totalScheduled":3}"##
            ),
            "Management|post-terminals-scheduleActions-install-app-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ScheduleTerminalActionsResponse.self,
                ##"{"actionDetails":{"certificateId":"ANDC422LZ223223K5F78NVN9SL4VPH","type":"UninstallAndroidCertificate"},"items":[{"id":"TRAC422T2223223K5GFMQHM6WQ4KB6","terminalId":"S1E-000150183300032"},{"id":"TRAC4224X22338VQ5GD4CQJCQT5PC2","terminalId":"S1E-000150183300033"},{"id":"TRAC4224Z223223K5GD89RLBWQ6CWT","terminalId":"S1F2-000150183300034"}],"scheduledAt":"2021-12-12T20:21:22-0100","storeId":"","terminalsWithErrors":{},"totalErrors":0,"totalScheduled":3}"##
            ),
            "Management|post-terminals-scheduleActions-uninstall-cert-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Terminals.Request.Reassign.self,
                ##"{"inventory":false,"merchantId":"YOUR_MERCHANT_ID"}"##
            ),
            "Management|post-terminals-terminalId-reassign-post-terminals-terminalId-reassign-merchant"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Terminals.Request.Reassign.self,
                ##"{"storeId":"YOUR_STORE_ID"}"##
            ),
            "Management|post-terminals-terminalId-reassign-post-terminals-terminalId-reassign-store"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"connectivity":{"simcardStatus":"INVENTORY"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75,"restartHour":5},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"notification":{"showButton":true}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"passcodes":{"adminMenuPin":"1234","refundPin":"123456","screenLockPin":"1234","txMenuPin":"1234"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"storeAndForward":{"maxAmount":[{"amount":10000,"currencyCode":"EUR"}],"maxPayments":10,"supportedCardTypes":{"credit":true,"debit":true,"deferredDebit":true,"prepaid":true,"unknown":false}},"terminalInstructions":{"adyenAppRestart":true},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"hiddenSsid":false,"name":"Guest Wi-Fi","psk":"4R8R2R3V456X","ssid":"G470P37660D4G","wsec":"ccmp"}],"settings":{"band":"All","roaming":true}}}"##
            ),
            "Management|get-terminals-terminalId-terminalSettings-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"connectivity":{"simcardStatus":"INVENTORY"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75,"restartHour":5},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"notification":{"showButton":true}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"passcodes":{"adminMenuPin":"1234","refundPin":"123456","screenLockPin":"1111","txMenuPin":"1234"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"peap","eapCaCert":{"data":"MD1rKS05M2JqRVFNQ...RTtLH1tLWo=","name":"eap-peap-ca.pem"},"eapIdentity":"admin","eapIntermediateCert":{"data":"PD3tUS1CRDdJTiGDR...EFoLS0tLQg=","name":"eap-peap-client.pem"},"eapPwd":"EAP_PEAP_PASSWORD","hiddenSsid":false,"name":"Profile-eap-peap-1","ssid":"your-network","wsec":"ccmp"},{"authType":"wpa-psk","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":false,"hiddenSsid":false,"name":"Profile-guest-wifi","psk":"WIFI_PASSWORD","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-terminals-terminalId-terminalSettings-add-eap-peap-and-psk-wifi-profiles-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.TerminalSettings.self,
                ##"{"cardholderReceipt":{"headerForAuthorizedReceipt":"header1,header2,filler"},"connectivity":{"simcardStatus":"INVENTORY"},"gratuities":[{"allowCustomAmount":true,"currency":"EUR","predefinedTipEntries":["100","1%","5%"],"usePredefinedTipEntries":true}],"hardware":{"displayMaximumBackLight":75,"restartHour":5},"nexo":{"displayUrls":{"localUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-display-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"encryptionKey":{"identifier":"KEY_IDENTIFIER","passphrase":"KEY_PASSPHRASE","version":1},"eventUrls":{"eventPublicUrls":[{"password":"BASIC_AUTH_PASSWORD","url":"https://your-event-notifications-endpoint.com","username":"BASIC_AUTH_USERNAME"}]},"notification":{"showButton":true}},"offlineProcessing":{"chipFloorLimit":0},"opi":{"enablePayAtTable":true,"payAtTableStoreNumber":"1","payAtTableURL":"https:/your-pay-at-table-endpoint.com"},"passcodes":{"adminMenuPin":"1234","refundPin":"123456","screenLockPin":"1111","txMenuPin":"1234"},"receiptOptions":{"qrCodeData":"http://www.example.com/order/${pspreference}/${merchantreference}"},"receiptPrinting":{"shopperApproved":true,"shopperCancelled":true,"shopperRefundApproved":true,"shopperRefundRefused":true,"shopperRefused":true,"shopperVoid":true},"signature":{"askSignatureOnScreen":true,"deviceName":"Amsterdam-236203386","skipSignature":false},"timeouts":{"fromActiveToSleep":30},"wifiProfiles":{"profiles":[{"authType":"wpa-eap","autoWifi":false,"bssType":"infra","channel":0,"defaultProfile":true,"eap":"tls","eapCaCert":{"data":"LS0tLS05M2JqRVFNQ...EUtLS0tLQo=","name":"eap-tls-ca.pem"},"eapClientCert":{"data":"LS0tLS1CRUdJTiBDR...EUtLS0tLQo=","name":"eap-tls-client.pem"},"eapClientKey":{"data":"AAAB3NzaC1...Rtah3KLFwPU=","name":"rsa-private.key"},"eapClientPwd":"","eapIdentity":"admin","hiddenSsid":false,"name":"Profile-eap-tls-1","ssid":"your-network","wsec":"ccmp"}],"settings":{"band":"2.4GHz","roaming":true,"timeout":5}}}"##
            ),
            "Management|patch-terminals-terminalId-terminalSettings-add-eap-tls-wifi-profile-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CertificateSearchResponse.self,
                ##"{"data":[{"caChain":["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"],"id":"CC_28C8D8EA0BA0303D793FD392ECF9D09ED865C6E","leaf":"MIIDBjCCAougAwIBAgIUAoyNjqC6AwPXk/05Ls+dCe2GXG4wCgYIKoZIzj0EAwMwgY8xLDAqBgNVBAMMI0FkeWVuIEV4dGVybmFsIG1UTFMgSXNzdWluZyBDQSBURVNUMREwDwYDVQQLDAhTZWN1cml0eTETMBEGA1UECgwKQWR5ZW4gTi5WLjESMBAGA1UEBwwJQW1zdGVyZGFtMRYwFAYDVQQIDA1Ob29yZC1Ib2xsYW5kMQswCQYDVQQGEwJOTDAeFw0yNjA3MjIyMzI5MzJaFw0yNzA4MjQyMzI5MzFaMIGdMUEwPwYKCZImiZPyLGQBAQwxd3NfMzU2OTUwQENvbXBhbnkuVGVzdENvbXBhbnktQ29tcGFueS5UZXN0Q29tcGFueTE6MDgGA1UEAwwxd3NfMzU2OTUwQENvbXBhbnkuVGVzdENvbXBhbnktQ29tcGFueS5UZXN0Q29tcGFueTEcMBoGA1UECgwTQ29tcGFueS5UZXN0Q29tcGFueTBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABHKaJ9C6EnANXGCRimjHIeiTwZzs43TP+QbAQo9Lvoj53GlQg9sgPfZJnpbTqTAvIz9q8vjwHMZJDv/mBp+o+72jgbQwgbEwDAYDVR0TAQH/BAIwADAfBgNVHSMEGDAWgBRJVVwdmjg6yAUViluQJ+hg9EBr5jA8BgNVHREENTAzgjF3c18zNTY5NTBAQ29tcGFueS5UZXN0Q29tcGFueS1Db21wYW55LlRlc3RDb21wYW55MBMGA1UdJQQMMAoGCCsGAQUFBwMCMB0GA1UdDgQWBBRw7SxtVVblB8ftKYbRgSrtPDdXCTAOBgNVHQ8BAf8EBAMCBeAwCgYIKoZIzj0EAwMDaQAwZgIxAM+H5e9Rum6O4y+zny4iIeIdGqevvv1gx2QbayvwTf7cBVbG12nKygnlhS+bo06i3gIxAI77QLZSHLrbTLS9NlYH5CvytIi8g/VtJRqYQQQDbZaWUafkq/aMa/xCxauQ8ATJsA==","serialNumber":"28C8D8EA0BA0303D793FD392ECF9D09ED865C6E","subjectDN":"UID=ws_356950@Company.TestCompany-Company.TestCompany,CN=ws_356950@Company.TestCompany-Company.TestCompany,O=Company.TestCompany"}]}"##
            ),
            "Management|search-client-certificates-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.ClientCertificates.Request.Create.self,
                ##"{"apiCredential":"ws_356950@Company.TestCompany","certificateSigningRequest":"MIIBHzCBxwIBADBlMScwJQYKCZImiZPyLGQBAQwXYXBpLW10bHMtY2xpZW50LW5vbnByb2QxGDAWBgNVBAMMD2FwaS1tdGxzLWNsaWVudDETMBEGA1UECgwKQWR5ZW4gTi5WLjELMAkGA1UEBhMCTkwwWTATBgcqhkjOPQIBBggqhkjOPQMBBwNCAARymifQuhJwDVxgkYpoxyHok8Gc7ON0z/kGwEKPS76I+dxpUIPbID32SZ6W06kwLyM/avL48BzGSQ7/5gafqPu9oAAwCgYIKoZIzj0EAwIDRwAwRAIgbNoZ27xYzp21+lp5KC56zxg260WGqktPauGKa9ZcUC4CIEwuTIiWLmDD1LuDTVApBvcOcyFglUj1+RetgGuDPbVq"}"##
            ),
            "Management|enroll-client-certificate-request"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ClientCertificateWithChain.self,
                ##"{"caChain":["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"],"id":"CC_28C8D8EA0BA0303D793FD392ECF9D09ED865C6E","leaf":"MIIDBjCCAougAwIBAgIUAoyNjqC6AwPXk/05Ls+dCe2GXG4wCgYIKoZIzj0EAwMwgY8xLDAqBgNVBAMMI0FkeWVuIEV4dGVybmFsIG1UTFMgSXNzdWluZyBDQSBURVNUMREwDwYDVQQLDAhTZWN1cml0eTETMBEGA1UECgwKQWR5ZW4gTi5WLjESMBAGA1UEBwwJQW1zdGVyZGFtMRYwFAYDVQQIDA1Ob29yZC1Ib2xsYW5kMQswCQYDVQQGEwJOTDAeFw0yNjA3MjIyMzI5MzJaFw0yNzA4MjQyMzI5MzFaMIGdMUEwPwYKCZImiZPyLGQBAQwxd3NfMzU2OTUwQENvbXBhbnkuVGVzdENvbXBhbnktQ29tcGFueS5UZXN0Q29tcGFueTE6MDgGA1UEAwwxd3NfMzU2OTUwQENvbXBhbnkuVGVzdENvbXBhbnktQ29tcGFueS5UZXN0Q29tcGFueTEcMBoGA1UECgwTQ29tcGFueS5UZXN0Q29tcGFueTBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABHKaJ9C6EnANXGCRimjHIeiTwZzs43TP+QbAQo9Lvoj53GlQg9sgPfZJnpbTqTAvIz9q8vjwHMZJDv/mBp+o+72jgbQwgbEwDAYDVR0TAQH/BAIwADAfBgNVHSMEGDAWgBRJVVwdmjg6yAUViluQJ+hg9EBr5jA8BgNVHREENTAzgjF3c18zNTY5NTBAQ29tcGFueS5UZXN0Q29tcGFueS1Db21wYW55LlRlc3RDb21wYW55MBMGA1UdJQQMMAoGCCsGAQUFBwMCMB0GA1UdDgQWBBRw7SxtVVblB8ftKYbRgSrtPDdXCTAOBgNVHQ8BAf8EBAMCBeAwCgYIKoZIzj0EAwMDaQAwZgIxAM+H5e9Rum6O4y+zny4iIeIdGqevvv1gx2QbayvwTf7cBVbG12nKygnlhS+bo06i3gIxAI77QLZSHLrbTLS9NlYH5CvytIi8g/VtJRqYQQQDbZaWUafkq/aMa/xCxauQ8ATJsA==","serialNumber":"28C8D8EA0BA0303D793FD392ECF9D09ED865C6E","subjectDN":"UID=ws_356950@Company.TestCompany-Company.TestCompany,CN=ws_356950@Company.TestCompany-Company.TestCompany,O=Company.TestCompany"}"##
            ),
            "Management|enroll-client-certificate-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ListThemesResponse.self,
                ##"{"data":[{"id":"THEM_001ABC","mode":"dark","name":"BrandDark"},{"id":"THEM_002DEF","mode":"light","name":"BrandLight"}],"hasNextPage":false}"##
            ),
            "Management|list-terminal-themes-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.TerminalThemes.Request.Create.self,
                ##"{"mode":"dark","name":"MyBrandTheme"}"##
            ),
            "Management|create-terminal-theme-request"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.CreateThemeResponse.self,
                ##"{"id":"THEM_001ABC","mode":"dark","name":"MyBrandTheme"}"##
            ),
            "Management|create-terminal-theme-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ThemeWithAssetDetails.self,
                ##"{"assets":[{"model":"AMS1","type":"homeScreen","url":"https://cdn.adyen.com/external/TestCompany/themeAssets/abc123.png?token=****************"},{"model":"All","type":"logo","url":"https://cdn.adyen.com/external/default/themeAssets/defaultAdyenLogo.svg?token=****************"}],"id":"THEM_001ABC","mode":"dark","name":"MyBrandTheme"}"##
            ),
            "Management|get-terminal-theme-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Companies.TerminalThemes.Request.Update.self,
                ##"{"mode":"light","name":"ThemeLive"}"##
            ),
            "Management|update-terminal-theme-request"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.UpdateThemeResponse.self,
                ##"{"id":"THEM_001ABC","mode":"light","name":"ThemeLive"}"##
            ),
            "Management|update-terminal-theme-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.ThemeAsset.self,
                ##"{"model":"AMS1","type":"homeScreen","url":"https://cdn.adyen.com/external/TestCompany/themeAssets/abc123.png?token=****************"}"##
            ),
            "Management|add-terminal-theme-asset-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.TerminalThemes.Request.Create.self,
                ##"{"mode":"dark","name":"MyBrandTheme"}"##
            ),
            "Management|create-terminal-theme-request"
        )
        #expect(
            try Example.keeps(
                Adyen.Management.API.Merchants.TerminalThemes.Request.Update.self,
                ##"{"mode":"light","name":"ThemeLive"}"##
            ),
            "Management|update-terminal-theme-request"
        )
    }
}
