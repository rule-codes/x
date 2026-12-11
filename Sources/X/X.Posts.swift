public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            func create(_ post: X.Post.Create) async throws(X.Failure) -> X.Data<X.Post>

            func list(_ page: X.Post.Page) async throws(X.Failure) -> X.List<X.Post>
        }
    }
}

extension X.Posts: HTTP.Interface {}
