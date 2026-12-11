import Coder_Macros
import Form
import Form_Macros

extension X.Post.Page {
    @Form
    struct Query: Form.Coded, Hashable, Sendable {
        @Named("start_time")
        var start: String?
        @Named("max_results")
        var count: Cardinal?
        @Named("pagination_token")
        var cursor: X.Cursor?
        @Named("tweet.fields")
        var fields: String?
        var exclude: String?
    }
}
