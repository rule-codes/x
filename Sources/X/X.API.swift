public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var tokens: X.Tokens { get }
            var users: X.Users { get }
            var uploads: X.Uploads { get }
            var posts: X.Posts { get }
        }
    }
}

extension X.API: HTTP.Interface {}
