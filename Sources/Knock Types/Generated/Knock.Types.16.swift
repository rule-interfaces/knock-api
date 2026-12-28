import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkPreferenceSetRequest: Hashable, Sendable, JSON.Coded {
        @Named("__persistence_strategy__")
        public var persistenceStrategy: Knock.BulkPreferenceSetRequest.PersistenceStrategy?
        public var categories: Knock.BulkPreferenceSetRequest.Categories?
        public var channelTypes: Knock.BulkPreferenceSetRequest.ChannelTypes?
        public var channels: Knock.BulkPreferenceSetRequest.Channels?
        public var commercialSubscribed: Knock.BulkPreferenceSetRequest.CommercialSubscribed?
        public var id: String?
        public var workflows: Knock.BulkPreferenceSetRequest.Workflows?

        public init(
            persistenceStrategy: Knock.BulkPreferenceSetRequest.PersistenceStrategy? = nil,
            categories: Knock.BulkPreferenceSetRequest.Categories? = nil,
            channelTypes: Knock.BulkPreferenceSetRequest.ChannelTypes? = nil,
            channels: Knock.BulkPreferenceSetRequest.Channels? = nil,
            commercialSubscribed: Knock.BulkPreferenceSetRequest.CommercialSubscribed? = nil,
            id: String? = nil,
            workflows: Knock.BulkPreferenceSetRequest.Workflows? = nil
        ) {
            self.persistenceStrategy = persistenceStrategy
            self.categories = categories
            self.channelTypes = channelTypes
            self.channels = channels
            self.commercialSubscribed = commercialSubscribed
            self.id = id
            self.workflows = workflows
        }
    }
}

extension Knock.BulkPreferenceSetRequest.PersistenceStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merge": .merge
            case "replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merge: "merge"
        case .replace: "replace"
        case .other(let value): value
        }
    }
}

extension Knock.BulkPreferenceSetRequest.Categories {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetRequestCategories(try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetRequestCategories(let value): try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.BulkPreferenceSetRequest.ChannelTypes {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetChannelTypes(try Knock.PreferenceSetChannelTypes.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetChannelTypes(let value): try Knock.PreferenceSetChannelTypes.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.BulkPreferenceSetRequest.Channels.PreferenceSetChannels {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetChannelSetting(try Knock.PreferenceSetChannelSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetChannelSetting(let value): try Knock.PreferenceSetChannelSetting.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.BulkPreferenceSetRequest.Channels {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetChannels(try JSON.Dictionary(Knock.BulkPreferenceSetRequest.Channels.PreferenceSetChannels.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetChannels(let value): try JSON.Dictionary(Knock.BulkPreferenceSetRequest.Channels.PreferenceSetChannels.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.BulkPreferenceSetRequest.Channels {
    public enum PreferenceSetChannels: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelSetting(Knock.PreferenceSetChannelSetting)
        case other(JSON)
    }
}

extension Knock.BulkPreferenceSetRequest.CommercialSubscribed {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["conditions"]) { return .preferenceSetCommercialSubscribedSetting(try Knock.PreferenceSetCommercialSubscribedSetting.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .preferenceSetCommercialSubscribedSetting(let value): try Knock.PreferenceSetCommercialSubscribedSetting.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.BulkPreferenceSetRequest.Workflows {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetRequestWorkflows(try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetRequestWorkflows(let value): try JSON.Dictionary(Knock.PreferenceSetWorkflowCategorySetting.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.BulkPreferenceSetRequest {
    public enum PersistenceStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case replace
        case other(String)
    }
}

extension Knock.BulkPreferenceSetRequest {
    public enum Categories: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetRequestCategories([String: Knock.PreferenceSetWorkflowCategorySetting])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.BulkPreferenceSetRequest {
    public enum ChannelTypes: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetChannelTypes(Knock.PreferenceSetChannelTypes)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.BulkPreferenceSetRequest {
    public enum Channels: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetChannels([String: Knock.BulkPreferenceSetRequest.Channels.PreferenceSetChannels])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.BulkPreferenceSetRequest {
    public enum CommercialSubscribed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetCommercialSubscribedSetting(Knock.PreferenceSetCommercialSubscribedSetting)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension Knock.BulkPreferenceSetRequest {
    public enum Workflows: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetRequestWorkflows([String: Knock.PreferenceSetWorkflowCategorySetting])
        indirect case any(JSON)
        case other(JSON)
    }
}
