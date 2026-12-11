extension X.Post {
    @frozen public struct Page: Hashable, Sendable {
        public var user: X.User.ID
        public var start: String?
        public var count: Cardinal?
        public var cursor: X.Cursor?
        public var fields: String?
        public var exclude: String?

        public init(
            user: X.User.ID,
            start: String? = nil,
            count: Cardinal? = nil,
            cursor: X.Cursor? = nil,
            fields: String? = "attachments",
            exclude: String? = "replies,retweets"
        ) {
            self.user = user
            self.start = start
            self.count = count
            self.cursor = cursor
            self.fields = fields
            self.exclude = exclude
        }
    }
}
