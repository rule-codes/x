public import JSON

extension X.Upload {
    @frozen public enum Category: String, Hashable, Sendable, CaseIterable {
        case image = "tweet_image"
        case gif = "tweet_gif"
        case video = "tweet_video"
        case amplify = "amplify_video"
        case subtitles
    }
}

extension X.Upload.Category: JSON.Coded {}
