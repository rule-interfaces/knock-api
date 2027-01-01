public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Knock_Management_Contracts_1
public import Knock_Management_Contracts_2

extension KnockManagementContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var broadcasts: KnockManagementContracts1.V1.Broadcasts { get }
            var variables: KnockManagementContracts1.V1.Variables { get }
            var goals: KnockManagementContracts1.V1.Goals { get }
            var workflows: KnockManagementContracts1.V1.Workflows { get }
            var commits: KnockManagementContracts1.V1.Commits { get }
            var sources: KnockManagementContracts1.V1.Sources { get }
            var partials: KnockManagementContracts1.V1.Partials { get }
            var channelProviders: KnockManagementContracts1.V1.ChannelProviders { get }
            var whoami: KnockManagementContracts1.V1.Whoami { get }
            var guideGroups: KnockManagementContracts1.V1.GuideGroups { get }
            var emailLayouts: KnockManagementContracts1.V1.EmailLayouts { get }
            var messageTypes: KnockManagementContracts1.V1.MessageTypes { get }
            var environments: KnockManagementContracts1.V1.Environments { get }
            var assets: KnockManagementContracts1.V1.Assets { get }
            var feedback: KnockManagementContracts1.V1.Feedback { get }
            var templates: KnockManagementContracts1.V1.Templates { get }
            var guides: KnockManagementContracts1.V1.Guides { get }
            var audiences: KnockManagementContracts2.V1.Audiences { get }
            var warehouseSyncs: KnockManagementContracts2.V1.WarehouseSyncs { get }
            var domains: KnockManagementContracts2.V1.Domains { get }
            var headlessAccounts: KnockManagementContracts2.V1.HeadlessAccounts { get }
            var reusableRequests: KnockManagementContracts2.V1.ReusableRequests { get }
            var translations: KnockManagementContracts2.V1.Translations { get }
            var tags: KnockManagementContracts2.V1.Tags { get }
            var schemas: KnockManagementContracts2.V1.Schemas { get }
            var channelGroups: KnockManagementContracts2.V1.ChannelGroups { get }
            var channels: KnockManagementContracts2.V1.Channels { get }
            var apiKeys: KnockManagementContracts2.V1.ApiKeys { get }
            var members: KnockManagementContracts2.V1.Members { get }
            var apiLogs: KnockManagementContracts2.V1.ApiLogs { get }
            var webhooks: KnockManagementContracts2.V1.Webhooks { get }
            var warehouses: KnockManagementContracts2.V1.Warehouses { get }
            var preferenceCenter: KnockManagementContracts2.V1.PreferenceCenter { get }
            var billing: KnockManagementContracts2.V1.Billing { get }
            var branches: KnockManagementContracts2.V1.Branches { get }
            var preferenceCategories: KnockManagementContracts2.V1.PreferenceCategories { get }
            var auditLogs: KnockManagementContracts2.V1.AuditLogs { get }
            var analytics: KnockManagementContracts2.V1.Analytics { get }
            var sourceProviders: KnockManagementContracts2.V1.SourceProviders { get }
            var signingKeys: KnockManagementContracts2.V1.SigningKeys { get }
        }
    }
}

extension KnockManagementContracts.API.V1: HTTP.Interface {}

extension KnockManagementContracts.API.V1 {
    public typealias Broadcasts = KnockManagementContracts1.V1.Broadcasts
}

extension KnockManagementContracts.API.V1 {
    public typealias Variables = KnockManagementContracts1.V1.Variables
}

extension KnockManagementContracts.API.V1 {
    public typealias Goals = KnockManagementContracts1.V1.Goals
}

extension KnockManagementContracts.API.V1 {
    public typealias Workflows = KnockManagementContracts1.V1.Workflows
}

extension KnockManagementContracts.API.V1 {
    public typealias Commits = KnockManagementContracts1.V1.Commits
}

extension KnockManagementContracts.API.V1 {
    public typealias Sources = KnockManagementContracts1.V1.Sources
}

extension KnockManagementContracts.API.V1 {
    public typealias Partials = KnockManagementContracts1.V1.Partials
}

extension KnockManagementContracts.API.V1 {
    public typealias ChannelProviders = KnockManagementContracts1.V1.ChannelProviders
}

