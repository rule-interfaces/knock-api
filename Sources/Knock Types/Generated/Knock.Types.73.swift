public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var channelData: Knock.TenantRequest.ChannelData?
        public var name: String?
        public var preferences: Knock.TenantRequest.Preferences?
        public var settings: Knock.TenantRequest.Settings?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            channelData: Knock.TenantRequest.ChannelData? = nil,
            name: String? = nil,
            preferences: Knock.TenantRequest.Preferences? = nil,
            settings: Knock.TenantRequest.Settings? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.channelData = channelData
            self.name = name
            self.preferences = preferences
            self.settings = settings
            self.additional = additional
        }
    }
}

extension Knock.TenantRequest.ChannelData.InlineChannelDataRequest {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.has(json, ["tokens"]) { return .pushChannelDataTokensOnly(try Knock.PushChannelDataTokensOnly.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["devices"]) {
                    do throws(JSON.Error) {
                        return .pushChannelDataDevicesOnly(try Knock.PushChannelDataDevicesOnly.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.has(json, ["target_arns"]) { return .awssnsPushChannelDataTargetArnsOnly(try Knock.AWSSNSPushChannelDataTargetARNsOnly.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["devices"]) { return .awssnsPushChannelDataDevicesOnly(try Knock.AWSSNSPushChannelDataDevicesOnly.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["player_ids"]) { return .oneSignalChannelDataPlayerIdsOnly(try Knock.OneSignalChannelDataPlayerIdsOnly.coder.parse(json: json)) }
                if json.isObject && Knock.has(json, ["connections"]) {
                    do throws(JSON.Error) {
                        return .slackChannelData(try Knock.SlackChannelData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.has(json, ["connections"]) {
                    do throws(JSON.Error) {
                        return .msTeamsChannelData(try Knock.MsTeamsChannelData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Knock.has(json, ["connections"]) { return .discordChannelData(try Knock.DiscordChannelData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pushChannelDataTokensOnly(let value): try Knock.PushChannelDataTokensOnly.coder.json(value)
                case .pushChannelDataDevicesOnly(let value): try Knock.PushChannelDataDevicesOnly.coder.json(value)
                case .awssnsPushChannelDataTargetArnsOnly(let value): try Knock.AWSSNSPushChannelDataTargetARNsOnly.coder.json(value)
                case .awssnsPushChannelDataDevicesOnly(let value): try Knock.AWSSNSPushChannelDataDevicesOnly.coder.json(value)
                case .oneSignalChannelDataPlayerIdsOnly(let value): try Knock.OneSignalChannelDataPlayerIdsOnly.coder.json(value)
                case .slackChannelData(let value): try Knock.SlackChannelData.coder.json(value)
                case .msTeamsChannelData(let value): try Knock.MsTeamsChannelData.coder.json(value)
                case .discordChannelData(let value): try Knock.DiscordChannelData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.TenantRequest.ChannelData {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try JSON.coder.parse(json: json)) }
                if json.isObject { return .inlineChannelDataRequest(try JSON.Dictionary(Knock.TenantRequest.ChannelData.InlineChannelDataRequest.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try JSON.coder.json(value)
                case .inlineChannelDataRequest(let value): try JSON.Dictionary(Knock.TenantRequest.ChannelData.InlineChannelDataRequest.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.TenantRequest.ChannelData {
    public enum InlineChannelDataRequest: Hashable, Sendable, JSON.Coded {
        indirect case pushChannelDataTokensOnly(Knock.PushChannelDataTokensOnly)
        indirect case pushChannelDataDevicesOnly(Knock.PushChannelDataDevicesOnly)
        indirect case awssnsPushChannelDataTargetArnsOnly(Knock.AWSSNSPushChannelDataTargetARNsOnly)
        indirect case awssnsPushChannelDataDevicesOnly(Knock.AWSSNSPushChannelDataDevicesOnly)
        indirect case oneSignalChannelDataPlayerIdsOnly(Knock.OneSignalChannelDataPlayerIdsOnly)
        indirect case slackChannelData(Knock.SlackChannelData)
        indirect case msTeamsChannelData(Knock.MsTeamsChannelData)
        indirect case discordChannelData(Knock.DiscordChannelData)
        case other(JSON)
    }
}

extension Knock.TenantRequest.Preferences {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try JSON.coder.parse(json: json)) }
                if json.isObject { return .inlinePreferenceSetRequest(try JSON.Dictionary(Knock.PreferenceSetRequest.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try JSON.coder.json(value)
                case .inlinePreferenceSetRequest(let value): try JSON.Dictionary(Knock.PreferenceSetRequest.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.TenantRequest.Settings.PreferenceSet {
    public static var coder: Knock.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try JSON.coder.parse(json: json)) }
                if json.isObject { return .preferenceSetRequest(try Knock.PreferenceSetRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try JSON.coder.json(value)
                case .preferenceSetRequest(let value): try Knock.PreferenceSetRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.TenantRequest.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branding: Hashable, Sendable, JSON.Coded {
        public var darkIconUrl: String?
        public var darkLogoUrl: String?
        public var darkPrimaryColor: String?
        public var darkPrimaryColorContrast: String?
        public var iconUrl: String?
        public var logoUrl: String?
        public var primaryColor: String?
        public var primaryColorContrast: String?

        public init(
            darkIconUrl: String? = nil,
            darkLogoUrl: String? = nil,
            darkPrimaryColor: String? = nil,
            darkPrimaryColorContrast: String? = nil,
            iconUrl: String? = nil,
            logoUrl: String? = nil,
            primaryColor: String? = nil,
            primaryColorContrast: String? = nil
        ) {
            self.darkIconUrl = darkIconUrl
            self.darkLogoUrl = darkLogoUrl
            self.darkPrimaryColor = darkPrimaryColor
            self.darkPrimaryColorContrast = darkPrimaryColorContrast
            self.iconUrl = iconUrl
            self.logoUrl = logoUrl
            self.primaryColor = primaryColor
            self.primaryColorContrast = primaryColorContrast
        }
    }
}

extension Knock.TenantRequest.Settings {
    public enum PreferenceSet: Hashable, Sendable, JSON.Coded {
        indirect case any(JSON)
        indirect case preferenceSetRequest(Knock.PreferenceSetRequest)
        case other(JSON)
    }
}

extension Knock.TenantRequest {
    public enum ChannelData: Hashable, Sendable, JSON.Coded {
        indirect case any(JSON)
        indirect case inlineChannelDataRequest([String: Knock.TenantRequest.ChannelData.InlineChannelDataRequest])
        case other(JSON)
    }
}

extension Knock.TenantRequest {
    public enum Preferences: Hashable, Sendable, JSON.Coded {
        indirect case any(JSON)
        indirect case inlinePreferenceSetRequest([String: Knock.PreferenceSetRequest])
        case other(JSON)
    }
}

extension Knock.TenantRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var branding: Knock.TenantRequest.Settings.Branding?
        public var preferenceSet: Knock.TenantRequest.Settings.PreferenceSet?

        public init(branding: Knock.TenantRequest.Settings.Branding? = nil, preferenceSet: Knock.TenantRequest.Settings.PreferenceSet? = nil) {
            self.branding = branding
            self.preferenceSet = preferenceSet
        }
    }
}
