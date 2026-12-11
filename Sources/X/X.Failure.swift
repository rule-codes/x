public import IETF_RFC_9110

extension X {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(X.Error, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
