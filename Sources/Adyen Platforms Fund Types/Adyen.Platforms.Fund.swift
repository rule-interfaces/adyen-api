public import Adyen

extension Adyen.Platforms {
    public enum Fund {}
}

extension Adyen.Platforms.Fund {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Platforms.Fund {
    public static var host: Adyen.Host { .accountHolders }
}
