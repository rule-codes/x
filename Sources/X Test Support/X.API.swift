public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
public import X

extension X.API {
    public static func holding(_ user: X.User, posts: [X.Post]) -> Self {
        Self(tokens: .holding, users: .holding(user), uploads: .holding, posts: .holding(posts, of: user.id))
    }

    public static func served(_ api: X.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
