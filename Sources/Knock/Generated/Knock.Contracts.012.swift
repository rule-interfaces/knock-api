import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Types

extension KnockContracts.API.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preferences: Preferences.Interface, Sendable {
        public protocol Interface {
            var channelTypes: KnockContracts.API.V1.Users.Preferences.ChannelTypes { get }
            var workflows: KnockContracts.API.V1.Users.Preferences.Workflows { get }
            var categories: KnockContracts.API.V1.Users.Preferences.Categories { get }
            func list(userId: String) async throws(Knock.Failure) -> [Knock.PreferenceSet]
            func get(userId: String, id: String, _ query: KnockContracts.API.V1.Users.Preferences.Request.GetQuery) async throws(Knock.Failure) -> Knock.PreferenceSet
            func update(userId: String, id: String, _ request: KnockContracts.API.V1.Users.Preferences.Request.Update) async throws(Knock.Failure) -> Knock.PreferenceSet
            func delete(userId: String, id: String) async throws(Knock.Failure)
        }
    }
}

extension KnockContracts.API.V1.Users.Preferences: HTTP.Interface {}

extension KnockContracts.API.V1.Users.Preferences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "preferences"
    }
}

extension KnockContracts.API.V1.Users.Preferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "preferences"
        \.id
        HTTP.Query.form(KnockContracts.API.V1.Users.Preferences.Request.GetQuery.self)
    }
}

extension KnockContracts.API.V1.Users.Preferences.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "preferences"
        \.id
        HTTP.Body.json(KnockContracts.API.V1.Users.Preferences.Request.Update.self)
    }
}

extension KnockContracts.API.V1.Users.Preferences.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "preferences"
        \.id
    }
}

extension KnockContracts.API.V1.Users.Preferences {
    public enum Request {}
}

extension KnockContracts.API.V1.Users.Preferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var tenant: String?

        public init(tenant: String? = nil) {
            self.tenant = tenant
        }
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("__persistence_strategy__")
        public var persistenceStrategy: KnockContracts.API.V1.Users.Preferences.Request.Update.PersistenceStrategy?
        public var categories: KnockContracts.API.V1.Users.Preferences.Request.Update.Categories?
        public var channelTypes: KnockContracts.API.V1.Users.Preferences.Request.Update.ChannelTypes?
        public var channels: KnockContracts.API.V1.Users.Preferences.Request.Update.Channels?
        public var commercialSubscribed: KnockContracts.API.V1.Users.Preferences.Request.Update.CommercialSubscribed?
        public var workflows: KnockContracts.API.V1.Users.Preferences.Request.Update.Workflows?

        public init(
            persistenceStrategy: KnockContracts.API.V1.Users.Preferences.Request.Update.PersistenceStrategy? = nil,
            categories: KnockContracts.API.V1.Users.Preferences.Request.Update.Categories? = nil,
            channelTypes: KnockContracts.API.V1.Users.Preferences.Request.Update.ChannelTypes? = nil,
            channels: KnockContracts.API.V1.Users.Preferences.Request.Update.Channels? = nil,
            commercialSubscribed: KnockContracts.API.V1.Users.Preferences.Request.Update.CommercialSubscribed? = nil,
            workflows: KnockContracts.API.V1.Users.Preferences.Request.Update.Workflows? = nil
        ) {
            self.persistenceStrategy = persistenceStrategy
            self.categories = categories
            self.channelTypes = channelTypes
            self.channels = channels
            self.commercialSubscribed = commercialSubscribed
            self.workflows = workflows
        }
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request.Update.PersistenceStrategy {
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

extension KnockContracts.API.V1.Users.Preferences.Request.Update.Categories {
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

extension KnockContracts.API.V1.Users.Preferences.Request.Update.ChannelTypes {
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

extension KnockContracts.API.V1.Users.Preferences.Request.Update.Channels.PreferenceSetChannels {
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

extension KnockContracts.API.V1.Users.Preferences.Request.Update.Channels {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .preferenceSetChannels(try JSON.Dictionary(KnockContracts.API.V1.Users.Preferences.Request.Update.Channels.PreferenceSetChannels.coder).parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceSetChannels(let value): try JSON.Dictionary(KnockContracts.API.V1.Users.Preferences.Request.Update.Channels.PreferenceSetChannels.coder).json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request.Update.Channels {
    public enum PreferenceSetChannels: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetChannelSetting(Knock.PreferenceSetChannelSetting)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request.Update.CommercialSubscribed {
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

extension KnockContracts.API.V1.Users.Preferences.Request.Update.Workflows {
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

extension KnockContracts.API.V1.Users.Preferences.Request.Update {
    public enum PersistenceStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case replace
        case other(String)
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request.Update {
    public enum Categories: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetRequestCategories([String: Knock.PreferenceSetWorkflowCategorySetting])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request.Update {
    public enum ChannelTypes: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetChannelTypes(Knock.PreferenceSetChannelTypes)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request.Update {
    public enum Channels: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetChannels([String: KnockContracts.API.V1.Users.Preferences.Request.Update.Channels.PreferenceSetChannels])
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request.Update {
    public enum CommercialSubscribed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case preferenceSetCommercialSubscribedSetting(Knock.PreferenceSetCommercialSubscribedSetting)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension KnockContracts.API.V1.Users.Preferences.Request.Update {
    public enum Workflows: Hashable, Sendable, JSON.Coded {
        indirect case preferenceSetRequestWorkflows([String: Knock.PreferenceSetWorkflowCategorySetting])
        indirect case any(JSON)
        case other(JSON)
    }
}
