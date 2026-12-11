public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension X.Posts.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "2/users"
        X.Post.Page.Target()
    }
}
