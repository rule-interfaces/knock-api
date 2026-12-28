public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppFeedItem: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var activities: [Knock.Activity]
        public var actors: [Knock.Recipient]
        public var blocks: [Knock.InAppFeedItem.Blocks]
        public var id: String
        public var insertedAt: String
        public var source: Knock.InAppFeedItem.Source
        public var totalActivities: Int64
        public var totalActors: Int64
        public var updatedAt: String
        public var archivedAt: String?
        public var clickedAt: String?
        public var data: JSON?
        public var interactedAt: String?
        public var linkClickedAt: String?
        public var readAt: String?
        public var seenAt: String?
        public var tenant: String?

        public init(
            typename: String,
            activities: [Knock.Activity],
            actors: [Knock.Recipient],
            blocks: [Knock.InAppFeedItem.Blocks],
            id: String,
            insertedAt: String,
            source: Knock.InAppFeedItem.Source,
            totalActivities: Int64,
            totalActors: Int64,
            updatedAt: String,
            archivedAt: String? = nil,
            clickedAt: String? = nil,
            data: JSON? = nil,
            interactedAt: String? = nil,
            linkClickedAt: String? = nil,
            readAt: String? = nil,
            seenAt: String? = nil,
            tenant: String? = nil
        ) {
            self.typename = typename
            self.activities = activities
            self.actors = actors
            self.blocks = blocks
            self.id = id
            self.insertedAt = insertedAt
            self.source = source
            self.totalActivities = totalActivities
            self.totalActors = totalActors
            self.updatedAt = updatedAt
            self.archivedAt = archivedAt
            self.clickedAt = clickedAt
            self.data = data
            self.interactedAt = interactedAt
            self.linkClickedAt = linkClickedAt
            self.readAt = readAt
            self.seenAt = seenAt
            self.tenant = tenant
        }
    }
}

extension Knock.InAppFeedItem.Blocks {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("button_set") { return .messageInAppFeedButtonSetBlock(try Knock.MessageInAppFeedButtonSetBlock.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["type", "name", "rendered", "content"]) { return .messageInAppFeedContentBlock(try Knock.MessageInAppFeedContentBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageInAppFeedContentBlock(let value): try Knock.MessageInAppFeedContentBlock.coder.json(value)
                case .messageInAppFeedButtonSetBlock(let value): try Knock.MessageInAppFeedButtonSetBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.InAppFeedItem {
    public enum Blocks: Hashable, Sendable, JSON.Coded {
        indirect case messageInAppFeedContentBlock(Knock.MessageInAppFeedContentBlock)
        indirect case messageInAppFeedButtonSetBlock(Knock.MessageInAppFeedButtonSetBlock)
        case other(JSON)
    }
}

extension Knock.InAppFeedItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var categories: [String]
        public var key: String
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(typename: String, categories: [String], key: String, versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.typename = typename
            self.categories = categories
            self.key = key
            self.versionId = versionId
        }
    }
}
