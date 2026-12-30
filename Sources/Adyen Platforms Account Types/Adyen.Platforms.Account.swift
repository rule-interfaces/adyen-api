public import Adyen

extension Adyen.Platforms {
    public enum Account {}
}

extension Adyen.Platforms.Account {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Platforms.Account {
    public static var host: Adyen.Host { .accountHolders }
}
