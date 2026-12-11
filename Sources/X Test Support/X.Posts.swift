import IETF_RFC_9110
public import X

extension X.Posts {
    public static func holding(_ posts: [X.Post], of user: X.User.ID) -> Self {
        Self(
            create: { input throws(X.Failure) in
                guard !input.post.text.isEmpty || input.post.media != nil else {
                    throw .refused(X.Error(title: "Invalid Request", detail: "text"), .badRequest)
                }
                let keys = input.post.media?.ids.map { X.Upload.Key("7_" + $0.description) } ?? []
                return X.Data(
                    data: X.Post(id: X.Post.ID("\(posts.count + 1)"), text: input.post.text, attachments: keys.isEmpty ? nil : X.Post.Attachments(keys: keys))
                )
            },
            list: { input throws(X.Failure) in
                guard input.page.user == user else { return X.List(data: [], meta: X.Meta(resultCount: 0, next: nil)) }
                let start = input.page.cursor.flatMap { Int($0.description) } ?? 0
                let count = Int(clamping: input.page.count ?? 10)
                let page = Array(posts.dropFirst(start).prefix(count))
                let next = start + count < posts.count ? X.Cursor("\(start + count)") : nil
                return X.List(data: page, meta: X.Meta(resultCount: Cardinal(UInt(page.count)), next: next))
            }
        )
    }
}
