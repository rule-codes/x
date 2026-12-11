public import JSON

extension X.Upload.Processing {
    @frozen public enum State: String, Hashable, Sendable, CaseIterable {
        case pending
        case progressing = "in_progress"
        case failed
        case succeeded
    }
}

extension X.Upload.Processing.State: JSON.Coded {}
