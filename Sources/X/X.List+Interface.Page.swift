public import Interface
public import Interface_Walk

extension X.List: Interface.Page where Item == X.Post {
    public var elements: [X.Post] { data }

    public func next(after page: X.Post.Page) -> X.Post.Page? {
        guard let next = meta?.next else { return nil }
        var following = page
        following.cursor = next
        return following
    }
}
