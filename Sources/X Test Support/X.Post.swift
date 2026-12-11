public import X

extension X.Post {
    public static func invented(_ number: Cardinal) -> Self {
        Self(id: X.Post.ID("\(number)"), text: "Post \(number)", attachments: X.Post.Attachments(keys: [X.Upload.Key("7_\(number)")]))
    }
}
