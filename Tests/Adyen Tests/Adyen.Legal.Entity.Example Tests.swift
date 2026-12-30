import Adyen_Legal_Entity
import Testing

@Suite struct `Adyen.Legal.Entity.Example Tests` {}

extension `Adyen.Legal.Entity.Example Tests` {
    @Test
    func `the examples of Legal.Entity are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.BusinessLines.Request.Create.self,
                ##"{"industryCode":"4531","legalEntityId":"LE00000000000000000000001","service":"banking","sourceOfFunds":{"adyenProcessedFunds":false,"amount":{"currency":"EUR","value":600000},"description":"Funds from my flower shop business","type":"business"},"webData":[{"webAddress":"https://www.adyen.com"}]}"##
            ),
            "Legal.Entity|post-businessLines-createBusinessLines-businessAccounts"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.BusinessLines.Request.Create.self,
                ##"{"industryCode":"45391","legalEntityId":"LE00000000000000000000001","service":"issuing","sourceOfFunds":{"adyenProcessedFunds":false,"amount":{"currency":"EUR","value":600000},"dateOfSourceEvent":"2024-12-03","description":"Sale of my property at Turfmarkt 654A, Haarlem, 2011CA.","type":"assetSale"}}"##
            ),
            "Legal.Entity|post-businessLines-createBusinessLines-issuing"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.BusinessLines.Request.Create.self,
                ##"{"industryCode":"339E","legalEntityId":"LE00000000000000000000001","salesChannels":["eCommerce","ecomMoto"],"service":"paymentProcessing","webData":[{"webAddress":"https://yoururl.com"}]}"##
            ),
            "Legal.Entity|post-businessLines-createBusinessLines-receive"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.BusinessLine.self,
                ##"{"id":"SE322KT223222D5FJ7TJN2986","industryCode":"4531","legalEntityId":"LE00000000000000000000001","service":"banking","sourceOfFunds":{"adyenProcessedFunds":false,"amount":{"currency":"EUR","value":600000},"description":"Funds from my flower shop business","type":"business"},"webData":[{"webAddress":"https://www.adyen.com","webAddressId":"SE322JV223222F5H4CQGS77V4"}]}"##
            ),
            "Legal.Entity|post-businessLines-createBusinessLines-businessAccounts-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.BusinessLine.self,
                ##"{"id":"SE3292Q22322695M2KT779RHG","industryCode":"45391","legalEntityId":"LE00000000000000000000001","service":"issuing","sourceOfFunds":{"adyenProcessedFunds":false,"amount":{"currency":"EUR","value":600000},"dateOfSourceEvent":"2024-12-03","description":"Sale of my property at Turfmarkt 654A, Haarlem, 2011CA.","type":"assetSale"}}"##
            ),
            "Legal.Entity|post-businessLines-createBusinessLines-issuing-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.BusinessLine.self,
                ##"{"id":"SE322KT223222D5FJ7TJN2986","industryCode":"339E","legalEntityId":"LE00000000000000000000001","salesChannels":["eCommerce","ecomMoto"],"service":"paymentProcessing","webData":[{"webAddress":"https://yoururl.com","webAddressId":"SE654AC923222F5H4CQGS77V4"}]}"##
            ),
            "Legal.Entity|post-businessLines-createBusinessLines-receive-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.BusinessLine.self,
                ##"{"id":"SE322KH223222F5GV2SQ924F6","industryCode":"4531","legalEntityId":"LE00000000000000000000001","service":"banking","sourceOfFunds":{"adyenProcessedFunds":false,"description":"Funds from my flower shop business","type":"business"},"webData":[{"webAddress":"https://www.adyen.com","webAddressId":"SE322JV223222J5H8V87B3DHN"}]}"##
            ),
            "Legal.Entity|get-businessLines-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.BusinessLines.Request.Update.self,
                ##"{"industryCode":"55","webData":[{"webAddress":"https://www.example.com"}]}"##
            ),
            "Legal.Entity|patch-businessLines-id-updateBusinessLine"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.BusinessLine.self,
                ##"{"id":"SE322JV223222F5GVGMLNB83F","industryCode":"55","legalEntityId":"LE00000000000000000000001","service":"banking","sourceOfFunds":{"adyenProcessedFunds":false,"description":"Funds from my flower shop business","type":"business"},"webData":[{"webAddress":"https://www.example.com","webAddressId":"SE966LI345672J5H8V87B3FGH"}]}"##
            ),
            "Legal.Entity|patch-businessLines-id-updateBusinessLine-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.Document.self,
                ##"{"description":"Proof of industry doc for Example Company","type":"proofOfIndustry"}"##
            ),
            "Legal.Entity|patch-documents-id-updateDocument"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"individual":{"birthData":{"dateOfBirth":"1991-01-01"},"email":"s.hopper@example.com","identificationData":{"cardNumber":"112327","issuerState":"NSW","number":"1234567891","type":"driversLicense"},"name":{"firstName":"Shelly","lastName":"Eller"},"residentialAddress":{"city":"Sydney","country":"AU","postalCode":"1122","stateOrProvince":"NSW","street":"Winfield Avenue","street2":"12"}},"type":"individual"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityIndividualAU"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"individual":{"birthData":{"dateOfBirth":"1990-06-21"},"email":"s.eller@example.com","name":{"firstName":"Shelly","lastName":"Eller"},"phone":{"number":"+31858888138","type":"mobile"},"residentialAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50"}},"type":"individual"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityIndividualNL"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"individual":{"birthData":{"dateOfBirth":"1990-06-21"},"email":"s.eller@example.com","name":{"firstName":"Shelly","lastName":"Eller"},"phone":{"number":"+14153671502","type":"mobile"},"residentialAddress":{"city":"New York","country":"US","postalCode":"10003","stateOrProvince":"NY","street":"71 5th Avenue","street2":"11th floor"}},"type":"individual"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityIndividualUS"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"entityAssociations":[{"jobTitle":"CEO","legalEntityId":"LE00000000000000000000001","type":"signatory"}],"organization":{"doingBusinessAs":"API Company Trading","email":"organization@example.com","legalName":"Explorer Company based in NL","registeredAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50"},"registrationNumber":"34179503","type":"privateCompany"},"type":"organization"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityOrganizationNL"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"organization":{"legalName":"Explorer Company based in US","registeredAddress":{"city":"New York","country":"US","postalCode":"10003","stateOrProvince":"NY","street":"71 5th Avenue","street2":"11th floor"},"registrationNumber":"101002749","type":"privateCompany"},"type":"organization"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityOrganizationUS"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"capabilities":{"authorisedPaymentInstrumentUser":{"requested":true,"requestedLevel":"notApplicable"}},"individual":{"birthData":{"dateOfBirth":"1990-01-01"},"name":{"firstName":"John","lastName":"Test"},"residentialAddress":{"country":"NL"}},"type":"individual"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityPaymentInstrumentUser"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"soleProprietorship":{"countryOfGoverningLaw":"NL","name":"Shelly Seller Sole Trader","registeredAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50"}},"type":"soleProprietorship"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntitySolePropNL"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"soleProprietorship":{"countryOfGoverningLaw":"US","name":"Shelly Eller Sole Trader","registeredAddress":{"city":"New York","country":"US","postalCode":"10003","stateOrProvince":"NY","street":"71 5th Avenue","street2":"11th floor"}},"type":"soleProprietorship"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntitySolePropUS"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"trust":{"countryOfGoverningLaw":"AU","doingBusinessAs":"West's Store","name":"Example Trust","registeredAddress":{"city":"Sydney","country":"AU","postalCode":"1197","stateOrProvince":"NSW","street":"Winfield Avenue"},"taxInformation":[{"country":"AU","number":"12345678123","type":"ABN"}],"type":"fixedUnitTrust","undefinedBeneficiaryInfo":[{"description":"My future children"}]},"type":"trust"}"##
            ),
            "Legal.Entity|post-legalEntities-createTrustAU"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Create.self,
                ##"{"type":"unincorporatedPartnership","unincorporatedPartnership":{"countryOfGoverningLaw":"AU","doingBusinessAs":"","name":"West Family Partnership","principalPlaceOfBusiness":{"city":"Sydney","country":"AU","postalCode":"5566","stateOrProvince":"NSW","street":"East City Street ","street2":"222"},"registeredAddress":{"city":"Sydney","country":"AU","postalCode":"1197","stateOrProvince":"NSW","street":" 53 Winterfield Avenue"},"taxInformation":[{"country":"AU","number":"12345678901","type":"ABN"}],"type":"familyPartnership"}}"##
            ),
            "Legal.Entity|post-legalEntities-createUnincorporatedPartnershipAU"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE00000000000000000000001","individual":{"birthData":{"dateOfBirth":"1991-01-01"},"email":"s.hopper@example.com","identificationData":{"cardNumber":"112327","issuerState":"NSW","number":"1234567891","type":"driversLicense"},"name":{"firstName":"Shelly","lastName":"Eller"},"residentialAddress":{"city":"Sydney","country":"AU","postalCode":"1122","stateOrProvince":"NSW","street":"Winfield Avenue","street2":"12"}},"type":"individual"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityIndividualAU-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE00000000000000000000001","individual":{"birthData":{"dateOfBirth":"1990-06-21"},"email":"s.eller@example.com","name":{"firstName":"Shelly","lastName":"Eller"},"phone":{"number":"+31858888138","phoneCountryCode":"NL","type":"mobile"},"residentialAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50"}},"type":"individual"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityIndividualNL-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE00000000000000000000001","individual":{"birthData":{"dateOfBirth":"1990-06-21"},"email":"s.eller@example.com","name":{"firstName":"Shelly","lastName":"Eller"},"phone":{"number":"+14153671502","type":"mobile"},"residentialAddress":{"city":"New York","country":"US","postalCode":"10003","stateOrProvince":"NY","street":"71 5th Avenue","street2":"11th floor"}},"type":"individual"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityIndividualUS-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"entityAssociations":[{"associatorId":"LE00000000000000000000002","entityType":"individual","jobTitle":"CEO","legalEntityId":"LE00000000000000000000001","name":"Simone Hopper","type":"signatory"}],"id":"LE00000000000000000000002","organization":{"doingBusinessAs":"API Company Trading","email":"organization@example.com","legalName":"Explorer Company based in NL","registeredAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50"},"registrationNumber":"34179503","type":"privateCompany"},"type":"organization"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityOrganizationNL-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE00000000000000000000001","organization":{"legalName":"Explorer Company based in US","registeredAddress":{"city":"New York","country":"US","postalCode":"10003","stateOrProvince":"NY","street":"71 5th Avenue","street2":"11th floor"},"registrationNumber":"101002749","type":"privateCompany"},"type":"organization"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityOrganizationUS-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"capabilities":{"authorisedPaymentInstrumentUser":{"allowed":false,"requested":true,"verificationStatus":"pending"}},"id":"LE32DBK223226C5M7MSG8CPD2","individual":{"birthData":{"dateOfBirth":"1990-01-01"},"name":{"firstName":"John","lastName":"Test"},"residentialAddress":{"country":"NL"}},"type":"individual"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntityPaymentInstrumentUser-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE00000000000000000000001","soleProprietorship":{"countryOfGoverningLaw":"NL","name":"Shelly Seller Sole Trader","registeredAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50"}},"type":"soleProprietorship"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntitySolePropNL-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE00000000000000000000001","soleProprietorship":{"countryOfGoverningLaw":"US","name":"Shelly Eller Sole Trader","registeredAddress":{"city":"New York","country":"US","postalCode":"10003","stateOrProvince":"NY","street":"71 5th Avenue","street2":"11th floor"}},"type":"soleProprietorship"}"##
            ),
            "Legal.Entity|post-legalEntities-createLegalEntitySolePropUS-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE322KH223222J5HJ6JRB75C5","trust":{"countryOfGoverningLaw":"AU","doingBusinessAs":"West's Store","name":"Example Trust","registeredAddress":{"city":"Sydney","country":"AU","postalCode":"1197","stateOrProvince":"NSW","street":"Winfield Avenue"},"taxInformation":[{"country":"AU","number":"12345678901","type":"ABN"}],"type":"fixedUnitTrust","undefinedBeneficiaryInfo":[{"description":"My future children","reference":"SE322KH223222J5HJ6JRB75HQ"}]},"type":"trust"}"##
            ),
            "Legal.Entity|post-legalEntities-createTrustAU-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE322KH223222J5HJ6JRB78K8","type":"unincorporatedPartnership","unincorporatedPartnership":{"countryOfGoverningLaw":"AU","doingBusinessAs":"","name":"West Family Partnership","principalPlaceOfBusiness":{"city":"Sydney","country":"AU","postalCode":"1197","stateOrProvince":"NSW","street":"53 Winterfield Avenue"},"registeredAddress":{"city":"Sydney","country":"AU","postalCode":"1197","stateOrProvince":"NSW","street":"Winterfield Avenue"},"taxInformation":[{"country":"AU","number":"12345678901","type":"ABN"}],"type":"familyPartnership"}}"##
            ),
            "Legal.Entity|post-legalEntities-createUnincorporatedPartnershipAU-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"capabilities":{"receiveFromBalanceAccount":{"allowed":false,"requested":true,"verificationStatus":"pending"},"receiveFromPlatformPayments":{"allowed":false,"requested":true,"verificationStatus":"pending"},"receivePayments":{"allowed":false,"requested":true,"verificationStatus":"pending"},"sendToBalanceAccount":{"allowed":false,"requested":true,"verificationStatus":"pending"},"sendToTransferInstrument":{"allowed":false,"requested":true,"transferInstruments":[{"allowed":false,"id":"SE322KH223222F5GXZFNM3BGP","requested":true,"verificationStatus":"pending"}],"verificationStatus":"pending"}},"id":"YOUR_LEGAL_ENTITY","individual":{"birthData":{"dateOfBirth":"1990-06-21"},"email":"s.hopper@example.com","name":{"firstName":"Simone","lastName":"Hopper"},"phone":{"number":"+31858888138","phoneCountryCode":"NL","type":"mobile"},"residentialAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50","street2":"274"}},"transferInstruments":[{"accountIdentifier":"NL**ABNA******0123","id":"SE322KH223222F5GXZFNM3BGP","trustedSource":false}],"type":"individual"}"##
            ),
            "Legal.Entity|get-legalEntities-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Update.self,
                ##"{"type":"individual"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-changeLegalEntityType"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Update.self,
                ##"{"entityAssociations":[{"jobTitle":"CEO","legalEntityId":"LE00000000000000000000002","type":"uboThroughControl"}]}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateLegalEntityOrganization"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Update.self,
                ##"{"entityAssociations":[{"legalEntityId":"LE00000000000000000000002","type":"soleProprietorship"}]}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateLegalEntitySoleProp"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Update.self,
                ##"{"entityAssociations":[{"legalEntityId":"LE00000000000000000000002","relationship":"parent","type":"legalRepresentative"}]}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateLegalRepresentative"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Update.self,
                ##"{"entityAssociations":[{"legalEntityId":"LE00000000000000000000002","type":"protector"}]}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateTrustMember"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.Update.self,
                ##"{"entityAssociations":[{"entityType":"individual","legalEntityId":"LE00000000000000000000002","settlorExemptionReason":["deceased","professionalServiceProvider"],"type":"settlor"}]}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateTrustMemberExempt"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"id":"LE00000000000000000000001","individual":{"name":{"firstName":"Explorer","lastName":"Company based in US"},"residentialAddress":{"country":"US"}},"type":"individual"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-changeLegalEntityType-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"entityAssociations":[{"associatorId":"LE00000000000000000000001","entityType":"individual","jobTitle":"CEO","legalEntityId":"LE00000000000000000000002","name":"Simone Hopper","type":"uboThroughControl"}],"id":"LE00000000000000000000001","organization":{"description":"FinTech","doingBusinessAs":"Adyen BV","email":"john.doe@adyen.com","legalName":"Adyen BV","phone":{"number":"646467363","type":"mobile"},"registeredAddress":{"city":"AMS","country":"NL","postalCode":"1234EE","stateOrProvince":"NH","street":"Simon Carmiggeltstraat 6 - 50"},"registrationNumber":"","stockData":{"marketIdentifier":"ADYN","stockNumber":"NL012345ABC4","tickerSymbol":"ADYN.M"},"type":"listedPublicCompany"},"type":"organization"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateLegalEntityOrganization-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"entityAssociations":[{"associatorId":"LE00000000000000000000001","entityType":"soleProprietorship","legalEntityId":"LE00000000000000000000002","type":"soleProprietorship"}],"id":"LE00000000000000000000001","individual":{"birthData":{"dateOfBirth":"1990-06-21"},"email":"s.eller@example.com","name":{"firstName":"Shelly","lastName":"Eller"},"residentialAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50"}},"type":"individual"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateLegalEntitySoleProp-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"entityAssociations":[{"associatorId":"LE00000000000000000000001","legalEntityId":"LE00000000000000000000002","name":"Simone Hopper","type":"legalRepresentative"}],"id":"LE00000000000000000000001","individual":{"birthData":{"dateOfBirth":"1990-06-21"},"email":"s.eller@example.com","name":{"firstName":"Shelly","lastName":"Eller"},"residentialAddress":{"city":"Amsterdam","country":"NL","postalCode":"1011DJ","street":"Simon Carmiggeltstraat 6 - 50"}},"type":"individual"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateLegalRepresentative-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"entityAssociations":[{"associatorId":"LE00000000000000000000001","legalEntityId":"LE00000000000000000000002","name":"Simone Hopper","type":"protector"}],"id":"LE00000000000000000000001","trust":{"countryOfGoverningLaw":"AU","doingBusinessAs":"West's Store","name":"Example Trust","registeredAddress":{"city":"Sydney","country":"AU","postalCode":"1197","stateOrProvince":"NSW","street":"Winfield Avenue"},"taxInformation":[{"country":"AU","number":"12345678901","type":"ABN"}],"type":"fixedUnitTrust","undefinedBeneficiaryInfo":[{"description":"My future children"}]},"type":"trust"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateTrustMember-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.LegalEntity.self,
                ##"{"entityAssociations":[{"associatorId":"LE00000000000000000000001","entityType":"individual","legalEntityId":"LE00000000000000000000002","settlorExemptionReason":["deceased","professionalServiceProvider"],"type":"settlor"}],"id":"LE00000000000000000000001","trust":{"countryOfGoverningLaw":"AU","doingBusinessAs":"West's Store","name":"Example Trust","registeredAddress":{"city":"Sydney","country":"AU","postalCode":"1197","stateOrProvince":"NSW","street":"Winfield Avenue"},"taxInformation":[{"country":"AU","number":"12345678901","type":"ABN"}],"type":"fixedUnitTrust","undefinedBeneficiaryInfo":[{"description":"My future children"}]},"type":"trust"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-updateTrustMemberExempt-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.BusinessLines.self,
                ##"{"businessLines":[{"id":"SE322JV223222F5GVGMLNB83F","industryCode":"55","legalEntityId":"LE00000000000000000000001","service":"banking","sourceOfFunds":{"adyenProcessedFunds":false,"description":"Funds from my flower shop business","type":"business"},"webData":[{"webAddress":"https://www.adyen.com","webAddressId":"SE577HA334222K5H8V87B3BPU"}]},{"id":"SE322JV223222F5GVGPNRB9GJ","industryCode":"339E","legalEntityId":"LE00000000000000000000001","salesChannels":["eCommerce","ecomMoto"],"service":"paymentProcessing","webData":[{"webAddress":"https://yoururl.com","webAddressId":"SE908HJ723222F5GVGPNR55YH"}]}]}"##
            ),
            "Legal.Entity|get-legalEntities-id-businessLines-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.VerificationErrors.self,
                ##"{"problems":[{"entity":{"id":"LE00000000000000000000001","type":"LegalEntity"},"verificationErrors":[{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8179","message":"'vatNumber' was missing.","remediatingActions":[{"code":"2_158","message":"Add 'organization.vatNumber' to legal entity."}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8067","message":"'Signatory' was missing.","remediatingActions":[{"code":"2_124","message":"Add 'organization.entityAssociations' of type 'signatory' to legal entity"}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8189","message":"'UBO through control' was missing.","remediatingActions":[{"code":"2_151","message":"Add 'organization.entityAssociations' of type 'uboThroughControl' to legal entity"}],"type":"dataMissing"},{"capabilities":["receivePayments"],"code":"2_8190","message":"'businessLine' was missing.","remediatingActions":[{"code":"2_136","message":"Add business line"}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8021","message":"'individual.residentialAddress.postalCode' was missing.","remediatingActions":[{"code":"2_108","message":"Add 'individual.residentialAddress.postalCode' to legal entity"}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8064","message":"'UBO through ownership' was missing.","remediatingActions":[{"code":"2_123","message":"Add 'organization.entityAssociations' of type 'uboThroughOwnership' to legal entity"}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8141","message":"'Registration document' was missing.","remediatingActions":[{"code":"1_501","message":"Upload a registration document"}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8019","message":"'individual.residentialAddress.street' was missing.","remediatingActions":[{"code":"2_106","message":"Add 'individual.residentialAddress.street' to legal entity"}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8020","message":"'individual.residentialAddress.city' was missing.","remediatingActions":[{"code":"2_107","message":"Add 'individual.residentialAddress.city' to legal entity"}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8045","message":"'organization.taxId' was missing.","remediatingActions":[{"code":"2_118","message":"Add 'organization.taxId' to legal entity"}],"type":"dataMissing"},{"capabilities":["receivePayments","sendToTransferInstrument"],"code":"2_8043","message":"'organization.registrationNumber' was missing.","remediatingActions":[{"code":"2_117","message":"Add 'organization.registrationNumber' to legal entity"}],"type":"dataMissing"}]}]}"##
            ),
            "Legal.Entity|post-legalEntities-id-checkVerificationErrors-checkVerificationErrors-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.DataReviewConfirmationResponse.self,
                ##"{"dataReviewedAt":"2023-11-13T15:19:02Z"}"##
            ),
            "Legal.Entity|post-legalEntities-id-confirmDataReview-confirmDataReview-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.Request.CreateOnboardingLink.self,
                ##"{"locale":"nl-NL","redirectUrl":"https://your-company.example.com","themeId":"YOUR_THEME_ID"}"##
            ),
            "Legal.Entity|post-legalEntities-id-onboardingLinks-createOnboardingLink"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.OnboardingLink.self,
                ##"{"url":"https://balanceplatform-test.adyen.com/balanceplatform/uo/form/xtl-...?signature=..&cd=..&redirectUrl=https%3A%2F%2Fyour-company.example.com%2F&expiry=1667226404807&locale=nl-NL"}"##
            ),
            "Legal.Entity|post-legalEntities-id-onboardingLinks-createOnboardingLink-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.GetPciQuestionnaireInfosResponse.self,
                ##"{"data":[{"createdAt":"2023-03-02T17:54:19.538365Z","id":"PCID422GZ22322565HHMH48CW63CPH","validUntil":"2024-03-01T17:54:19.538365Z"},{"createdAt":"2023-03-02T17:54:19.538365Z","id":"PCID422GZ22322565HHMH49CW75Z9H","validUntil":"2024-03-01T17:54:19.538365Z"}]}"##
            ),
            "Legal.Entity|get-legalEntities-id-pciQuestionnaires-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction.self,
                ##"{"language":"fr"}"##
            ),
            "Legal.Entity|post-legalEntities-id-pciQuestionnaires-generatePciTemplates-createPciQuestionnaire"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.PciQuestionnaires.SignPciTemplates.RequestValues.CallAsFunction.self,
                ##"{"pciTemplateReferences":["PCIT-T7KC6VGL","PCIT-PKB6DKS4"],"signedBy":"LE00000000000000000000002"}"##
            ),
            "Legal.Entity|post-legalEntities-id-pciQuestionnaires-signPciTemplates-signPciQuestionnaire"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.PciSigningResponse.self,
                ##"{"pciQuestionnaireIds":["PCID422GZ22322565HHMH48CW63CPH","PCID422GZ22322565HHMH49CW75Z9H"]}"##
            ),
            "Legal.Entity|post-legalEntities-id-pciQuestionnaires-signPciTemplates-signPciQuestionnaire-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.TermsOfService.Request.Create.self,
                ##"{"language":"en","type":"adyenIssuing"}"##
            ),
            "Legal.Entity|post-legalEntities-id-termsOfService-createTermsofService"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.LegalEntities.TermsOfService.Request.Update.self,
                ##"{"acceptedBy":"LE00000000000000000000002"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-termsOfService-termsofservicedocumentid-updateTermsofService"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.AcceptTermsOfServiceResponse.self,
                ##"{"acceptedBy":"LE00000000000000000000002","id":"TOSA000AB00000000B2AAAB2BA0AA0","language":"en","termsOfServiceDocumentId":"abc123","type":"adyenIssuing"}"##
            ),
            "Legal.Entity|patch-legalEntities-id-termsOfService-termsofservicedocumentid-updateTermsofService-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.GetTermsOfServiceAcceptanceInfosResponse.self,
                ##"{"data":[{"acceptedBy":"LE00000000000000000000002","acceptedFor":"LE00000000000000000000001","createdAt":"2022-12-05T13:36:58.212253Z","id":"TOSA000AB00000000B2AAAB2BA0AA0","type":"adyenIssuing"}]}"##
            ),
            "Legal.Entity|get-legalEntities-id-termsOfServiceAcceptanceInfos-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.CalculateTermsOfServiceStatusResponse.self,
                ##"{"termsOfServiceTypes":["adyenIssuing"]}"##
            ),
            "Legal.Entity|get-legalEntities-id-termsOfServiceStatus-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.OnboardingThemes.self,
                ##"{"themes":[{"createdAt":"2022-01-20T00:00:00+01:00","description":"Dark colors theme","id":"ONBT422JV223222D5FGJ77B9C52WNN","properties":{"backgroundColor":"#000000","backgroundImage":"ONBA422KH223222D5G8VG2TG9S5ZBH","faqPage":"https://docs.adyen.com/hosted-onboarding-faqs","logo":"ONBA422JV223222D5G8VG2T8JV39GV","pageLayout":"withBackground","pageTitle":"Example onboarding dark colors","supportPage":"https://www.adyen.com/contact"},"updatedAt":"2022-08-25T00:00:00+02:00"},{"createdAt":"2022-06-22T00:00:00+02:00","description":"Light colors theme","id":"ONBT422KH223222D5G82M968PB46HR","properties":{"backgroundColor":"#FFFFFF","backgroundImage":"ONBA422JV223222D5G82M96F6P2VTV","faqPage":"https://docs.adyen.com/hosted-onboarding-faqs","logo":"ONBA422JV223222D5FWC4TK25S3DQW","pageLayout":"withBackground","pageTitle":"Example onboarding light colors","privacyStatementPage":"https://www.adyen.com/legal/terms-and-conditions","supportPage":"https://www.adyen.com/contact"},"updatedAt":"2022-08-25T00:00:00+02:00"}]}"##
            ),
            "Legal.Entity|get-themes-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.OnboardingTheme.self,
                ##"{"createdAt":"2022-06-22T00:00:00+02:00","description":"Light colors theme","id":"ONBT422KH223222D5G82M968PB46HR","properties":{"backgroundColor":"#FFFFFF","backgroundImage":"ONBA422JV223222D5G82M96F6P2VTV","faqPage":"https://docs.adyen.com/hosted-onboarding-faqs","logo":"ONBA422JV223222D5FWC4TK25S3DQW","pageLayout":"withBackground","pageTitle":"Example onboarding light colors","privacyStatementPage":"https://www.adyen.com/legal/terms-and-conditions","supportPage":"https://www.adyen.com/contact"},"updatedAt":"2022-08-25T00:00:00+02:00"}"##
            ),
            "Legal.Entity|get-themes-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.TransferInstruments.Request.Create.self,
                ##"{"bankAccount":{"accountIdentification":{"iban":"NL62ABNA0000000123","type":"iban"}},"legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|post-transferInstruments-createTransferInstrumentEUR"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.TransferInstruments.Request.Create.self,
                ##"{"bankAccount":{"accountIdentification":{"accountNumber":"00000123","sortCode":"090102","type":"ukLocal"}},"legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|post-transferInstruments-createTransferInstrumentUK"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.TransferInstruments.Request.Create.self,
                ##"{"bankAccount":{"accountIdentification":{"accountNumber":"0000000123","routingNumber":"121202211","type":"usLocal"}},"legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|post-transferInstruments-createTransferInstrumentUSD"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.TransferInstrument.self,
                ##"{"bankAccount":{"accountIdentification":{"iban":"NL62ABNA0000000123","type":"iban"},"countryCode":"NL","trustedSource":false},"capabilities":{"sendToTransferInstrument":{"allowed":false,"requested":true,"verificationStatus":"pending"}},"id":"SE322KH223222F5GXZFNM3BGP","legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|post-transferInstruments-createTransferInstrumentEUR-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.TransferInstrument.self,
                ##"{"bankAccount":{"accountIdentification":{"accountNumber":"00000123","sortCode":"090102","type":"ukLocal"},"countryCode":"GB","trustedSource":false},"id":"SE3293N223226C5M9TQ9GFBRV","legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|post-transferInstruments-createTransferInstrumentUK-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.TransferInstrument.self,
                ##"{"bankAccount":{"accountIdentification":{"accountNumber":"0000000123","accountType":"checking","routingNumber":"121202211","type":"usLocal"},"countryCode":"US","trustedSource":false},"capabilities":{"sendToTransferInstrument":{"allowed":false,"requested":true,"verificationStatus":"pending"}},"id":"SE322JV223222F5GJVKHH8DTC","legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|post-transferInstruments-createTransferInstrumentUSD-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.TransferInstrument.self,
                ##"{"bankAccount":{"accountIdentification":{"iban":"NL62ABNA0000000123","type":"iban"},"countryCode":"NL"},"id":"SE322KH223222F5GXZFNM3BGP","legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|get-transferInstruments-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.API.TransferInstruments.Request.Update.self,
                ##"{"bankAccount":{"accountIdentification":{"iban":"NL02ABNA0123456789","type":"iban"}},"legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|patch-transferInstruments-id-updateTransferInstrument"
        )
        #expect(
            try Example.keeps(
                Adyen.Legal.Entity.TransferInstrument.self,
                ##"{"bankAccount":{"accountIdentification":{"iban":"NL02ABNA0123456789","type":"iban"},"countryCode":"NL"},"id":"SE322KH223222F5GXZFNM3BGP","legalEntityId":"LE00000000000000000000001","type":"bankAccount"}"##
            ),
            "Legal.Entity|patch-transferInstruments-id-updateTransferInstrument-200"
        )
    }
}
