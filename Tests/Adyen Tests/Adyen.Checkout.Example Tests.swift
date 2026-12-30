import Adyen_Checkout
import Testing

@Suite struct `Adyen.Checkout.Example Tests` {}

extension `Adyen.Checkout.Example Tests` {
    @Test
    func `the examples of Checkout are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.ApplePay.Sessions.Request.Create.self,
                ##"{"displayName":"YOUR_MERCHANT_NAME","domainName":"YOUR_DOMAIN_NAME","merchantIdentifier":"YOUR_MERCHANT_ID"}"##
            ),
            "Checkout|post-applePay-sessions-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.ApplePaySessionResponse.self,
                ##"{"data":"eyJ2Z..."}"##
            ),
            "Checkout|post-applePay-sessions-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Cancels.Request.Create.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentReference":"YOUR_UNIQUE_REFERENCE_FOR_THE_PAYMENT","reference":"YOUR_UNIQUE_REFERENCE_FOR_THE_CANCELLATION"}"##
            ),
            "Checkout|post-cancels-cancel-with-own-reference"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.StandalonePaymentCancelResponse.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentReference":"YOUR_UNIQUE_REFERENCE_FOR_THE_PAYMENT","pspReference":"993617894906488A","reference":"YOUR_UNIQUE_REFERENCE_FOR_THE_CANCELLATION","status":"received"}"##
            ),
            "Checkout|post-cancels-cancel-with-own-reference-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.CardDetails.Request.Get.self,
                ##"{"cardNumber":"411111","merchantAccount":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Checkout|post-cardDetails-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.CardDetails.Request.Get.self,
                ##"{"cardNumber":"411111","merchantAccount":"YOUR_MERCHANT_ACCOUNT","supportedBrands":["visa","mc","amex"]}"##
            ),
            "Checkout|post-cardDetails-supported-brands"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CardDetailsResponse.self,
                ##"{"brands":[{"supported":true,"type":"visa"},{"supported":true,"type":"cartebancaire"}],"fundingSource":"CREDIT","isCardCommercial":false,"issuingCountryCode":"FR"}"##
            ),
            "Checkout|post-cardDetails-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CardDetailsResponse.self,
                ##"{"brands":[{"supported":true,"type":"visa"},{"supported":false,"type":"cartebancaire"}],"fundingSource":"CREDIT","isCardCommercial":false,"issuingCountryCode":"FR"}"##
            ),
            "Checkout|post-cardDetails-supported-brands-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.DonationCampaigns.Request.List.self,
                ##"{"currency":"EUR","merchantAccount":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Checkout|post-donationCampaigns-donation-campaigns"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.DonationCampaignsResponse.self,
                ##"{"donationCampaigns":[{"bannerUrl":"NONPROFIT_BANNER_URL","campaignName":"DONATION_CAMPAIGN_NAME","causeName":"NONPROFIT_CAUSE","donation":{"currency":"EUR","donationType":"fixedAmounts","type":"fixedAmounts","values":[100,200,300]},"id":"DONATION_CAMPAIGN_ID","logoUrl":"NONPROFIT_LOGO_URL","nonprofitDescription":"NONPROFIT_DESCRIPTION.","nonprofitName":"NONPROFIT_NAME","nonprofitUrl":"NONPROFIT_WEBSITE_URL","termsAndConditionsUrl":"NONPROFIT_TERMS_AND_CONDITIONS_URL"},{"bannerUrl":"NONPROFIT_BANNER_URL","campaignName":"DONATION_CAMPAIGN_NAME","causeName":"NONPROFIT_CAUSE","donation":{"currency":"EUR","donationType":"roundup","maxRoundupAmount":100,"type":"roundup"},"id":"DONATION_CAMPAIGN_ID","logoUrl":"NONPROFIT_LOGO_URL","nonprofitDescription":"NONPROFIT_DESCRIPTION.","nonprofitName":"NONPROFIT_NAME","nonprofitUrl":"NONPROFIT_WEBSITE_URL","termsAndConditionsUrl":"NONPROFIT_TERMS_AND_CONDITIONS_URL"}]}"##
            ),
            "Checkout|post-donationCampaigns-donation-campaigns-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Donations.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":1000},"donationCampaignId":"DONATION_CAMPAIGN_ID","donationOriginalPspReference":"991559660454807J","donationToken":"YOUR_DONATION_TOKEN","merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"type":"scheme"},"reference":"YOUR_DONATION_REFERENCE","returnUrl":"https://your-company.example.com/..."}"##
            ),
            "Checkout|post-donations-donations-campaigns"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.DonationPaymentResponse.self,
                ##"{"amount":{"currency":"EUR","value":1000},"id":"UNIQUE_RESOURCE_ID","merchantAccount":"YOUR_MERCHANT_ACCOUNT","payment":{"amount":{"currency":"EUR","value":1000},"merchantReference":"YOUR_DONATION_REFERENCE","pspReference":"8535762347980628","resultCode":"Authorised"},"reference":"YOUR_DONATION_REFERENCE","status":"completed"}"##
            ),
            "Checkout|post-donations-donations-campaigns-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Forward.RequestValues.CallAsFunction.self,
                ##"{"baseUrl":"http://thirdparty.example.com","merchantAccount":"YOUR_MERCHANT_ACCOUNT","request":{"body":"{\"amount\":{\"value\":100,\"currency\":\"USD\"},\"paymentMethod\":{\"creditCard\":{\"holderName\":\"{{holderName}}\",\"number\":\"{{number}}\",\"expiryMonth\":\"{{expiryMonth}}\",\"expiryYear\":\"{{expiryYear}}\"}}}","credentials":"YOUR_CREDENTIALS_FOR_THE_THIRD_PARTY","headers":{"Authorization":"Basic {{credentials}}"},"httpMethod":"post","urlSuffix":"/payments"},"shopperReference":"YOUR_SHOPPER_REFERENCE","storedPaymentMethodId":"M5N7TQ4TG5PFWR50"}"##
            ),
            "Checkout|post-forward-forward-card"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CheckoutForwardResponse.self,
                ##"{"pspReference":"XB7XNCQ8HXSKGK82","response":{"body":"{\"success\": \"ok\",\"data\": {\"tokenizeCreditCard\": {\"paymentMethod\": {\"id\": \"PAYMENT_METHOD_ID\"}}}}","headers":{"thirdparty-version":"2023-10-16"},"status":200},"storedPaymentMethodId":"M5N7TQ4TG5PFWR50"}"##
            ),
            "Checkout|post-forward-forward-card-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Orders.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":2500},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_ORDER_REFERENCE"}"##
            ),
            "Checkout|post-orders-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CreateOrderResponse.self,
                ##"{"amount":{"currency":"EUR","value":300},"expiresAt":"2021-04-09T14:16:46Z","orderData":"Ab02b4c0!BQABAgCxXvknCldOcRElkxY8Za7iyym4Wv8aDzyNwmj/3nh4G6YtwnUIJHaK62NlN4oIsACdkn1FEjBwKlheG40jvXcYGBk4KFV5WvOhTVCpv/KXnkrI7xQv/u2lE7U4wA+HPB6K4Zj2L8xO/ogZi+zGZqFs5m16jmkH7ku6FzXygXLNuUCuOlmlXSZhdkHHTNVQSq1MELDK9OL74y532ETRPTCNxx8WlEiZB+LDqYrPvH9GgigtD5kw8Do45jfFfG72kWBEgfYqp4mbUmBB9ebXFYZKfF0qvW1x7A2Y9+/MFlTIdXfKW484bJeDBCTTrmKGXIj+U4r5imr5fXTyNLcrxyUqwrb9jg+5B4qg1XB6Cgj5UPlSI4O62I7v0s5TTj69dzLwUQRxSQbwLrZVGYavXzeVKI54BVLRV3d/+BbPvTqnTo34UhfZbPlOx9F2eyaS0ZXdOKnHw89uGUgxUpLsMqnbRysi/pxpZaulel+0mExb68wVxb/7Teob5eRG4gp7cfZVZs6tLXOYWL+W0TqIlsa3hWsfM0LeaovzkoDtW/pK5JABXwMtLig9tsxoEh9ONYtIzkXC21LZ8ebiuSIMaPizjF8yca+QxrCZalQsu6uKnBz/mm8nnsflaGU2QS5zcoxk1RudL1Bl36LM9UZGPpFEYWiYA4sUsnNLw7peJjWCGhDepnwMv4TlgsEtoDtz1T54AEp7ImtleSI6IkFGMEFBQTEwM0NBNTM3RUFFRDg3QzI0REQ1MzkwOUI4MEE3OEE5MjNFMzgyM0Q2OERBQ0M5NEI5RkY4MzA1REMifRslOdmfgUHTXl66WPD9xoW2whIeRx/jR++2MqNE16x6zQy+KtDN8/h60crZwmqkjVTQYqQlsYSYDHSIyb4wnnay16/5il1yS7vN3UCLaTXjYBIAyyx6Wr9j4P3CI/etB+PpviHoESC4mV6ZN4whMDQyziQ8s230GtboXbh42qND7rk9phySBogowQlXrtF+l2n2F46nyif0owEgik5fGARfvjZtY2w23s30KMLNwU4gWSvX4H6RMVS8TfZH2fKfNrwB3tZUXwYkELs5ntaHysswq5Mn5aq2BKAMHu/Rh/wureMSI73Qi0avjrzWCwzt3JH4wnzErMnOZwSdgA==","pspReference":"8616178914061985","reference":"shopper-reference-ekvL83","remainingAmount":{"currency":"EUR","value":2500},"resultCode":"Success"}"##
            ),
            "Checkout|post-orders-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Orders.Cancel.RequestValues.CallAsFunction.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","order":{"orderData":"823fh892f8f18f4...148f13f9f3f","pspReference":"8815517812932012"}}"##
            ),
            "Checkout|post-orders-cancel-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CancelOrderResponse.self,
                ##"{"pspReference":"8816178914079738","resultCode":"Received"}"##
            ),
            "Checkout|post-orders-cancel-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.OriginKeys.Request.Create.self,
                ##"{"originDomains":["https://www.your-domain1.com","https://www.your-domain2.com","https://www.your-domain3.com"]}"##
            ),
            "Checkout|post-originKeys-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.UtilityResponse.self,
                ##"{"originKeys":{"https://www.your-domain1.com":"pub.v2.8116178901076090.aHR0cHM6Ly93d3cueW91ci1kb21haW4xLmNvbQ.pvbYlrXz0ICP4kwMJXDGDLVMqALhwXr1MSRjT-fkhvw","https://www.your-domain2.com":"pub.v2.8116178901076090.aHR0cHM6Ly93d3cueW91ci1kb21haW4yLmNvbQ.LdN9kvJ35fYFFiBSJA4idMnwwxJ5_yXpeNS__Ap5wkg","https://www.your-domain3.com":"pub.v2.8116178901076090.aHR0cHM6Ly93d3cueW91ci1kb21haW4zLmNvbQ.FrTpVz7_RzAywKasM0kXCRoMfoMkKIKaxjFymRGORIc"}}"##
            ),
            "Checkout|post-originKeys-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.PaymentLinks.Request.Create.self,
                ##"{"amount":{"currency":"BRL","value":1250},"billingAddress":{"city":"São Paulo","country":"BR","houseNumberOrName":"999","postalCode":"59000060","stateOrProvince":"SP","street":"Roque Petroni Jr"},"countryCode":"BR","deliveryAddress":{"city":"São Paulo","country":"BR","houseNumberOrName":"999","postalCode":"59000060","stateOrProvince":"SP","street":"Roque Petroni Jr"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_ORDER_NUMBER","shopperEmail":"test@email.com","shopperLocale":"pt-BR","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Checkout|post-paymentLinks-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentLinkResponse.self,
                ##"{"amount":{"currency":"BRL","value":1250},"billingAddress":{"city":"São Paulo","country":"BR","houseNumberOrName":"999","postalCode":"59000060","stateOrProvince":"SP","street":"Roque Petroni Jr"},"countryCode":"BR","deliveryAddress":{"city":"São Paulo","country":"BR","houseNumberOrName":"999","postalCode":"59000060","stateOrProvince":"SP","street":"Roque Petroni Jr"},"expiresAt":"2022-10-28T09:16:22Z","id":"PLE83C39B0A0DE0C1E","merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_ORDER_NUMBER","reusable":false,"shopperEmail":"test@email.com","shopperLocale":"pt-BR","shopperReference":"YOUR_SHOPPER_REFERENCE","status":"active","url":"https://test.adyen.link/PLE83C39B0A0DE0C1E"}"##
            ),
            "Checkout|post-paymentLinks-basic-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentLinkResponse.self,
                ##"{"amount":{"currency":"EUR","value":8700},"countryCode":"NL","expiresAt":"2021-04-08T14:06:39Z","id":"PL61C53A8B97E6915A","merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"shopper-reference-ekvL83","shopperLocale":"hu-HU","shopperReference":"shopper-reference-LZfdWZ","status":"active","url":"https://test.adyen.link/PL61C53A8B97E6915A"}"##
            ),
            "Checkout|get-paymentLinks-linkId-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.PaymentLinks.Request.Update.self,
                ##"{"status":"expired"}"##
            ),
            "Checkout|patch-paymentLinks-linkId-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentLinkResponse.self,
                ##"{"amount":{"currency":"EUR","value":8700},"countryCode":"NL","expiresAt":"2021-04-08T14:06:39Z","id":"PL61C53A8B97E6915A","merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"shopper-reference-ekvL83","shopperLocale":"hu-HU","shopperReference":"shopper-reference-LZfdWZ","status":"expired","url":"https://test.adyen.link/PL61C53A8B97E6915A"}"##
            ),
            "Checkout|patch-paymentLinks-linkId-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.PaymentMethods.Request.List.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Checkout|post-paymentMethods-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.PaymentMethods.Request.List.self,
                ##"{"amount":{"currency":"EUR","value":1000},"countryCode":"NL","merchantAccount":"YOUR_MERCHANT_ACCOUNT","shopperLocale":"nl-NL"}"##
            ),
            "Checkout|post-paymentMethods-filtered"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.PaymentMethods.Request.List.self,
                ##"{"amount":{"currency":"EUR","value":1000},"countryCode":"NL","merchantAccount":"YOUR_MERCHANT_ACCOUNT","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Checkout|post-paymentMethods-include-stored"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentMethodsResponse.self,
                ##"{"paymentMethods":[{"name":"ACH Direct Debit","type":"ach"},{"name":"Adyen Voucher","type":"adyen_test_voucher"},{"name":"AfterPay Invoice","type":"afterpay_default"},{"name":"AfterPay DirectDebit","type":"afterpay_directdebit"},{"name":"Afterpay","type":"afterpaytouch"},{"name":"Cards","type":"scheme"},{"name":"AliPay","type":"alipay"},{"name":"AliPay HK","type":"alipay_hk"},{"name":"AliPay","type":"alipay_wap"},{"name":"Android Pay","type":"androidpay"},{"name":"Apple Pay","type":"applepay"},{"name":"Credit Card via AsiaPay","type":"asiapay"},{"name":"China UnionPay","type":"asiapay_unionpay"},{"name":"Baby Gift Card","type":"babygiftcard"},{"name":"Baloto","type":"baloto"},{"name":"BancNet","type":"bancnet"},{"name":"Bank Transfer (BG)","type":"bankTransfer_BG"},{"name":"Bank Transfer (CH)","type":"bankTransfer_CH"},{"name":"Bank Transfer (DE)","type":"bankTransfer_DE"},{"name":"Bank Transfer (FI)","type":"bankTransfer_FI"},{"name":"Bank Transfer (GB)","type":"bankTransfer_GB"},{"name":"Bank Transfer (HU)","type":"bankTransfer_HU"},{"name":"SEPA Bank Transfer","type":"bankTransfer_IBAN"},{"name":"Bank Transfer (IE)","type":"bankTransfer_IE"},{"name":"Electronic Bank Transfer (MX)","type":"bankTransfer_MX_linked"},{"name":"Bank Transfer (MX)","type":"bankTransfer_MX_offline"},{"name":"Bank Transfer (NL)","type":"bankTransfer_NL"},{"name":"Bank Transfer (PL)","type":"bankTransfer_PL"},{"name":"Bank Transfer (SE)","type":"bankTransfer_SE"},{"name":"Bank Transfer (US)","type":"bankTransfer_US"},{"name":"Payconiq by Bancontact","type":"bcmc_mobile"},{"name":"Bijenkorf Cadeaucard","type":"bijcadeaucard"},{"name":"99Bill","type":"bill99"},{"name":"Online Banking India","type":"billdesk_online"},{"name":"UPI","type":"billdesk_upi"},{"name":"Wallets India","type":"billdesk_wallet"},{"name":"Blik","type":"blik"},{"name":"Bloemen Giftcard","type":"bloemengiftcard"},{"name":"Boekenbon Giftcard","type":"boekenbon"},{"name":"Boleto","type":"boleto"},{"name":"Boleto Bancario","type":"boletobancario_santander"},{"name":"Bradesco","type":"bradesco"},{"name":"Cash-Ticket","type":"cashticket"},{"name":"CashU","type":"cashu"},{"name":"CCAvenue","type":"ccavenue"},{"name":"Mula Checkout","type":"cellulant"},{"name":"Chasin Giftcard","type":"chasingiftcard"},{"name":"Clearpay","type":"clearpay"},{"name":"ClickandBuy","type":"clickandbuy"},{"name":"Paiement en 3 fois par Cartes Bancaires","type":"cofinoga_3xcb"},{"name":"Costes Giftcard","type":"costesgiftcard"},{"name":"custom_settlement","type":"custom_settlement"},{"name":"DANA","type":"dana"},{"name":"DineroMail","type":"dineromail"},{"name":"Online bank transfer.","type":"directEbanking"},{"name":"Direct Debit Brazil - Banco do Brazil","type":"directdebit_BR_bancodobrasil"},{"name":"Direct Debit Brazil - Bradesco","type":"directdebit_BR_bradesco"},{"name":"Direct Debit Brazil - Caixa Economica Federal","type":"directdebit_BR_caixa"},{"name":"Direct Debit Brazil - HSBC","type":"directdebit_BR_hsbc"},{"name":"Direct Debit Brazil - Itau","type":"directdebit_BR_itau"},{"name":"Direct Debit Brazil - Santander","type":"directdebit_BR_santander"},{"name":"BACS Direct Debit","type":"directdebit_GB"},{"name":"Alfamart","type":"doku_alfamart"},{"name":"BCA Bank Transfer","type":"doku_bca_va"},{"name":"BNI VA","type":"doku_bni_va"},{"name":"BRI VA","type":"doku_bri_va"},{"name":"CIMB VA","type":"doku_cimb_va"},{"name":"Danamon VA","type":"doku_danamon_va"},{"name":"Indomaret","type":"doku_indomaret"},{"name":"Mandiri VA","type":"doku_mandiri_va"},{"name":"OVO","type":"doku_ovo"},{"name":"Bank Transfer","type":"doku_permata_lite_atm"},{"name":"DOKU wallet","type":"doku_wallet"},{"name":"Dragonpay Prepaid Credits","type":"dragonpay_credits"},{"name":"Online Banking","type":"dragonpay_ebanking"},{"name":"GCash","type":"dragonpay_gcash"},{"name":"Over The Counter Banks","type":"dragonpay_otc_banking"},{"name":"OTC non-Bank via Dragonpay","type":"dragonpay_otc_non_banking"},{"name":"Convenience Stores","type":"dragonpay_otc_philippines"},{"name":"7/11","type":"dragonpay_seveneleven"},{"name":"eagleeye_voucher","type":"eagleeye_voucher"},{"name":"Finnish E-Banking","type":"ebanking_FI"},{"name":"Pay-easy ATM","type":"econtext_atm"},{"name":"Online Banking","type":"econtext_online"},{"name":"7-Eleven","type":"econtext_seven_eleven"},{"name":"Convenience Stores","type":"econtext_stores"},{"name":"eft_directdebit_CA","type":"eft_directdebit_CA"},{"name":"Lastschrift (ELV)","type":"elv"},{"name":"Bank Payment","type":"entercash"},{"name":"Nationale Entertainment Card","type":"entertainmentcard"},{"name":"EPS","type":"eps"},{"name":"Expert Cadeaukaart","type":"expertgiftcard"},{"name":"3x Oney","type":"facilypay_3x"},{"name":"4x Oney","type":"facilypay_4x"},{"name":"Fashioncheque","type":"fashioncheque"},{"name":"Fawry","type":"fawry"},{"name":"FijnCadeau","type":"fijncadeau"},{"name":"Fleurop Bloemenbon","type":"fleuropbloemenbon"},{"name":"Fonq Giftcard","type":"fonqgiftcard"},{"name":"Gall & Gall","type":"gallgall"},{"name":"GCash","type":"gcash"},{"name":"Generic GiftCard","type":"genericgiftcard"},{"name":"GiftFor2","type":"giftfor2card"},{"name":"Givex","type":"givex"},{"name":"Globe GCash","type":"globegcash"},{"name":"Goldsmiths Card","type":"goldsmithscard"},{"name":"GoPay Wallet","type":"gopay_wallet"},{"name":"OVO","type":"grabpay_ID"},{"name":"GrabPay","type":"grabpay_PH"},{"name":"GrabPay","type":"grabpay_SG"},{"name":"Hallmark Card","type":"hallmarkcard"},{"name":"HDFC","type":"hdfc"},{"name":"Hunkemoller Member Card","type":"hmclub"},{"name":"Hunkemoller Lingerie Card","type":"hmlingerie"},{"name":"iDEAL","type":"ideal"},{"name":"igive","type":"igive"},{"name":"Korean Account Transfer (IniPay)","type":"inicisIniPay_accounttransfer"},{"name":"Korean Credit Cards (IniPay)","type":"inicisIniPay_creditcard"},{"name":"Korean Mobile Phone (IniPay)","type":"inicisIniPay_mobilephone"},{"name":"Korean Virtual Account (IniPay)","type":"inicisIniPay_virtualaccount"},{"name":"Korean Account Transfer (Mobile)","type":"inicisMobile_accounttransfer"},{"name":"Korean Credit Cards (Mobile)","type":"inicisMobile_creditcard"},{"name":"Korean Mobile Phone (Mobile)","type":"inicisMobile_mobilephone"},{"name":"Korean Virtual Account (Mobile)","type":"inicisMobile_virtualaccount"},{"name":"Korean Credit Cards","type":"inicis_creditcard"},{"name":"Interac® Online","type":"interac"},{"name":"Instant EFT","type":"ipay"},{"name":"iPay88","type":"ipay88"},{"name":"isracard","type":"isracard"},{"name":"Phone Payment","type":"ivr"},{"name":"Landline phone","type":"ivrLandline"},{"name":"Mobile phone","type":"ivrMobile"},{"name":"Kado Wereld","type":"kadowereld"},{"name":"KakaoPay","type":"kakaopay"},{"name":"Karen Millen Card","type":"karenmillen"},{"name":"Karen Millen GiftCard","type":"karenmillengiftcard"},{"name":"Bank Transfer","type":"kcp_banktransfer"},{"name":"Korea–issued cards","type":"kcp_creditcard"},{"name":"PayCo","type":"kcp_payco"},{"name":"Naver Pay","type":"kcp_naverpay"},{"name":"Virtual Account via KCP","type":"kcp_va"},{"name":"Pay later with Klarna.","type":"klarna"},{"name":"Pay over time with Klarna.","type":"klarna_account"},{"name":"Buy Now, Pay Later with Billie","type":"klarna_b2b"},{"name":"Pay now with Klarna.","type":"klarna_paynow"},{"name":"Leisure Card","type":"leisurecard"},{"name":"China Credit Card","type":"lianlianpay_creditcard"},{"name":"China Debit Card","type":"lianlianpay_debitcard"},{"name":"China Online Banking - Credit Card","type":"lianlianpay_ebanking_credit"},{"name":"China Online Banking - Debit Card","type":"lianlianpay_ebanking_debit"},{"name":"China Online Banking - Enterprise","type":"lianlianpay_ebanking_enterprise"},{"name":"Loods5 Cadeaukaart","type":"loods5giftcard"},{"name":"Loods5 Tegoedbon","type":"loods5prepaidcard"},{"name":"Love2Shop GiftCard","type":"love2shop"},{"name":"mada","type":"mada"},{"name":"Mappin & Webb Card","type":"mappinwebbcard"},{"name":"MB WAY","type":"mbway"},{"name":"Amazon Pay","type":"amazonpay"},{"name":"Mercado Pago","type":"mercadopago"},{"name":"MobilePay","type":"mobilepay"},{"name":"AliPay via Razer Merchant Services","type":"molpay_alipay"},{"name":"7-Eleven","type":"molpay_cash"},{"name":"CIMB Virtual Account","type":"molpay_cimb_va"},{"name":"Malaysia E-Banking via Razer Merchant Services","type":"molpay_ebanking_MY"},{"name":"Vietnam E-Banking","type":"molpay_ebanking_VN"},{"name":"Malaysia E-Banking","type":"molpay_ebanking_fpx_MY"},{"name":"eNETS Debit","type":"molpay_enetsd"},{"name":"epay","type":"molpay_epay"},{"name":"Esapay","type":"molpay_esapay"},{"name":"MyClear FPX","type":"molpay_fpx"},{"name":"Maybank2u","type":"molpay_maybank2u"},{"name":"Nganluong","type":"molpay_nganluong"},{"name":"Convenience Stores Thailand","type":"molpay_paysbuy"},{"name":"MOLPoints","type":"molpay_points"},{"name":"RHB Now","type":"molpay_rhb"},{"name":"SAM by SingPost","type":"molpay_singpost"},{"name":"MOLWallet","type":"molpay_wallet"},{"name":"MoMo ATM","type":"momo_atm"},{"name":"Momo Wallet","type":"momo_wallet"},{"name":"Moneybookers","type":"moneybookers"},{"name":"Multibanco","type":"multibanco"},{"name":"De Nationale Musicalcard","type":"musicalcard"},{"name":"Nationale Bioscoopbon","type":"nationalebioscoopbon"},{"name":"Nationale Tuinbon","type":"nationaletuinbon"},{"name":"Nationale Verwen Cadeaubon","type":"nationaleverwencadeaubon"},{"name":"BankAxess","type":"netaxept_bankaxess"},{"name":"NETELLER","type":"neteller"},{"name":"Onebip","type":"onebip"},{"name":"One Two Three","type":"onetwothree"},{"name":"Online Banking PL","type":"onlineBanking_PL"},{"name":"Online banking","type":"openbanking_UK"},{"name":"Oxxo","type":"oxxo"},{"name":"Pathe Giftcard","type":"pathegiftcard"},{"name":"PayBright","type":"paybright"},{"name":"Maya Wallet","type":"paymaya_wallet"},{"name":"PayPal","type":"paypal"},{"name":"Paysafecard","type":"paysafecard"},{"name":"Payshop","type":"payshop"},{"name":"PayD AMT via Paythru","type":"paythru_amt"},{"name":"EFT via Paythru","type":"paythru_eft"},{"name":"PayTM","type":"paytm"},{"name":"PayU UPI","type":"payu_IN_upi"},{"name":"EFT Pro via PayU","type":"payu_ZA_eftpro"},{"name":"Google Pay","type":"paywithgoogle"},{"name":"pix","type":"pix"},{"name":"Plastix","type":"plastix"},{"name":"Pluim","type":"pluimgiftcard"},{"name":"Podium Card","type":"podiumcard"},{"name":"POLi","type":"poli"},{"name":"PPS","type":"pps"},{"name":"Primera Cadeaukaart","type":"primeracadeaucard"},{"name":"Illicado Gift Card","type":"prosodie_illicado"},{"name":"PSE","type":"pse"},{"name":"Qiwi Wallet","type":"qiwiwallet"},{"name":"RatePay Invoice","type":"ratepay"},{"name":"RatePay Direct Debit","type":"ratepay_directdebit"},{"name":"Rituals Giftcard","type":"rituals"},{"name":"Rob Peetoom Giftcard","type":"robpeetoomgiftcard"},{"name":"SafetyPay","type":"safetypay"},{"name":"SafetyPay Cash","type":"safetypay_cash"},{"name":"Shoes&Accessories Cadeau","type":"sagiftcard"},{"name":"Score Giftcard","type":"scoregiftcard"},{"name":"SEB Direktbetalning","type":"sebdirectpayment"},{"name":"SEPA Direct Debit","type":"sepadirectdebit"},{"name":"7-Eleven","type":"seveneleven"},{"name":"Premium SMS","type":"sms"},{"name":"SVS","type":"svs"},{"name":"Swish","type":"swish"},{"name":"TCS Test GiftCard","type":"tcstestgiftcard"},{"name":"TenPay","type":"tenpay"},{"name":"The Sting Giftcard","type":"thestinggiftcard"},{"name":"TrueMoney","type":"truemoney"},{"name":"Trustly","type":"trustly"},{"name":"Online Banking by Trustpay","type":"trustpay"},{"name":"TWINT","type":"twint"},{"name":"Ukash","type":"ukash"},{"name":"UnionPay","type":"unionpay"},{"name":"UPI Collect","type":"upi_collect"},{"name":"Valuelink","type":"valuelink"},{"name":"V&D Cadeaukaart","type":"vdcadeaucard"},{"name":"Vipps","type":"vipps"},{"name":"Visa Checkout","type":"visacheckout"},{"name":"VVV Cadeaubon","type":"vvvcadeaubon"},{"name":"VVV Giftcard","type":"vvvgiftcard"},{"name":"Webshop Giftcard","type":"webshopgiftcard"},{"name":"WeChat Pay","type":"wechatpayMiniProgram"},{"name":"WeChat Pay","type":"wechatpayQR"},{"name":"WeChat Pay","type":"wechatpayWeb"},{"name":"WE Fashion Giftcard","type":"wefashiongiftcard"},{"name":"Western Union","type":"westernunion"},{"name":"Winkel Cheque","type":"winkelcheque"},{"name":"WOS Card","type":"woscard"},{"name":"Alfa-Click","type":"yandex_alfaclick"},{"name":"Pay using bank card","type":"yandex_bank_card"},{"name":"Cash terminals","type":"yandex_cash"},{"name":"Pay using installments","type":"yandex_installments"},{"name":"YooMoney","type":"yandex_money"},{"name":"Promsvyazbank","type":"yandex_promsvyazbank"},{"name":"SberPay","type":"yandex_sberbank"},{"name":"WebMoney","type":"yandex_webmoney"},{"name":"Your Gift","type":"yourgift"},{"name":"Zip","type":"zip"}]}"##
            ),
            "Checkout|post-paymentMethods-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentMethodsResponse.self,
                ##"{"paymentMethods":[{"name":"iDEAL","type":"ideal"},{"name":"Hitelkártya","type":"scheme"},{"name":"PayPal","type":"paypal"},{"name":"AfterPay Invoice","type":"afterpay_default"},{"name":"Pay later with Klarna.","type":"klarna"},{"name":"SEPA Direct Debit","type":"sepadirectdebit"},{"name":"Paysafecard","type":"paysafecard"},{"name":"Bijenkorf Cadeaucard","type":"bijcadeaucard"},{"name":"Fonq Giftcard","type":"fonqgiftcard"},{"name":"Bank Transfer (NL)","type":"bankTransfer_NL"},{"name":"Pathe Giftcard","type":"pathegiftcard"},{"name":"VVV Giftcard","type":"vvvgiftcard"},{"name":"Podium Card","type":"podiumcard"},{"name":"RatePay Direct Debit","type":"ratepay_directdebit"},{"name":"Rituals Giftcard","type":"rituals"},{"name":"Hunkemoller Lingerie Card","type":"hmlingerie"},{"name":"Primera Cadeaukaart","type":"primeracadeaucard"},{"name":"Fashioncheque","type":"fashioncheque"},{"name":"NETELLER","type":"neteller"},{"name":"Adyen Voucher","type":"adyen_test_voucher"},{"name":"AfterPay B2B","type":"afterpay_b2b"},{"name":"AfterPay DirectDebit","type":"afterpay_directdebit"},{"name":"AliPay","type":"alipay"},{"name":"AliPay","type":"alipay_wap"},{"name":"Android Pay","type":"androidpay"},{"name":"Apple Pay","type":"applepay"},{"name":"Baby Gift Card","type":"babygiftcard"},{"name":"SEPA Bank Transfer","type":"bankTransfer_IBAN"},{"name":"Bloemen Giftcard","type":"bloemengiftcard"},{"name":"Boekenbon Giftcard","type":"boekenbon"},{"name":"Cash-Ticket","type":"cashticket"},{"name":"Chasin Giftcard","type":"chasingiftcard"},{"name":"ClickandBuy","type":"clickandbuy"},{"name":"Costes Giftcard","type":"costesgiftcard"},{"name":"custom_settlement","type":"custom_settlement"},{"name":"eft_directdebit_CA","type":"eft_directdebit_CA"},{"name":"Nationale Entertainment Card","type":"entertainmentcard"},{"name":"Expert Cadeaukaart","type":"expertgiftcard"},{"name":"FijnCadeau","type":"fijncadeau"},{"name":"Fleurop Bloemenbon","type":"fleuropbloemenbon"},{"name":"Gall & Gall","type":"gallgall"},{"name":"Generic GiftCard","type":"genericgiftcard"},{"name":"GiftFor2","type":"giftfor2card"},{"name":"Givex","type":"givex"},{"name":"Goldsmiths Card","type":"goldsmithscard"},{"name":"Hunkemoller Member Card","type":"hmclub"},{"name":"Phone Payment","type":"ivr"},{"name":"Landline phone","type":"ivrLandline"},{"name":"Mobile phone","type":"ivrMobile"},{"name":"Kado Wereld","type":"kadowereld"},{"name":"Karen Millen GiftCard","type":"karenmillengiftcard"},{"name":"Leisure Card","type":"leisurecard"},{"name":"Loods5 Cadeaukaart","type":"loods5giftcard"},{"name":"Loods5 Tegoedbon","type":"loods5prepaidcard"},{"name":"Amazon Pay","type":"amazonpay"},{"name":"MOLPoints","type":"molpay_points"},{"name":"Moneybookers","type":"moneybookers"},{"name":"De Nationale Musicalcard","type":"musicalcard"},{"name":"Nationale Bioscoopbon","type":"nationalebioscoopbon"},{"name":"Nationale Tuinbon","type":"nationaletuinbon"},{"name":"Nationale Verwen Cadeaubon","type":"nationaleverwencadeaubon"},{"name":"Onebip","type":"onebip"},{"name":"Google Pay","type":"paywithgoogle"},{"name":"Plastix","type":"plastix"},{"name":"Pluim","type":"pluimgiftcard"},{"name":"Illicado Gift Card","type":"prosodie_illicado"},{"name":"RatePay Invoice","type":"ratepay"},{"name":"Rob Peetoom Giftcard","type":"robpeetoomgiftcard"},{"name":"Shoes&Accessories Cadeau","type":"sagiftcard"},{"name":"Score Giftcard","type":"scoregiftcard"},{"name":"Premium SMS","type":"sms"},{"name":"SVS","type":"svs"},{"name":"TCS Test GiftCard","type":"tcstestgiftcard"},{"name":"The Sting Giftcard","type":"thestinggiftcard"},{"name":"Ukash","type":"ukash"},{"name":"UnionPay","type":"unionpay"},{"name":"Valuelink","type":"valuelink"},{"name":"V&D Cadeaukaart","type":"vdcadeaucard"},{"name":"Visa Checkout","type":"visacheckout"},{"name":"VVV Cadeaubon","type":"vvvcadeaubon"},{"name":"Webshop Giftcard","type":"webshopgiftcard"},{"name":"WE Fashion Giftcard","type":"wefashiongiftcard"},{"name":"Western Union","type":"westernunion"},{"name":"Winkel Cheque","type":"winkelcheque"},{"name":"Your Gift","type":"yourgift"}]}"##
            ),
            "Checkout|post-paymentMethods-filtered-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentMethodsResponse.self,
                ##"{"paymentMethods":[{"name":"iDEAL","type":"ideal"},{"name":"Cards","type":"scheme"},{"name":"PayPal","type":"paypal"},{"name":"AfterPay Invoice","type":"afterpay_default"},{"name":"Pay later with Klarna.","type":"klarna"},{"name":"SEPA Direct Debit","type":"sepadirectdebit"},{"name":"Paysafecard","type":"paysafecard"},{"name":"Bijenkorf Cadeaucard","type":"bijcadeaucard"},{"name":"Fonq Giftcard","type":"fonqgiftcard"},{"name":"Bank Transfer (NL)","type":"bankTransfer_NL"},{"name":"Pathe Giftcard","type":"pathegiftcard"},{"name":"VVV Giftcard","type":"vvvgiftcard"},{"name":"Podium Card","type":"podiumcard"},{"name":"RatePay Direct Debit","type":"ratepay_directdebit"},{"name":"Rituals Giftcard","type":"rituals"},{"name":"Hunkemoller Lingerie Card","type":"hmlingerie"},{"name":"Primera Cadeaukaart","type":"primeracadeaucard"},{"name":"Fashioncheque","type":"fashioncheque"},{"name":"NETELLER","type":"neteller"},{"name":"Adyen Voucher","type":"adyen_test_voucher"},{"name":"AfterPay B2B","type":"afterpay_b2b"},{"name":"AfterPay DirectDebit","type":"afterpay_directdebit"},{"name":"AliPay","type":"alipay"},{"name":"AliPay","type":"alipay_wap"},{"name":"Android Pay","type":"androidpay"},{"name":"Apple Pay","type":"applepay"},{"name":"Baby Gift Card","type":"babygiftcard"},{"name":"SEPA Bank Transfer","type":"bankTransfer_IBAN"},{"name":"Bloemen Giftcard","type":"bloemengiftcard"},{"name":"Boekenbon Giftcard","type":"boekenbon"},{"name":"Cash-Ticket","type":"cashticket"},{"name":"Chasin Giftcard","type":"chasingiftcard"},{"name":"ClickandBuy","type":"clickandbuy"},{"name":"Costes Giftcard","type":"costesgiftcard"},{"name":"custom_settlement","type":"custom_settlement"},{"name":"eft_directdebit_CA","type":"eft_directdebit_CA"},{"name":"Nationale Entertainment Card","type":"entertainmentcard"},{"name":"Expert Cadeaukaart","type":"expertgiftcard"},{"name":"FijnCadeau","type":"fijncadeau"},{"name":"Fleurop Bloemenbon","type":"fleuropbloemenbon"},{"name":"Gall & Gall","type":"gallgall"},{"name":"Generic GiftCard","type":"genericgiftcard"},{"name":"GiftFor2","type":"giftfor2card"},{"name":"Givex","type":"givex"},{"name":"Goldsmiths Card","type":"goldsmithscard"},{"name":"Hunkemoller Member Card","type":"hmclub"},{"name":"Phone Payment","type":"ivr"},{"name":"Landline phone","type":"ivrLandline"},{"name":"Mobile phone","type":"ivrMobile"},{"name":"Kado Wereld","type":"kadowereld"},{"name":"Karen Millen GiftCard","type":"karenmillengiftcard"},{"name":"Leisure Card","type":"leisurecard"},{"name":"Loods5 Cadeaukaart","type":"loods5giftcard"},{"name":"Loods5 Tegoedbon","type":"loods5prepaidcard"},{"name":"Amazon Pay","type":"amazonpay"},{"name":"MOLPoints","type":"molpay_points"},{"name":"Moneybookers","type":"moneybookers"},{"name":"De Nationale Musicalcard","type":"musicalcard"},{"name":"Nationale Bioscoopbon","type":"nationalebioscoopbon"},{"name":"Nationale Tuinbon","type":"nationaletuinbon"},{"name":"Nationale Verwen Cadeaubon","type":"nationaleverwencadeaubon"},{"name":"Onebip","type":"onebip"},{"name":"Google Pay","type":"paywithgoogle"},{"name":"Plastix","type":"plastix"},{"name":"Pluim","type":"pluimgiftcard"},{"name":"Illicado Gift Card","type":"prosodie_illicado"},{"name":"RatePay Invoice","type":"ratepay"},{"name":"Rob Peetoom Giftcard","type":"robpeetoomgiftcard"},{"name":"Shoes&Accessories Cadeau","type":"sagiftcard"},{"name":"Score Giftcard","type":"scoregiftcard"},{"name":"Premium SMS","type":"sms"},{"name":"SVS","type":"svs"},{"name":"TCS Test GiftCard","type":"tcstestgiftcard"},{"name":"The Sting Giftcard","type":"thestinggiftcard"},{"name":"Ukash","type":"ukash"},{"name":"UnionPay","type":"unionpay"},{"name":"Valuelink","type":"valuelink"},{"name":"V&D Cadeaukaart","type":"vdcadeaucard"},{"name":"Visa Checkout","type":"visacheckout"},{"name":"VVV Cadeaubon","type":"vvvcadeaubon"},{"name":"Webshop Giftcard","type":"webshopgiftcard"},{"name":"WE Fashion Giftcard","type":"wefashiongiftcard"},{"name":"Western Union","type":"westernunion"},{"name":"Winkel Cheque","type":"winkelcheque"},{"name":"Your Gift","type":"yourgift"}],"storedPaymentMethods":[{"brand":"visa","expiryMonth":"10","expiryYear":"30","holderName":"John Smith","id":"7219687191761347","lastFour":"1111","name":"VISA","shopperEmail":"john.smith@example.com","supportedRecurringProcessingModels":["CardOnFile","Subscription","UnscheduledCardOnFile"],"type":"scheme"}]}"##
            ),
            "Checkout|post-paymentMethods-include-stored-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.PaymentMethods.Balance.Request.Get.self,
                ##"{"amount":{"currency":"EUR","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"cvc":"737","number":"4126491073027401","type":"givex"}}"##
            ),
            "Checkout|post-paymentMethods-balance-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.PaymentMethods.Balance.Request.Get.self,
                ##"{"amount":{"currency":"EUR","value":10000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"cvc":"737","number":"4126491073027401","type":"givex"}}"##
            ),
            "Checkout|post-paymentMethods-balance-not-enough"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.BalanceCheckResponse.self,
                ##"{"balance":{"currency":"EUR","value":5000},"pspReference":"KHQC5N7G84BLNK43","resultCode":"Success"}"##
            ),
            "Checkout|post-paymentMethods-balance-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.BalanceCheckResponse.self,
                ##"{"balance":{"currency":"EUR","value":5000},"pspReference":"FKSPNCQ8HXSKGK82","resultCode":"NotEnoughBalance"}"##
            ),
            "Checkout|post-paymentMethods-balance-not-enough-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"applePayToken":"VNRWtuNlNEWkRCSm1xWndjMDFFbktkQU...","type":"applepay"},"reference":"Your order number","returnUrl":"https://your-company.example.com/..."}"##
            ),
            "Checkout|post-payments-applepay"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":1000},"authenticationData":{"threeDSRequestData":{"nativeThreeDS":"preferred"}},"billingAddress":{"city":"New York","country":"US","houseNumberOrName":"37C","postalCode":"10039","stateOrProvince":"NY","street":"Redwood Block"},"browserInfo":{"acceptHeader":"text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8","colorDepth":24,"javaEnabled":true,"language":"nl-NL","screenHeight":723,"screenWidth":1536,"timeZoneOffset":0,"userAgent":"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/70.0.3538.110 Safari/537.36"},"channel":"Web","merchantAccount":"YOUR_MERCHANT_ACCOUNT","origin":"https://your-company.example.com","paymentMethod":{"encryptedCardNumber":"test_4035501428146300","encryptedExpiryMonth":"test_03","encryptedExpiryYear":"test_2030","encryptedSecurityCode":"test_737","holderName":"John Smith","type":"scheme"},"reference":"YOUR_ORDER_NUMBER","returnUrl":"https://your-company.example.com/checkout/","shopperEmail":"s.hopper@test.com","shopperIP":"192.0.2.1"}"##
            ),
            "Checkout|post-payments-card-3d-secure-2-web"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"browserInfo":{"acceptHeader":"text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8","colorDepth":10,"javaEnabled":true,"language":"en","screenHeight":2000,"screenWidth":3000,"timeZoneOffset":5,"userAgent":"Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.9) Gecko/2008052912 Firefox/3.0"},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4212345678901237","type":"scheme"},"reference":"Your order number","returnUrl":"https://your-company.example.com/..."}"##
            ),
            "Checkout|post-payments-card-3d-secure-redirect"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4111111111111111","type":"scheme"},"reference":"Your order number","returnUrl":"https://your-company.example.com/..."}"##
            ),
            "Checkout|post-payments-card-direct"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"encryptedCardNumber":"test_4111111111111111","encryptedExpiryMonth":"test_03","encryptedExpiryYear":"test_2030","encryptedSecurityCode":"test_737","type":"scheme"},"reference":"Your order number","returnUrl":"https://your-company.example.com/..."}"##
            ),
            "Checkout|post-payments-card-securedfields"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"encryptedCardNumber":"test_4111111111111111","encryptedExpiryMonth":"test_03","encryptedExpiryYear":"test_2030","encryptedSecurityCode":"test_737","type":"scheme"},"recurringProcessingModel":"CardOnFile","reference":"Your order number","returnUrl":"https://your-company.example.com/...","shopperInteraction":"Ecommerce","shopperReference":"YOUR_SHOPPER_REFERENCE","storePaymentMethod":true}"##
            ),
            "Checkout|post-payments-enableOneClick-SF"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"merchantAccount":"YourMerchantAccount","paymentMethod":{"googlePayToken":"==Payload as retrieved from Google Pay response==","type":"paywithgoogle"},"reference":"Your order number","returnUrl":"https://your-company.example.com/..."}"##
            ),
            "Checkout|post-payments-googlepay"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"type":"ideal"},"reference":"Your order number","returnUrl":"https://your-company.example.com/..."}"##
            ),
            "Checkout|post-payments-ideal"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"SEK","value":1000},"billingAddress":{"city":"Ankeborg","country":"SE","houseNumberOrName":"1","postalCode":"12345","street":"Stargatan"},"countryCode":"SE","deliveryAddress":{"city":"Ankeborg","country":"SE","houseNumberOrName":"1","postalCode":"12345","street":"Stargatan"},"lineItems":[{"amountExcludingTax":331,"amountIncludingTax":400,"description":"Shoes","id":"Item #1","imageUrl":"URL_TO_PICTURE_OF_PURCHASED_ITEM","productUrl":"URL_TO_PURCHASED_ITEM","quantity":1,"taxAmount":69,"taxPercentage":2100},{"amountExcludingTax":248,"amountIncludingTax":300,"description":"Socks","id":"Item #2","imageUrl":"URL_TO_PICTURE_OF_PURCHASED_ITEM","productUrl":"URL_TO_PURCHASED_ITEM","quantity":2,"taxAmount":52,"taxPercentage":2100}],"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"type":"klarna"},"reference":"YOUR_ORDER_REFERENCE","returnUrl":"https://www.your-company.example.com/...","shopperEmail":"youremail@email.com","shopperLocale":"en_US","shopperName":{"firstName":"Testperson-se","lastName":"Approved"},"shopperReference":"YOUR_UNIQUE_SHOPPER_ID_IOfW3k9G2PvXFu2j","telephoneNumber":"+46 840 839 298"}"##
            ),
            "Checkout|post-payments-klarna"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":10000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"iban":"IBAN_OF_TRANSFER_INSTRUMENT","ownerName":"John Smith","transferInstrumentId":"SE00000000000000000000001","type":"sepadirectdebit"},"reference":"YOUR_ORDER_NUMBER","returnUrl":"https://your-company.example.com/...","splits":[{"account":"BA00000000000000000000001","amount":{"value":10000},"description":"Your description for the top-up.","reference":"Your reference for the top-up.","type":"TopUp"},{"account":"BA00000000000000000000001","description":"Your description for the transaction fees.","reference":"Your reference for the transaction fees.","type":"PaymentFee"}]}"##
            ),
            "Checkout|post-payments-on-demand-top-up-from-transfer-instrument"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":10000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4111111111111111","type":"scheme"},"reference":"YOUR_ORDER_NUMBER","returnUrl":"https://your-company.example.com/...","splits":[{"account":"BA00000000000000000000001","amount":{"value":10000},"description":"Your description for the top-up.","reference":"Your reference for the top-up.","type":"TopUp"},{"account":"BA00000000000000000000001","description":"Your description for the transaction fees.","reference":"Your reference for the transaction fees.","type":"PaymentFee"}]}"##
            ),
            "Checkout|post-payments-on-demand-top-up-visa"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"encryptedSecurityCode":"adyenjs_0_1_18$MT6ppy0FAMVMLH...","storedPaymentMethodId":"8416038790273850","type":"scheme"},"recurringProcessingModel":"CardOnFile","reference":"Your order number","returnUrl":"https://your-company.example.com/...","shopperInteraction":"ContAuth","shopperReference":"YOUR_UNIQUE_SHOPPER_ID_6738oneoff"}"##
            ),
            "Checkout|post-payments-oneclick-securedfields"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":40000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"encryptedCardNumber":"test_4111111111111111","encryptedExpiryMonth":"test_03","encryptedExpiryYear":"test_2030","encryptedSecurityCode":"test_737","type":"scheme"},"platformChargebackLogic":{"behavior":"deductFromOneBalanceAccount","costAllocationAccount":"BA00000000000000000000001","targetAccount":"BA00000000000000000000001"},"reference":"YOUR_ORDER_NUMBER","returnUrl":"https://your-company.example.com/...","splits":[{"account":"BA00000000000000000000001","amount":{"value":39600},"description":"Your description for the sale amount","reference":"Your reference for the sale amount","type":"BalanceAccount"},{"amount":{"value":400},"description":"Your description for the commission","reference":"Your reference for the commission","type":"Commission"},{"account":"BA00000000000000000000001","description":"Your description for the fees","reference":"Your reference for the fees","type":"PaymentFee"}]}"##
            ),
            "Checkout|post-payments-split-balanceplatform"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":6200},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"encryptedCardNumber":"test_4111111111111111","encryptedExpiryMonth":"test_03","encryptedExpiryYear":"test_2030","encryptedSecurityCode":"test_737","type":"scheme"},"reference":"YOUR_ORDER_NUMBER","returnUrl":"https://your-company.example.com/...","splits":[{"account":"151272963","amount":{"value":6000},"description":"Porcelain Doll: Eliza (20cm)","reference":"6124145","type":"MarketPlace"},{"amount":{"value":200},"reference":"6124146","type":"Commission"}]}"##
            ),
            "Checkout|post-payments-split-classic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"encryptedCardNumber":"test_4111111111111111","encryptedExpiryMonth":"test_03","encryptedExpiryYear":"test_2030","encryptedSecurityCode":"test_737","type":"scheme"},"recurringProcessingModel":"Subscription","reference":"Your order number","returnUrl":"https://your-company.example.com/...","shopperInteraction":"Ecommerce","shopperReference":"YOUR_SHOPPER_REFERENCE","storePaymentMethod":true}"##
            ),
            "Checkout|post-payments-subscription-first-transaction"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":1000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"storedPaymentMethodId":"M5N7TQ4TG5PFWR50","type":"scheme"},"recurringProcessingModel":"Subscription","reference":"Your order number","returnUrl":"https://your-company.example.com/...","shopperInteraction":"ContAuth","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Checkout|post-payments-subscription-payment"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"action":{"authorisationToken":"Ab02b4c0!BQABAgAvrX03p...","paymentData":"Ab02b4c0!BQABAgCuZFJrQOjSsl\\/zt+...","paymentMethodType":"scheme","subtype":"fingerprint","token":"eyJ0aHJlZURTTWV0aG9kTm90aWZpY...","type":"threeDS2"},"resultCode":"IdentifyShopper"}"##
            ),
            "Checkout|post-payments-card-3d-secure-2-web-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"action":{"method":"GET","paymentMethodType":"scheme","type":"redirect","url":"https://checkoutshopper-test.adyen.com/checkoutshopper/threeDS/redirect..."},"additionalData":{"cardBin":"545454","cardIssuingCountry":"PL","cardPaymentMethod":"mc","cardSummary":"5454","fundingSource":"CREDIT","issuerBin":"54545454","merchantReference":"Your order number","paymentMethod":"mc","threeds2.cardEnrolled":"true","threeds2.threeDS2ResponseData.messageVersion":"2.1.0","threeds2.threeDS2Token":"R5CZ2NWPJTGV9D82...","threeds2.threeDSMethodURL":"https://pal-test.adyen.com/threeds2simulator/acs/startMethod.shtml","threeds2.threeDSServerTransID":"8835538461311270..."},"pspReference":"JLCMPCQ8HXSKGK82","resultCode":"RedirectShopper"}"##
            ),
            "Checkout|post-payments-card-3d-secure-redirect-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"additionalData":{"acquirerCode":"TestPmmAcquirer","acquirerReference":"8PQMP9VEP3H","authCode":"044925","avsResult":"4 AVS not supported for this card type","avsResultRaw":"4","cvcResult":"1 Matches","cvcResultRaw":"M","refusalReasonRaw":"AUTHORISED"},"merchantReference":"string","pspReference":"993617895204576J","resultCode":"Authorised"}"##
            ),
            "Checkout|post-payments-card-direct-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"additionalData":{"acquirerCode":"TestPmmAcquirer","acquirerReference":"8PQMP9VIE9N","authCode":"065696","avsResult":"4 AVS not supported for this card type","avsResultRaw":"4","cvcResult":"1 Matches","cvcResultRaw":"M","refusalReasonRaw":"AUTHORISED"},"merchantReference":"string","pspReference":"993617895215577D","resultCode":"Authorised"}"##
            ),
            "Checkout|post-payments-card-securedfields-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"additionalData":{"acquirerCode":"TestPmmAcquirer","acquirerReference":"8PQMP9VC172","authCode":"082338","avsResult":"4 AVS not supported for this card type","avsResultRaw":"4","cvcResult":"1 Matches","cvcResultRaw":"M","refusalReasonRaw":"AUTHORISED","tokenization.shopperReference":"YOUR_SHOPPER_REFERENCE","tokenization.store.operationType":"created","tokenization.storedPaymentMethodId":"M5N7TQ4TG5PFWR50"},"merchantReference":"string","pspReference":"993617895195570C","resultCode":"Authorised"}"##
            ),
            "Checkout|post-payments-enableOneClick-SF-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"action":{"method":"GET","paymentMethodType":"ideal","type":"redirect","url":"https://test.adyen.com/hpp/checkout.shtml?u=redirectIdeal&p=eJxtUl1zmzAQ-DXwZgaB*XrQg0Nwg2s3DTVtJy8ZRbqAYlsikmCMf30FddNMpzOak2bvZm-3Ts*KCJZLBpgzIEeX9kqBoOMMFXXlcq17UCXDCAXIPYGiLRFmRanshcF70GZ3xd6TpTDQKGK4FJ4ZO8D5XZF-vq-3T5*KL0VV5v*tHEBpe*Pob5cKXmBSA1gbxUXzIWF6JW6JITjLUIySNItQliVxsH6v*cYbnNSHZsMfcydYr8SrE9yY7HRjavMAlyyIjhuK*tzszj9ew-uHrN854a3bkfEE1uBp9od833cV6Lra4taYzglXlsueo6Tk2EptLJL6qW8h2gI9yN7oVnYdKItoUAOnoO3z62-aUlB5sk4qYFwBNTYzoD9015odmFYyJ1z-M2yr7uO4nSBW8xisNpua1NlG0SQwmiTaMMpeLWzDjojRs-cMep7natDTrL*TI2fcjDjwA7Twlws-3aPYOkKZDVH26F69THtShE57woUlmpSBqw9czP*k65*9IfCuq0jiJElQGi69Szn8DPebmKXDWATt6vxEWduea7*sLy-Lt*1bcbctGhgZk78A5S7dyQ"},"resultCode":"RedirectShopper"}"##
            ),
            "Checkout|post-payments-ideal-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"additionalData":{"sepadirectdebit.dateOfSignature":"2024-05-02","sepadirectdebit.mandateId":"FJM726V375BV9D82","sepadirectdebit.sequenceType":"Recurring"},"pspReference":"QFQTPCQ8HXSKGK82","resultCode":"Authorised"}"##
            ),
            "Checkout|post-payments-on-demand-top-up-from-transfer-instrument-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"additionalData":{"cardBin":"411111","cardHolderName":"John Smith","cardIssuingCountry":"NL","cardIssuingCurrency":"EUR","cardPaymentMethod":"visa","cardProductId":"A","cardSummary":"1111","issuerBin":"41111111"},"pspReference":"WNV97K8PPLC52VT5","resultCode":"Authorised"}"##
            ),
            "Checkout|post-payments-on-demand-top-up-visa-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"additionalData":{"PaymentAccountReference":"6006491286999921374...","acquirerAccountCode":"YOUR_ACQUIRER_ACCOUNT","acquirerCode":"YOUR_ACQUIRER_CODE","acquirerReference":"YOUR_ACQUIRER_REFERENCE","alias":"8915844059375211","aliasType":"Default","authCode":"035450","authorisationMid":"50","authorisedAmountCurrency":"USD","authorisedAmountValue":"40000","avsResult":"5 No AVS data provided","avsResultRaw":"5","cardBin":"411111","cardHolderName":"John Smith","cardIssuingBank":"ISSUING_BANK_CUSTOMER","cardIssuingCountry":"NL","cardPaymentMethod":"visa","cardSummary":"1111","cavvAlgorithm":"N/A","cvcResult":"1 Matches","cvcResultRaw":"M","eci":"N/A","expiryDate":"3/2030","fraudManualReview":"false","fraudResultType":"GREEN","fundsAvailability":"I","isCardCommercial":"unknown","issuerBin":"41111111","issuerCountry":"NL","liabilityShift":"false","merchantReference":"YOUR_ORDER_NUMBER","networkTxReference":"777718270854480","paymentMethod":"visa","paymentMethodVariant":"visa","payoutEligible":"Y","refusalReasonRaw":"AUTHORISED","retry.attempt1.acquirer":"YOUR_ACQUIRER_CODE","retry.attempt1.acquirerAccount":"YOUR_ACQUIRER_ACCOUNT","retry.attempt1.avsResultRaw":"5","retry.attempt1.rawResponse":"AUTHORISED","retry.attempt1.responseCode":"Approved","retry.attempt1.shopperInteraction":"Ecommerce","threeDAuthenticated":"false","threeDAuthenticatedResponse":"N/A","threeDOffered":"false","threeDOfferedResponse":"N/A","xid":"N/A"},"amount":{"currency":"USD","value":40000},"donationToken":"81234567890123456...","merchantReference":"YOUR_ORDER_NUMBER","pspReference":"PPKFQ89R6QRXGN82","resultCode":"Authorised"}"##
            ),
            "Checkout|post-payments-split-balanceplatform-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentResponse.self,
                ##"{"additionalData":{"acquirerCode":"TestPmmAcquirer","acquirerReference":"8PQMP9VD896","authCode":"098871","avsResult":"4 AVS not supported for this card type","avsResultRaw":"4","cvcResult":"1 Matches","cvcResultRaw":"M","refusalReasonRaw":"AUTHORISED","tokenization.shopperReference":"YOUR_SHOPPER_REFERENCE","tokenization.store.operationType":"created","tokenization.storedPaymentMethodId":"M5N7TQ4TG5PFWR50"},"merchantReference":"string","pspReference":"993617895199574A","resultCode":"Authorised"}"##
            ),
            "Checkout|post-payments-subscription-first-transaction-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Details.Request.Submit.self,
                ##"{"details":{"redirectResult":"X6XtfGC3!Y..."}}"##
            ),
            "Checkout|post-payments-details-00.redirect"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Details.Request.Submit.self,
                ##"{"details":{"threeDSResult":"eyJ0cmFuc1N0YXR1cyI6IlkifQ=="}}"##
            ),
            "Checkout|post-payments-details-3d-secure-2-native"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentDetailsResponse.self,
                ##"{"pspReference":"V4HZ4RBFJGXXGN82","resultCode":"Authorised"}"##
            ),
            "Checkout|post-payments-details-00.redirect-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.UpdateAmount.self,
                ##"{"amount":{"currency":"EUR","value":2500},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_UNIQUE_REFERENCE"}"##
            ),
            "Checkout|post-payments-paymentPspReference-amountUpdates-amount-update"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentAmountUpdateResponse.self,
                ##"{"amount":{"currency":"EUR","value":2500},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentPspReference":"993617894903480A","pspReference":"993617894906488A","reference":"YOUR_UNIQUE_REFERENCE","status":"received"}"##
            ),
            "Checkout|post-payments-paymentPspReference-amountUpdates-amount-update-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Cancel.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_UNIQUE_REFERENCE"}"##
            ),
            "Checkout|post-payments-paymentPspReference-cancels-cancel-with-psp-reference"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentCancelResponse.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentPspReference":"993617894903480A","pspReference":"993617894906488A","reference":"YOUR_UNIQUE_REFERENCE","status":"received"}"##
            ),
            "Checkout|post-payments-paymentPspReference-cancels-cancel-with-psp-reference-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Capture.self,
                ##"{"amount":{"currency":"EUR","value":2000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_UNIQUE_REFERENCE"}"##
            ),
            "Checkout|post-payments-paymentPspReference-captures-capture"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Capture.self,
                ##"{"amount":{"currency":"USD","value":2000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","platformChargebackLogic":{"behavior":"deductFromOneBalanceAccount","costAllocationAccount":"BA00000000000000000000001","targetAccount":"BA00000000000000000000001"},"reference":"YOUR_UNIQUE_REFERENCE","splits":[{"account":"BA00000000000000000000001","amount":{"value":1500},"description":"Your description for the sale amount","reference":"Your reference for the sale amount","type":"BalanceAccount"},{"amount":{"value":500},"description":"Your description for the commission","reference":"Your reference for the commission","type":"Commission"},{"account":"BA00000000000000000000001","description":"Your description for the fees","reference":"Your reference for the fees","type":"PaymentFee"}]}"##
            ),
            "Checkout|post-payments-paymentPspReference-captures-split-balanceplatform"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Capture.self,
                ##"{"amount":{"currency":"USD","value":2000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_UNIQUE_REFERENCE","splits":[{"account":"8816080397613514","amount":{"value":1500},"reference":"Your reference for the sale amount.","type":"MarketPlace"},{"amount":{"value":500},"reference":"Your reference for the commission.","type":"Commission"}]}"##
            ),
            "Checkout|post-payments-paymentPspReference-captures-split-classic"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentCaptureResponse.self,
                ##"{"amount":{"currency":"EUR","value":2000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentPspReference":"993617894903480A","pspReference":"993617894906488A","reference":"YOUR_UNIQUE_REFERENCE","status":"received"}"##
            ),
            "Checkout|post-payments-paymentPspReference-captures-capture-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentCaptureResponse.self,
                ##"{"amount":{"currency":"USD","value":2000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentPspReference":"993617894903480A","platformChargebackLogic":{"behavior":"deductFromOneBalanceAccount","costAllocationAccount":"BA00000000000000000000001","targetAccount":"BA00000000000000000000001"},"pspReference":"993617894906488A","reference":"YOUR_UNIQUE_REFERENCE","splits":[{"account":"BA00000000000000000000001","amount":{"value":1500},"description":"Your description for the sale amount","reference":"Your reference for the sale amount","type":"BalanceAccount"},{"amount":{"value":500},"description":"Your description for the commission","reference":"Your reference for the commission","type":"Commission"},{"account":"BA00000000000000000000001","description":"Your description for the fees","reference":"Your reference for the fees","type":"PaymentFee"}],"status":"received"}"##
            ),
            "Checkout|post-payments-paymentPspReference-captures-split-balanceplatform-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentCaptureResponse.self,
                ##"{"amount":{"currency":"USD","value":2000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentPspReference":"993617894903480A","pspReference":"993617894906488A","reference":"YOUR_UNIQUE_REFERENCE","splits":[{"account":"8816080397613514","amount":{"value":1500},"reference":"Your reference for the sale amount.","type":"MarketPlace"},{"amount":{"value":500},"reference":"Your reference for the commission.","type":"Commission"}],"status":"received"}"##
            ),
            "Checkout|post-payments-paymentPspReference-captures-split-classic-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Refund.self,
                ##"{"amount":{"currency":"EUR","value":2500},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_UNIQUE_REFERENCE"}"##
            ),
            "Checkout|post-payments-paymentPspReference-refunds-refund"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentRefundResponse.self,
                ##"{"amount":{"currency":"EUR","value":2500},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentPspReference":"993617894903480A","pspReference":"993617894906488A","reference":"YOUR_UNIQUE_REFERENCE","status":"received"}"##
            ),
            "Checkout|post-payments-paymentPspReference-refunds-refund-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Payments.Request.Reverse.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_UNIQUE_REFERENCE"}"##
            ),
            "Checkout|post-payments-paymentPspReference-reversals-reversal"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaymentReversalResponse.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentPspReference":"993617894903480A","pspReference":"993617894906488A","reference":"YOUR_UNIQUE_REFERENCE","status":"received"}"##
            ),
            "Checkout|post-payments-paymentPspReference-reversals-reversal-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Paypal.UpdateOrder.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":12000},"deliveryMethods":[{"amount":{"currency":"EUR","value":1000},"description":"Express Shipping","reference":"1","selected":true,"type":"Shipping"},{"amount":{"currency":"EUR","value":500},"description":"Standard Ground","reference":"2","selected":false,"type":"Shipping"}],"paymentData":"po7XZ...","pspReference":"DZ4DPSHB4WD2WN82"}"##
            ),
            "Checkout|post-paypal-updateOrder-advanced-with-delivery"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Paypal.UpdateOrder.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1200},"paymentData":"kly45P...","pspReference":"HWL5D5BDLSGLNK82"}"##
            ),
            "Checkout|post-paypal-updateOrder-advanced-without-delivery"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Paypal.UpdateOrder.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":12000},"deliveryMethods":[{"amount":{"currency":"EUR","value":1000},"description":"Express Shipping","reference":"1","selected":true,"type":"Shipping"},{"amount":{"currency":"EUR","value":500},"description":"Standard Ground","reference":"2","selected":false,"type":"Shipping"}],"paymentData":"ey4YZ...","sessionId":"CS12345679"}"##
            ),
            "Checkout|post-paypal-updateOrder-sessions-with-delivery"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Paypal.UpdateOrder.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":8700},"paymentData":"em9YZ...","sessionId":"CS12345679"}"##
            ),
            "Checkout|post-paypal-updateOrder-sessions-without-delivery"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaypalUpdateOrderResponse.self,
                ##"{"paymentData":"po7XZ...","status":"success"}"##
            ),
            "Checkout|post-paypal-updateOrder-advanced-with-delivery-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaypalUpdateOrderResponse.self,
                ##"{"paymentData":"kly45P...","status":"success"}"##
            ),
            "Checkout|post-paypal-updateOrder-advanced-without-delivery-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaypalUpdateOrderResponse.self,
                ##"{"paymentData":"ey4YZ...","status":"success"}"##
            ),
            "Checkout|post-paypal-updateOrder-sessions-with-delivery-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.PaypalUpdateOrderResponse.self,
                ##"{"paymentData":"em9YZ...","status":"success"}"##
            ),
            "Checkout|post-paypal-updateOrder-sessions-without-delivery-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Sessions.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":100},"countryCode":"NL","merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_PAYMENT_REFERENCE","returnUrl":"https://your-company.example.com/checkout?shopperOrder=12xy.."}"##
            ),
            "Checkout|post-sessions-00.success"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Sessions.Request.Create.self,
                ##"{"amount":{"currency":"SEK","value":1000},"billingAddress":{"city":"Ankeborg","country":"SE","houseNumberOrName":"1","postalCode":"12345","street":"Stargatan"},"countryCode":"SE","dateOfBirth":"1996-09-04","deliveryAddress":{"city":"Ankeborg","country":"SE","houseNumberOrName":"1","postalCode":"12345","street":"Stargatan"},"lineItems":[{"amountExcludingTax":331,"amountIncludingTax":400,"description":"Shoes","id":"Item #1","imageUrl":"URL_TO_PICTURE_OF_PURCHASED_ITEM","productUrl":"URL_TO_PURCHASED_ITEM","quantity":1,"taxAmount":69,"taxPercentage":2100},{"amountExcludingTax":248,"amountIncludingTax":300,"description":"Socks","id":"Item #2","imageUrl":"URL_TO_PICTURE_OF_PURCHASED_ITEM","productUrl":"URL_TO_PURCHASED_ITEM","quantity":2,"taxAmount":52,"taxPercentage":2100}],"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_ORDER_REFERENCE","returnUrl":"https://example.org","shopperEmail":"youremail@email.com","shopperLocale":"en_US","shopperName":{"firstName":"Testperson-se","lastName":"Approved"},"shopperReference":"YOUR_SHOPPER_REFERENCE","socialSecurityNumber":"0108","telephoneNumber":"+46 840 839 298"}"##
            ),
            "Checkout|post-sessions-01.klarna"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Sessions.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":100},"countryCode":"NL","merchantAccount":"TestMerchantCheckout","recurringProcessingModel":"CardOnFile","reference":"YOUR_PAYMENT_REFERENCE","returnUrl":"https://your-company.example.com/checkout?shopperOrder=12xy..","shopperInteraction":"Ecommerce","shopperReference":"YOUR_SHOPPER_REFERENCE","storePaymentMethodMode":"enabled"}"##
            ),
            "Checkout|post-sessions-enableOneClick"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.Sessions.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":40000},"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_ORDER_NUMBER","returnUrl":"https://your-company.example.com/...","splits":[{"account":"BA00000000000000000000001","amount":{"value":39200},"description":"Your description for the sale amount","reference":"Your reference for the sale amount","type":"BalanceAccount"},{"amount":{"value":400},"description":"Your description for the commission","reference":"Your reference for the commission","type":"Commission"},{"account":"BA00000000000000000000001","amount":{"value":400},"description":"Your description for the fees","reference":"Your reference for the fees","type":"PaymentFee"}]}"##
            ),
            "Checkout|post-sessions-split"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CreateCheckoutSessionResponse.self,
                ##"{"amount":{"currency":"EUR","value":100},"countryCode":"NL","expiresAt":"2022-01-11T13:53:18+01:00","id":"CS451F2AB1ED897A94","merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_PAYMENT_REFERENCE","returnUrl":"https://your-company.example.com/checkout?shopperOrder=12xy..","sessionData":"Ab02b4c0!BQABAgBfYI29..."}"##
            ),
            "Checkout|post-sessions-00.success-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CreateCheckoutSessionResponse.self,
                ##"{"amount":{"currency":"SEK","value":1000},"billingAddress":{"city":"Ankeborg","country":"SE","houseNumberOrName":"1","postalCode":"12345","street":"Stargatan"},"countryCode":"SE","dateOfBirth":"1996-09-04T02:00:00+02:00","deliveryAddress":{"city":"Ankeborg","country":"SE","houseNumberOrName":"1","postalCode":"12345","street":"Stargatan"},"expiresAt":"2022-01-11T13:57:52+01:00","id":"CSC52E9932D39ADAF3","lineItems":[{"amountExcludingTax":331,"amountIncludingTax":400,"description":"Shoes","id":"Item #1","imageUrl":"URL_TO_PICTURE_OF_PURCHASED_ITEM","productUrl":"URL_TO_PURCHASED_ITEM","quantity":1,"taxAmount":69,"taxPercentage":2100},{"amountExcludingTax":248,"amountIncludingTax":300,"description":"Socks","id":"Item #2","imageUrl":"URL_TO_PICTURE_OF_PURCHASED_ITEM","productUrl":"URL_TO_PURCHASED_ITEM","quantity":2,"taxAmount":52,"taxPercentage":2100}],"merchantAccount":"YOUR_MERCHANT_ACCOUNT","reference":"YOUR_ORDER_REFERENCE","returnUrl":"https://example.org","sessionData":"Ab02b4c0!BQABAgBfYI29...","shopperEmail":"youremail@email.com","shopperLocale":"en_US","shopperName":{"firstName":"Testperson-se","lastName":"Approved"},"shopperReference":"YOUR_SHOPPER_REFERENCE","socialSecurityNumber":"0108","telephoneNumber":"+46 840 839 298"}"##
            ),
            "Checkout|post-sessions-01.klarna-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CreateCheckoutSessionResponse.self,
                ##"{"amount":{"currency":"EUR","value":100},"countryCode":"NL","expiresAt":"2022-01-11T13:56:05+01:00","id":"FJM726V375BV9D82","merchantAccount":"YOUR_MERCHANT_ACCOUNT","recurringProcessingModel":"CardOnFile","reference":"YOUR_PAYMENT_REFERENCE","returnUrl":"https://your-company.example.com/checkout?shopperOrder=12xy..","sessionData":"Ab02b4c0!BQABAgBfYI29...","shopperInteraction":"Ecommerce","shopperReference":"YOUR_SHOPPER_REFERENCE","storePaymentMethod":true}"##
            ),
            "Checkout|post-sessions-enableOneClick-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.CreateCheckoutSessionResponse.self,
                ##"{"amount":{"currency":"USD","value":40000},"expiresAt":"2023-06-26T11:01:55+02:00","id":"CSFCBC80570618EF2C","merchantAccount":"YOUR_MERCHANT_ACCOUNT","mode":"embedded","reference":"YOUR_ORDER_NUMBER","returnUrl":"https://your-company.example.com/...","sessionData":"Ab02b4c0!BQABAgCjTErwAztqXSFTiZtxZMjRLYkoGbPkmvCvDX1","shopperLocale":"en-US","splits":[{"account":"BA00000000000000000000001","amount":{"value":39200},"description":"Your description for the sale amount","reference":"Your reference for the sale amount","type":"BalanceAccount"},{"amount":{"value":400},"description":"Your description for the commission","reference":"Your reference for the commission","type":"Commission"},{"account":"BA00000000000000000000001","amount":{"value":400},"description":"Your description for the fees","reference":"Your reference for the fees","type":"PaymentFee"}]}"##
            ),
            "Checkout|post-sessions-split-201"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.SessionResultResponse.self,
                ##"{"id":"CS12345678","status":"completed"}"##
            ),
            "Checkout|get-sessions-sessionId-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.ListStoredPaymentMethodsResponse.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","shopperReference":"YOUR_SHOPPER_REFERENCE","storedPaymentMethods":[{"brand":"visa","expiryMonth":"10","expiryYear":"30","holderName":"John Smith","id":"7219687191761347","issuerName":"ISSUER_NAME","lastFour":"1111","name":"VISA","shopperEmail":"john.smith@example.com","shopperReference":"YOUR_SHOPPER_REFERENCE","supportedRecurringProcessingModels":["CardOnFile","Subscription","UnscheduledCardOnFile"],"type":"scheme"}]}"##
            ),
            "Checkout|get-storedPaymentMethods-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.StoredPaymentMethods.Request.Create.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"encryptedCardNumber":"test_4111111111111111","encryptedExpiryMonth":"test_03","encryptedExpiryYear":"test_2030","encryptedSecurityCode":"test_737","holderName":"John Smith","type":"scheme"},"recurringProcessingModel":"Subscription","shopperEmail":"s.hopper@test.com","shopperIP":"192.0.2.1","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Checkout|post-storedPaymentMethods-encrypted-card-details"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.API.StoredPaymentMethods.Request.Create.self,
                ##"{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","paymentMethod":{"cvc":"737","expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","number":"4111111111111111","type":"scheme"},"recurringProcessingModel":"Subscription","shopperEmail":"s.hopper@test.com","shopperIP":"192.0.2.1","shopperReference":"YOUR_SHOPPER_REFERENCE"}"##
            ),
            "Checkout|post-storedPaymentMethods-unencrypted-card-details"
        )
        #expect(
            try Example.keeps(
                Adyen.Checkout.StoredPaymentMethodResource.self,
                ##"{"expiryMonth":"03","expiryYear":"2030","holderName":"John Smith","id":"KHQC5N7G84BLNK43","lastFour":"1111","shopperReference":"YOUR_SHOPPER_REFERENCE","type":"scheme"}"##
            ),
            "Checkout|post-storedPaymentMethods-encrypted-card-details-201"
        )
    }
}
