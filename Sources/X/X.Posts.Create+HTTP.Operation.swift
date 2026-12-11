public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension X.Posts.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "2/tweets"
        HTTP.Body.json(X.Post.Create.self)
    }
}
