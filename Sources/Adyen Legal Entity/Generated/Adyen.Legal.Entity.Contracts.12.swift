public import Adyen_Legal_Entity_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenLegalEntityContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LegalEntities: LegalEntities.Interface, Sendable {
        public protocol Interface {
            var acceptedTermsOfServiceDocument: AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument { get }
            var businessLines: AdyenLegalEntityContracts.API.LegalEntities.BusinessLines { get }
            var pciQuestionnaires: AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires { get }
            var termsOfService: AdyenLegalEntityContracts.API.LegalEntities.TermsOfService { get }
            var termsOfServiceAcceptanceInfos: AdyenLegalEntityContracts.API.LegalEntities.TermsOfServiceAcceptanceInfos { get }
            var termsOfServiceStatus: AdyenLegalEntityContracts.API.LegalEntities.TermsOfServiceStatus { get }
            func create(
                _ headers: AdyenLegalEntityContracts.API.LegalEntities.Request.CreateHeaders,
                _ request: AdyenLegalEntityContracts.API.LegalEntities.Request.Create
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.LegalEntity
            func get(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.LegalEntity
            func update(
                id: String,
                _ headers: AdyenLegalEntityContracts.API.LegalEntities.Request.UpdateHeaders,
                _ request: AdyenLegalEntityContracts.API.LegalEntities.Request.Update
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.LegalEntity
            func checkTaxElectronicDeliveryConsent(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.CheckTaxElectronicDeliveryConsentResponse
            func checkVerificationErrors(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.VerificationErrors
            func confirmDataReview(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.DataReviewConfirmationResponse
            func createOnboardingLink(
                id: String,
                _ request: AdyenLegalEntityContracts.API.LegalEntities.Request.CreateOnboardingLink
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.OnboardingLink
            func setTaxElectronicDeliveryConsent(id: String, _ request: AdyenLegalEntityContracts.API.LegalEntities.Request.SetTaxElectronicDeliveryConsent) async throws(Adyen.Legal.Entity.Failure)
            func requestPeriodicReview(id: String) async throws(Adyen.Legal.Entity.Failure) -> JSON
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.LegalEntities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        HTTP.Header.record(AdyenLegalEntityContracts.API.LegalEntities.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.Request.Create.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/legalEntities"
        \.id
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "lem/v4/legalEntities"
        \.id
        HTTP.Header.record(AdyenLegalEntityContracts.API.LegalEntities.Request.UpdateHeaders.self)
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.Request.Update.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.CheckTaxElectronicDeliveryConsent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "checkTaxElectronicDeliveryConsent"
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.CheckVerificationErrors: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "checkVerificationErrors"
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.ConfirmDataReview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "confirmDataReview"
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.CreateOnboardingLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "onboardingLinks"
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.Request.CreateOnboardingLink.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.SetTaxElectronicDeliveryConsent: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "setTaxElectronicDeliveryConsent"
        HTTP.Body.json(AdyenLegalEntityContracts.API.LegalEntities.Request.SetTaxElectronicDeliveryConsent.self)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.RequestPeriodicReview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/legalEntities"
        \.id
        "requestPeriodicReview"
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities {
    public enum Request {}
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: AdyenLegalEntityContracts.API.LegalEntities.Request.Create.TypeValue
        public var capabilities: [String: Adyen.Legal.Entity.LegalEntityCapability]?
        @Named("entityAssociations")
        public var entityAssociations: [Adyen.Legal.Entity.LegalEntityAssociation]?
        public var individual: Adyen.Legal.Entity.Individual?
        public var organization: Adyen.Legal.Entity.Organization?
        public var reference: String?
        @Named("soleProprietorship")
        public var soleProprietorship: Adyen.Legal.Entity.SoleProprietorship?
        public var trust: Adyen.Legal.Entity.Trust?
        @Named("unincorporatedPartnership")
        public var unincorporatedPartnership: Adyen.Legal.Entity.UnincorporatedPartnership?
        @Named("verificationPlan")
        public var verificationPlan: String?

        @inline(never)
        public init(
            type: AdyenLegalEntityContracts.API.LegalEntities.Request.Create.TypeValue,
            capabilities: [String: Adyen.Legal.Entity.LegalEntityCapability]? = nil,
            entityAssociations: [Adyen.Legal.Entity.LegalEntityAssociation]? = nil,
            individual: Adyen.Legal.Entity.Individual? = nil,
            organization: Adyen.Legal.Entity.Organization? = nil,
            reference: String? = nil,
            soleProprietorship: Adyen.Legal.Entity.SoleProprietorship? = nil,
            trust: Adyen.Legal.Entity.Trust? = nil,
            unincorporatedPartnership: Adyen.Legal.Entity.UnincorporatedPartnership? = nil,
            verificationPlan: String? = nil
        ) {
            self.type = type
            self.capabilities = capabilities
            self.entityAssociations = entityAssociations
            self.individual = individual
            self.organization = organization
            self.reference = reference
            self.soleProprietorship = soleProprietorship
            self.trust = trust
            self.unincorporatedPartnership = unincorporatedPartnership
            self.verificationPlan = verificationPlan
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var capabilities: [String: Adyen.Legal.Entity.LegalEntityCapability]?
        @Named("entityAssociations")
        public var entityAssociations: [Adyen.Legal.Entity.LegalEntityAssociation]?
        public var individual: Adyen.Legal.Entity.Individual?
        public var organization: Adyen.Legal.Entity.Organization?
        public var reference: String?
        @Named("soleProprietorship")
        public var soleProprietorship: Adyen.Legal.Entity.SoleProprietorship?
        public var trust: Adyen.Legal.Entity.Trust?
        public var type: AdyenLegalEntityContracts.API.LegalEntities.Request.Update.TypeValue?
        @Named("unincorporatedPartnership")
        public var unincorporatedPartnership: Adyen.Legal.Entity.UnincorporatedPartnership?
        @Named("verificationPlan")
        public var verificationPlan: String?

        @inline(never)
        public init(
            capabilities: [String: Adyen.Legal.Entity.LegalEntityCapability]? = nil,
            entityAssociations: [Adyen.Legal.Entity.LegalEntityAssociation]? = nil,
            individual: Adyen.Legal.Entity.Individual? = nil,
            organization: Adyen.Legal.Entity.Organization? = nil,
            reference: String? = nil,
            soleProprietorship: Adyen.Legal.Entity.SoleProprietorship? = nil,
            trust: Adyen.Legal.Entity.Trust? = nil,
            type: AdyenLegalEntityContracts.API.LegalEntities.Request.Update.TypeValue? = nil,
            unincorporatedPartnership: Adyen.Legal.Entity.UnincorporatedPartnership? = nil,
            verificationPlan: String? = nil
        ) {
            self.capabilities = capabilities
            self.entityAssociations = entityAssociations
            self.individual = individual
            self.organization = organization
            self.reference = reference
            self.soleProprietorship = soleProprietorship
            self.trust = trust
            self.type = type
            self.unincorporatedPartnership = unincorporatedPartnership
            self.verificationPlan = verificationPlan
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOnboardingLink: Hashable, Sendable, JSON.Coded {
        public var locale: String?
        @Named("redirectUrl")
        public var redirectUrl: String?
        public var settings: Adyen.Legal.Entity.OnboardingLinkSettings?
        @Named("themeId")
        public var themeId: String?

        public init(locale: String? = nil, redirectUrl: String? = nil, settings: Adyen.Legal.Entity.OnboardingLinkSettings? = nil, themeId: String? = nil) {
            self.locale = locale
            self.redirectUrl = redirectUrl
            self.settings = settings
            self.themeId = themeId
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetTaxElectronicDeliveryConsent: Hashable, Sendable, JSON.Coded {
        @Named("US1099k")
        public var us1099k: Bool?

        public init(us1099k: Bool? = nil) {
            self.us1099k = us1099k
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request.CreateHeaders {
    public static var names: [String] { ["x-requested-verification-code"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRequestedVerificationCode: values.xRequestedVerificationCode)
    }

    public var values: Values { .init(xRequestedVerificationCode: xRequestedVerificationCode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-requested-verification-code")
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "organization": .organization
            case "soleProprietorship": .soleProprietorship
            case "trust": .trust
            case "unincorporatedPartnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .organization: "organization"
        case .soleProprietorship: "soleProprietorship"
        case .trust: "trust"
        case .unincorporatedPartnership: "unincorporatedPartnership"
        case .other(let value): value
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case organization
        case soleProprietorship
        case trust
        case unincorporatedPartnership
        case other(String)
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request.UpdateHeaders {
    public static var names: [String] { ["x-requested-verification-code"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRequestedVerificationCode: values.xRequestedVerificationCode)
    }

    public var values: Values { .init(xRequestedVerificationCode: xRequestedVerificationCode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-requested-verification-code")
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "organization": .organization
            case "soleProprietorship": .soleProprietorship
            case "trust": .trust
            case "unincorporatedPartnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .organization: "organization"
        case .soleProprietorship: "soleProprietorship"
        case .trust: "trust"
        case .unincorporatedPartnership: "unincorporatedPartnership"
        case .other(let value): value
        }
    }
}

extension AdyenLegalEntityContracts.API.LegalEntities.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case organization
        case soleProprietorship
        case trust
        case unincorporatedPartnership
        case other(String)
    }
}
