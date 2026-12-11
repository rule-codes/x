public import X

extension X.Upload {
    public static func invented(_ id: X.Upload.ID, state: X.Upload.Processing.State) -> Self {
        Self(
            id: id,
            key: X.Upload.Key("7_" + id.description),
            processing: X.Upload.Processing(state: state, after: state == .succeeded ? nil : 5, progress: state == .succeeded ? 100 : .zero, error: nil)
        )
    }
}
