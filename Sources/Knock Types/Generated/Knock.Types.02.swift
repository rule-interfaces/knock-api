public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuidesResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Knock.GuidesResponse.Entries]
        public var guideGroupDisplayLogs: [String: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]
        public var guideGroups: [Knock.GuidesResponse.GuideGroups]
        public var ineligibleGuides: [Knock.GuidesResponse.IneligibleGuides]

        public init(
            entries: [Knock.GuidesResponse.Entries],
            guideGroupDisplayLogs: [String: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>],
            guideGroups: [Knock.GuidesResponse.GuideGroups],
            ineligibleGuides: [Knock.GuidesResponse.IneligibleGuides]
        ) {
            self.entries = entries
            self.guideGroupDisplayLogs = guideGroupDisplayLogs
            self.guideGroups = guideGroups
            self.ineligibleGuides = ineligibleGuides
        }
    }
}

extension Knock.GuidesResponse.Entries.Steps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var linkClickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linkClickedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            seenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.archivedAt = archivedAt
            self.id = id
            self.interactedAt = interactedAt
            self.linkClickedAt = linkClickedAt
            self.readAt = readAt
            self.seenAt = seenAt
        }
    }
}

extension Knock.GuidesResponse.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivationUrlPatterns: Hashable, Sendable, JSON.Coded {
        public var directive: String?
        public var pathname: String?
        public var search: String?

        public init(directive: String? = nil, pathname: String? = nil, search: String? = nil) {
            self.directive = directive
            self.pathname = pathname
            self.search = search
        }
    }
}

extension Knock.GuidesResponse.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivationUrlRules: Hashable, Sendable, JSON.Coded {
        public var argument: String?
        public var directive: String?
        public var `operator`: String?
        public var variable: String?

        public init(argument: String? = nil, directive: String? = nil, operator: String? = nil, variable: String? = nil) {
            self.argument = argument
            self.directive = directive
            self.`operator` = `operator`
            self.variable = variable
        }
    }
}

extension Knock.GuidesResponse.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var content: JSON?
        public var message: Knock.GuidesResponse.Entries.Steps.Message?
        public var ref: String?
        public var schemaKey: String?
        public var schemaSemver: String?
        public var schemaVariantKey: String?

        public init(
            content: JSON? = nil,
            message: Knock.GuidesResponse.Entries.Steps.Message? = nil,
            ref: String? = nil,
            schemaKey: String? = nil,
            schemaSemver: String? = nil,
            schemaVariantKey: String? = nil
        ) {
            self.content = content
            self.message = message
            self.ref = ref
            self.schemaKey = schemaKey
            self.schemaSemver = schemaSemver
            self.schemaVariantKey = schemaVariantKey
        }
    }
}

extension Knock.GuidesResponse.IneligibleGuides.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "guide_not_active": .guideNotActive
            case "marked_as_archived": .markedAsArchived
            case "target_conditions_not_met": .targetConditionsNotMet
            case "not_in_target_audience": .notInTargetAudience
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .guideNotActive: "guide_not_active"
        case .markedAsArchived: "marked_as_archived"
        case .targetConditionsNotMet: "target_conditions_not_met"
        case .notInTargetAudience: "not_in_target_audience"
        case .other(let value): value
        }
    }
}

extension Knock.GuidesResponse.IneligibleGuides {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guideNotActive
        case markedAsArchived
        case targetConditionsNotMet
        case notInTargetAudience
        case other(String)
    }
}

extension Knock.GuidesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String?
        public var activationUrlPatterns: [Knock.GuidesResponse.Entries.ActivationUrlPatterns]?
        public var activationUrlRules: [Knock.GuidesResponse.Entries.ActivationUrlRules]?
        public var active: Bool?
        public var bypassGlobalGroupLimit: Bool?
        public var channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var dashboardUrl: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var key: String?
        public var semver: String?
        public var steps: [Knock.GuidesResponse.Entries.Steps]?
        public var type: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            typename: String? = nil,
            activationUrlPatterns: [Knock.GuidesResponse.Entries.ActivationUrlPatterns]? = nil,
            activationUrlRules: [Knock.GuidesResponse.Entries.ActivationUrlRules]? = nil,
            active: Bool? = nil,
            bypassGlobalGroupLimit: Bool? = nil,
            channelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            dashboardUrl: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            key: String? = nil,
            semver: String? = nil,
            steps: [Knock.GuidesResponse.Entries.Steps]? = nil,
            type: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.typename = typename
            self.activationUrlPatterns = activationUrlPatterns
            self.activationUrlRules = activationUrlRules
            self.active = active
            self.bypassGlobalGroupLimit = bypassGlobalGroupLimit
            self.channelId = channelId
            self.dashboardUrl = dashboardUrl
            self.id = id
            self.insertedAt = insertedAt
            self.key = key
            self.semver = semver
            self.steps = steps
            self.type = type
            self.updatedAt = updatedAt
        }
    }
}

extension Knock.GuidesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideGroups: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String?
        public var displayInterval: Int64?
        public var displaySequence: [String]?
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var key: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            typename: String? = nil,
            displayInterval: Int64? = nil,
            displaySequence: [String]? = nil,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            key: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.typename = typename
            self.displayInterval = displayInterval
            self.displaySequence = displaySequence
            self.insertedAt = insertedAt
            self.key = key
            self.updatedAt = updatedAt
        }
    }
}

extension Knock.GuidesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IneligibleGuides: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var message: String
        public var reason: Knock.GuidesResponse.IneligibleGuides.Reason

        public init(key: String, message: String, reason: Knock.GuidesResponse.IneligibleGuides.Reason) {
            self.key = key
            self.message = message
            self.reason = reason
        }
    }
}
