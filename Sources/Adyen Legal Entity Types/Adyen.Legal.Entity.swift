public import Adyen

extension Adyen.Legal {
    public enum Entity {}
}

extension Adyen.Legal.Entity {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Legal.Entity {
    public static var host: Adyen.Host { .legalEntity }
}
