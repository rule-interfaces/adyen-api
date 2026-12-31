// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "adyen-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Adyen", targets: ["Adyen"]),
        .library(name: "Adyen Checkout", targets: ["Adyen Checkout"]),
        .library(name: "Adyen Payment", targets: ["Adyen Payment"]),
        .library(name: "Adyen Payout", targets: ["Adyen Payout"]),
        .library(name: "Adyen Recurring", targets: ["Adyen Recurring"]),
        .library(name: "Adyen Bin Lookup", targets: ["Adyen Bin Lookup"]),
        .library(name: "Adyen Stored Value", targets: ["Adyen Stored Value"]),
        .library(name: "Adyen Test Cards", targets: ["Adyen Test Cards"]),
        .library(name: "Adyen Disputes", targets: ["Adyen Disputes"]),
        .library(name: "Adyen Data Protection", targets: ["Adyen Data Protection"]),
        .library(name: "Adyen Document Collector", targets: ["Adyen Document Collector"]),
        .library(name: "Adyen Management", targets: ["Adyen Management"]),
        .library(name: "Adyen Devices", targets: ["Adyen Devices"]),
        .library(name: "Adyen Payments App", targets: ["Adyen Payments App"]),
        .library(name: "Adyen POS Mobile", targets: ["Adyen POS Mobile"]),
        .library(name: "Adyen Soft POS", targets: ["Adyen Soft POS"]),
        .library(name: "Adyen Cloud Device", targets: ["Adyen Cloud Device"]),
        .library(name: "Adyen Terminal Management", targets: ["Adyen Terminal Management"]),
        .library(name: "Adyen Configuration", targets: ["Adyen Configuration"]),
        .library(name: "Adyen Transfers", targets: ["Adyen Transfers"]),
        .library(name: "Adyen Legal Entity", targets: ["Adyen Legal Entity"]),
        .library(name: "Adyen Capital", targets: ["Adyen Capital"]),
        .library(name: "Adyen Balance Control", targets: ["Adyen Balance Control"]),
        .library(name: "Adyen Raise Disputes", targets: ["Adyen Raise Disputes"]),
        .library(name: "Adyen Foreign Exchange", targets: ["Adyen Foreign Exchange"]),
        .library(name: "Adyen Open Banking", targets: ["Adyen Open Banking"]),
        .library(name: "Adyen A2A", targets: ["Adyen A2A"]),
        .library(name: "Adyen Session Authentication", targets: ["Adyen Session Authentication"]),
        .library(name: "Adyen Platforms Account", targets: ["Adyen Platforms Account"]),
        .library(name: "Adyen Platforms Fund", targets: ["Adyen Platforms Fund"]),
        .library(name: "Adyen Platforms Onboarding", targets: ["Adyen Platforms Onboarding"]),
        .library(name: "Adyen Platforms Notification", targets: ["Adyen Platforms Notification"]),
        .library(name: "Adyen Webhooks Standard", targets: ["Adyen Webhooks Standard"]),
        .library(name: "Adyen Webhooks Accounting", targets: ["Adyen Webhooks Accounting"]),
        .library(name: "Adyen Webhooks Authentication", targets: ["Adyen Webhooks Authentication"]),
        .library(name: "Adyen Webhooks Balance", targets: ["Adyen Webhooks Balance"]),
        .library(name: "Adyen Webhooks Configuration", targets: ["Adyen Webhooks Configuration"]),
        .library(name: "Adyen Webhooks Disputes", targets: ["Adyen Webhooks Disputes"]),
        .library(name: "Adyen Webhooks Capital", targets: ["Adyen Webhooks Capital"]),
        .library(name: "Adyen Webhooks Managed Risk", targets: ["Adyen Webhooks Managed Risk"]),
        .library(name: "Adyen Webhooks Negative Balance", targets: ["Adyen Webhooks Negative Balance"]),
        .library(name: "Adyen Webhooks Payments", targets: ["Adyen Webhooks Payments"]),
        .library(name: "Adyen Webhooks Relayed Authorisation", targets: ["Adyen Webhooks Relayed Authorisation"]),
        .library(name: "Adyen Webhooks Reports", targets: ["Adyen Webhooks Reports"]),
        .library(name: "Adyen Webhooks Transactions", targets: ["Adyen Webhooks Transactions"]),
        .library(name: "Adyen Webhooks Transfers", targets: ["Adyen Webhooks Transfers"]),
        .library(name: "Adyen Webhooks Forward", targets: ["Adyen Webhooks Forward"]),
        .library(name: "Adyen Webhooks Management", targets: ["Adyen Webhooks Management"]),
        .library(name: "Adyen Webhooks Platforms", targets: ["Adyen Webhooks Platforms"]),
        .library(name: "Adyen Webhooks Tokenization", targets: ["Adyen Webhooks Tokenization"]),
        .library(name: "Adyen HTTP Client", targets: ["Adyen HTTP Client"]),
        .library(name: "Adyen Test Support", targets: ["Adyen Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Adyen HTTP Client: the addresses and the key over http-client"),
        .trait(name: "Generator", description: "Adyen Generator: writes the Generated folders from the pinned descriptions"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/email", branch: "main", traits: ["JSON"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3339", "Macros"]),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Multipart"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Decimal", "IETF_RFC_3339", "IETF_RFC_4648", "Macros"]),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
    ],
    targets: [
        .target(
            name: "Adyen",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Adyen A2A",
            dependencies: [
                .target(name: "Adyen A2A Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen A2A Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Balance Control",
            dependencies: [
                .target(name: "Adyen Balance Control Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Balance Control Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Bin Lookup",
            dependencies: [
                .target(name: "Adyen Bin Lookup Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Bin Lookup Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Capital",
            dependencies: [
                .target(name: "Adyen Capital Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Capital Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Checkout",
            dependencies: [
                .target(name: "Adyen Checkout Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Checkout Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Cloud Device",
            dependencies: [
                .target(name: "Adyen Cloud Device Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Cloud Device Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Decimal", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Configuration",
            dependencies: [
                .target(name: "Adyen Configuration Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Configuration Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Data Protection",
            dependencies: [
                .target(name: "Adyen Data Protection Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Data Protection Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Devices",
            dependencies: [
                .target(name: "Adyen Devices Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Devices Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Disputes",
            dependencies: [
                .target(name: "Adyen Disputes Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Disputes Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Document Collector",
            dependencies: [
                .target(name: "Adyen Document Collector Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Document Collector Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Foreign Exchange",
            dependencies: [
                .target(name: "Adyen Foreign Exchange Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Foreign Exchange Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Decimal", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Legal Entity",
            dependencies: [
                .target(name: "Adyen Legal Entity Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Legal Entity Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Management",
            dependencies: [
                .target(name: "Adyen Management Contracts 1"),
                .target(name: "Adyen Management Contracts 2"),
                .target(name: "Adyen Management Contracts 3"),
                .target(name: "Adyen Management Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Management Contracts 1",
            dependencies: [
                .target(name: "Adyen Management Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Management Contracts 2",
            dependencies: [
                .target(name: "Adyen Management Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Management Contracts 3",
            dependencies: [
                .target(name: "Adyen Management Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Management Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Decimal", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Open Banking",
            dependencies: [
                .target(name: "Adyen Open Banking Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Open Banking Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen POS Mobile",
            dependencies: [
                .target(name: "Adyen POS Mobile Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen POS Mobile Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Payment",
            dependencies: [
                .target(name: "Adyen Payment Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Payment Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Payments App",
            dependencies: [
                .target(name: "Adyen Payments App Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Payments App Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Email", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Payout",
            dependencies: [
                .target(name: "Adyen Payout Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Payout Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Platforms Account",
            dependencies: [
                .target(name: "Adyen Platforms Account Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Platforms Account Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Platforms Fund",
            dependencies: [
                .target(name: "Adyen Platforms Fund Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Platforms Fund Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Platforms Notification",
            dependencies: [
                .target(name: "Adyen Platforms Notification Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Platforms Notification Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Platforms Onboarding",
            dependencies: [
                .target(name: "Adyen Platforms Onboarding Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Platforms Onboarding Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Raise Disputes",
            dependencies: [
                .target(name: "Adyen Raise Disputes Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Raise Disputes Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Recurring",
            dependencies: [
                .target(name: "Adyen Recurring Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Recurring Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Session Authentication",
            dependencies: [
                .target(name: "Adyen Session Authentication Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Session Authentication Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Soft POS",
            dependencies: [
                .target(name: "Adyen Soft POS Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Soft POS Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Stored Value",
            dependencies: [
                .target(name: "Adyen Stored Value Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Stored Value Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Terminal Management",
            dependencies: [
                .target(name: "Adyen Terminal Management Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Terminal Management Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Test Cards",
            dependencies: [
                .target(name: "Adyen Test Cards Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Test Cards Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Transfers",
            dependencies: [
                .target(name: "Adyen Transfers Types"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Transfers Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Accounting",
            dependencies: [
                .target(name: "Adyen Webhooks Accounting Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Accounting Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Authentication",
            dependencies: [
                .target(name: "Adyen Webhooks Authentication Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Authentication Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Balance",
            dependencies: [
                .target(name: "Adyen Webhooks Balance Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Balance Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Capital",
            dependencies: [
                .target(name: "Adyen Webhooks Capital Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Capital Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Configuration",
            dependencies: [
                .target(name: "Adyen Webhooks Configuration Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Configuration Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Disputes",
            dependencies: [
                .target(name: "Adyen Webhooks Disputes Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Disputes Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Forward",
            dependencies: [
                .target(name: "Adyen Webhooks Forward Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Forward Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Managed Risk",
            dependencies: [
                .target(name: "Adyen Webhooks Managed Risk Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Managed Risk Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Management",
            dependencies: [
                .target(name: "Adyen Webhooks Management Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Management Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Negative Balance",
            dependencies: [
                .target(name: "Adyen Webhooks Negative Balance Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Negative Balance Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Payments",
            dependencies: [
                .target(name: "Adyen Webhooks Payments Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Payments Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Platforms",
            dependencies: [
                .target(name: "Adyen Webhooks Platforms Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Platforms Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Relayed Authorisation",
            dependencies: [
                .target(name: "Adyen Webhooks Relayed Authorisation Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Relayed Authorisation Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Reports",
            dependencies: [
                .target(name: "Adyen Webhooks Reports Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Reports Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Standard",
            dependencies: [
                .target(name: "Adyen Webhooks Standard Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Standard Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Tokenization",
            dependencies: [
                .target(name: "Adyen Webhooks Tokenization Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Tokenization Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Transactions",
            dependencies: [
                .target(name: "Adyen Webhooks Transactions Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Transactions Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Transfers",
            dependencies: [
                .target(name: "Adyen Webhooks Transfers Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Adyen Webhooks Transfers Types",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Adyen HTTP Client",
            dependencies: [
                .target(name: "Adyen"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Adyen Test Support",
            dependencies: [
                .target(name: "Adyen A2A"),
                .target(name: "Adyen Balance Control"),
                .target(name: "Adyen Bin Lookup"),
                .target(name: "Adyen Capital"),
                .target(name: "Adyen Checkout"),
                .target(name: "Adyen Cloud Device"),
                .target(name: "Adyen Configuration"),
                .target(name: "Adyen Data Protection"),
                .target(name: "Adyen Devices"),
                .target(name: "Adyen Disputes"),
                .target(name: "Adyen Document Collector"),
                .target(name: "Adyen Foreign Exchange"),
                .target(name: "Adyen Legal Entity"),
                .target(name: "Adyen Management"),
                .target(name: "Adyen Open Banking"),
                .target(name: "Adyen POS Mobile"),
                .target(name: "Adyen Payment"),
                .target(name: "Adyen Payments App"),
                .target(name: "Adyen Payout"),
                .target(name: "Adyen Platforms Account"),
                .target(name: "Adyen Platforms Fund"),
                .target(name: "Adyen Platforms Notification"),
                .target(name: "Adyen Platforms Onboarding"),
                .target(name: "Adyen Raise Disputes"),
                .target(name: "Adyen Recurring"),
                .target(name: "Adyen Session Authentication"),
                .target(name: "Adyen Soft POS"),
                .target(name: "Adyen Stored Value"),
                .target(name: "Adyen Terminal Management"),
                .target(name: "Adyen Test Cards"),
                .target(name: "Adyen Transfers"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
            ]
        ),
        .executableTarget(
            name: "Adyen Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Adyen Tests",
            dependencies: [
                .target(name: "Adyen"),
                .target(name: "Adyen A2A"),
                .target(name: "Adyen Balance Control"),
                .target(name: "Adyen Bin Lookup"),
                .target(name: "Adyen Checkout"),
                .target(name: "Adyen Cloud Device"),
                .target(name: "Adyen Configuration"),
                .target(name: "Adyen Devices"),
                .target(name: "Adyen Disputes"),
                .target(name: "Adyen Document Collector"),
                .target(name: "Adyen Foreign Exchange"),
                .target(name: "Adyen Legal Entity"),
                .target(name: "Adyen Management"),
                .target(name: "Adyen Open Banking"),
                .target(name: "Adyen POS Mobile"),
                .target(name: "Adyen Payment"),
                .target(name: "Adyen Payout"),
                .target(name: "Adyen Platforms Account"),
                .target(name: "Adyen Platforms Fund"),
                .target(name: "Adyen Platforms Notification"),
                .target(name: "Adyen Platforms Onboarding"),
                .target(name: "Adyen Recurring"),
                .target(name: "Adyen Session Authentication"),
                .target(name: "Adyen Soft POS"),
                .target(name: "Adyen Terminal Management"),
                .target(name: "Adyen Transfers"),
                .target(name: "Adyen Webhooks Accounting"),
                .target(name: "Adyen Webhooks Authentication"),
                .target(name: "Adyen Webhooks Balance"),
                .target(name: "Adyen Webhooks Configuration"),
                .target(name: "Adyen Webhooks Forward"),
                .target(name: "Adyen Webhooks Managed Risk"),
                .target(name: "Adyen Webhooks Management"),
                .target(name: "Adyen Webhooks Negative Balance"),
                .target(name: "Adyen Webhooks Payments"),
                .target(name: "Adyen Webhooks Platforms"),
                .target(name: "Adyen Webhooks Relayed Authorisation"),
                .target(name: "Adyen Webhooks Reports"),
                .target(name: "Adyen Webhooks Standard"),
                .target(name: "Adyen Webhooks Tokenization"),
                .target(name: "Adyen Webhooks Transactions"),
                .target(name: "Adyen Webhooks Transfers"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .testTarget(
            name: "Adyen HTTP Client Tests",
            dependencies: [
                .target(name: "Adyen Checkout"),
                .target(name: "Adyen HTTP Client"),
                .target(name: "Adyen POS Mobile"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .testTarget(
            name: "Adyen Test Support Tests",
            dependencies: [
                .target(name: "Adyen Management"),
                .target(name: "Adyen Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
