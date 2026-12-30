public import Adyen

extension Adyen.Platforms {
    public enum Onboarding {}
}

extension Adyen.Platforms.Onboarding {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Platforms.Onboarding {
    public static var host: Adyen.Host { .accountHolders }
}