extension KnockManagementContracts.API.V1 {
    public typealias Whoami = KnockManagementContracts1.V1.Whoami
}

extension KnockManagementContracts.API.V1 {
    public typealias GuideGroups = KnockManagementContracts1.V1.GuideGroups
}

extension KnockManagementContracts.API.V1 {
    public typealias EmailLayouts = KnockManagementContracts1.V1.EmailLayouts
}

extension KnockManagementContracts.API.V1 {
    public typealias MessageTypes = KnockManagementContracts1.V1.MessageTypes
}

extension KnockManagementContracts.API.V1 {
    public typealias Environments = KnockManagementContracts1.V1.Environments
}

extension KnockManagementContracts.API.V1 {
    public typealias Assets = KnockManagementContracts1.V1.Assets
}

extension KnockManagementContracts.API.V1 {
    public typealias Feedback = KnockManagementContracts1.V1.Feedback
}

extension KnockManagementContracts.API.V1 {
    public typealias Templates = KnockManagementContracts1.V1.Templates
}

extension KnockManagementContracts.API.V1 {
    public typealias Guides = KnockManagementContracts1.V1.Guides
}

extension KnockManagementContracts.API.V1 {
    public typealias Audiences = KnockManagementContracts2.V1.Audiences
}

extension KnockManagementContracts.API.V1 {
    public typealias WarehouseSyncs = KnockManagementContracts2.V1.WarehouseSyncs
}

extension KnockManagementContracts.API.V1 {
    public typealias Domains = KnockManagementContracts2.V1.Domains
}

extension KnockManagementContracts.API.V1 {
    public typealias HeadlessAccounts = KnockManagementContracts2.V1.HeadlessAccounts
}

extension KnockManagementContracts.API.V1 {
    public typealias ReusableRequests = KnockManagementContracts2.V1.ReusableRequests
}

extension KnockManagementContracts.API.V1 {
    public typealias Translations = KnockManagementContracts2.V1.Translations
}

extension KnockManagementContracts.API.V1 {
    public typealias Tags = KnockManagementContracts2.V1.Tags
}

extension KnockManagementContracts.API.V1 {
    public typealias Schemas = KnockManagementContracts2.V1.Schemas
}

extension KnockManagementContracts.API.V1 {
    public typealias ChannelGroups = KnockManagementContracts2.V1.ChannelGroups
}

extension KnockManagementContracts.API.V1 {
    public typealias Channels = KnockManagementContracts2.V1.Channels
}

extension KnockManagementContracts.API.V1 {
    public typealias ApiKeys = KnockManagementContracts2.V1.ApiKeys
}

extension KnockManagementContracts.API.V1 {
    public typealias Members = KnockManagementContracts2.V1.Members
}

extension KnockManagementContracts.API.V1 {
    public typealias ApiLogs = KnockManagementContracts2.V1.ApiLogs
}

extension KnockManagementContracts.API.V1 {
    public typealias Webhooks = KnockManagementContracts2.V1.Webhooks
}

extension KnockManagementContracts.API.V1 {
    public typealias Warehouses = KnockManagementContracts2.V1.Warehouses
}

extension KnockManagementContracts.API.V1 {
    public typealias PreferenceCenter = KnockManagementContracts2.V1.PreferenceCenter
}

extension KnockManagementContracts.API.V1 {
    public typealias Billing = KnockManagementContracts2.V1.Billing
}

extension KnockManagementContracts.API.V1 {
    public typealias Branches = KnockManagementContracts2.V1.Branches
}

extension KnockManagementContracts.API.V1 {
    public typealias PreferenceCategories = KnockManagementContracts2.V1.PreferenceCategories
}

extension KnockManagementContracts.API.V1 {
    public typealias AuditLogs = KnockManagementContracts2.V1.AuditLogs
}

extension KnockManagementContracts.API.V1 {
    public typealias Analytics = KnockManagementContracts2.V1.Analytics
}

extension KnockManagementContracts.API.V1 {
    public typealias SourceProviders = KnockManagementContracts2.V1.SourceProviders
}

extension KnockManagementContracts.API.V1 {
    public typealias SigningKeys = KnockManagementContracts2.V1.SigningKeys
}
