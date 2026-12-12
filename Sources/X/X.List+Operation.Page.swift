public import Operation
public import Operation_Walk

extension X.List: Operation.Page where Item == X.Post {
    public var elements: [X.Post] { data }

    public func next(after page: X.Post.Page) -> X.Post.Page? {
        guard let next = meta?.next else { return nil }
        var following = page
        following.cursor = next
        return following
    }
}
