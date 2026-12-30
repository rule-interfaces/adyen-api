import Adyen_Terminal_Management
import Testing

@Suite struct `Adyen.Terminal.Management.Example Tests` {}

extension `Adyen.Terminal.Management.Example Tests` {
    @Test
    func `the examples of Terminal.Management are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.AssignTerminals.RequestValues.CallAsFunction.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","terminals":["P400Plus-275479597"]}"##
            ),
            "Terminal.Management|post-assignTerminals-assignTerminalCompany"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.AssignTerminals.RequestValues.CallAsFunction.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","merchantAccount":"YOUR_MERCHANT_ACCOUNT","merchantInventory":true,"terminals":["P400Plus-275479597"]}"##
            ),
            "Terminal.Management|post-assignTerminals-assignTerminalMerchant"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.AssignTerminals.RequestValues.CallAsFunction.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","merchantAccount":"YOUR_MERCHANT_ACCOUNT","store":"YOUR_STORE","terminals":["P400Plus-275479597"]}"##
            ),
            "Terminal.Management|post-assignTerminals-assignTerminalStore"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.AssignTerminalsResponse.self,
                ##"{"results":{"P400Plus-275479597":"RemoveConfigScheduled"}}"##
            ),
            "Terminal.Management|post-assignTerminals-assignTerminalCompany-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.FindTerminal.RequestValues.CallAsFunction.self,
                ##"{"terminal":"M400-401972715"}"##
            ),
            "Terminal.Management|post-findTerminal-findTerminal"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.FindTerminalResponse.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","merchantAccount":"YOUR_MERCHANT_ACCOUNT","merchantInventory":false,"store":"YOUR_STORE","terminal":"M400-401972715"}"##
            ),
            "Terminal.Management|post-findTerminal-findTerminal-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.GetStoresUnderAccount.RequestValues.CallAsFunction.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT"}"##
            ),
            "Terminal.Management|post-getStoresUnderAccount-getStoresCompany"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.GetStoresUnderAccount.RequestValues.CallAsFunction.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","merchantAccount":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Terminal.Management|post-getStoresUnderAccount-getStoresMerchant"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.GetStoresUnderAccountResponse.self,
                ##"{"stores":[{"address":{"city":"The City","countryCode":"NL","postalCode":"1234","streetAddress":"The Street"},"description":"YOUR_STORE","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","status":"Active","store":"YOUR_STORE"}]}"##
            ),
            "Terminal.Management|post-getStoresUnderAccount-getStoresCompany-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.GetTerminalDetails.RequestValues.CallAsFunction.self,
                ##"{"terminal":"M400-401972715"}"##
            ),
            "Terminal.Management|post-getTerminalDetails-getTerminalDetails"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.GetTerminalDetailsResponse.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","country":"NETHERLANDS","deviceModel":"M400","dhcpEnabled":false,"ethernetIp":"192.168.2.11","ethernetMac":"60:c7:98:5a:69:cd","firmwareVersion":"Verifone_VOS 1.57.6","merchantAccount":"YOUR_MERCHANT_ACCOUNT","merchantInventory":false,"permanentTerminalId":"88912016","serialNumber":"401-972-715","store":"YOUR_STORE","storeDetails":{"address":{"city":"The City","countryCode":"NL","postalCode":"1234","streetAddress":"The Street"},"description":"TestStore","store":"YOUR_STORE"},"terminal":"M400-401972715","terminalStatus":"SwitchedOff","wifiIp":"192.168.2.12","wifiMac":"c4:ac:59:47:f3:71"}"##
            ),
            "Terminal.Management|post-getTerminalDetails-getTerminalDetails-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.GetTerminalsUnderAccount.RequestValues.CallAsFunction.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT"}"##
            ),
            "Terminal.Management|post-getTerminalsUnderAccount-getTerminalsCompany"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.GetTerminalsUnderAccount.RequestValues.CallAsFunction.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","merchantAccount":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Terminal.Management|post-getTerminalsUnderAccount-getTerminalsMerchant"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.API.GetTerminalsUnderAccount.RequestValues.CallAsFunction.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","merchantAccount":"YOUR_MERCHANT_ACCOUNT","store":"YOUR_STORE"}"##
            ),
            "Terminal.Management|post-getTerminalsUnderAccount-getTerminalsStore"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.GetTerminalsUnderAccountResponse.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","merchantAccounts":[{"inStoreTerminals":["P400Plus-275479597"],"merchantAccount":"YOUR_MERCHANT_ACCOUNT","stores":[{"inStoreTerminals":["M400-401972715"],"store":"YOUR_STORE"}]}]}"##
            ),
            "Terminal.Management|post-getTerminalsUnderAccount-getTerminalsCompany-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Terminal.Management.GetTerminalsUnderAccountResponse.self,
                ##"{"companyAccount":"YOUR_COMPANY_ACCOUNT","merchantAccounts":[{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","stores":[{"inStoreTerminals":["M400-401972715"],"store":"YOUR_STORE"}]}]}"##
            ),
            "Terminal.Management|post-getTerminalsUnderAccount-getTerminalsStore-200"
        )
    }
}
