public import Adyen

extension Adyen.Platforms {
    public enum Notification {}
}

extension Adyen.Platforms.Notification {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Platforms.Notification {
    public static var host: Adyen.Host { .accountHolders }
}
