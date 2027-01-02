# knock-api

An unofficial interface for the Knock API. Not affiliated with or endorsed by Knock.

Knock's API in Swift, generated from Knock's own OpenAPI descriptions.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/knock-api", branch: "main")`
- `.product(name: "Knock", package: "knock-api")`
- `.product(name: "Knock Management", package: "knock-api")`
- `.product(name: "Knock HTTP Client", package: "knock-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Knock Test Support", package: "knock-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`Knock` calls the API at `api.knock.app` and `Knock.Management` the Management API at `control.knock.app`, each also in the region `eu`. `Knock.client(at:key:user:branch:over:)` with `Knock.origin(in:)` sends an API key, with the user token and the branch where they are given. `Knock.Service.client(at:token:over:)` with `Knock.Service.origin(in:)` sends a service token.

Neither description states a streamed reply. `swift run --traits Generator "Knock Generator" generate --description Tests/Fixtures/api.yml` writes the API again, and with `--description Tests/Fixtures/mapi.yml --profile Tests/Fixtures/profile-management.json --record Tests/Fixtures/record-management.json` the Management API; `coverage` in the place of `generate` lists what is missing.

## Products

- `Knock` (library)
- `Knock Management` (library)
- `Knock HTTP Client` (library)
- `Knock Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Knock

- `Knock.API` (typealias)
- `Knock.Path` (struct)
- `Knock.Path.V1` (struct)
- `Knock.Path.V1.Audience` (struct)
- `Knock.Path.V1.Audience.Members` (struct)
- `Knock.Path.V1.Audiences` (struct)
- `Knock.Path.V1.BulkOperation` (struct)
- `Knock.Path.V1.BulkOperations` (struct)
- `Knock.Path.V1.Channel` (struct)
- `Knock.Path.V1.Channel.Messages` (struct)
- `Knock.Path.V1.Channel.Messages.Action` (struct)
- `Knock.Path.V1.Channel.Messages.Bulk` (struct)
- `Knock.Path.V1.Channels` (struct)
- `Knock.Path.V1.Collection` (struct)
- `Knock.Path.V1.Collection.Bulk` (struct)
- `Knock.Path.V1.Collection.Bulk.Delete` (struct)
- `Knock.Path.V1.Collection.Bulk.Set` (struct)
- `Knock.Path.V1.Collection.Bulk.Subscriptions` (struct)
- `Knock.Path.V1.Collection.Bulk.Subscriptions.Add` (struct)
- `Knock.Path.V1.Collection.Bulk.Subscriptions.Delete` (struct)
- `Knock.Path.V1.Integrations` (struct)
- `Knock.Path.V1.Integrations.Census` (struct)
- `Knock.Path.V1.Integrations.Census.CustomDestination` (struct)
- `Knock.Path.V1.Integrations.Hightouch` (struct)
- `Knock.Path.V1.Integrations.Hightouch.EmbeddedDestination` (struct)
- `Knock.Path.V1.Message` (struct)
- `Knock.Path.V1.Message.Activities` (struct)
- `Knock.Path.V1.Message.Archived` (struct)
- `Knock.Path.V1.Message.Content` (struct)
- `Knock.Path.V1.Message.DeliveryLogs` (struct)
- `Knock.Path.V1.Message.Events` (struct)
- `Knock.Path.V1.Message.Interacted` (struct)
- `Knock.Path.V1.Message.Read` (struct)
- `Knock.Path.V1.Message.Seen` (struct)
- `Knock.Path.V1.Message.Unarchived` (struct)
- `Knock.Path.V1.Message.Unread` (struct)
- `Knock.Path.V1.Message.Unseen` (struct)
- `Knock.Path.V1.Messages` (struct)
- `Knock.Path.V1.Messages.Batch` (struct)
- `Knock.Path.V1.Messages.Batch.Archived` (struct)
- `Knock.Path.V1.Messages.Batch.Content` (struct)
- `Knock.Path.V1.Messages.Batch.Interacted` (struct)
- `Knock.Path.V1.Messages.Batch.Read` (struct)
- `Knock.Path.V1.Messages.Batch.Seen` (struct)
- `Knock.Path.V1.Messages.Batch.Unarchived` (struct)
- `Knock.Path.V1.Messages.Batch.Unread` (struct)
- `Knock.Path.V1.Messages.Batch.Unseen` (struct)
- `Knock.Path.V1.Notify` (struct)
- `Knock.Path.V1.Notify.Cancel` (struct)
- `Knock.Path.V1.Object` (struct)
- `Knock.Path.V1.Object.Channel` (struct)
- `Knock.Path.V1.Object.ChannelData` (struct)
- `Knock.Path.V1.Object.Messages` (struct)
- `Knock.Path.V1.Object.Preference` (struct)
- `Knock.Path.V1.Object.Preference.Categories` (struct)
- `Knock.Path.V1.Object.Preference.Category` (struct)
- `Knock.Path.V1.Object.Preference.ChannelType` (struct)
- `Knock.Path.V1.Object.Preference.ChannelTypes` (struct)
- `Knock.Path.V1.Object.Preference.Workflow` (struct)
- `Knock.Path.V1.Object.Preference.Workflows` (struct)
- `Knock.Path.V1.Object.Preferences` (struct)
- `Knock.Path.V1.Object.Schedules` (struct)
- `Knock.Path.V1.Object.Subscriptions` (struct)
- `Knock.Path.V1.Objects` (struct)
- `Knock.Path.V1.Providers` (struct)
- `Knock.Path.V1.Providers.MsTeams` (struct)
- `Knock.Path.V1.Providers.MsTeams.Item` (struct)
- `Knock.Path.V1.Providers.MsTeams.Item.AuthCheck` (struct)
- `Knock.Path.V1.Providers.MsTeams.Item.Channels` (struct)
- `Knock.Path.V1.Providers.MsTeams.Item.RevokeAccess` (struct)
- `Knock.Path.V1.Providers.MsTeams.Item.Teams` (struct)
- `Knock.Path.V1.Providers.Slack` (struct)
- `Knock.Path.V1.Providers.Slack.Item` (struct)
- `Knock.Path.V1.Providers.Slack.Item.AuthCheck` (struct)
- `Knock.Path.V1.Providers.Slack.Item.Channels` (struct)
- `Knock.Path.V1.Providers.Slack.Item.RevokeAccess` (struct)
- `Knock.Path.V1.Schedules` (struct)
- `Knock.Path.V1.Schedules.Bulk` (struct)
- `Knock.Path.V1.Schedules.Bulk.Create` (struct)
- `Knock.Path.V1.Tenant` (struct)
- `Knock.Path.V1.Tenants` (struct)
- `Knock.Path.V1.Tenants.Bulk` (struct)
- `Knock.Path.V1.Tenants.Bulk.Delete` (struct)
- `Knock.Path.V1.Tenants.Bulk.Set` (struct)
- `Knock.Path.V1.User` (struct)
- `Knock.Path.V1.User.ChannelData` (struct)
- `Knock.Path.V1.User.ChannelData.Item` (struct)
- `Knock.Path.V1.User.Feed` (struct)
- `Knock.Path.V1.User.Feed.Settings` (struct)
- `Knock.Path.V1.User.Feeds` (struct)
- `Knock.Path.V1.User.Guides` (struct)
- `Knock.Path.V1.User.Guides.Engagements` (struct)
- `Knock.Path.V1.User.Guides.Engagements.Reset` (struct)
- `Knock.Path.V1.User.Guides.Item` (struct)
- `Knock.Path.V1.User.Guides.Message` (struct)
- `Knock.Path.V1.User.Guides.Message.Archived` (struct)
- `Knock.Path.V1.User.Guides.Message.Interacted` (struct)
- `Knock.Path.V1.User.Guides.Message.Seen` (struct)
- `Knock.Path.V1.User.Guides.Messages` (struct)
- `Knock.Path.V1.User.Guides.Messages.Archived` (struct)
- `Knock.Path.V1.User.Guides.Messages.Interacted` (struct)
- `Knock.Path.V1.User.Guides.Messages.Seen` (struct)
- `Knock.Path.V1.User.Messages` (struct)
- `Knock.Path.V1.User.Preference` (struct)
- `Knock.Path.V1.User.Preference.Categories` (struct)
- `Knock.Path.V1.User.Preference.Category` (struct)
- `Knock.Path.V1.User.Preference.ChannelType` (struct)
- `Knock.Path.V1.User.Preference.ChannelTypes` (struct)
- `Knock.Path.V1.User.Preference.Workflow` (struct)
- `Knock.Path.V1.User.Preference.Workflows` (struct)
- `Knock.Path.V1.User.PreferenceCenter` (struct)
- `Knock.Path.V1.User.PreferenceCenter.Config` (struct)
- `Knock.Path.V1.User.PreferenceCenter.SignedUrl` (struct)
- `Knock.Path.V1.User.Preferences` (struct)
- `Knock.Path.V1.User.Schedules` (struct)
- `Knock.Path.V1.User.Subscriptions` (struct)
- `Knock.Path.V1.Users` (struct)
- `Knock.Path.V1.Users.Bulk` (struct)
- `Knock.Path.V1.Users.Bulk.Delete` (struct)
- `Knock.Path.V1.Users.Bulk.Identify` (struct)
- `Knock.Path.V1.Users.Bulk.Preferences` (struct)
- `Knock.Path.V1.Workflow` (struct)
- `Knock.Path.V1.WorkflowRecipientRun` (struct)
- `Knock.Path.V1.WorkflowRecipientRuns` (struct)
- `Knock.Path.V1.Workflows` (struct)
- `KnockContracts` (enum)
- `KnockContracts.API` (struct)
- `KnockContracts.API.Interface` (protocol)
- `KnockContracts.API.V1` (struct)
- `KnockContracts.API.V1.Audiences` (struct)
- `KnockContracts.API.V1.Audiences.Interface` (protocol)
- `KnockContracts.API.V1.Audiences.Members` (struct)
- `KnockContracts.API.V1.Audiences.Members.Interface` (protocol)
- `KnockContracts.API.V1.Audiences.Members.Request` (enum)
- `KnockContracts.API.V1.Audiences.Members.Request.Add` (struct)
- `KnockContracts.API.V1.Audiences.Members.Request.AddQuery` (struct)
- `KnockContracts.API.V1.Audiences.Members.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Audiences.Members.Request.Remove` (struct)
- `KnockContracts.API.V1.BulkOperations` (struct)
- `KnockContracts.API.V1.BulkOperations.Interface` (protocol)
- `KnockContracts.API.V1.Channels` (struct)
- `KnockContracts.API.V1.Channels.Interface` (protocol)
- `KnockContracts.API.V1.Channels.Messages` (struct)
- `KnockContracts.API.V1.Channels.Messages.Bulk` (struct)
- `KnockContracts.API.V1.Channels.Messages.Bulk.Interface` (protocol)
- `KnockContracts.API.V1.Channels.Messages.Bulk.Request` (enum)
- `KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update` (struct)
- `KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.Archived` (enum)
- `KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.DeliveryStatus` (enum)
- `KnockContracts.API.V1.Channels.Messages.Bulk.Request.Update.EngagementStatus` (enum)
- `KnockContracts.API.V1.Channels.Messages.Interface` (protocol)
- `KnockContracts.API.V1.Integrations` (struct)
- `KnockContracts.API.V1.Integrations.Census` (struct)
- `KnockContracts.API.V1.Integrations.Census.CustomDestination` (struct)
- `KnockContracts.API.V1.Integrations.Census.CustomDestination.Interface` (protocol)
- `KnockContracts.API.V1.Integrations.Census.CustomDestination.Reply` (enum)
- `KnockContracts.API.V1.Integrations.Census.CustomDestination.Reply.Create` (struct)
- `KnockContracts.API.V1.Integrations.Census.CustomDestination.Request` (enum)
- `KnockContracts.API.V1.Integrations.Census.CustomDestination.Request.Create` (struct)
- `KnockContracts.API.V1.Integrations.Census.Interface` (protocol)
- `KnockContracts.API.V1.Integrations.Hightouch` (struct)
- `KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination` (struct)
- `KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Interface` (protocol)
- `KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Reply` (enum)
- `KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Reply.Create` (struct)
- `KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Request` (enum)
- `KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination.Request.Create` (struct)
- `KnockContracts.API.V1.Integrations.Hightouch.Interface` (protocol)
- `KnockContracts.API.V1.Integrations.Interface` (protocol)
- `KnockContracts.API.V1.Interface` (protocol)
- `KnockContracts.API.V1.Messages` (struct)
- `KnockContracts.API.V1.Messages.Activities` (struct)
- `KnockContracts.API.V1.Messages.Activities.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Activities.Request` (enum)
- `KnockContracts.API.V1.Messages.Activities.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Messages.Archived` (struct)
- `KnockContracts.API.V1.Messages.Archived.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Archived.Reply` (enum)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete.Channel` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Archived.Reply.Delete.Status` (enum)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Archived.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Batch` (struct)
- `KnockContracts.API.V1.Messages.Batch.Archived` (struct)
- `KnockContracts.API.V1.Messages.Batch.Archived.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply` (enum)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Archived.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Batch.Archived.Request` (enum)
- `KnockContracts.API.V1.Messages.Batch.Archived.Request.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Content` (struct)
- `KnockContracts.API.V1.Messages.Batch.Content.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Content.Request` (enum)
- `KnockContracts.API.V1.Messages.Batch.Content.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Messages.Batch.Interacted` (struct)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply` (enum)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Request` (enum)
- `KnockContracts.API.V1.Messages.Batch.Interacted.Request.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Read` (struct)
- `KnockContracts.API.V1.Messages.Batch.Read.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply` (enum)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Read.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Batch.Read.Request` (enum)
- `KnockContracts.API.V1.Messages.Batch.Read.Request.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Seen` (struct)
- `KnockContracts.API.V1.Messages.Batch.Seen.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply` (enum)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Seen.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Batch.Seen.Request` (enum)
- `KnockContracts.API.V1.Messages.Batch.Seen.Request.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unarchived` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Request` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unarchived.Request.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unread` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unread.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unread.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unread.Request` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unread.Request.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unseen` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Request` (enum)
- `KnockContracts.API.V1.Messages.Batch.Unseen.Request.Mark` (struct)
- `KnockContracts.API.V1.Messages.Content` (struct)
- `KnockContracts.API.V1.Messages.Content.Interface` (protocol)
- `KnockContracts.API.V1.Messages.DeliveryLogs` (struct)
- `KnockContracts.API.V1.Messages.DeliveryLogs.Interface` (protocol)
- `KnockContracts.API.V1.Messages.DeliveryLogs.Request` (enum)
- `KnockContracts.API.V1.Messages.DeliveryLogs.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Messages.Events` (struct)
- `KnockContracts.API.V1.Messages.Events.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Events.Request` (enum)
- `KnockContracts.API.V1.Messages.Events.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Messages.Interacted` (struct)
- `KnockContracts.API.V1.Messages.Interacted.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Interacted.Reply` (enum)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Interacted.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Interacted.Request` (enum)
- `KnockContracts.API.V1.Messages.Interacted.Request.Mark` (struct)
- `KnockContracts.API.V1.Messages.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Read` (struct)
- `KnockContracts.API.V1.Messages.Read.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Read.Reply` (enum)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete.Channel` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete.Source` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Read.Reply.Delete.Status` (enum)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Read.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Request` (enum)
- `KnockContracts.API.V1.Messages.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Messages.Request.ListQuery.EngagementStatus` (enum)
- `KnockContracts.API.V1.Messages.Request.ListQuery.Status` (enum)
- `KnockContracts.API.V1.Messages.Seen` (struct)
- `KnockContracts.API.V1.Messages.Seen.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Seen.Reply` (enum)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete.Channel` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete.Source` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Seen.Reply.Delete.Status` (enum)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark.Channel` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark.Source` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Seen.Reply.Mark.Status` (enum)
- `KnockContracts.API.V1.Messages.Unarchived` (struct)
- `KnockContracts.API.V1.Messages.Unarchived.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Unarchived.Reply` (enum)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete` (struct)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete.Channel` (struct)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete.Source` (struct)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Unarchived.Reply.Delete.Status` (enum)
- `KnockContracts.API.V1.Messages.Unread` (struct)
- `KnockContracts.API.V1.Messages.Unread.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Unread.Reply` (enum)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete` (struct)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete.Channel` (struct)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete.Source` (struct)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Unread.Reply.Delete.Status` (enum)
- `KnockContracts.API.V1.Messages.Unseen` (struct)
- `KnockContracts.API.V1.Messages.Unseen.Interface` (protocol)
- `KnockContracts.API.V1.Messages.Unseen.Reply` (enum)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete` (struct)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete.Channel` (struct)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete.Channel.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete.EngagementStatuses` (enum)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete.RecipientSnapshot` (struct)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete.Source` (struct)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete.Source.BranchPath` (struct)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete.Source.TypeValue` (enum)
- `KnockContracts.API.V1.Messages.Unseen.Reply.Delete.Status` (enum)
- `KnockContracts.API.V1.Notify` (struct)
- `KnockContracts.API.V1.Notify.Cancel` (struct)
- `KnockContracts.API.V1.Notify.Cancel.Interface` (protocol)
- `KnockContracts.API.V1.Notify.Cancel.RequestValues` (enum)
- `KnockContracts.API.V1.Notify.Cancel.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Notify.Interface` (protocol)
- `KnockContracts.API.V1.Notify.Request` (enum)
- `KnockContracts.API.V1.Notify.Request.Create` (struct)
- `KnockContracts.API.V1.Notify.Request.CreateHeaders` (struct)
- `KnockContracts.API.V1.Notify.Request.CreateHeaders.Values` (struct)
- `KnockContracts.API.V1.Objects` (struct)
- `KnockContracts.API.V1.Objects.Bulk` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Delete` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Delete.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Bulk.Delete.RequestValues` (enum)
- `KnockContracts.API.V1.Objects.Bulk.Delete.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Bulk.Set` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Set.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Bulk.Set.RequestValues` (enum)
- `KnockContracts.API.V1.Objects.Bulk.Set.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues` (enum)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add.RequestValues.CallAsFunction.Subscriptions` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete.RequestValues` (enum)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete.RequestValues.CallAsFunction.Subscriptions` (struct)
- `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Interface` (protocol)
- `KnockContracts.API.V1.Objects.ChannelData` (struct)
- `KnockContracts.API.V1.Objects.ChannelData.Interface` (protocol)
- `KnockContracts.API.V1.Objects.ChannelData.Request` (enum)
- `KnockContracts.API.V1.Objects.ChannelData.Request.Set` (struct)
- `KnockContracts.API.V1.Objects.ChannelData.Request.Set.Data` (enum)
- `KnockContracts.API.V1.Objects.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Messages` (struct)
- `KnockContracts.API.V1.Objects.Messages.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Messages.Request` (enum)
- `KnockContracts.API.V1.Objects.Messages.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Objects.Messages.Request.ListQuery.EngagementStatus` (enum)
- `KnockContracts.API.V1.Objects.Messages.Request.ListQuery.Status` (enum)
- `KnockContracts.API.V1.Objects.Preferences` (struct)
- `KnockContracts.API.V1.Objects.Preferences.Categories` (struct)
- `KnockContracts.API.V1.Objects.Preferences.Categories.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Preferences.ChannelTypes` (struct)
- `KnockContracts.API.V1.Objects.Preferences.ChannelTypes.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Preferences.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Preferences.Request` (enum)
- `KnockContracts.API.V1.Objects.Preferences.Request.Update` (struct)
- `KnockContracts.API.V1.Objects.Preferences.Request.Update.Categories` (enum)
- `KnockContracts.API.V1.Objects.Preferences.Request.Update.ChannelTypes` (enum)
- `KnockContracts.API.V1.Objects.Preferences.Request.Update.Channels` (enum)
- `KnockContracts.API.V1.Objects.Preferences.Request.Update.Channels.PreferenceSetChannels` (enum)
- `KnockContracts.API.V1.Objects.Preferences.Request.Update.CommercialSubscribed` (enum)
- `KnockContracts.API.V1.Objects.Preferences.Request.Update.PersistenceStrategy` (enum)
- `KnockContracts.API.V1.Objects.Preferences.Request.Update.Workflows` (enum)
- `KnockContracts.API.V1.Objects.Preferences.Workflows` (struct)
- `KnockContracts.API.V1.Objects.Preferences.Workflows.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Request` (enum)
- `KnockContracts.API.V1.Objects.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Objects.Request.Set` (struct)
- `KnockContracts.API.V1.Objects.Request.Set.ChannelData` (enum)
- `KnockContracts.API.V1.Objects.Schedules` (struct)
- `KnockContracts.API.V1.Objects.Schedules.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Schedules.Request` (enum)
- `KnockContracts.API.V1.Objects.Schedules.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Objects.Subscriptions` (struct)
- `KnockContracts.API.V1.Objects.Subscriptions.Interface` (protocol)
- `KnockContracts.API.V1.Objects.Subscriptions.Request` (enum)
- `KnockContracts.API.V1.Objects.Subscriptions.Request.Add` (struct)
- `KnockContracts.API.V1.Objects.Subscriptions.Request.Delete` (struct)
- `KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Objects.Subscriptions.Request.ListQuery.Mode` (enum)
- `KnockContracts.API.V1.Providers` (struct)
- `KnockContracts.API.V1.Providers.Interface` (protocol)
- `KnockContracts.API.V1.Providers.MsTeams` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.AuthCheck` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Interface` (protocol)
- `KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Request` (enum)
- `KnockContracts.API.V1.Providers.MsTeams.AuthCheck.Request.GetQuery` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.Channels` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.Channels.Interface` (protocol)
- `KnockContracts.API.V1.Providers.MsTeams.Channels.Request` (enum)
- `KnockContracts.API.V1.Providers.MsTeams.Channels.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.Interface` (protocol)
- `KnockContracts.API.V1.Providers.MsTeams.RevokeAccess` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Interface` (protocol)
- `KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Reply` (enum)
- `KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.Reply.CallAsFunction` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.RequestValues` (enum)
- `KnockContracts.API.V1.Providers.MsTeams.RevokeAccess.RequestValues.CallAsFunctionQuery` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.Teams` (struct)
- `KnockContracts.API.V1.Providers.MsTeams.Teams.Interface` (protocol)
- `KnockContracts.API.V1.Providers.MsTeams.Teams.Request` (enum)
- `KnockContracts.API.V1.Providers.MsTeams.Teams.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Providers.Slack` (struct)
- `KnockContracts.API.V1.Providers.Slack.AuthCheck` (struct)
- `KnockContracts.API.V1.Providers.Slack.AuthCheck.Interface` (protocol)
- `KnockContracts.API.V1.Providers.Slack.AuthCheck.Request` (enum)
- `KnockContracts.API.V1.Providers.Slack.AuthCheck.Request.GetQuery` (struct)
- `KnockContracts.API.V1.Providers.Slack.Channels` (struct)
- `KnockContracts.API.V1.Providers.Slack.Channels.Interface` (protocol)
- `KnockContracts.API.V1.Providers.Slack.Channels.Request` (enum)
- `KnockContracts.API.V1.Providers.Slack.Channels.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Providers.Slack.Interface` (protocol)
- `KnockContracts.API.V1.Providers.Slack.RevokeAccess` (struct)
- `KnockContracts.API.V1.Providers.Slack.RevokeAccess.Interface` (protocol)
- `KnockContracts.API.V1.Providers.Slack.RevokeAccess.Reply` (enum)
- `KnockContracts.API.V1.Providers.Slack.RevokeAccess.Reply.CallAsFunction` (struct)
- `KnockContracts.API.V1.Providers.Slack.RevokeAccess.RequestValues` (enum)
- `KnockContracts.API.V1.Providers.Slack.RevokeAccess.RequestValues.CallAsFunctionQuery` (struct)
- `KnockContracts.API.V1.Schedules` (struct)
- `KnockContracts.API.V1.Schedules.Bulk` (struct)
- `KnockContracts.API.V1.Schedules.Bulk.Create` (struct)
- `KnockContracts.API.V1.Schedules.Bulk.Create.Interface` (protocol)
- `KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues` (enum)
- `KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules` (struct)
- `KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules.Actor` (enum)
- `KnockContracts.API.V1.Schedules.Bulk.Create.RequestValues.CallAsFunction.Schedules.Tenant` (enum)
- `KnockContracts.API.V1.Schedules.Bulk.Interface` (protocol)
- `KnockContracts.API.V1.Schedules.Interface` (protocol)
- `KnockContracts.API.V1.Schedules.Request` (enum)
- `KnockContracts.API.V1.Schedules.Request.Create` (struct)
- `KnockContracts.API.V1.Schedules.Request.Create.Actor` (enum)
- `KnockContracts.API.V1.Schedules.Request.Create.Tenant` (enum)
- `KnockContracts.API.V1.Schedules.Request.Delete` (struct)
- `KnockContracts.API.V1.Schedules.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Schedules.Request.Update` (struct)
- `KnockContracts.API.V1.Schedules.Request.Update.Actor` (enum)
- `KnockContracts.API.V1.Schedules.Request.Update.Tenant` (enum)
- `KnockContracts.API.V1.Tenants` (struct)
- `KnockContracts.API.V1.Tenants.Bulk` (struct)
- `KnockContracts.API.V1.Tenants.Bulk.Delete` (struct)
- `KnockContracts.API.V1.Tenants.Bulk.Delete.Interface` (protocol)
- `KnockContracts.API.V1.Tenants.Bulk.Delete.RequestValues` (enum)
- `KnockContracts.API.V1.Tenants.Bulk.Delete.RequestValues.CallAsFunctionQuery` (struct)
- `KnockContracts.API.V1.Tenants.Bulk.Interface` (protocol)
- `KnockContracts.API.V1.Tenants.Bulk.Set` (struct)
- `KnockContracts.API.V1.Tenants.Bulk.Set.Interface` (protocol)
- `KnockContracts.API.V1.Tenants.Bulk.Set.RequestValues` (enum)
- `KnockContracts.API.V1.Tenants.Bulk.Set.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Tenants.Interface` (protocol)
- `KnockContracts.API.V1.Tenants.Request` (enum)
- `KnockContracts.API.V1.Tenants.Request.GetQuery` (struct)
- `KnockContracts.API.V1.Tenants.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Tenants.Request.Set` (struct)
- `KnockContracts.API.V1.Tenants.Request.Set.ChannelData` (enum)
- `KnockContracts.API.V1.Tenants.Request.Set.ChannelData.InlineChannelDataRequest` (enum)
- `KnockContracts.API.V1.Tenants.Request.Set.Settings` (struct)
- `KnockContracts.API.V1.Tenants.Request.Set.Settings.Branding` (struct)
- `KnockContracts.API.V1.Tenants.Request.Set.Settings.PreferenceSet` (enum)
- `KnockContracts.API.V1.Tenants.Request.SetQuery` (struct)
- `KnockContracts.API.V1.Users` (struct)
- `KnockContracts.API.V1.Users.Bulk` (struct)
- `KnockContracts.API.V1.Users.Bulk.Delete` (struct)
- `KnockContracts.API.V1.Users.Bulk.Delete.Interface` (protocol)
- `KnockContracts.API.V1.Users.Bulk.Delete.RequestValues` (enum)
- `KnockContracts.API.V1.Users.Bulk.Delete.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Users.Bulk.Identify` (struct)
- `KnockContracts.API.V1.Users.Bulk.Identify.Interface` (protocol)
- `KnockContracts.API.V1.Users.Bulk.Identify.RequestValues` (enum)
- `KnockContracts.API.V1.Users.Bulk.Identify.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Users.Bulk.Interface` (protocol)
- `KnockContracts.API.V1.Users.Bulk.Preferences` (struct)
- `KnockContracts.API.V1.Users.Bulk.Preferences.Interface` (protocol)
- `KnockContracts.API.V1.Users.Bulk.Preferences.Request` (enum)
- `KnockContracts.API.V1.Users.Bulk.Preferences.Request.Set` (struct)
- `KnockContracts.API.V1.Users.ChannelData` (struct)
- `KnockContracts.API.V1.Users.ChannelData.Interface` (protocol)
- `KnockContracts.API.V1.Users.ChannelData.Request` (enum)
- `KnockContracts.API.V1.Users.ChannelData.Request.Set` (struct)
- `KnockContracts.API.V1.Users.ChannelData.Request.Set.Data` (enum)
- `KnockContracts.API.V1.Users.Feeds` (struct)
- `KnockContracts.API.V1.Users.Feeds.Interface` (protocol)
- `KnockContracts.API.V1.Users.Feeds.Request` (enum)
- `KnockContracts.API.V1.Users.Feeds.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Archived` (enum)
- `KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Mode` (enum)
- `KnockContracts.API.V1.Users.Feeds.Request.ListQuery.Status` (enum)
- `KnockContracts.API.V1.Users.Feeds.Settings` (struct)
- `KnockContracts.API.V1.Users.Feeds.Settings.Interface` (protocol)
- `KnockContracts.API.V1.Users.Guides` (struct)
- `KnockContracts.API.V1.Users.Guides.Engagements` (struct)
- `KnockContracts.API.V1.Users.Guides.Engagements.Interface` (protocol)
- `KnockContracts.API.V1.Users.Guides.Engagements.Reset` (struct)
- `KnockContracts.API.V1.Users.Guides.Engagements.Reset.Interface` (protocol)
- `KnockContracts.API.V1.Users.Guides.Engagements.Reset.RequestValues` (enum)
- `KnockContracts.API.V1.Users.Guides.Engagements.Reset.RequestValues.CallAsFunction` (struct)
- `KnockContracts.API.V1.Users.Guides.Interface` (protocol)
- `KnockContracts.API.V1.Users.Guides.Messages` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Archived` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Archived.Interface` (protocol)
- `KnockContracts.API.V1.Users.Guides.Messages.Archived.Request` (enum)
- `KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.Delete` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.MarkUserIdMessageId` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Archived.Request.MarkUserIdRequest` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Interacted` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Interacted.Interface` (protocol)
- `KnockContracts.API.V1.Users.Guides.Messages.Interacted.Request` (enum)
- `KnockContracts.API.V1.Users.Guides.Messages.Interacted.Request.MarkUserIdMessageId` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Interacted.Request.MarkUserIdRequest` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Interface` (protocol)
- `KnockContracts.API.V1.Users.Guides.Messages.Seen` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Seen.Interface` (protocol)
- `KnockContracts.API.V1.Users.Guides.Messages.Seen.Request` (enum)
- `KnockContracts.API.V1.Users.Guides.Messages.Seen.Request.MarkUserIdMessageId` (struct)
- `KnockContracts.API.V1.Users.Guides.Messages.Seen.Request.MarkUserIdRequest` (struct)
- `KnockContracts.API.V1.Users.Guides.Request` (enum)
- `KnockContracts.API.V1.Users.Guides.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Users.Interface` (protocol)
- `KnockContracts.API.V1.Users.Messages` (struct)
- `KnockContracts.API.V1.Users.Messages.Interface` (protocol)
- `KnockContracts.API.V1.Users.Messages.Request` (enum)
- `KnockContracts.API.V1.Users.Messages.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Users.Messages.Request.ListQuery.EngagementStatus` (enum)
- `KnockContracts.API.V1.Users.Messages.Request.ListQuery.Status` (enum)
- `KnockContracts.API.V1.Users.PreferenceCenter` (struct)
- `KnockContracts.API.V1.Users.PreferenceCenter.Config` (struct)
- `KnockContracts.API.V1.Users.PreferenceCenter.Config.Interface` (protocol)
- `KnockContracts.API.V1.Users.PreferenceCenter.Interface` (protocol)
- `KnockContracts.API.V1.Users.PreferenceCenter.SignedUrl` (struct)
- `KnockContracts.API.V1.Users.PreferenceCenter.SignedUrl.Interface` (protocol)
- `KnockContracts.API.V1.Users.Preferences` (struct)
- `KnockContracts.API.V1.Users.Preferences.Categories` (struct)
- `KnockContracts.API.V1.Users.Preferences.Categories.Interface` (protocol)
- `KnockContracts.API.V1.Users.Preferences.ChannelTypes` (struct)
- `KnockContracts.API.V1.Users.Preferences.ChannelTypes.Interface` (protocol)
- `KnockContracts.API.V1.Users.Preferences.Interface` (protocol)
- `KnockContracts.API.V1.Users.Preferences.Request` (enum)
- `KnockContracts.API.V1.Users.Preferences.Request.GetQuery` (struct)
- `KnockContracts.API.V1.Users.Preferences.Request.Update` (struct)
- `KnockContracts.API.V1.Users.Preferences.Request.Update.Categories` (enum)
- `KnockContracts.API.V1.Users.Preferences.Request.Update.ChannelTypes` (enum)
- `KnockContracts.API.V1.Users.Preferences.Request.Update.Channels` (enum)
- `KnockContracts.API.V1.Users.Preferences.Request.Update.Channels.PreferenceSetChannels` (enum)
- `KnockContracts.API.V1.Users.Preferences.Request.Update.CommercialSubscribed` (enum)
- `KnockContracts.API.V1.Users.Preferences.Request.Update.PersistenceStrategy` (enum)
- `KnockContracts.API.V1.Users.Preferences.Request.Update.Workflows` (enum)
- `KnockContracts.API.V1.Users.Preferences.Workflows` (struct)
- `KnockContracts.API.V1.Users.Preferences.Workflows.Interface` (protocol)
- `KnockContracts.API.V1.Users.Request` (enum)
- `KnockContracts.API.V1.Users.Request.Identify` (struct)
- `KnockContracts.API.V1.Users.Request.Identify.ChannelData` (enum)
- `KnockContracts.API.V1.Users.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Users.Request.ListQuery.Order` (enum)
- `KnockContracts.API.V1.Users.Request.Merge` (struct)
- `KnockContracts.API.V1.Users.Schedules` (struct)
- `KnockContracts.API.V1.Users.Schedules.Interface` (protocol)
- `KnockContracts.API.V1.Users.Schedules.Request` (enum)
- `KnockContracts.API.V1.Users.Schedules.Request.ListQuery` (struct)
- `KnockContracts.API.V1.Users.Subscriptions` (struct)
- `KnockContracts.API.V1.Users.Subscriptions.Interface` (protocol)
- `KnockContracts.API.V1.Users.Subscriptions.Request` (enum)
- `KnockContracts.API.V1.Users.Subscriptions.Request.ListQuery` (struct)
- `KnockContracts.API.V1.WorkflowRecipientRuns` (struct)
- `KnockContracts.API.V1.WorkflowRecipientRuns.Interface` (protocol)
- `KnockContracts.API.V1.WorkflowRecipientRuns.Request` (enum)
- `KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery` (struct)
- `KnockContracts.API.V1.WorkflowRecipientRuns.Request.ListQuery.Status` (enum)
- `KnockContracts.API.V1.Workflows` (struct)
- `KnockContracts.API.V1.Workflows.Interface` (protocol)
- `KnockContracts.API.V1.Workflows.Request` (enum)
- `KnockContracts.API.V1.Workflows.Request.Cancel` (struct)
- `KnockContracts.API.V1.Workflows.Request.Trigger` (struct)
- `KnockContracts.API.V1.Workflows.Request.Trigger.Actor` (enum)
- `KnockContracts.API.V1.Workflows.Request.Trigger.Settings` (struct)
- `KnockContracts.API.V1.Workflows.Request.Trigger.Tenant` (enum)
- `KnockContracts.API.V1.Workflows.Request.TriggerHeaders` (struct)
- `KnockContracts.API.V1.Workflows.Request.TriggerHeaders.Values` (struct)

### Knock_Access

- `Knock` (enum)
- `Knock.Branch` (struct)
- `Knock.Failure` (enum)
- `Knock.Failure.Explanation` (struct)
- `Knock.Failure.Problem` (struct)
- `Knock.Failure.Refusal` (struct)
- `Knock.Failure.Refusal.Body` (typealias)
- `Knock.Failure.Refusal.Buffer` (typealias)
- `Knock.Failure.Refusal.Failure` (typealias)
- `Knock.Failure.Refusal.Input` (typealias)
- `Knock.Failure.Refusal.Output` (typealias)
- `Knock.Key` (struct)
- `Knock.Region` (enum)
- `Knock.Service` (enum)
- `Knock.Service.Token` (struct)
- `Knock.Token` (struct)

### Knock_Management

- `Knock.Management.API` (typealias)
- `Knock.Management.Path` (struct)
- `Knock.Management.Path.V1` (struct)
- `Knock.Management.Path.V1.ApiKeys` (struct)
- `Knock.Management.Path.V1.ApiKeys.Exchange` (struct)
- `Knock.Management.Path.V1.Asset` (struct)
- `Knock.Management.Path.V1.Assets` (struct)
- `Knock.Management.Path.V1.Assets.Uploads` (struct)
- `Knock.Management.Path.V1.Audience` (struct)
- `Knock.Management.Path.V1.Audience.Discard` (struct)
- `Knock.Management.Path.V1.Audience.Unarchive` (struct)
- `Knock.Management.Path.V1.Audience.Validate` (struct)
- `Knock.Management.Path.V1.Audiences` (struct)
- `Knock.Management.Path.V1.AuditLogs` (struct)
- `Knock.Management.Path.V1.Billing` (struct)
- `Knock.Management.Path.V1.Billing.Summary` (struct)
- `Knock.Management.Path.V1.Branch` (struct)
- `Knock.Management.Path.V1.Branch.Rebase` (struct)
- `Knock.Management.Path.V1.Branches` (struct)
- `Knock.Management.Path.V1.Broadcast` (struct)
- `Knock.Management.Path.V1.Broadcast.Cancel` (struct)
- `Knock.Management.Path.V1.Broadcast.Run` (struct)
- `Knock.Management.Path.V1.Broadcast.Send` (struct)
- `Knock.Management.Path.V1.Broadcast.Unarchive` (struct)
- `Knock.Management.Path.V1.Broadcast.Validate` (struct)
- `Knock.Management.Path.V1.Broadcasts` (struct)
- `Knock.Management.Path.V1.Channel` (struct)
- `Knock.Management.Path.V1.ChannelGroup` (struct)
- `Knock.Management.Path.V1.ChannelGroups` (struct)
- `Knock.Management.Path.V1.ChannelProvider` (struct)
- `Knock.Management.Path.V1.ChannelProviders` (struct)
- `Knock.Management.Path.V1.Channels` (struct)
- `Knock.Management.Path.V1.Commit` (struct)
- `Knock.Management.Path.V1.Commit.Promote` (struct)
- `Knock.Management.Path.V1.Commit.Revert` (struct)
- `Knock.Management.Path.V1.Commits` (struct)
- `Knock.Management.Path.V1.Commits.Promote` (struct)
- `Knock.Management.Path.V1.EmailLayout` (struct)
- `Knock.Management.Path.V1.EmailLayout.Default` (struct)
- `Knock.Management.Path.V1.EmailLayout.Discard` (struct)
- `Knock.Management.Path.V1.EmailLayout.Unarchive` (struct)
- `Knock.Management.Path.V1.EmailLayout.Validate` (struct)
- `Knock.Management.Path.V1.EmailLayouts` (struct)
- `Knock.Management.Path.V1.EmailLayouts.Preview` (struct)
- `Knock.Management.Path.V1.Environment` (struct)
- `Knock.Management.Path.V1.Environment.Defaults` (struct)
- `Knock.Management.Path.V1.Environments` (struct)
- `Knock.Management.Path.V1.Feedback` (struct)
- `Knock.Management.Path.V1.Goal` (struct)
- `Knock.Management.Path.V1.Goal.Attachment` (struct)
- `Knock.Management.Path.V1.Goal.Attachments` (struct)
- `Knock.Management.Path.V1.Goal.Validate` (struct)
- `Knock.Management.Path.V1.Goals` (struct)
- `Knock.Management.Path.V1.Guide` (struct)
- `Knock.Management.Path.V1.Guide.Activate` (struct)
- `Knock.Management.Path.V1.Guide.Discard` (struct)
- `Knock.Management.Path.V1.Guide.Unarchive` (struct)
- `Knock.Management.Path.V1.Guide.Validate` (struct)
- `Knock.Management.Path.V1.GuideGroup` (struct)
- `Knock.Management.Path.V1.GuideGroups` (struct)
- `Knock.Management.Path.V1.Guides` (struct)
- `Knock.Management.Path.V1.HeadlessAccounts` (struct)
- `Knock.Management.Path.V1.HeadlessAccounts.Challenge` (struct)
- `Knock.Management.Path.V1.HeadlessAccounts.Claim` (struct)
- `Knock.Management.Path.V1.HeadlessAccounts.Status` (struct)
- `Knock.Management.Path.V1.Member` (struct)
- `Knock.Management.Path.V1.Members` (struct)
- `Knock.Management.Path.V1.MessageType` (struct)
- `Knock.Management.Path.V1.MessageType.Validate` (struct)
- `Knock.Management.Path.V1.MessageTypes` (struct)
- `Knock.Management.Path.V1.Partial` (struct)
- `Knock.Management.Path.V1.Partial.Discard` (struct)
- `Knock.Management.Path.V1.Partial.Unarchive` (struct)
- `Knock.Management.Path.V1.Partial.Validate` (struct)
- `Knock.Management.Path.V1.Partials` (struct)
- `Knock.Management.Path.V1.Partials.Preview` (struct)
- `Knock.Management.Path.V1.PreferenceCategories` (struct)
- `Knock.Management.Path.V1.PreferenceCategory` (struct)
- `Knock.Management.Path.V1.PreferenceCenter` (struct)
- `Knock.Management.Path.V1.PreferenceCenter.Reset` (struct)
- `Knock.Management.Path.V1.ReusableRequest` (struct)
- `Knock.Management.Path.V1.ReusableRequest.Discard` (struct)
- `Knock.Management.Path.V1.ReusableRequest.Unarchive` (struct)
- `Knock.Management.Path.V1.ReusableRequest.Validate` (struct)
- `Knock.Management.Path.V1.ReusableRequests` (struct)
- `Knock.Management.Path.V1.Schema` (struct)
- `Knock.Management.Path.V1.Schema.Validate` (struct)
- `Knock.Management.Path.V1.Schemas` (struct)
- `Knock.Management.Path.V1.Source` (struct)
- `Knock.Management.Path.V1.Source.Events` (struct)
- `Knock.Management.Path.V1.Source.Logs` (struct)
- `Knock.Management.Path.V1.Source.Status` (struct)
- `Knock.Management.Path.V1.SourceProvider` (struct)
- `Knock.Management.Path.V1.SourceProviders` (struct)
- `Knock.Management.Path.V1.Sources` (struct)
- `Knock.Management.Path.V1.Tag` (struct)
- `Knock.Management.Path.V1.Tags` (struct)
- `Knock.Management.Path.V1.Templates` (struct)
- `Knock.Management.Path.V1.Templates.Preview` (struct)
- `Knock.Management.Path.V1.Translation` (struct)
- `Knock.Management.Path.V1.Translation.Discard` (struct)
- `Knock.Management.Path.V1.Translation.Unarchive` (struct)
- `Knock.Management.Path.V1.Translation.Validate` (struct)
- `Knock.Management.Path.V1.Translations` (struct)
- `Knock.Management.Path.V1.Variable` (struct)
- `Knock.Management.Path.V1.Variables` (struct)
- `Knock.Management.Path.V1.Warehouse` (struct)
- `Knock.Management.Path.V1.Warehouse.Test` (struct)
- `Knock.Management.Path.V1.WarehouseSync` (struct)
- `Knock.Management.Path.V1.WarehouseSync.RetryDelivery` (struct)
- `Knock.Management.Path.V1.WarehouseSync.Run` (struct)
- `Knock.Management.Path.V1.WarehouseSync.Runs` (struct)
- `Knock.Management.Path.V1.WarehouseSync.Settings` (struct)
- `Knock.Management.Path.V1.WarehouseSync.Validate` (struct)
- `Knock.Management.Path.V1.WarehouseSyncs` (struct)
- `Knock.Management.Path.V1.Warehouses` (struct)
- `Knock.Management.Path.V1.Webhook` (struct)
- `Knock.Management.Path.V1.Webhooks` (struct)
- `Knock.Management.Path.V1.Whoami` (struct)
- `Knock.Management.Path.V1.Workflow` (struct)
- `Knock.Management.Path.V1.Workflow.Activate` (struct)
- `Knock.Management.Path.V1.Workflow.Discard` (struct)
- `Knock.Management.Path.V1.Workflow.Run` (struct)
- `Knock.Management.Path.V1.Workflow.Step` (struct)
- `Knock.Management.Path.V1.Workflow.Steps` (struct)
- `Knock.Management.Path.V1.Workflow.Unarchive` (struct)
- `Knock.Management.Path.V1.Workflow.Validate` (struct)
- `Knock.Management.Path.V1.Workflows` (struct)
- `KnockManagementContracts` (enum)
- `KnockManagementContracts.API` (struct)
- `KnockManagementContracts.API.Interface` (protocol)
- `KnockManagementContracts.API.V1` (struct)
- `KnockManagementContracts.API.V1.ApiKeys` (typealias)
- `KnockManagementContracts.API.V1.Assets` (typealias)
- `KnockManagementContracts.API.V1.Audiences` (typealias)
- `KnockManagementContracts.API.V1.AuditLogs` (typealias)
- `KnockManagementContracts.API.V1.Billing` (typealias)
- `KnockManagementContracts.API.V1.Branches` (typealias)
- `KnockManagementContracts.API.V1.Broadcasts` (typealias)
- `KnockManagementContracts.API.V1.ChannelGroups` (typealias)
- `KnockManagementContracts.API.V1.ChannelProviders` (typealias)
- `KnockManagementContracts.API.V1.Channels` (typealias)
- `KnockManagementContracts.API.V1.Commits` (typealias)
- `KnockManagementContracts.API.V1.EmailLayouts` (typealias)
- `KnockManagementContracts.API.V1.Environments` (typealias)
- `KnockManagementContracts.API.V1.Feedback` (typealias)
- `KnockManagementContracts.API.V1.Goals` (typealias)
- `KnockManagementContracts.API.V1.GuideGroups` (typealias)
- `KnockManagementContracts.API.V1.Guides` (typealias)
- `KnockManagementContracts.API.V1.HeadlessAccounts` (typealias)
- `KnockManagementContracts.API.V1.Interface` (protocol)
- `KnockManagementContracts.API.V1.Members` (typealias)
- `KnockManagementContracts.API.V1.MessageTypes` (typealias)
- `KnockManagementContracts.API.V1.Partials` (typealias)
- `KnockManagementContracts.API.V1.PreferenceCategories` (typealias)
- `KnockManagementContracts.API.V1.PreferenceCenter` (typealias)
- `KnockManagementContracts.API.V1.ReusableRequests` (typealias)
- `KnockManagementContracts.API.V1.Schemas` (typealias)
- `KnockManagementContracts.API.V1.SourceProviders` (typealias)
- `KnockManagementContracts.API.V1.Sources` (typealias)
- `KnockManagementContracts.API.V1.Tags` (typealias)
- `KnockManagementContracts.API.V1.Templates` (typealias)
- `KnockManagementContracts.API.V1.Translations` (typealias)
- `KnockManagementContracts.API.V1.Variables` (typealias)
- `KnockManagementContracts.API.V1.WarehouseSyncs` (typealias)
- `KnockManagementContracts.API.V1.Warehouses` (typealias)
- `KnockManagementContracts.API.V1.Webhooks` (typealias)
- `KnockManagementContracts.API.V1.Whoami` (typealias)
- `KnockManagementContracts.API.V1.Workflows` (typealias)

### Knock_Management_Contracts_1

- `KnockManagementContracts1` (enum)
- `KnockManagementContracts1.V1` (enum)
- `KnockManagementContracts1.V1.Assets` (struct)
- `KnockManagementContracts1.V1.Assets.Interface` (protocol)
- `KnockManagementContracts1.V1.Assets.Reply` (enum)
- `KnockManagementContracts1.V1.Assets.Reply.Archive` (struct)
- `KnockManagementContracts1.V1.Assets.Reply.List` (struct)
- `KnockManagementContracts1.V1.Assets.Request` (enum)
- `KnockManagementContracts1.V1.Assets.Request.Create` (struct)
- `KnockManagementContracts1.V1.Assets.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Assets.Uploads` (struct)
- `KnockManagementContracts1.V1.Assets.Uploads.Interface` (protocol)
- `KnockManagementContracts1.V1.Assets.Uploads.Request` (enum)
- `KnockManagementContracts1.V1.Assets.Uploads.Request.Create` (struct)
- `KnockManagementContracts1.V1.Broadcasts` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Cancel` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Cancel.Interface` (protocol)
- `KnockManagementContracts1.V1.Broadcasts.Cancel.Reply` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Cancel.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Cancel.RequestValues` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Cancel.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Interface` (protocol)
- `KnockManagementContracts1.V1.Broadcasts.Reply` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Reply.Archive` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Reply.List` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Reply.Upsert` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Request` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Request.ArchiveQuery` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Request.UpsertQuery` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Run` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Run.Interface` (protocol)
- `KnockManagementContracts1.V1.Broadcasts.Run.RequestValues` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.Recipient` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunction.Settings` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Run.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Send` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Send.Interface` (protocol)
- `KnockManagementContracts1.V1.Broadcasts.Send.Reply` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Send.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Send.RequestValues` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Send.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Unarchive` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Unarchive.Interface` (protocol)
- `KnockManagementContracts1.V1.Broadcasts.Unarchive.Reply` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Unarchive.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Unarchive.RequestValues` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Unarchive.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Validate` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Validate.Interface` (protocol)
- `KnockManagementContracts1.V1.Broadcasts.Validate.Reply` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Validate.RequestValues` (enum)
- `KnockManagementContracts1.V1.Broadcasts.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Broadcasts.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.ChannelProviders` (struct)
- `KnockManagementContracts1.V1.ChannelProviders.Interface` (protocol)
- `KnockManagementContracts1.V1.Commits` (struct)
- `KnockManagementContracts1.V1.Commits.Interface` (protocol)
- `KnockManagementContracts1.V1.Commits.Promote` (struct)
- `KnockManagementContracts1.V1.Commits.Promote.Interface` (protocol)
- `KnockManagementContracts1.V1.Commits.Promote.Reply` (enum)
- `KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionId` (struct)
- `KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup` (struct)
- `KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup.Actor` (struct)
- `KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup.SourceType` (enum)
- `KnockManagementContracts1.V1.Commits.Promote.RequestValues` (enum)
- `KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType` (enum)
- `KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.Choice` (enum)
- `KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.List` (enum)
- `KnockManagementContracts1.V1.Commits.Reply` (enum)
- `KnockManagementContracts1.V1.Commits.Reply.Commit` (struct)
- `KnockManagementContracts1.V1.Commits.Reply.List` (struct)
- `KnockManagementContracts1.V1.Commits.Request` (enum)
- `KnockManagementContracts1.V1.Commits.Request.CommitQuery` (struct)
- `KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType` (enum)
- `KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.Choice` (enum)
- `KnockManagementContracts1.V1.Commits.Request.CommitQuery.ResourceType.List` (enum)
- `KnockManagementContracts1.V1.Commits.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType` (enum)
- `KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.Choice` (enum)
- `KnockManagementContracts1.V1.Commits.Request.ListQuery.ResourceType.List` (enum)
- `KnockManagementContracts1.V1.Commits.Revert` (struct)
- `KnockManagementContracts1.V1.Commits.Revert.Interface` (protocol)
- `KnockManagementContracts1.V1.Commits.Revert.Reply` (enum)
- `KnockManagementContracts1.V1.Commits.Revert.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Commits.Revert.RequestValues` (enum)
- `KnockManagementContracts1.V1.Commits.Revert.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Default` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Default.Interface` (protocol)
- `KnockManagementContracts1.V1.EmailLayouts.Default.Reply` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Default.Reply.Set` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Default.Request` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Default.Request.SetQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Discard` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Discard.Interface` (protocol)
- `KnockManagementContracts1.V1.EmailLayouts.Discard.Reply` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Discard.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Discard.RequestValues` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Discard.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Interface` (protocol)
- `KnockManagementContracts1.V1.EmailLayouts.Preview` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Preview.Interface` (protocol)
- `KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Actor` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunction.Workflow` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Preview.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Reply` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Reply.Archive` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Reply.List` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Reply.Upsert` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Request` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Request.ArchiveQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Request.UpsertQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Unarchive` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Unarchive.Interface` (protocol)
- `KnockManagementContracts1.V1.EmailLayouts.Unarchive.Reply` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Unarchive.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Unarchive.RequestValues` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Unarchive.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Validate` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Validate.Interface` (protocol)
- `KnockManagementContracts1.V1.EmailLayouts.Validate.Reply` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Validate.RequestValues` (enum)
- `KnockManagementContracts1.V1.EmailLayouts.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.EmailLayouts.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Environments` (struct)
- `KnockManagementContracts1.V1.Environments.Defaults` (struct)
- `KnockManagementContracts1.V1.Environments.Defaults.Interface` (protocol)
- `KnockManagementContracts1.V1.Environments.Defaults.Request` (enum)
- `KnockManagementContracts1.V1.Environments.Defaults.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.Environments.Interface` (protocol)
- `KnockManagementContracts1.V1.Environments.Reply` (enum)
- `KnockManagementContracts1.V1.Environments.Reply.List` (struct)
- `KnockManagementContracts1.V1.Environments.Request` (enum)
- `KnockManagementContracts1.V1.Environments.Request.Create` (struct)
- `KnockManagementContracts1.V1.Environments.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Environments.Request.Update` (struct)
- `KnockManagementContracts1.V1.Feedback` (struct)
- `KnockManagementContracts1.V1.Feedback.Interface` (protocol)
- `KnockManagementContracts1.V1.Feedback.Reply` (enum)
- `KnockManagementContracts1.V1.Feedback.Reply.Create` (struct)
- `KnockManagementContracts1.V1.Feedback.Request` (enum)
- `KnockManagementContracts1.V1.Feedback.Request.Create` (struct)
- `KnockManagementContracts1.V1.Feedback.Request.Create.Context` (struct)
- `KnockManagementContracts1.V1.Goals` (struct)
- `KnockManagementContracts1.V1.Goals.Attachments` (struct)
- `KnockManagementContracts1.V1.Goals.Attachments.Interface` (protocol)
- `KnockManagementContracts1.V1.Goals.Attachments.Reply` (enum)
- `KnockManagementContracts1.V1.Goals.Attachments.Reply.Attach` (struct)
- `KnockManagementContracts1.V1.Goals.Attachments.Reply.Detach` (struct)
- `KnockManagementContracts1.V1.Goals.Attachments.Reply.List` (struct)
- `KnockManagementContracts1.V1.Goals.Attachments.Request` (enum)
- `KnockManagementContracts1.V1.Goals.Attachments.Request.Attach` (struct)
- `KnockManagementContracts1.V1.Goals.Attachments.Request.AttachQuery` (struct)
- `KnockManagementContracts1.V1.Goals.Attachments.Request.DetachQuery` (struct)
- `KnockManagementContracts1.V1.Goals.Attachments.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Goals.Interface` (protocol)
- `KnockManagementContracts1.V1.Goals.Reply` (enum)
- `KnockManagementContracts1.V1.Goals.Reply.Archive` (struct)
- `KnockManagementContracts1.V1.Goals.Reply.Clone` (struct)
- `KnockManagementContracts1.V1.Goals.Reply.List` (struct)
- `KnockManagementContracts1.V1.Goals.Reply.Upsert` (struct)
- `KnockManagementContracts1.V1.Goals.Request` (enum)
- `KnockManagementContracts1.V1.Goals.Request.ArchiveQuery` (struct)
- `KnockManagementContracts1.V1.Goals.Request.Clone` (struct)
- `KnockManagementContracts1.V1.Goals.Request.CloneQuery` (struct)
- `KnockManagementContracts1.V1.Goals.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.Goals.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Goals.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.Goals.Request.UpsertQuery` (struct)
- `KnockManagementContracts1.V1.Goals.Validate` (struct)
- `KnockManagementContracts1.V1.Goals.Validate.Interface` (protocol)
- `KnockManagementContracts1.V1.Goals.Validate.Reply` (enum)
- `KnockManagementContracts1.V1.Goals.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Goals.Validate.RequestValues` (enum)
- `KnockManagementContracts1.V1.Goals.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Goals.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.GuideGroups` (struct)
- `KnockManagementContracts1.V1.GuideGroups.Interface` (protocol)
- `KnockManagementContracts1.V1.GuideGroups.Reply` (enum)
- `KnockManagementContracts1.V1.GuideGroups.Reply.List` (struct)
- `KnockManagementContracts1.V1.GuideGroups.Reply.Update` (struct)
- `KnockManagementContracts1.V1.GuideGroups.Request` (enum)
- `KnockManagementContracts1.V1.GuideGroups.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.GuideGroups.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.GuideGroups.Request.Update` (struct)
- `KnockManagementContracts1.V1.GuideGroups.Request.UpdateQuery` (struct)
- `KnockManagementContracts1.V1.MessageTypes` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Interface` (protocol)
- `KnockManagementContracts1.V1.MessageTypes.Reply` (enum)
- `KnockManagementContracts1.V1.MessageTypes.Reply.List` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Reply.Upsert` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Request` (enum)
- `KnockManagementContracts1.V1.MessageTypes.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Request.UpsertQuery` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Validate` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Validate.Interface` (protocol)
- `KnockManagementContracts1.V1.MessageTypes.Validate.Reply` (enum)
- `KnockManagementContracts1.V1.MessageTypes.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Validate.RequestValues` (enum)
- `KnockManagementContracts1.V1.MessageTypes.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.MessageTypes.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Partials` (struct)
- `KnockManagementContracts1.V1.Partials.Discard` (struct)
- `KnockManagementContracts1.V1.Partials.Discard.Interface` (protocol)
- `KnockManagementContracts1.V1.Partials.Discard.Reply` (enum)
- `KnockManagementContracts1.V1.Partials.Discard.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Partials.Discard.RequestValues` (enum)
- `KnockManagementContracts1.V1.Partials.Discard.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Partials.Interface` (protocol)
- `KnockManagementContracts1.V1.Partials.Preview` (struct)
- `KnockManagementContracts1.V1.Partials.Preview.Interface` (protocol)
- `KnockManagementContracts1.V1.Partials.Preview.RequestValues` (enum)
- `KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunction.Layout` (struct)
- `KnockManagementContracts1.V1.Partials.Preview.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Partials.Reply` (enum)
- `KnockManagementContracts1.V1.Partials.Reply.Archive` (struct)
- `KnockManagementContracts1.V1.Partials.Reply.List` (struct)
- `KnockManagementContracts1.V1.Partials.Reply.Upsert` (struct)
- `KnockManagementContracts1.V1.Partials.Request` (enum)
- `KnockManagementContracts1.V1.Partials.Request.ArchiveQuery` (struct)
- `KnockManagementContracts1.V1.Partials.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.Partials.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Partials.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.Partials.Request.UpsertQuery` (struct)
- `KnockManagementContracts1.V1.Partials.Unarchive` (struct)
- `KnockManagementContracts1.V1.Partials.Unarchive.Interface` (protocol)
- `KnockManagementContracts1.V1.Partials.Unarchive.Reply` (enum)
- `KnockManagementContracts1.V1.Partials.Unarchive.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Partials.Unarchive.RequestValues` (enum)
- `KnockManagementContracts1.V1.Partials.Unarchive.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Partials.Validate` (struct)
- `KnockManagementContracts1.V1.Partials.Validate.Interface` (protocol)
- `KnockManagementContracts1.V1.Partials.Validate.Reply` (enum)
- `KnockManagementContracts1.V1.Partials.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Partials.Validate.RequestValues` (enum)
- `KnockManagementContracts1.V1.Partials.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Partials.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Sources` (struct)
- `KnockManagementContracts1.V1.Sources.Events` (struct)
- `KnockManagementContracts1.V1.Sources.Events.Interface` (protocol)
- `KnockManagementContracts1.V1.Sources.Events.Request` (enum)
- `KnockManagementContracts1.V1.Sources.Events.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Sources.Interface` (protocol)
- `KnockManagementContracts1.V1.Sources.Logs` (struct)
- `KnockManagementContracts1.V1.Sources.Logs.Interface` (protocol)
- `KnockManagementContracts1.V1.Sources.Logs.Request` (enum)
- `KnockManagementContracts1.V1.Sources.Logs.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Sources.Reply` (enum)
- `KnockManagementContracts1.V1.Sources.Reply.Upsert` (struct)
- `KnockManagementContracts1.V1.Sources.Request` (enum)
- `KnockManagementContracts1.V1.Sources.Request.DeleteQuery` (struct)
- `KnockManagementContracts1.V1.Sources.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.Sources.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Sources.Request.Rehearse` (struct)
- `KnockManagementContracts1.V1.Sources.Request.RehearseQuery` (struct)
- `KnockManagementContracts1.V1.Sources.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.Sources.Request.UpsertQuery` (struct)
- `KnockManagementContracts1.V1.Sources.Status` (struct)
- `KnockManagementContracts1.V1.Sources.Status.Interface` (protocol)
- `KnockManagementContracts1.V1.Sources.Status.Request` (enum)
- `KnockManagementContracts1.V1.Sources.Status.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.Variables` (struct)
- `KnockManagementContracts1.V1.Variables.Interface` (protocol)
- `KnockManagementContracts1.V1.Variables.Reply` (enum)
- `KnockManagementContracts1.V1.Variables.Reply.List` (struct)
- `KnockManagementContracts1.V1.Variables.Request` (enum)
- `KnockManagementContracts1.V1.Variables.Request.DeleteQuery` (struct)
- `KnockManagementContracts1.V1.Variables.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Variables.Request.ListQuery.TypeValue` (enum)
- `KnockManagementContracts1.V1.Variables.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.Variables.Request.Upsert.TypeValue` (enum)
- `KnockManagementContracts1.V1.Whoami` (struct)
- `KnockManagementContracts1.V1.Whoami.Interface` (protocol)
- `KnockManagementContracts1.V1.Workflows` (struct)
- `KnockManagementContracts1.V1.Workflows.Activate` (struct)
- `KnockManagementContracts1.V1.Workflows.Activate.Interface` (protocol)
- `KnockManagementContracts1.V1.Workflows.Activate.Reply` (enum)
- `KnockManagementContracts1.V1.Workflows.Activate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Workflows.Activate.RequestValues` (enum)
- `KnockManagementContracts1.V1.Workflows.Activate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Workflows.Activate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Discard` (struct)
- `KnockManagementContracts1.V1.Workflows.Discard.Interface` (protocol)
- `KnockManagementContracts1.V1.Workflows.Discard.Reply` (enum)
- `KnockManagementContracts1.V1.Workflows.Discard.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Workflows.Discard.RequestValues` (enum)
- `KnockManagementContracts1.V1.Workflows.Discard.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Interface` (protocol)
- `KnockManagementContracts1.V1.Workflows.Reply` (enum)
- `KnockManagementContracts1.V1.Workflows.Reply.Archive` (struct)
- `KnockManagementContracts1.V1.Workflows.Reply.List` (struct)
- `KnockManagementContracts1.V1.Workflows.Reply.Upsert` (struct)
- `KnockManagementContracts1.V1.Workflows.Request` (enum)
- `KnockManagementContracts1.V1.Workflows.Request.ArchiveQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Request.GetQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Request.ListQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Request.Upsert` (struct)
- `KnockManagementContracts1.V1.Workflows.Request.UpsertQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Run` (struct)
- `KnockManagementContracts1.V1.Workflows.Run.Interface` (protocol)
- `KnockManagementContracts1.V1.Workflows.Run.RequestValues` (enum)
- `KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Actor` (enum)
- `KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunction.Recipients` (enum)
- `KnockManagementContracts1.V1.Workflows.Run.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Steps` (struct)
- `KnockManagementContracts1.V1.Workflows.Steps.Interface` (protocol)
- `KnockManagementContracts1.V1.Workflows.Steps.Request` (enum)
- `KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate` (struct)
- `KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplate.Actor` (enum)
- `KnockManagementContracts1.V1.Workflows.Steps.Request.PreviewTemplateQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Unarchive` (struct)
- `KnockManagementContracts1.V1.Workflows.Unarchive.Interface` (protocol)
- `KnockManagementContracts1.V1.Workflows.Unarchive.Reply` (enum)
- `KnockManagementContracts1.V1.Workflows.Unarchive.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Workflows.Unarchive.RequestValues` (enum)
- `KnockManagementContracts1.V1.Workflows.Unarchive.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts1.V1.Workflows.Validate` (struct)
- `KnockManagementContracts1.V1.Workflows.Validate.Interface` (protocol)
- `KnockManagementContracts1.V1.Workflows.Validate.Reply` (enum)
- `KnockManagementContracts1.V1.Workflows.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Workflows.Validate.RequestValues` (enum)
- `KnockManagementContracts1.V1.Workflows.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts1.V1.Workflows.Validate.RequestValues.CallAsFunctionQuery` (struct)

### Knock_Management_Contracts_2

- `KnockManagementContracts2` (enum)
- `KnockManagementContracts2.V1` (enum)
- `KnockManagementContracts2.V1.ApiKeys` (struct)
- `KnockManagementContracts2.V1.ApiKeys.Exchange` (struct)
- `KnockManagementContracts2.V1.ApiKeys.Exchange.Interface` (protocol)
- `KnockManagementContracts2.V1.ApiKeys.Exchange.Reply` (enum)
- `KnockManagementContracts2.V1.ApiKeys.Exchange.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues` (enum)
- `KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.ApiKeys.Exchange.RequestValues.CallAsFunctionQuery.TypeValue` (enum)
- `KnockManagementContracts2.V1.ApiKeys.Interface` (protocol)
- `KnockManagementContracts2.V1.Audiences` (struct)
- `KnockManagementContracts2.V1.Audiences.Discard` (struct)
- `KnockManagementContracts2.V1.Audiences.Discard.Interface` (protocol)
- `KnockManagementContracts2.V1.Audiences.Discard.Reply` (enum)
- `KnockManagementContracts2.V1.Audiences.Discard.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Audiences.Discard.RequestValues` (enum)
- `KnockManagementContracts2.V1.Audiences.Discard.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Audiences.Interface` (protocol)
- `KnockManagementContracts2.V1.Audiences.Reply` (enum)
- `KnockManagementContracts2.V1.Audiences.Reply.Archive` (struct)
- `KnockManagementContracts2.V1.Audiences.Reply.List` (struct)
- `KnockManagementContracts2.V1.Audiences.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.Audiences.Request` (enum)
- `KnockManagementContracts2.V1.Audiences.Request.ArchiveQuery` (struct)
- `KnockManagementContracts2.V1.Audiences.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.Audiences.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.Audiences.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.Audiences.Request.UpsertQuery` (struct)
- `KnockManagementContracts2.V1.Audiences.Unarchive` (struct)
- `KnockManagementContracts2.V1.Audiences.Unarchive.Interface` (protocol)
- `KnockManagementContracts2.V1.Audiences.Unarchive.Reply` (enum)
- `KnockManagementContracts2.V1.Audiences.Unarchive.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Audiences.Unarchive.RequestValues` (enum)
- `KnockManagementContracts2.V1.Audiences.Unarchive.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Audiences.Validate` (struct)
- `KnockManagementContracts2.V1.Audiences.Validate.Interface` (protocol)
- `KnockManagementContracts2.V1.Audiences.Validate.Reply` (enum)
- `KnockManagementContracts2.V1.Audiences.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Audiences.Validate.RequestValues` (enum)
- `KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Audiences.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.AuditLogs` (struct)
- `KnockManagementContracts2.V1.AuditLogs.Interface` (protocol)
- `KnockManagementContracts2.V1.AuditLogs.Reply` (enum)
- `KnockManagementContracts2.V1.AuditLogs.Reply.List` (struct)
- `KnockManagementContracts2.V1.AuditLogs.Request` (enum)
- `KnockManagementContracts2.V1.AuditLogs.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.Action` (enum)
- `KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ActorId` (enum)
- `KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType` (enum)
- `KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.Choice` (enum)
- `KnockManagementContracts2.V1.AuditLogs.Request.ListQuery.ResourceType.List` (enum)
- `KnockManagementContracts2.V1.Billing` (struct)
- `KnockManagementContracts2.V1.Billing.Interface` (protocol)
- `KnockManagementContracts2.V1.Billing.Summary` (struct)
- `KnockManagementContracts2.V1.Billing.Summary.Interface` (protocol)
- `KnockManagementContracts2.V1.Branches` (struct)
- `KnockManagementContracts2.V1.Branches.Interface` (protocol)
- `KnockManagementContracts2.V1.Branches.Rebase` (struct)
- `KnockManagementContracts2.V1.Branches.Rebase.Interface` (protocol)
- `KnockManagementContracts2.V1.Branches.Rebase.RequestValues` (enum)
- `KnockManagementContracts2.V1.Branches.Rebase.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Branches.Reply` (enum)
- `KnockManagementContracts2.V1.Branches.Reply.List` (struct)
- `KnockManagementContracts2.V1.Branches.Request` (enum)
- `KnockManagementContracts2.V1.Branches.Request.DeleteQuery` (struct)
- `KnockManagementContracts2.V1.Branches.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.Branches.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.Branches.Request.UpdateQuery` (struct)
- `KnockManagementContracts2.V1.ChannelGroups` (struct)
- `KnockManagementContracts2.V1.ChannelGroups.Interface` (protocol)
- `KnockManagementContracts2.V1.ChannelGroups.Reply` (enum)
- `KnockManagementContracts2.V1.ChannelGroups.Reply.List` (struct)
- `KnockManagementContracts2.V1.ChannelGroups.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.ChannelGroups.Request` (enum)
- `KnockManagementContracts2.V1.ChannelGroups.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.ChannelGroups.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.Channels` (struct)
- `KnockManagementContracts2.V1.Channels.Interface` (protocol)
- `KnockManagementContracts2.V1.Channels.Reply` (enum)
- `KnockManagementContracts2.V1.Channels.Reply.List` (struct)
- `KnockManagementContracts2.V1.Channels.Request` (enum)
- `KnockManagementContracts2.V1.Channels.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.Guides` (struct)
- `KnockManagementContracts2.V1.Guides.Activate` (struct)
- `KnockManagementContracts2.V1.Guides.Activate.Interface` (protocol)
- `KnockManagementContracts2.V1.Guides.Activate.Reply` (enum)
- `KnockManagementContracts2.V1.Guides.Activate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Guides.Activate.RequestValues` (enum)
- `KnockManagementContracts2.V1.Guides.Activate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Guides.Discard` (struct)
- `KnockManagementContracts2.V1.Guides.Discard.Interface` (protocol)
- `KnockManagementContracts2.V1.Guides.Discard.Reply` (enum)
- `KnockManagementContracts2.V1.Guides.Discard.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Guides.Discard.RequestValues` (enum)
- `KnockManagementContracts2.V1.Guides.Discard.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Guides.Interface` (protocol)
- `KnockManagementContracts2.V1.Guides.Reply` (enum)
- `KnockManagementContracts2.V1.Guides.Reply.Archive` (struct)
- `KnockManagementContracts2.V1.Guides.Reply.List` (struct)
- `KnockManagementContracts2.V1.Guides.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.Guides.Request` (enum)
- `KnockManagementContracts2.V1.Guides.Request.ArchiveQuery` (struct)
- `KnockManagementContracts2.V1.Guides.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.Guides.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.Guides.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.Guides.Request.UpsertQuery` (struct)
- `KnockManagementContracts2.V1.Guides.Unarchive` (struct)
- `KnockManagementContracts2.V1.Guides.Unarchive.Interface` (protocol)
- `KnockManagementContracts2.V1.Guides.Unarchive.Reply` (enum)
- `KnockManagementContracts2.V1.Guides.Unarchive.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Guides.Unarchive.RequestValues` (enum)
- `KnockManagementContracts2.V1.Guides.Unarchive.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Guides.Validate` (struct)
- `KnockManagementContracts2.V1.Guides.Validate.Interface` (protocol)
- `KnockManagementContracts2.V1.Guides.Validate.Reply` (enum)
- `KnockManagementContracts2.V1.Guides.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Guides.Validate.RequestValues` (enum)
- `KnockManagementContracts2.V1.Guides.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Guides.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.HeadlessAccounts` (struct)
- `KnockManagementContracts2.V1.HeadlessAccounts.Challenge` (struct)
- `KnockManagementContracts2.V1.HeadlessAccounts.Challenge.Interface` (protocol)
- `KnockManagementContracts2.V1.HeadlessAccounts.Claim` (struct)
- `KnockManagementContracts2.V1.HeadlessAccounts.Claim.Interface` (protocol)
- `KnockManagementContracts2.V1.HeadlessAccounts.Claim.RequestValues` (enum)
- `KnockManagementContracts2.V1.HeadlessAccounts.Claim.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.HeadlessAccounts.Interface` (protocol)
- `KnockManagementContracts2.V1.HeadlessAccounts.Request` (enum)
- `KnockManagementContracts2.V1.HeadlessAccounts.Request.Create` (struct)
- `KnockManagementContracts2.V1.HeadlessAccounts.Request.Create.ProofOfWork` (struct)
- `KnockManagementContracts2.V1.HeadlessAccounts.Status` (struct)
- `KnockManagementContracts2.V1.HeadlessAccounts.Status.Interface` (protocol)
- `KnockManagementContracts2.V1.Members` (struct)
- `KnockManagementContracts2.V1.Members.Interface` (protocol)
- `KnockManagementContracts2.V1.Members.Reply` (enum)
- `KnockManagementContracts2.V1.Members.Reply.List` (struct)
- `KnockManagementContracts2.V1.Members.Request` (enum)
- `KnockManagementContracts2.V1.Members.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.PreferenceCategories` (struct)
- `KnockManagementContracts2.V1.PreferenceCategories.Interface` (protocol)
- `KnockManagementContracts2.V1.PreferenceCategories.Reply` (enum)
- `KnockManagementContracts2.V1.PreferenceCategories.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter.Interface` (protocol)
- `KnockManagementContracts2.V1.PreferenceCenter.Reply` (enum)
- `KnockManagementContracts2.V1.PreferenceCenter.Reply.Get` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter.Request` (enum)
- `KnockManagementContracts2.V1.PreferenceCenter.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter.Request.UpsertQuery` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter.Reset` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter.Reset.Interface` (protocol)
- `KnockManagementContracts2.V1.PreferenceCenter.Reset.Reply` (enum)
- `KnockManagementContracts2.V1.PreferenceCenter.Reset.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.PreferenceCenter.Reset.RequestValues` (enum)
- `KnockManagementContracts2.V1.PreferenceCenter.Reset.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.ReusableRequests` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Discard` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Discard.Interface` (protocol)
- `KnockManagementContracts2.V1.ReusableRequests.Discard.Reply` (enum)
- `KnockManagementContracts2.V1.ReusableRequests.Discard.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Discard.RequestValues` (enum)
- `KnockManagementContracts2.V1.ReusableRequests.Discard.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Interface` (protocol)
- `KnockManagementContracts2.V1.ReusableRequests.Reply` (enum)
- `KnockManagementContracts2.V1.ReusableRequests.Reply.Archive` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Reply.List` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Request` (enum)
- `KnockManagementContracts2.V1.ReusableRequests.Request.ArchiveQuery` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Request.UpsertQuery` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Unarchive` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Unarchive.Interface` (protocol)
- `KnockManagementContracts2.V1.ReusableRequests.Unarchive.Reply` (enum)
- `KnockManagementContracts2.V1.ReusableRequests.Unarchive.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Unarchive.RequestValues` (enum)
- `KnockManagementContracts2.V1.ReusableRequests.Unarchive.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Validate` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Validate.Interface` (protocol)
- `KnockManagementContracts2.V1.ReusableRequests.Validate.Reply` (enum)
- `KnockManagementContracts2.V1.ReusableRequests.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues` (enum)
- `KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.ReusableRequests.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Schemas` (struct)
- `KnockManagementContracts2.V1.Schemas.Interface` (protocol)
- `KnockManagementContracts2.V1.Schemas.Reply` (enum)
- `KnockManagementContracts2.V1.Schemas.Reply.Get` (struct)
- `KnockManagementContracts2.V1.Schemas.Reply.List` (struct)
- `KnockManagementContracts2.V1.Schemas.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.Schemas.Request` (enum)
- `KnockManagementContracts2.V1.Schemas.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.Schemas.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.Schemas.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.Schemas.Request.UpsertQuery` (struct)
- `KnockManagementContracts2.V1.Schemas.Validate` (struct)
- `KnockManagementContracts2.V1.Schemas.Validate.Interface` (protocol)
- `KnockManagementContracts2.V1.Schemas.Validate.RequestValues` (enum)
- `KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Schemas.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.SourceProviders` (struct)
- `KnockManagementContracts2.V1.SourceProviders.Interface` (protocol)
- `KnockManagementContracts2.V1.SourceProviders.Request` (enum)
- `KnockManagementContracts2.V1.SourceProviders.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.SourceProviders.Request.GetQuery.Include` (enum)
- `KnockManagementContracts2.V1.Tags` (struct)
- `KnockManagementContracts2.V1.Tags.Interface` (protocol)
- `KnockManagementContracts2.V1.Tags.Reply` (enum)
- `KnockManagementContracts2.V1.Tags.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.Tags.Request` (enum)
- `KnockManagementContracts2.V1.Tags.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.Templates` (struct)
- `KnockManagementContracts2.V1.Templates.Interface` (protocol)
- `KnockManagementContracts2.V1.Templates.Preview` (struct)
- `KnockManagementContracts2.V1.Templates.Preview.Interface` (protocol)
- `KnockManagementContracts2.V1.Templates.Preview.RequestValues` (enum)
- `KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunction.Actor` (enum)
- `KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunction.ChannelType` (enum)
- `KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunction.Layout` (struct)
- `KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunction.Template` (enum)
- `KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunction.Workflow` (struct)
- `KnockManagementContracts2.V1.Templates.Preview.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Translations` (struct)
- `KnockManagementContracts2.V1.Translations.Discard` (struct)
- `KnockManagementContracts2.V1.Translations.Discard.Interface` (protocol)
- `KnockManagementContracts2.V1.Translations.Discard.Reply` (enum)
- `KnockManagementContracts2.V1.Translations.Discard.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Translations.Discard.RequestValues` (enum)
- `KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery.Format` (enum)
- `KnockManagementContracts2.V1.Translations.Interface` (protocol)
- `KnockManagementContracts2.V1.Translations.Reply` (enum)
- `KnockManagementContracts2.V1.Translations.Reply.Archive` (struct)
- `KnockManagementContracts2.V1.Translations.Reply.Get` (struct)
- `KnockManagementContracts2.V1.Translations.Reply.List` (struct)
- `KnockManagementContracts2.V1.Translations.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.Translations.Request` (enum)
- `KnockManagementContracts2.V1.Translations.Request.ArchiveQuery` (struct)
- `KnockManagementContracts2.V1.Translations.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.Translations.Request.GetQuery.Format` (enum)
- `KnockManagementContracts2.V1.Translations.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.Translations.Request.ListQuery.Format` (enum)
- `KnockManagementContracts2.V1.Translations.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.Translations.Request.UpsertQuery` (struct)
- `KnockManagementContracts2.V1.Translations.Request.UpsertQuery.Format` (enum)
- `KnockManagementContracts2.V1.Translations.Unarchive` (struct)
- `KnockManagementContracts2.V1.Translations.Unarchive.Interface` (protocol)
- `KnockManagementContracts2.V1.Translations.Unarchive.Reply` (enum)
- `KnockManagementContracts2.V1.Translations.Unarchive.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Translations.Unarchive.RequestValues` (enum)
- `KnockManagementContracts2.V1.Translations.Unarchive.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Translations.Unarchive.RequestValues.CallAsFunctionQuery.Format` (enum)
- `KnockManagementContracts2.V1.Translations.Validate` (struct)
- `KnockManagementContracts2.V1.Translations.Validate.Interface` (protocol)
- `KnockManagementContracts2.V1.Translations.Validate.Reply` (enum)
- `KnockManagementContracts2.V1.Translations.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Translations.Validate.RequestValues` (enum)
- `KnockManagementContracts2.V1.Translations.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Translations.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Interface` (protocol)
- `KnockManagementContracts2.V1.WarehouseSyncs.Reply` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Reply.Archive` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Reply.List` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Request` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Request.ArchiveQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Request.UpsertQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Interface` (protocol)
- `KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Reply` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.RequestValues` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Run` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Run.Interface` (protocol)
- `KnockManagementContracts2.V1.WarehouseSyncs.Run.Reply` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Run.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Run.RequestValues` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Run.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Runs` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Runs.Interface` (protocol)
- `KnockManagementContracts2.V1.WarehouseSyncs.Runs.Reply` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Runs.Reply.List` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Runs.Request` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Runs.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Settings` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Settings.Interface` (protocol)
- `KnockManagementContracts2.V1.WarehouseSyncs.Settings.Reply` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Settings.Reply.Update` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.Update` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Settings.Request.UpdateQuery` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Validate` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Validate.Interface` (protocol)
- `KnockManagementContracts2.V1.WarehouseSyncs.Validate.Reply` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Validate.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Validate.RequestValues` (enum)
- `KnockManagementContracts2.V1.WarehouseSyncs.Validate.RequestValues.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.WarehouseSyncs.Validate.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Warehouses` (struct)
- `KnockManagementContracts2.V1.Warehouses.Interface` (protocol)
- `KnockManagementContracts2.V1.Warehouses.Reply` (enum)
- `KnockManagementContracts2.V1.Warehouses.Reply.Archive` (struct)
- `KnockManagementContracts2.V1.Warehouses.Reply.List` (struct)
- `KnockManagementContracts2.V1.Warehouses.Reply.Upsert` (struct)
- `KnockManagementContracts2.V1.Warehouses.Request` (enum)
- `KnockManagementContracts2.V1.Warehouses.Request.ArchiveQuery` (struct)
- `KnockManagementContracts2.V1.Warehouses.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.Warehouses.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.Warehouses.Request.Upsert` (struct)
- `KnockManagementContracts2.V1.Warehouses.Request.UpsertQuery` (struct)
- `KnockManagementContracts2.V1.Warehouses.Test` (struct)
- `KnockManagementContracts2.V1.Warehouses.Test.Interface` (protocol)
- `KnockManagementContracts2.V1.Warehouses.Test.Reply` (enum)
- `KnockManagementContracts2.V1.Warehouses.Test.Reply.CallAsFunction` (struct)
- `KnockManagementContracts2.V1.Warehouses.Test.RequestValues` (enum)
- `KnockManagementContracts2.V1.Warehouses.Test.RequestValues.CallAsFunctionQuery` (struct)
- `KnockManagementContracts2.V1.Webhooks` (struct)
- `KnockManagementContracts2.V1.Webhooks.Interface` (protocol)
- `KnockManagementContracts2.V1.Webhooks.Reply` (enum)
- `KnockManagementContracts2.V1.Webhooks.Reply.Archive` (struct)
- `KnockManagementContracts2.V1.Webhooks.Reply.Create` (struct)
- `KnockManagementContracts2.V1.Webhooks.Reply.List` (struct)
- `KnockManagementContracts2.V1.Webhooks.Reply.Update` (struct)
- `KnockManagementContracts2.V1.Webhooks.Request` (enum)
- `KnockManagementContracts2.V1.Webhooks.Request.ArchiveQuery` (struct)
- `KnockManagementContracts2.V1.Webhooks.Request.Create` (struct)
- `KnockManagementContracts2.V1.Webhooks.Request.CreateQuery` (struct)
- `KnockManagementContracts2.V1.Webhooks.Request.GetQuery` (struct)
- `KnockManagementContracts2.V1.Webhooks.Request.ListQuery` (struct)
- `KnockManagementContracts2.V1.Webhooks.Request.Update` (struct)
- `KnockManagementContracts2.V1.Webhooks.Request.UpdateQuery` (struct)

### Knock_Management_Types

- `Knock.Management` (enum)
- `Knock.Management.Alternatives` (struct)
- `Knock.Management.Alternatives.Buffer` (typealias)
- `Knock.Management.Alternatives.Failure` (typealias)
- `Knock.Management.Alternatives.Input` (typealias)
- `Knock.Management.Asset` (struct)
- `Knock.Management.AssetUpload` (struct)
- `Knock.Management.Audience` (enum)
- `Knock.Management.AudienceCondition` (struct)
- `Knock.Management.AudienceCondition.Operator` (enum)
- `Knock.Management.AudienceRequest` (enum)
- `Knock.Management.AudienceTrigger` (struct)
- `Knock.Management.AudienceTrigger.AudienceActionType` (enum)
- `Knock.Management.AudienceTrigger.TypeValue` (enum)
- `Knock.Management.AuditLog` (struct)
- `Knock.Management.AuditLog.Actor` (struct)
- `Knock.Management.AuditLog.Location` (struct)
- `Knock.Management.AuditLog.RequestSource` (enum)
- `Knock.Management.AuditLog.Resource` (struct)
- `Knock.Management.AuditLog.Resource.TypeValue` (enum)
- `Knock.Management.BillingCreditBlock` (struct)
- `Knock.Management.BillingCreditBlock.Status` (enum)
- `Knock.Management.BillingSummary` (struct)
- `Knock.Management.BillingSummary.Plan` (struct)
- `Knock.Management.BillingSummary.Plan.TypeValue` (enum)
- `Knock.Management.BillingUsageRecord` (struct)
- `Knock.Management.BillingUsageRecord.QuantityType` (enum)
- `Knock.Management.Branch` (struct)
- `Knock.Management.BrandingOverrides` (struct)
- `Knock.Management.Broadcast` (struct)
- `Knock.Management.Broadcast.Settings` (struct)
- `Knock.Management.Broadcast.Status` (enum)
- `Knock.Management.Broadcast.Steps` (enum)
- `Knock.Management.BroadcastRequest` (struct)
- `Knock.Management.BroadcastRequest.Settings` (struct)
- `Knock.Management.BroadcastRequest.Steps` (enum)
- `Knock.Management.BroadcastRunResponse` (struct)
- `Knock.Management.Channel` (struct)
- `Knock.Management.Channel.TypeValue` (enum)
- `Knock.Management.Channel.Visibility` (enum)
- `Knock.Management.Channel.VisibleIn` (enum)
- `Knock.Management.ChannelEnvironmentSettings` (struct)
- `Knock.Management.ChannelEnvironmentSettings.Conditions` (enum)
- `Knock.Management.ChannelGroup` (struct)
- `Knock.Management.ChannelGroup.ChannelType` (enum)
- `Knock.Management.ChannelGroup.Operator` (enum)
- `Knock.Management.ChannelGroup.Source` (enum)
- `Knock.Management.ChannelGroup.VisibleIn` (enum)
- `Knock.Management.ChannelGroupRequest` (struct)
- `Knock.Management.ChannelGroupRequest.ChannelType` (enum)
- `Knock.Management.ChannelGroupRequest.Operator` (enum)
- `Knock.Management.ChannelGroupRequest.VisibleIn` (enum)
- `Knock.Management.ChannelGroupRule` (struct)
- `Knock.Management.ChannelGroupRule.Operator` (enum)
- `Knock.Management.ChannelGroupRule.RuleType` (enum)
- `Knock.Management.ChannelGroupRuleRequest` (struct)
- `Knock.Management.ChannelGroupRuleRequest.Operator` (enum)
- `Knock.Management.ChannelGroupRuleRequest.RuleType` (enum)
- `Knock.Management.ChannelProvider` (struct)
- `Knock.Management.ChannelProvider.ChannelType` (enum)
- `Knock.Management.ChannelProviderSetting` (struct)
- `Knock.Management.ChannelProviderSetting.TypeValue` (enum)
- `Knock.Management.ChannelProvidersResponse` (struct)
- `Knock.Management.ChatChannelSettings` (struct)
- `Knock.Management.ChatTemplate` (struct)
- `Knock.Management.ChatTemplate.Settings` (struct)
- `Knock.Management.Choices` (struct)
- `Knock.Management.Choices.Buffer` (typealias)
- `Knock.Management.Choices.Failure` (typealias)
- `Knock.Management.Choices.Input` (typealias)
- `Knock.Management.CloneGoalRequest` (struct)
- `Knock.Management.Commit` (struct)
- `Knock.Management.Commit.Author` (struct)
- `Knock.Management.Commit.Resource` (struct)
- `Knock.Management.Commit.Resource.TypeValue` (enum)
- `Knock.Management.Condition` (struct)
- `Knock.Management.Condition.Operator` (enum)
- `Knock.Management.ConditionGroup` (enum)
- `Knock.Management.ConditionGroupAllMatch` (struct)
- `Knock.Management.ConditionGroupAnyMatch` (struct)
- `Knock.Management.ConditionGroupAnyMatch.Any` (enum)
- `Knock.Management.DelayTimeWindow` (struct)
- `Knock.Management.DelayTimeWindow.Day` (enum)
- `Knock.Management.DelayTimeWindow.TypeValue` (enum)
- `Knock.Management.Duration` (struct)
- `Knock.Management.Duration.Unit` (enum)
- `Knock.Management.DynamicAudience` (struct)
- `Knock.Management.DynamicAudience.Segments` (struct)
- `Knock.Management.DynamicAudience.TypeValue` (enum)
- `Knock.Management.DynamicAudienceRequest` (struct)
- `Knock.Management.DynamicAudienceRequest.Segments` (struct)
- `Knock.Management.DynamicAudienceRequest.TypeValue` (enum)
- `Knock.Management.EmailButtonSetBlock` (struct)
- `Knock.Management.EmailButtonSetBlock.LayoutAttrs` (struct)
- `Knock.Management.EmailButtonSetBlock.LayoutAttrs.HorizontalAlign` (enum)
- `Knock.Management.EmailButtonSetBlock.TypeValue` (enum)
- `Knock.Management.EmailButtonSetBlockButton` (struct)
- `Knock.Management.EmailButtonSetBlockButton.SizeAttrs` (struct)
- `Knock.Management.EmailButtonSetBlockButton.SizeAttrs.Size` (enum)
- `Knock.Management.EmailButtonSetBlockButton.StyleAttrs` (struct)
- `Knock.Management.EmailButtonSetBlockButton.Variant` (enum)
- `Knock.Management.EmailChannelSettings` (struct)
- `Knock.Management.EmailDividerBlock` (struct)
- `Knock.Management.EmailDividerBlock.LayoutAttrs` (struct)
- `Knock.Management.EmailDividerBlock.TypeValue` (enum)
- `Knock.Management.EmailHtmlBlock` (struct)
- `Knock.Management.EmailHtmlBlock.LayoutAttrs` (struct)
- `Knock.Management.EmailHtmlBlock.TypeValue` (enum)
- `Knock.Management.EmailImageBlock` (struct)
- `Knock.Management.EmailImageBlock.LayoutAttrs` (struct)
- `Knock.Management.EmailImageBlock.LayoutAttrs.HorizontalAlign` (enum)
- `Knock.Management.EmailImageBlock.StyleAttrs` (struct)
- `Knock.Management.EmailImageBlock.TypeValue` (enum)
- `Knock.Management.EmailLayout` (struct)
- `Knock.Management.EmailLayout.FooterLinks` (struct)
- `Knock.Management.EmailLayoutRequest` (struct)
- `Knock.Management.EmailLayoutRequest.FooterLinks` (struct)
- `Knock.Management.EmailMarkdownBlock` (struct)
- `Knock.Management.EmailMarkdownBlock.LayoutAttrs` (struct)
- `Knock.Management.EmailMarkdownBlock.TypeValue` (enum)
- `Knock.Management.EmailPartialBlock` (struct)
- `Knock.Management.EmailPartialBlock.LayoutAttrs` (struct)
- `Knock.Management.EmailPartialBlock.TypeValue` (enum)
- `Knock.Management.EmailTemplate` (struct)
- `Knock.Management.EmailTemplate.Settings` (struct)
- `Knock.Management.EmailTemplate.VisualBlocks` (enum)
- `Knock.Management.EmailTemplate.VisualBlocks.List` (enum)
- `Knock.Management.Environment` (struct)
- `Knock.Management.Environment.Owner` (enum)
- `Knock.Management.Environment.Visibility` (enum)
- `Knock.Management.EnvironmentDefaults` (struct)
- `Knock.Management.EnvironmentDefaultsPreferenceSet` (struct)
- `Knock.Management.EnvironmentDefaultsPreferenceSet.CommercialSubscribed` (enum)
- `Knock.Management.ExitCriteriaIntegrationSourceEvent` (struct)
- `Knock.Management.ExitCriteriaIntegrationSourceEvent.EventType` (enum)
- `Knock.Management.Failure` (typealias)
- `Knock.Management.Feedback` (struct)
- `Knock.Management.Goal` (struct)
- `Knock.Management.GoalAttachmentRequest` (struct)
- `Knock.Management.GoalCompletedEvent` (struct)
- `Knock.Management.GoalCompletedEvent.EventType` (enum)
- `Knock.Management.GoalCondition` (struct)
- `Knock.Management.GoalCondition.Event` (enum)
- `Knock.Management.GoalRequest` (struct)
- `Knock.Management.GoalResourceAttachment` (struct)
- `Knock.Management.GoalResourceAttachment.ResourceType` (enum)
- `Knock.Management.Guide` (struct)
- `Knock.Management.Guide.GuideAudienceConditions` (enum)
- `Knock.Management.Guide.TargetPropertyConditions` (enum)
- `Knock.Management.GuideActivationParams` (enum)
- `Knock.Management.GuideActivationParams.GuideBooleanActivationParams` (struct)
- `Knock.Management.GuideActivationParams.GuideScheduledActivationParams` (struct)
- `Knock.Management.GuideActivationUrlPattern` (struct)
- `Knock.Management.GuideActivationUrlPattern.Directive` (enum)
- `Knock.Management.GuideActivationUrlRule` (struct)
- `Knock.Management.GuideActivationUrlRule.Directive` (enum)
- `Knock.Management.GuideActivationUrlRule.Operator` (enum)
- `Knock.Management.GuideActivationUrlRule.Variable` (enum)
- `Knock.Management.GuideGroup` (struct)
- `Knock.Management.GuideGroup.DisplayInterval` (enum)
- `Knock.Management.GuideGroupDisplayInterval` (struct)
- `Knock.Management.GuideGroupDisplayInterval.Unit` (enum)
- `Knock.Management.GuideGroupDisplaySequence` (struct)
- `Knock.Management.GuideGroupRequest` (struct)
- `Knock.Management.GuideGroupRequest.DisplayInterval` (enum)
- `Knock.Management.GuideRequest` (struct)
- `Knock.Management.GuideRequest.GuideAudienceConditions` (enum)
- `Knock.Management.GuideRequest.TargetPropertyConditions` (enum)
- `Knock.Management.GuideStep` (struct)
- `Knock.Management.HeadlessAccount` (struct)
- `Knock.Management.HeadlessAccount.Status` (enum)
- `Knock.Management.HeadlessAccountChallenge` (struct)
- `Knock.Management.HeadlessAccountChallenge.Algorithm` (enum)
- `Knock.Management.HeadlessAccountClaim` (struct)
- `Knock.Management.HeadlessAccountStatus` (struct)
- `Knock.Management.HeadlessAccountStatus.Status` (enum)
- `Knock.Management.HeadlessAccountStatus.UsageLimits` (struct)
- `Knock.Management.InAppFeedChannelSettings` (struct)
- `Knock.Management.InAppFeedTemplate` (struct)
- `Knock.Management.InAppFeedTemplate.ActionButtons` (struct)
- `Knock.Management.InlineIdentifyUserRequest` (struct)
- `Knock.Management.ItemSchema` (struct)
- `Knock.Management.ItemSchema.ItemType` (enum)
- `Knock.Management.ItemSchemaProperty` (struct)
- `Knock.Management.ItemSchemaRequest` (struct)
- `Knock.Management.Member` (struct)
- `Knock.Management.Member.Role` (enum)
- `Knock.Management.MemberUser` (struct)
- `Knock.Management.MessageType` (struct)
- `Knock.Management.MessageType.Owner` (enum)
- `Knock.Management.MessageTypeBooleanField` (struct)
- `Knock.Management.MessageTypeBooleanField.Settings` (struct)
- `Knock.Management.MessageTypeBooleanField.TypeValue` (enum)
- `Knock.Management.MessageTypeButtonField` (struct)
- `Knock.Management.MessageTypeButtonField.Settings` (struct)
- `Knock.Management.MessageTypeButtonField.TypeValue` (enum)
- `Knock.Management.MessageTypeColorField` (struct)
- `Knock.Management.MessageTypeColorField.Settings` (struct)
- `Knock.Management.MessageTypeColorField.TypeValue` (enum)
- `Knock.Management.MessageTypeImageField` (struct)
- `Knock.Management.MessageTypeImageField.Settings` (struct)
- `Knock.Management.MessageTypeImageField.TypeValue` (enum)
- `Knock.Management.MessageTypeJsonField` (struct)
- `Knock.Management.MessageTypeJsonField.Settings` (struct)
- `Knock.Management.MessageTypeJsonField.TypeValue` (enum)
- `Knock.Management.MessageTypeListField` (struct)
- `Knock.Management.MessageTypeListField.Settings` (struct)
- `Knock.Management.MessageTypeListField.TypeValue` (enum)
- `Knock.Management.MessageTypeMarkdownField` (struct)
- `Knock.Management.MessageTypeMarkdownField.Settings` (struct)
- `Knock.Management.MessageTypeMarkdownField.TypeValue` (enum)
- `Knock.Management.MessageTypeMultiSelectField` (struct)
- `Knock.Management.MessageTypeMultiSelectField.Settings` (struct)
- `Knock.Management.MessageTypeMultiSelectField.Settings.Options` (struct)
- `Knock.Management.MessageTypeMultiSelectField.TypeValue` (enum)
- `Knock.Management.MessageTypeNumberField` (struct)
- `Knock.Management.MessageTypeNumberField.Settings` (struct)
- `Knock.Management.MessageTypeNumberField.TypeValue` (enum)
- `Knock.Management.MessageTypeRequest` (struct)
- `Knock.Management.MessageTypeSelectField` (struct)
- `Knock.Management.MessageTypeSelectField.Settings` (struct)
- `Knock.Management.MessageTypeSelectField.Settings.Options` (struct)
- `Knock.Management.MessageTypeSelectField.TypeValue` (enum)
- `Knock.Management.MessageTypeTextField` (struct)
- `Knock.Management.MessageTypeTextField.Settings` (struct)
- `Knock.Management.MessageTypeTextField.TypeValue` (enum)
- `Knock.Management.MessageTypeTextareaField` (struct)
- `Knock.Management.MessageTypeTextareaField.Settings` (struct)
- `Knock.Management.MessageTypeTextareaField.TypeValue` (enum)
- `Knock.Management.MessageTypeUrlField` (struct)
- `Knock.Management.MessageTypeUrlField.Settings` (struct)
- `Knock.Management.MessageTypeUrlField.TypeValue` (enum)
- `Knock.Management.MessageTypeVariant` (struct)
- `Knock.Management.MessageTypeVariant.Fields` (enum)
- `Knock.Management.PageInfo` (struct)
- `Knock.Management.Partial` (struct)
- `Knock.Management.Partial.InputSchema` (enum)
- `Knock.Management.Partial.TypeValue` (enum)
- `Knock.Management.PartialRequest` (struct)
- `Knock.Management.PartialRequest.InputSchema` (enum)
- `Knock.Management.PartialRequest.TypeValue` (enum)
- `Knock.Management.PreferenceCategoriesResponse` (struct)
- `Knock.Management.PreferenceCategory` (struct)
- `Knock.Management.PreviewEmailLayoutResponse` (struct)
- `Knock.Management.PreviewEmailLayoutResponse.Errors` (struct)
- `Knock.Management.PreviewEmailLayoutResponse.Layout` (struct)
- `Knock.Management.PreviewEmailLayoutResponse.Result` (enum)
- `Knock.Management.PreviewPartialResponse` (struct)
- `Knock.Management.PreviewPartialResponse.Errors` (struct)
- `Knock.Management.PreviewPartialResponse.Result` (enum)
- `Knock.Management.PreviewPartialResponse.TypeValue` (enum)
- `Knock.Management.PreviewTemplateResponse` (struct)
- `Knock.Management.PreviewTemplateResponse.ContentType` (enum)
- `Knock.Management.PreviewTemplateResponse.Errors` (struct)
- `Knock.Management.PreviewTemplateResponse.Result` (enum)
- `Knock.Management.PreviewTemplateResponse.Template` (enum)
- `Knock.Management.PreviewWorkflowTemplateResponse` (struct)
- `Knock.Management.PreviewWorkflowTemplateResponse.ContentType` (enum)
- `Knock.Management.PreviewWorkflowTemplateResponse.Result` (enum)
- `Knock.Management.PreviewWorkflowTemplateResponse.Template` (enum)
- `Knock.Management.PromoteGroup` (struct)
- `Knock.Management.PromoteGroup.Actor` (struct)
- `Knock.Management.PromoteGroup.SourceType` (enum)
- `Knock.Management.PushChannelSettings` (struct)
- `Knock.Management.PushTemplate` (struct)
- `Knock.Management.PushTemplate.Settings` (struct)
- `Knock.Management.PushTemplate.Settings.DeliveryType` (enum)
- `Knock.Management.RecipientReference` (enum)
- `Knock.Management.RecipientReference.ObjectRecipientReference` (struct)
- `Knock.Management.RequestTemplate` (struct)
- `Knock.Management.RequestTemplate.Headers` (enum)
- `Knock.Management.RequestTemplate.Headers.List` (struct)
- `Knock.Management.RequestTemplate.Method` (enum)
- `Knock.Management.RequestTemplate.QueryParams` (enum)
- `Knock.Management.RequestTemplate.QueryParams.List` (struct)
- `Knock.Management.ReusableRequest` (struct)
- `Knock.Management.ReusableRequest.Conditions` (enum)
- `Knock.Management.ReusableRequest.TypeValue` (enum)
- `Knock.Management.ReusableRequestRequest` (struct)
- `Knock.Management.ReusableRequestRequest.Conditions` (enum)
- `Knock.Management.ReusableRequestRequest.TypeValue` (enum)
- `Knock.Management.ReusableRequestSettings` (struct)
- `Knock.Management.ReusableRequestSettings.Headers` (enum)
- `Knock.Management.ReusableRequestSettings.Headers.List` (struct)
- `Knock.Management.ReusableRequestSettings.Method` (enum)
- `Knock.Management.ReusableRequestSettings.QueryParams` (enum)
- `Knock.Management.ReusableRequestSettings.QueryParams.List` (struct)
- `Knock.Management.RunWorkflowResponse` (struct)
- `Knock.Management.SendWindow` (struct)
- `Knock.Management.SendWindow.Day` (enum)
- `Knock.Management.SendWindow.TypeValue` (enum)
- `Knock.Management.ShowWorkflowResponse` (struct)
- `Knock.Management.ShowWorkflowResponse.Conditions` (enum)
- `Knock.Management.ShowWorkflowResponse.CreatedBy` (enum)
- `Knock.Management.ShowWorkflowResponse.ExitCriteria` (struct)
- `Knock.Management.ShowWorkflowResponse.ExitCriteria.Event` (enum)
- `Knock.Management.ShowWorkflowResponse.Settings` (struct)
- `Knock.Management.ShowWorkflowResponse.TriggerFrequency` (enum)
- `Knock.Management.ShowWorkflowResponse.UpdatedBy` (enum)
- `Knock.Management.SmsChannelSettings` (struct)
- `Knock.Management.SmsTemplate` (struct)
- `Knock.Management.SmsTemplate.Settings` (enum)
- `Knock.Management.SmsTemplate.Settings.Object` (struct)
- `Knock.Management.Source` (struct)
- `Knock.Management.SourceEnvironmentSettings` (struct)
- `Knock.Management.SourceEnvironmentSettings.Settings` (struct)
- `Knock.Management.SourceEvent` (struct)
- `Knock.Management.SourceEventActionMapping` (struct)
- `Knock.Management.SourceEventActionMapping.ActionType` (enum)
- `Knock.Management.SourceEventTrigger` (struct)
- `Knock.Management.SourceEventTrigger.EventType` (enum)
- `Knock.Management.SourceEventTrigger.TypeValue` (enum)
- `Knock.Management.SourceEventsResponse` (struct)
- `Knock.Management.SourceLog` (struct)
- `Knock.Management.SourceLogAction` (struct)
- `Knock.Management.SourceLogsResponse` (struct)
- `Knock.Management.SourcePreprocessScript` (struct)
- `Knock.Management.SourcePreprocessScript.Language` (enum)
- `Knock.Management.SourceProviderResponse` (struct)
- `Knock.Management.SourceProviderResponse.DefaultActionMappings` (struct)
- `Knock.Management.SourceProviderResponse.DefaultActionMappings.ActionType` (enum)
- `Knock.Management.SourceProviderResponse.DefaultSettings` (struct)
- `Knock.Management.SourceProviderResponse.DefaultSettings.PreprocessingScript` (struct)
- `Knock.Management.SourceProviderResponse.DefaultSettings.PreprocessingScript.Language` (enum)
- `Knock.Management.SourceProviderResponse.ExamplePayloads` (struct)
- `Knock.Management.SourceProviderResponse.Provider` (struct)
- `Knock.Management.SourceProviderResponse.Provider.Branding` (struct)
- `Knock.Management.SourceProviderResponse.Provider.Branding.Colors` (struct)
- `Knock.Management.SourceProviderResponse.Provider.Branding.WordmarkImages` (struct)
- `Knock.Management.SourceProviderResponse.Provider.Categories` (enum)
- `Knock.Management.SourceProvidersResponse` (struct)
- `Knock.Management.SourceProvidersResponse.Entries` (struct)
- `Knock.Management.SourceProvidersResponse.Entries.Provider` (struct)
- `Knock.Management.SourceRehearseResponse` (struct)
- `Knock.Management.SourceRehearseResponse.Errors` (struct)
- `Knock.Management.SourceRehearseResponse.Status` (enum)
- `Knock.Management.SourceRequest` (struct)
- `Knock.Management.SourceRequest.EnvironmentSettings` (struct)
- `Knock.Management.SourceRequest.EnvironmentSettings.Mappings` (struct)
- `Knock.Management.SourceRequest.EnvironmentSettings.Mappings.ActionType` (enum)
- `Knock.Management.SourceRequest.EnvironmentSettings.Settings` (struct)
- `Knock.Management.SourceStatusResponse` (struct)
- `Knock.Management.SourceStatusResponse.MappingsRequiringCommit` (struct)
- `Knock.Management.SourceStatusResponse.MappingsRequiringCommit.ActionType` (enum)
- `Knock.Management.SourceStatusResponse.MappingsRequiringCommit.Status` (enum)
- `Knock.Management.SourcesResponse` (struct)
- `Knock.Management.SourcesResponse.Entries` (struct)
- `Knock.Management.StaticAudience` (struct)
- `Knock.Management.StaticAudience.TypeValue` (enum)
- `Knock.Management.StaticAudienceRequest` (struct)
- `Knock.Management.StaticAudienceRequest.TypeValue` (enum)
- `Knock.Management.Tag` (struct)
- `Knock.Management.TagRequest` (struct)
- `Knock.Management.TagsResponse` (struct)
- `Knock.Management.Translation` (struct)
- `Knock.Management.Translation.Format` (enum)
- `Knock.Management.TranslationCommitResourceMetadata` (struct)
- `Knock.Management.TranslationRequest` (struct)
- `Knock.Management.TranslationRequest.Format` (enum)
- `Knock.Management.TriggerParameters` (struct)
- `Knock.Management.ValidateItemSchemaResponse` (struct)
- `Knock.Management.Variable` (struct)
- `Knock.Management.Variable.Owner` (enum)
- `Knock.Management.Variable.TypeValue` (enum)
- `Knock.Management.Warehouse` (struct)
- `Knock.Management.Warehouse.ConnectionStatus` (enum)
- `Knock.Management.Warehouse.TypeValue` (enum)
- `Knock.Management.WarehouseRequest` (struct)
- `Knock.Management.WarehouseRequest.TypeValue` (enum)
- `Knock.Management.WarehouseSync` (struct)
- `Knock.Management.WarehouseSync.LastFailure` (struct)
- `Knock.Management.WarehouseSync.LastFailure.Stage` (enum)
- `Knock.Management.WarehouseSync.Status` (enum)
- `Knock.Management.WarehouseSync.TargetType` (enum)
- `Knock.Management.WarehouseSyncChangeTracking` (struct)
- `Knock.Management.WarehouseSyncMapping` (struct)
- `Knock.Management.WarehouseSyncMapping.OnNull` (enum)
- `Knock.Management.WarehouseSyncRequest` (struct)
- `Knock.Management.WarehouseSyncRequest.TargetType` (enum)
- `Knock.Management.WarehouseSyncRun` (struct)
- `Knock.Management.WarehouseSyncRun.Error` (struct)
- `Knock.Management.WarehouseSyncRun.Error.Stage` (enum)
- `Knock.Management.WarehouseSyncRun.Status` (enum)
- `Knock.Management.WarehouseSyncSource` (struct)
- `Knock.Management.WarehouseSyncSource.Mode` (enum)
- `Knock.Management.WarehouseSyncTarget` (struct)
- `Knock.Management.Webhook` (struct)
- `Knock.Management.WebhookRequest` (struct)
- `Knock.Management.WebhookTemplate` (struct)
- `Knock.Management.WebhookTemplate.Headers` (struct)
- `Knock.Management.WebhookTemplate.Method` (enum)
- `Knock.Management.WebhookTemplate.QueryParams` (struct)
- `Knock.Management.WhoamiResponse` (struct)
- `Knock.Management.WhoamiResponse.AccountFeatures` (struct)
- `Knock.Management.WhoamiResponse.TypeValue` (enum)
- `Knock.Management.Workflow` (struct)
- `Knock.Management.Workflow.Conditions` (enum)
- `Knock.Management.Workflow.ExitCriteria` (struct)
- `Knock.Management.Workflow.ExitCriteria.Event` (enum)
- `Knock.Management.Workflow.Settings` (struct)
- `Knock.Management.Workflow.TriggerFrequency` (enum)
- `Knock.Management.WorkflowAIAgentStep` (struct)
- `Knock.Management.WorkflowAIAgentStep.Conditions` (enum)
- `Knock.Management.WorkflowAIAgentStep.Settings` (struct)
- `Knock.Management.WorkflowAIAgentStep.Settings.Model` (enum)
- `Knock.Management.WorkflowAIAgentStep.Settings.ResponseType` (enum)
- `Knock.Management.WorkflowAIAgentStep.TypeValue` (enum)
- `Knock.Management.WorkflowBatchStep` (struct)
- `Knock.Management.WorkflowBatchStep.Conditions` (enum)
- `Knock.Management.WorkflowBatchStep.Settings` (struct)
- `Knock.Management.WorkflowBatchStep.Settings.BatchExecutionMode` (enum)
- `Knock.Management.WorkflowBatchStep.Settings.BatchOrder` (enum)
- `Knock.Management.WorkflowBatchStep.Settings.BatchWindow` (enum)
- `Knock.Management.WorkflowBatchStep.Settings.BatchWindowExtensionLimit` (enum)
- `Knock.Management.WorkflowBatchStep.Settings.BatchWindowType` (enum)
- `Knock.Management.WorkflowBatchStep.Settings.WorkflowVersionMode` (enum)
- `Knock.Management.WorkflowBatchStep.TypeValue` (enum)
- `Knock.Management.WorkflowBranchStep` (struct)
- `Knock.Management.WorkflowBranchStep.Branches` (struct)
- `Knock.Management.WorkflowBranchStep.Branches.Conditions` (enum)
- `Knock.Management.WorkflowBranchStep.TypeValue` (enum)
- `Knock.Management.WorkflowChatStep` (struct)
- `Knock.Management.WorkflowChatStep.ChannelOverrides` (enum)
- `Knock.Management.WorkflowChatStep.Conditions` (enum)
- `Knock.Management.WorkflowChatStep.TypeValue` (enum)
- `Knock.Management.WorkflowDelayStep` (struct)
- `Knock.Management.WorkflowDelayStep.Conditions` (enum)
- `Knock.Management.WorkflowDelayStep.Settings` (struct)
- `Knock.Management.WorkflowDelayStep.Settings.DelayFor` (enum)
- `Knock.Management.WorkflowDelayStep.Settings.WorkflowVersionMode` (enum)
- `Knock.Management.WorkflowDelayStep.TypeValue` (enum)
- `Knock.Management.WorkflowEmailStep` (struct)
- `Knock.Management.WorkflowEmailStep.ChannelOverrides` (enum)
- `Knock.Management.WorkflowEmailStep.Conditions` (enum)
- `Knock.Management.WorkflowEmailStep.TypeValue` (enum)
- `Knock.Management.WorkflowFetchStep` (struct)
- `Knock.Management.WorkflowFetchStep.Conditions` (enum)
- `Knock.Management.WorkflowFetchStep.TypeValue` (enum)
- `Knock.Management.WorkflowInAppFeedStep` (struct)
- `Knock.Management.WorkflowInAppFeedStep.ChannelOverrides` (enum)
- `Knock.Management.WorkflowInAppFeedStep.Conditions` (enum)
- `Knock.Management.WorkflowInAppFeedStep.TypeValue` (enum)
- `Knock.Management.WorkflowInAppGuideStep` (struct)
- `Knock.Management.WorkflowInAppGuideStep.ChannelType` (enum)
- `Knock.Management.WorkflowInAppGuideStep.Conditions` (enum)
- `Knock.Management.WorkflowInAppGuideStep.TypeValue` (enum)
- `Knock.Management.WorkflowPushStep` (struct)
- `Knock.Management.WorkflowPushStep.ChannelOverrides` (enum)
- `Knock.Management.WorkflowPushStep.Conditions` (enum)
- `Knock.Management.WorkflowPushStep.TypeValue` (enum)
- `Knock.Management.WorkflowRandomCohortStep` (struct)
- `Knock.Management.WorkflowRandomCohortStep.TypeValue` (enum)
- `Knock.Management.WorkflowRandomCohortStepBranch` (struct)
- `Knock.Management.WorkflowRequest` (struct)
- `Knock.Management.WorkflowRequest.Conditions` (enum)
- `Knock.Management.WorkflowRequest.ExitCriteria` (struct)
- `Knock.Management.WorkflowRequest.ExitCriteria.Event` (enum)
- `Knock.Management.WorkflowRequest.Settings` (struct)
- `Knock.Management.WorkflowRequest.TriggerFrequency` (enum)
- `Knock.Management.WorkflowSmsStep` (struct)
- `Knock.Management.WorkflowSmsStep.ChannelOverrides` (enum)
- `Knock.Management.WorkflowSmsStep.Conditions` (enum)
- `Knock.Management.WorkflowSmsStep.TypeValue` (enum)
- `Knock.Management.WorkflowStep` (enum)
- `Knock.Management.WorkflowThrottleStep` (struct)
- `Knock.Management.WorkflowThrottleStep.Conditions` (enum)
- `Knock.Management.WorkflowThrottleStep.Settings` (struct)
- `Knock.Management.WorkflowThrottleStep.Settings.ThrottleWindow` (enum)
- `Knock.Management.WorkflowThrottleStep.TypeValue` (enum)
- `Knock.Management.WorkflowTriggerEvents` (enum)
- `Knock.Management.WorkflowTriggerWorkflowStep` (struct)
- `Knock.Management.WorkflowTriggerWorkflowStep.Conditions` (enum)
- `Knock.Management.WorkflowTriggerWorkflowStep.Settings` (struct)
- `Knock.Management.WorkflowTriggerWorkflowStep.TypeValue` (enum)
- `Knock.Management.WorkflowUpdateAudienceStep` (struct)
- `Knock.Management.WorkflowUpdateAudienceStep.Conditions` (enum)
- `Knock.Management.WorkflowUpdateAudienceStep.Settings` (struct)
- `Knock.Management.WorkflowUpdateAudienceStep.Settings.Action` (enum)
- `Knock.Management.WorkflowUpdateAudienceStep.TypeValue` (enum)
- `Knock.Management.WorkflowUpdateDataStep` (struct)
- `Knock.Management.WorkflowUpdateDataStep.Conditions` (enum)
- `Knock.Management.WorkflowUpdateDataStep.Settings` (struct)
- `Knock.Management.WorkflowUpdateDataStep.TypeValue` (enum)
- `Knock.Management.WorkflowUpdateObjectStep` (struct)
- `Knock.Management.WorkflowUpdateObjectStep.Conditions` (enum)
- `Knock.Management.WorkflowUpdateObjectStep.Settings` (struct)
- `Knock.Management.WorkflowUpdateObjectStep.TypeValue` (enum)
- `Knock.Management.WorkflowUpdateTenantStep` (struct)
- `Knock.Management.WorkflowUpdateTenantStep.Conditions` (enum)
- `Knock.Management.WorkflowUpdateTenantStep.Settings` (struct)
- `Knock.Management.WorkflowUpdateTenantStep.Settings.RecipientMode` (enum)
- `Knock.Management.WorkflowUpdateTenantStep.TypeValue` (enum)
- `Knock.Management.WorkflowUpdateUserStep` (struct)
- `Knock.Management.WorkflowUpdateUserStep.Conditions` (enum)
- `Knock.Management.WorkflowUpdateUserStep.Settings` (struct)
- `Knock.Management.WorkflowUpdateUserStep.Settings.RecipientMode` (enum)
- `Knock.Management.WorkflowUpdateUserStep.TypeValue` (enum)
- `Knock.Management.WorkflowWaitForEventAudienceEvent` (struct)
- `Knock.Management.WorkflowWaitForEventAudienceEvent.EventKey` (enum)
- `Knock.Management.WorkflowWaitForEventAudienceEvent.EventType` (enum)
- `Knock.Management.WorkflowWaitForEventIntegrationSourceEvent` (struct)
- `Knock.Management.WorkflowWaitForEventIntegrationSourceEvent.EventType` (enum)
- `Knock.Management.WorkflowWaitForEventMessageEvent` (struct)
- `Knock.Management.WorkflowWaitForEventMessageEvent.EventKey` (enum)
- `Knock.Management.WorkflowWaitForEventMessageEvent.EventType` (enum)
- `Knock.Management.WorkflowWaitForEventMessageEvent.SourceType` (enum)
- `Knock.Management.WorkflowWaitForEventRecipientEvent` (struct)
- `Knock.Management.WorkflowWaitForEventRecipientEvent.EventType` (enum)
- `Knock.Management.WorkflowWaitForEventStep` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Conditions` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object.ExpiresAfter` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object.MatchConditions` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object.OnMatch` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object.OnTimeout` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object2` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object2.ExpiresAfter` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object2.MatchConditions` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object2.OnMatch` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object2.OnTimeout` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object3` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object3.ExpiresAfter` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object3.MatchConditions` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object3.OnMatch` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object3.OnTimeout` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object4` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object4.ExpiresAfter` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object4.MatchConditions` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object4.OnMatch` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object4.OnTimeout` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object5` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object5.ExpiresAfter` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object5.MatchConditions` (struct)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object5.OnMatch` (enum)
- `Knock.Management.WorkflowWaitForEventStep.Settings.Object5.OnTimeout` (enum)
- `Knock.Management.WorkflowWaitForEventStep.TypeValue` (enum)
- `Knock.Management.WorkflowWaitForEventWorkflowEvent` (struct)
- `Knock.Management.WorkflowWaitForEventWorkflowEvent.EventKey` (enum)
- `Knock.Management.WorkflowWaitForEventWorkflowEvent.EventType` (enum)
- `Knock.Management.WorkflowWebhookStep` (struct)
- `Knock.Management.WorkflowWebhookStep.Conditions` (enum)
- `Knock.Management.WorkflowWebhookStep.TypeValue` (enum)

### Knock_Test_Support

- `KnockContracts.API.Laws` (enum)
- `KnockManagementContracts.API.Laws` (enum)

### Knock_Types

- `Knock.AWSSNSPushChannelDataDevicesOnly` (struct)
- `Knock.AWSSNSPushChannelDataDevicesOnly.Devices` (struct)
- `Knock.AWSSNSPushChannelDataFull` (struct)
- `Knock.AWSSNSPushChannelDataFull.Devices` (struct)
- `Knock.AWSSNSPushChannelDataTargetARNsOnly` (struct)
- `Knock.Activity` (struct)
- `Knock.Activity.Actor` (enum)
- `Knock.Alternatives` (struct)
- `Knock.Alternatives.Buffer` (typealias)
- `Knock.Alternatives.Failure` (typealias)
- `Knock.Alternatives.Input` (typealias)
- `Knock.AudienceMember` (struct)
- `Knock.AudienceMemberRequest` (struct)
- `Knock.AudienceMemberRequest.User` (struct)
- `Knock.AudienceMemberRequest.User.ChannelData` (enum)
- `Knock.Block` (struct)
- `Knock.Block.TypeValue` (enum)
- `Knock.BulkOperation` (struct)
- `Knock.BulkOperation.ErrorItems` (struct)
- `Knock.BulkOperation.Status` (enum)
- `Knock.BulkPreferenceSetRequest` (struct)
- `Knock.BulkPreferenceSetRequest.Categories` (enum)
- `Knock.BulkPreferenceSetRequest.ChannelTypes` (enum)
- `Knock.BulkPreferenceSetRequest.Channels` (enum)
- `Knock.BulkPreferenceSetRequest.Channels.PreferenceSetChannels` (enum)
- `Knock.BulkPreferenceSetRequest.CommercialSubscribed` (enum)
- `Knock.BulkPreferenceSetRequest.PersistenceStrategy` (enum)
- `Knock.BulkPreferenceSetRequest.Workflows` (enum)
- `Knock.BulkSetObjectRequest` (struct)
- `Knock.BulkSetObjectRequest.ChannelData` (enum)
- `Knock.BulkSetObjectRequest.ChannelData.InlineChannelDataRequest` (enum)
- `Knock.BulkSetObjectRequest.Preferences` (enum)
- `Knock.ChannelData` (struct)
- `Knock.ChannelData.Data` (enum)
- `Knock.ChannelData.Provider` (enum)
- `Knock.ChannelsForMsTeamsProviderResponse` (struct)
- `Knock.ChannelsForMsTeamsProviderResponse.MsTeamsChannels` (struct)
- `Knock.ChannelsForSlackProviderResponse` (struct)
- `Knock.ChannelsForSlackProviderResponse.SlackChannels` (struct)
- `Knock.Choices` (struct)
- `Knock.Choices.Buffer` (typealias)
- `Knock.Choices.Failure` (typealias)
- `Knock.Choices.Input` (typealias)
- `Knock.Condition` (struct)
- `Knock.Condition.Operator` (enum)
- `Knock.DiscordChannelConnection` (struct)
- `Knock.DiscordChannelData` (struct)
- `Knock.DiscordChannelData.Connections` (enum)
- `Knock.DiscordIncomingWebhookConnection` (struct)
- `Knock.DiscordIncomingWebhookConnection.IncomingWebhook` (struct)
- `Knock.GuideActionResponse` (struct)
- `Knock.GuidesResponse` (struct)
- `Knock.GuidesResponse.Entries` (struct)
- `Knock.GuidesResponse.Entries.ActivationUrlPatterns` (struct)
- `Knock.GuidesResponse.Entries.ActivationUrlRules` (struct)
- `Knock.GuidesResponse.Entries.Steps` (struct)
- `Knock.GuidesResponse.Entries.Steps.Message` (struct)
- `Knock.GuidesResponse.GuideGroups` (struct)
- `Knock.GuidesResponse.IneligibleGuides` (struct)
- `Knock.GuidesResponse.IneligibleGuides.Reason` (enum)
- `Knock.InAppFeedItem` (struct)
- `Knock.InAppFeedItem.Blocks` (enum)
- `Knock.InAppFeedItem.Source` (struct)
- `Knock.InlineIdentifyObjectRequest` (struct)
- `Knock.InlineIdentifyObjectRequest.ChannelData` (enum)
- `Knock.InlineIdentifyObjectRequest.ChannelData.InlineChannelDataRequest` (enum)
- `Knock.InlineIdentifyObjectRequest.Preferences` (enum)
- `Knock.InlineIdentifyUserRequest` (struct)
- `Knock.InlineIdentifyUserRequest.ChannelData` (enum)
- `Knock.InlineTenantRequest` (enum)
- `Knock.ListActivitiesResponse` (struct)
- `Knock.ListAudienceMembersResponse` (struct)
- `Knock.ListAudienceMembersResponse.PageInfo` (struct)
- `Knock.ListMessageDeliveryLogsResponse` (struct)
- `Knock.ListMessageEventsResponse` (struct)
- `Knock.ListMessagesResponse` (struct)
- `Knock.ListObjectsResponse` (struct)
- `Knock.ListSchedulesResponse` (struct)
- `Knock.ListSubscriptionsResponse` (struct)
- `Knock.ListTenantsResponse` (struct)
- `Knock.ListUsersResponse` (struct)
- `Knock.ListWorkflowRecipientRunsResponse` (struct)
- `Knock.Message` (struct)
- `Knock.Message.Channel` (struct)
- `Knock.Message.Channel.TypeValue` (enum)
- `Knock.Message.EngagementStatuses` (enum)
- `Knock.Message.RecipientSnapshot` (struct)
- `Knock.Message.Source` (struct)
- `Knock.Message.Source.BranchPath` (struct)
- `Knock.Message.Source.TypeValue` (enum)
- `Knock.Message.Status` (enum)
- `Knock.MessageChatContent` (struct)
- `Knock.MessageChatContent.Template` (struct)
- `Knock.MessageContents` (struct)
- `Knock.MessageContents.Data` (enum)
- `Knock.MessageDeliveryLog` (struct)
- `Knock.MessageDeliveryLogRequest` (struct)
- `Knock.MessageDeliveryLogRequest.Body` (enum)
- `Knock.MessageDeliveryLogRequest.Method` (enum)
- `Knock.MessageDeliveryLogResponse` (struct)
- `Knock.MessageDeliveryLogResponse.Body` (enum)
- `Knock.MessageEmailContent` (struct)
- `Knock.MessageEvent` (struct)
- `Knock.MessageEvent.TypeValue` (enum)
- `Knock.MessageInAppFeedButtonSetBlock` (struct)
- `Knock.MessageInAppFeedButtonSetBlock.Buttons` (struct)
- `Knock.MessageInAppFeedButtonSetBlock.TypeValue` (enum)
- `Knock.MessageInAppFeedContent` (struct)
- `Knock.MessageInAppFeedContent.Blocks` (enum)
- `Knock.MessageInAppFeedContentBlock` (struct)
- `Knock.MessageInAppFeedContentBlock.TypeValue` (enum)
- `Knock.MessagePushContent` (struct)
- `Knock.MessageSmsContent` (struct)
- `Knock.MsTeamsAuthCheckResponse` (struct)
- `Knock.MsTeamsAuthCheckResponse.Connection` (struct)
- `Knock.MsTeamsChannelData` (struct)
- `Knock.MsTeamsChannelData.Connections` (enum)
- `Knock.MsTeamsIncomingWebhookConnection` (struct)
- `Knock.MsTeamsIncomingWebhookConnection.IncomingWebhook` (struct)
- `Knock.MsTeamsTokenConnection` (struct)
- `Knock.NotifyResponse` (struct)
- `Knock.Object` (struct)
- `Knock.ObjectReferenceForm` (struct)
- `Knock.OneSignalChannelDataPlayerIdsOnly` (struct)
- `Knock.PageInfo` (struct)
- `Knock.PreferenceCenterConfigData` (struct)
- `Knock.PreferenceCenterConfigRow` (struct)
- `Knock.PreferenceCenterConfigRow.ChannelTypes` (enum)
- `Knock.PreferenceCenterConfigRow.TypeValue` (enum)
- `Knock.PreferenceCenterConfigWithMetadata` (struct)
- `Knock.PreferenceCenterConfigWithMetadata.Branding` (struct)
- `Knock.PreferenceCenterConfigWithMetadata.Branding.Dark` (struct)
- `Knock.PreferenceCenterSignedUrlResponse` (struct)
- `Knock.PreferenceSet` (struct)
- `Knock.PreferenceSet.Categories` (enum)
- `Knock.PreferenceSet.ChannelTypes` (enum)
- `Knock.PreferenceSet.Channels` (enum)
- `Knock.PreferenceSet.Channels.PreferenceSetChannels` (enum)
- `Knock.PreferenceSet.CommercialSubscribed` (enum)
- `Knock.PreferenceSet.Workflows` (enum)
- `Knock.PreferenceSetChannelSetting` (struct)
- `Knock.PreferenceSetChannelTypeSetting` (struct)
- `Knock.PreferenceSetChannelTypes` (struct)
- `Knock.PreferenceSetChannelTypes.Chat` (enum)
- `Knock.PreferenceSetChannelTypes.Email` (enum)
- `Knock.PreferenceSetChannelTypes.Http` (enum)
- `Knock.PreferenceSetChannelTypes.InAppFeed` (enum)
- `Knock.PreferenceSetChannelTypes.Push` (enum)
- `Knock.PreferenceSetChannelTypes.Sms` (enum)
- `Knock.PreferenceSetCommercialSubscribedSetting` (struct)
- `Knock.PreferenceSetRequest` (struct)
- `Knock.PreferenceSetRequest.Categories` (enum)
- `Knock.PreferenceSetRequest.ChannelTypes` (enum)
- `Knock.PreferenceSetRequest.Channels` (enum)
- `Knock.PreferenceSetRequest.Channels.PreferenceSetChannels` (enum)
- `Knock.PreferenceSetRequest.CommercialSubscribed` (enum)
- `Knock.PreferenceSetRequest.PersistenceStrategy` (enum)
- `Knock.PreferenceSetRequest.Workflows` (enum)
- `Knock.PreferenceSetWorkflowCategorySetting` (enum)
- `Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject` (struct)
- `Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.ChannelTypes` (enum)
- `Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels` (enum)
- `Knock.PreferenceSetWorkflowCategorySetting.PreferenceSetWorkflowCategorySettingObject.Channels.PreferenceSetChannels` (enum)
- `Knock.PushChannelDataDevicesOnly` (struct)
- `Knock.PushChannelDataDevicesOnly.Devices` (struct)
- `Knock.PushChannelDataFull` (struct)
- `Knock.PushChannelDataFull.Devices` (struct)
- `Knock.PushChannelDataTokensOnly` (struct)
- `Knock.Recipient` (enum)
- `Knock.RecipientReference` (enum)
- `Knock.RecipientReference.ObjectReference` (struct)
- `Knock.RecipientReferenceForm` (enum)
- `Knock.RecipientReferenceForm.ObjectReference` (struct)
- `Knock.RecipientRequest` (enum)
- `Knock.Schedule` (struct)
- `Knock.Schedule.Actor` (enum)
- `Knock.ScheduleRepeatRule` (struct)
- `Knock.ScheduleRepeatRule.Days` (enum)
- `Knock.ScheduleRepeatRule.Frequency` (enum)
- `Knock.SlackAuthCheckResponse` (struct)
- `Knock.SlackAuthCheckResponse.Connection` (struct)
- `Knock.SlackChannelData` (struct)
- `Knock.SlackChannelData.Connections` (enum)
- `Knock.SlackChannelData.Token` (struct)
- `Knock.SlackIncomingWebhookConnection` (struct)
- `Knock.SlackIncomingWebhookConnection.IncomingWebhook` (struct)
- `Knock.SlackTokenConnection` (struct)
- `Knock.Subscription` (struct)
- `Knock.TeamsForMsTeamsProviderResponse` (struct)
- `Knock.TeamsForMsTeamsProviderResponse.MsTeamsTeams` (struct)
- `Knock.Tenant` (struct)
- `Knock.Tenant.Settings` (struct)
- `Knock.Tenant.Settings.Branding` (struct)
- `Knock.Tenant.Settings.PreferenceSet` (enum)
- `Knock.TenantRequest` (struct)
- `Knock.TenantRequest.ChannelData` (enum)
- `Knock.TenantRequest.ChannelData.InlineChannelDataRequest` (enum)
- `Knock.TenantRequest.Preferences` (enum)
- `Knock.TenantRequest.Settings` (struct)
- `Knock.TenantRequest.Settings.Branding` (struct)
- `Knock.TenantRequest.Settings.PreferenceSet` (enum)
- `Knock.TriggerWorkflowResponse` (struct)
- `Knock.User` (struct)
- `Knock.UserInAppFeedResponse` (struct)
- `Knock.UserInAppFeedResponse.Meta` (struct)
- `Knock.UserInAppFeedSettingsResponse` (struct)
- `Knock.UserInAppFeedSettingsResponse.Features` (struct)
- `Knock.WorkflowRecipientRun` (struct)
- `Knock.WorkflowRecipientRun.Actor` (enum)
- `Knock.WorkflowRecipientRun.Status` (enum)
- `Knock.WorkflowRecipientRunDetail` (struct)
- `Knock.WorkflowRecipientRunDetail.Actor` (enum)
- `Knock.WorkflowRecipientRunDetail.Status` (enum)
- `Knock.WorkflowRecipientRunEvent` (struct)
- `Knock.WorkflowRecipientRunEvent.Status` (enum)
- `Knock.WorkflowRecipientRunTriggerSource` (struct)
- `Knock.WorkflowRecipientRunTriggerSource.TypeValue` (enum)

## Operations

### `KnockContracts.API.V1.Audiences.Members`

- `list(key:_:)`: `GET /v1/audiences/{key}/members`
- `add(key:_:_:)`: `POST /v1/audiences/{key}/members`
- `remove(key:_:)`: `DELETE /v1/audiences/{key}/members`

### `KnockContracts.API.V1.BulkOperations`

- `get(id:)`: `GET /v1/bulk_operations/{id}`

### `KnockContracts.API.V1.Channels.Messages.Bulk`

- `update(channelId:action:_:)`: `POST /v1/channels/{channelId}/messages/bulk/{action}`

### `KnockContracts.API.V1.Integrations.Census.CustomDestination`

- `create(_:)`: `POST /v1/integrations/census/custom-destination`

### `KnockContracts.API.V1.Integrations.Hightouch.EmbeddedDestination`

- `create(_:)`: `POST /v1/integrations/hightouch/embedded-destination`

### `KnockContracts.API.V1.Messages`

- `list(_:)`: `GET /v1/messages`
- `get(messageId:)`: `GET /v1/messages/{messageId}`

### `KnockContracts.API.V1.Messages.Activities`

- `list(messageId:_:)`: `GET /v1/messages/{messageId}/activities`

### `KnockContracts.API.V1.Messages.Archived`

- `mark(messageId:)`: `PUT /v1/messages/{messageId}/archived`
- `delete(messageId:)`: `DELETE /v1/messages/{messageId}/archived`

### `KnockContracts.API.V1.Messages.Batch.Archived`

- `mark(_:)`: `POST /v1/messages/batch/archived`

### `KnockContracts.API.V1.Messages.Batch.Content`

- `list(_:)`: `GET /v1/messages/batch/content`

### `KnockContracts.API.V1.Messages.Batch.Interacted`

- `mark(_:)`: `POST /v1/messages/batch/interacted`

### `KnockContracts.API.V1.Messages.Batch.Read`

- `mark(_:)`: `POST /v1/messages/batch/read`

### `KnockContracts.API.V1.Messages.Batch.Seen`

- `mark(_:)`: `POST /v1/messages/batch/seen`

### `KnockContracts.API.V1.Messages.Batch.Unarchived`

- `mark(_:)`: `POST /v1/messages/batch/unarchived`

### `KnockContracts.API.V1.Messages.Batch.Unread`

- `mark(_:)`: `POST /v1/messages/batch/unread`

### `KnockContracts.API.V1.Messages.Batch.Unseen`

- `mark(_:)`: `POST /v1/messages/batch/unseen`

### `KnockContracts.API.V1.Messages.Content`

- `get(messageId:)`: `GET /v1/messages/{messageId}/content`

### `KnockContracts.API.V1.Messages.DeliveryLogs`

- `list(messageId:_:)`: `GET /v1/messages/{messageId}/delivery_logs`

### `KnockContracts.API.V1.Messages.Events`

- `list(messageId:_:)`: `GET /v1/messages/{messageId}/events`

### `KnockContracts.API.V1.Messages.Interacted`

- `mark(messageId:_:)`: `PUT /v1/messages/{messageId}/interacted`

### `KnockContracts.API.V1.Messages.Read`

- `mark(messageId:)`: `PUT /v1/messages/{messageId}/read`
- `delete(messageId:)`: `DELETE /v1/messages/{messageId}/read`

### `KnockContracts.API.V1.Messages.Seen`

- `mark(messageId:)`: `PUT /v1/messages/{messageId}/seen`
- `delete(messageId:)`: `DELETE /v1/messages/{messageId}/seen`

### `KnockContracts.API.V1.Messages.Unarchived`

- `delete(messageId:)`: `DELETE /v1/messages/{messageId}/unarchived`

### `KnockContracts.API.V1.Messages.Unread`

- `delete(messageId:)`: `DELETE /v1/messages/{messageId}/unread`

### `KnockContracts.API.V1.Messages.Unseen`

- `delete(messageId:)`: `DELETE /v1/messages/{messageId}/unseen`

### `KnockContracts.API.V1.Notify`

- `create(_:_:)`: `POST /v1/notify`

### `KnockContracts.API.V1.Notify.Cancel`

- `callAsFunction(_:)`: `POST /v1/notify/cancel`

### `KnockContracts.API.V1.Objects`

- `list(collection:_:)`: `GET /v1/objects/{collection}`
- `get(collection:objectId:)`: `GET /v1/objects/{collection}/{objectId}`
- `set(collection:objectId:_:)`: `PUT /v1/objects/{collection}/{objectId}`
- `delete(collection:objectId:)`: `DELETE /v1/objects/{collection}/{objectId}`

### `KnockContracts.API.V1.Objects.Bulk.Delete`

- `callAsFunction(collection:_:)`: `POST /v1/objects/{collection}/bulk/delete`

### `KnockContracts.API.V1.Objects.Bulk.Set`

- `callAsFunction(collection:_:)`: `POST /v1/objects/{collection}/bulk/set`

### `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Add`

- `callAsFunction(collection:_:)`: `POST /v1/objects/{collection}/bulk/subscriptions/add`

### `KnockContracts.API.V1.Objects.Bulk.Subscriptions.Delete`

- `callAsFunction(collection:_:)`: `POST /v1/objects/{collection}/bulk/subscriptions/delete`

### `KnockContracts.API.V1.Objects.ChannelData`

- `get(collection:objectId:channelId:)`: `GET /v1/objects/{collection}/{objectId}/channel_data/{channelId}`
- `set(collection:objectId:channelId:_:)`: `PUT /v1/objects/{collection}/{objectId}/channel_data/{channelId}`
- `unset(collection:objectId:channelId:)`: `DELETE /v1/objects/{collection}/{objectId}/channel_data/{channelId}`

### `KnockContracts.API.V1.Objects.Messages`

- `list(collection:objectId:_:)`: `GET /v1/objects/{collection}/{objectId}/messages`

### `KnockContracts.API.V1.Objects.Preferences`

- `list(collection:objectId:)`: `GET /v1/objects/{collection}/{objectId}/preferences`
- `get(collection:objectId:id:)`: `GET /v1/objects/{collection}/{objectId}/preferences/{id}`
- `update(collection:objectId:id:_:)`: `PUT /v1/objects/{collection}/{objectId}/preferences/{id}`
- `delete(collection:objectId:id:)`: `DELETE /v1/objects/{collection}/{objectId}/preferences/{id}`

### `KnockContracts.API.V1.Objects.Preferences.Categories`

- `update(collection:objectId:id:)`: `PUT /v1/objects/{collection}/{objectId}/preferences/{id}/categories`
- `update(collection:objectId:id:key:)`: `PUT /v1/objects/{collection}/{objectId}/preferences/{id}/categories/{key}`

### `KnockContracts.API.V1.Objects.Preferences.ChannelTypes`

- `update(collection:objectId:id:type:)`: `PUT /v1/objects/{collection}/{objectId}/preferences/{id}/channel_types/{type}`
- `update(collection:objectId:id:)`: `PUT /v1/objects/{collection}/{objectId}/preferences/{id}/channel_types`

### `KnockContracts.API.V1.Objects.Preferences.Workflows`

- `update(collection:objectId:id:)`: `PUT /v1/objects/{collection}/{objectId}/preferences/{id}/workflows`
- `update(collection:objectId:id:key:)`: `PUT /v1/objects/{collection}/{objectId}/preferences/{id}/workflows/{key}`

### `KnockContracts.API.V1.Objects.Schedules`

- `list(collection:objectId:_:)`: `GET /v1/objects/{collection}/{objectId}/schedules`

### `KnockContracts.API.V1.Objects.Subscriptions`

- `list(collection:objectId:_:)`: `GET /v1/objects/{collection}/{objectId}/subscriptions`
- `add(collection:objectId:_:)`: `POST /v1/objects/{collection}/{objectId}/subscriptions`
- `delete(collection:objectId:_:)`: `DELETE /v1/objects/{collection}/{objectId}/subscriptions`

### `KnockContracts.API.V1.Providers.MsTeams.AuthCheck`

- `get(channelId:_:)`: `GET /v1/providers/ms-teams/{channelId}/auth_check`

### `KnockContracts.API.V1.Providers.MsTeams.Channels`

- `list(channelId:_:)`: `GET /v1/providers/ms-teams/{channelId}/channels`

### `KnockContracts.API.V1.Providers.MsTeams.RevokeAccess`

- `callAsFunction(channelId:_:)`: `PUT /v1/providers/ms-teams/{channelId}/revoke_access`

### `KnockContracts.API.V1.Providers.MsTeams.Teams`

- `list(channelId:_:)`: `GET /v1/providers/ms-teams/{channelId}/teams`

### `KnockContracts.API.V1.Providers.Slack.AuthCheck`

- `get(channelId:_:)`: `GET /v1/providers/slack/{channelId}/auth_check`

### `KnockContracts.API.V1.Providers.Slack.Channels`

- `list(channelId:_:)`: `GET /v1/providers/slack/{channelId}/channels`

### `KnockContracts.API.V1.Providers.Slack.RevokeAccess`

- `callAsFunction(channelId:_:)`: `PUT /v1/providers/slack/{channelId}/revoke_access`

### `KnockContracts.API.V1.Schedules`

- `list(_:)`: `GET /v1/schedules`
- `create(_:)`: `POST /v1/schedules`
- `update(_:)`: `PUT /v1/schedules`
- `delete(_:)`: `DELETE /v1/schedules`

### `KnockContracts.API.V1.Schedules.Bulk.Create`

- `callAsFunction(_:)`: `POST /v1/schedules/bulk/create`

### `KnockContracts.API.V1.Tenants`

- `list(_:)`: `GET /v1/tenants`
- `get(id:_:)`: `GET /v1/tenants/{id}`
- `set(id:_:_:)`: `PUT /v1/tenants/{id}`
- `delete(id:)`: `DELETE /v1/tenants/{id}`

### `KnockContracts.API.V1.Tenants.Bulk.Delete`

- `callAsFunction(_:)`: `POST /v1/tenants/bulk/delete`

### `KnockContracts.API.V1.Tenants.Bulk.Set`

- `callAsFunction(_:)`: `POST /v1/tenants/bulk/set`

### `KnockContracts.API.V1.Users`

- `merge(userId:_:)`: `POST /v1/users/{userId}/merge`
- `list(_:)`: `GET /v1/users`
- `get(userId:)`: `GET /v1/users/{userId}`
- `identify(userId:_:)`: `PUT /v1/users/{userId}`
- `delete(userId:)`: `DELETE /v1/users/{userId}`

### `KnockContracts.API.V1.Users.Bulk.Delete`

- `callAsFunction(_:)`: `POST /v1/users/bulk/delete`

### `KnockContracts.API.V1.Users.Bulk.Identify`

- `callAsFunction(_:)`: `POST /v1/users/bulk/identify`

### `KnockContracts.API.V1.Users.Bulk.Preferences`

- `set(_:)`: `POST /v1/users/bulk/preferences`

### `KnockContracts.API.V1.Users.ChannelData`

- `get(userId:channelId:)`: `GET /v1/users/{userId}/channel_data/{channelId}`
- `set(userId:channelId:_:)`: `PUT /v1/users/{userId}/channel_data/{channelId}`
- `unset(userId:channelId:)`: `DELETE /v1/users/{userId}/channel_data/{channelId}`

### `KnockContracts.API.V1.Users.Feeds`

- `list(userId:id:_:)`: `GET /v1/users/{userId}/feeds/{id}`

### `KnockContracts.API.V1.Users.Feeds.Settings`

- `get(userId:id:)`: `GET /v1/users/{userId}/feeds/{id}/settings`

### `KnockContracts.API.V1.Users.Guides`

- `list(userId:channelId:_:)`: `GET /v1/users/{userId}/guides/{channelId}`

### `KnockContracts.API.V1.Users.Guides.Engagements.Reset`

- `callAsFunction(userId:_:)`: `PUT /v1/users/{userId}/guides/engagements/reset`

### `KnockContracts.API.V1.Users.Guides.Messages.Archived`

- `mark(userId:_:)`: `PUT /v1/users/{userId}/guides/messages/archived`
- `delete(userId:_:)`: `DELETE /v1/users/{userId}/guides/messages/archived`
- `mark(userId:messageId:_:)`: `PUT /v1/users/{userId}/guides/messages/{messageId}/archived`

### `KnockContracts.API.V1.Users.Guides.Messages.Interacted`

- `mark(userId:_:)`: `PUT /v1/users/{userId}/guides/messages/interacted`
- `mark(userId:messageId:_:)`: `PUT /v1/users/{userId}/guides/messages/{messageId}/interacted`

### `KnockContracts.API.V1.Users.Guides.Messages.Seen`

- `mark(userId:_:)`: `PUT /v1/users/{userId}/guides/messages/seen`
- `mark(userId:messageId:_:)`: `PUT /v1/users/{userId}/guides/messages/{messageId}/seen`

### `KnockContracts.API.V1.Users.Messages`

- `list(userId:_:)`: `GET /v1/users/{userId}/messages`

### `KnockContracts.API.V1.Users.PreferenceCenter.Config`

- `get(userId:)`: `GET /v1/users/{userId}/preference_center/config`

### `KnockContracts.API.V1.Users.PreferenceCenter.SignedUrl`

- `create(userId:)`: `POST /v1/users/{userId}/preference_center/signed_url`

### `KnockContracts.API.V1.Users.Preferences`

- `list(userId:)`: `GET /v1/users/{userId}/preferences`
- `get(userId:id:_:)`: `GET /v1/users/{userId}/preferences/{id}`
- `update(userId:id:_:)`: `PUT /v1/users/{userId}/preferences/{id}`
- `delete(userId:id:)`: `DELETE /v1/users/{userId}/preferences/{id}`

### `KnockContracts.API.V1.Users.Preferences.Categories`

- `update(userId:id:key:)`: `PUT /v1/users/{userId}/preferences/{id}/categories/{key}`
- `update(userId:id:)`: `PUT /v1/users/{userId}/preferences/{id}/categories`

### `KnockContracts.API.V1.Users.Preferences.ChannelTypes`

- `update(userId:id:)`: `PUT /v1/users/{userId}/preferences/{id}/channel_types`
- `update(userId:id:type:)`: `PUT /v1/users/{userId}/preferences/{id}/channel_types/{type}`

### `KnockContracts.API.V1.Users.Preferences.Workflows`

- `update(userId:id:)`: `PUT /v1/users/{userId}/preferences/{id}/workflows`
- `update(userId:id:key:)`: `PUT /v1/users/{userId}/preferences/{id}/workflows/{key}`

### `KnockContracts.API.V1.Users.Schedules`

- `list(userId:_:)`: `GET /v1/users/{userId}/schedules`

### `KnockContracts.API.V1.Users.Subscriptions`

- `list(userId:_:)`: `GET /v1/users/{userId}/subscriptions`

### `KnockContracts.API.V1.WorkflowRecipientRuns`

- `get(id:)`: `GET /v1/workflow_recipient_runs/{id}`
- `list(_:)`: `GET /v1/workflow_recipient_runs`

### `KnockContracts.API.V1.Workflows`

- `cancel(key:_:)`: `POST /v1/workflows/{key}/cancel`
- `trigger(key:_:_:)`: `POST /v1/workflows/{key}/trigger`

### `KnockManagementContracts1.V1.Assets`

- `archive(assetId:)`: `DELETE /v1/assets/{assetId}`
- `list(_:)`: `GET /v1/assets`
- `create(_:)`: `POST /v1/assets`

### `KnockManagementContracts1.V1.Assets.Uploads`

- `create(_:)`: `POST /v1/assets/uploads`

### `KnockManagementContracts1.V1.Broadcasts`

- `get(broadcastKey:_:)`: `GET /v1/broadcasts/{broadcastKey}`
- `upsert(broadcastKey:_:_:)`: `PUT /v1/broadcasts/{broadcastKey}`
- `archive(broadcastKey:_:)`: `DELETE /v1/broadcasts/{broadcastKey}`
- `list(_:)`: `GET /v1/broadcasts`

### `KnockManagementContracts1.V1.Broadcasts.Cancel`

- `callAsFunction(broadcastKey:_:)`: `PUT /v1/broadcasts/{broadcastKey}/cancel`

### `KnockManagementContracts1.V1.Broadcasts.Run`

- `callAsFunction(broadcastKey:_:_:)`: `PUT /v1/broadcasts/{broadcastKey}/run`

### `KnockManagementContracts1.V1.Broadcasts.Send`

- `callAsFunction(broadcastKey:_:_:)`: `PUT /v1/broadcasts/{broadcastKey}/send`

### `KnockManagementContracts1.V1.Broadcasts.Unarchive`

- `callAsFunction(broadcastKey:_:)`: `PUT /v1/broadcasts/{broadcastKey}/unarchive`

### `KnockManagementContracts1.V1.Broadcasts.Validate`

- `callAsFunction(broadcastKey:_:_:)`: `PUT /v1/broadcasts/{broadcastKey}/validate`

### `KnockManagementContracts1.V1.ChannelProviders`

- `list()`: `GET /v1/channel_providers`
- `get(providerId:)`: `GET /v1/channel_providers/{providerId}`

### `KnockManagementContracts1.V1.Commits`

- `get(id:)`: `GET /v1/commits/{id}`
- `list(_:)`: `GET /v1/commits`
- `commit(_:)`: `PUT /v1/commits`

### `KnockManagementContracts1.V1.Commits.Promote`

- `callAsFunction(_:)`: `PUT /v1/commits/promote`
- `callAsFunction(id:)`: `PUT /v1/commits/{id}/promote`

### `KnockManagementContracts1.V1.Commits.Revert`

- `callAsFunction(id:_:)`: `PUT /v1/commits/{id}/revert`

### `KnockManagementContracts1.V1.EmailLayouts`

- `get(emailLayoutKey:_:)`: `GET /v1/email_layouts/{emailLayoutKey}`
- `upsert(emailLayoutKey:_:_:)`: `PUT /v1/email_layouts/{emailLayoutKey}`
- `archive(emailLayoutKey:_:)`: `DELETE /v1/email_layouts/{emailLayoutKey}`
- `list(_:)`: `GET /v1/email_layouts`

### `KnockManagementContracts1.V1.EmailLayouts.Default`

- `set(emailLayoutKey:_:)`: `PUT /v1/email_layouts/{emailLayoutKey}/default`

### `KnockManagementContracts1.V1.EmailLayouts.Discard`

- `callAsFunction(emailLayoutKey:_:)`: `PUT /v1/email_layouts/{emailLayoutKey}/discard`

### `KnockManagementContracts1.V1.EmailLayouts.Preview`

- `callAsFunction(_:_:)`: `POST /v1/email_layouts/preview`

### `KnockManagementContracts1.V1.EmailLayouts.Unarchive`

- `callAsFunction(emailLayoutKey:_:)`: `PUT /v1/email_layouts/{emailLayoutKey}/unarchive`

### `KnockManagementContracts1.V1.EmailLayouts.Validate`

- `callAsFunction(emailLayoutKey:_:_:)`: `PUT /v1/email_layouts/{emailLayoutKey}/validate`

### `KnockManagementContracts1.V1.Environments`

- `list(_:)`: `GET /v1/environments`
- `create(_:)`: `POST /v1/environments`
- `get(environmentSlug:)`: `GET /v1/environments/{environmentSlug}`
- `update(environmentSlug:_:)`: `PUT /v1/environments/{environmentSlug}`
- `delete(environmentSlug:)`: `DELETE /v1/environments/{environmentSlug}`

### `KnockManagementContracts1.V1.Environments.Defaults`

- `get(environmentSlug:)`: `GET /v1/environments/{environmentSlug}/defaults`
- `upsert(environmentSlug:_:)`: `PUT /v1/environments/{environmentSlug}/defaults`

### `KnockManagementContracts1.V1.Feedback`

- `create(_:)`: `POST /v1/feedback`

### `KnockManagementContracts1.V1.Goals`

- `list(_:)`: `GET /v1/goals`
- `get(goalKey:_:)`: `GET /v1/goals/{goalKey}`
- `upsert(goalKey:_:_:)`: `PUT /v1/goals/{goalKey}`
- `archive(goalKey:_:)`: `DELETE /v1/goals/{goalKey}`
- `clone(goalKey:_:_:)`: `POST /v1/goals/{goalKey}/clone`

### `KnockManagementContracts1.V1.Goals.Attachments`

- `attach(goalKey:resourceType:resourceKey:_:_:)`: `PUT /v1/goals/{goalKey}/attachments/{resourceType}/{resourceKey}`
- `detach(goalKey:resourceType:resourceKey:_:)`: `DELETE /v1/goals/{goalKey}/attachments/{resourceType}/{resourceKey}`
- `list(goalKey:_:)`: `GET /v1/goals/{goalKey}/attachments`

### `KnockManagementContracts1.V1.Goals.Validate`

- `callAsFunction(goalKey:_:_:)`: `PUT /v1/goals/{goalKey}/validate`

### `KnockManagementContracts1.V1.GuideGroups`

- `list(_:)`: `GET /v1/guide_groups`
- `get(guideGroupKey:_:)`: `GET /v1/guide_groups/{guideGroupKey}`
- `update(guideGroupKey:_:_:)`: `PUT /v1/guide_groups/{guideGroupKey}`

### `KnockManagementContracts1.V1.MessageTypes`

- `list(_:)`: `GET /v1/message_types`
- `get(messageTypeKey:_:)`: `GET /v1/message_types/{messageTypeKey}`
- `upsert(messageTypeKey:_:_:)`: `PUT /v1/message_types/{messageTypeKey}`

### `KnockManagementContracts1.V1.MessageTypes.Validate`

- `callAsFunction(messageTypeKey:_:_:)`: `PUT /v1/message_types/{messageTypeKey}/validate`

### `KnockManagementContracts1.V1.Partials`

- `get(partialKey:_:)`: `GET /v1/partials/{partialKey}`
- `upsert(partialKey:_:_:)`: `PUT /v1/partials/{partialKey}`
- `archive(partialKey:_:)`: `DELETE /v1/partials/{partialKey}`
- `list(_:)`: `GET /v1/partials`

### `KnockManagementContracts1.V1.Partials.Discard`

- `callAsFunction(partialKey:_:)`: `PUT /v1/partials/{partialKey}/discard`

### `KnockManagementContracts1.V1.Partials.Preview`

- `callAsFunction(_:_:)`: `POST /v1/partials/preview`

### `KnockManagementContracts1.V1.Partials.Unarchive`

- `callAsFunction(partialKey:_:)`: `PUT /v1/partials/{partialKey}/unarchive`

### `KnockManagementContracts1.V1.Partials.Validate`

- `callAsFunction(partialKey:_:_:)`: `PUT /v1/partials/{partialKey}/validate`

### `KnockManagementContracts1.V1.Sources`

- `list(_:)`: `GET /v1/sources`
- `rehearse(key:_:_:)`: `POST /v1/sources/{key}/rehearse`
- `get(key:_:)`: `GET /v1/sources/{key}`
- `upsert(key:_:_:)`: `PUT /v1/sources/{key}`
- `delete(key:_:)`: `DELETE /v1/sources/{key}`

### `KnockManagementContracts1.V1.Sources.Events`

- `list(key:_:)`: `GET /v1/sources/{key}/events`

### `KnockManagementContracts1.V1.Sources.Logs`

- `list(key:_:)`: `GET /v1/sources/{key}/logs`

### `KnockManagementContracts1.V1.Sources.Status`

- `get(key:_:)`: `GET /v1/sources/{key}/status`

### `KnockManagementContracts1.V1.Variables`

- `get(key:)`: `GET /v1/variables/{key}`
- `upsert(key:_:)`: `PUT /v1/variables/{key}`
- `delete(key:_:)`: `DELETE /v1/variables/{key}`
- `list(_:)`: `GET /v1/variables`

### `KnockManagementContracts1.V1.Whoami`

- `get()`: `GET /v1/whoami`

### `KnockManagementContracts1.V1.Workflows`

- `get(workflowKey:_:)`: `GET /v1/workflows/{workflowKey}`
- `upsert(workflowKey:_:_:)`: `PUT /v1/workflows/{workflowKey}`
- `archive(workflowKey:_:)`: `DELETE /v1/workflows/{workflowKey}`
- `list(_:)`: `GET /v1/workflows`

### `KnockManagementContracts1.V1.Workflows.Activate`

- `callAsFunction(workflowKey:_:_:)`: `PUT /v1/workflows/{workflowKey}/activate`

### `KnockManagementContracts1.V1.Workflows.Discard`

- `callAsFunction(workflowKey:_:)`: `PUT /v1/workflows/{workflowKey}/discard`

### `KnockManagementContracts1.V1.Workflows.Run`

- `callAsFunction(workflowKey:_:_:)`: `PUT /v1/workflows/{workflowKey}/run`

### `KnockManagementContracts1.V1.Workflows.Steps`

- `previewTemplate(workflowKey:stepRef:_:_:)`: `POST /v1/workflows/{workflowKey}/steps/{stepRef}/preview_template`

### `KnockManagementContracts1.V1.Workflows.Unarchive`

- `callAsFunction(workflowKey:_:)`: `PUT /v1/workflows/{workflowKey}/unarchive`

### `KnockManagementContracts1.V1.Workflows.Validate`

- `callAsFunction(workflowKey:_:_:)`: `PUT /v1/workflows/{workflowKey}/validate`

### `KnockManagementContracts2.V1.ApiKeys.Exchange`

- `callAsFunction(_:)`: `POST /v1/api_keys/exchange`

### `KnockManagementContracts2.V1.Audiences`

- `list(_:)`: `GET /v1/audiences`
- `get(audienceKey:_:)`: `GET /v1/audiences/{audienceKey}`
- `upsert(audienceKey:_:_:)`: `PUT /v1/audiences/{audienceKey}`
- `archive(audienceKey:_:)`: `DELETE /v1/audiences/{audienceKey}`

### `KnockManagementContracts2.V1.Audiences.Discard`

- `callAsFunction(audienceKey:_:)`: `PUT /v1/audiences/{audienceKey}/discard`

### `KnockManagementContracts2.V1.Audiences.Unarchive`

- `callAsFunction(audienceKey:_:)`: `PUT /v1/audiences/{audienceKey}/unarchive`

### `KnockManagementContracts2.V1.Audiences.Validate`

- `callAsFunction(audienceKey:_:_:)`: `PUT /v1/audiences/{audienceKey}/validate`

### `KnockManagementContracts2.V1.AuditLogs`

- `list(_:)`: `GET /v1/audit_logs`

### `KnockManagementContracts2.V1.Billing.Summary`

- `get()`: `GET /v1/billing/summary`

### `KnockManagementContracts2.V1.Branches`

- `list(_:)`: `GET /v1/branches`
- `get(branchSlug:_:)`: `GET /v1/branches/{branchSlug}`
- `update(branchSlug:_:)`: `POST /v1/branches/{branchSlug}`
- `delete(branchSlug:_:)`: `DELETE /v1/branches/{branchSlug}`

### `KnockManagementContracts2.V1.Branches.Rebase`

- `callAsFunction(branchSlug:_:)`: `PUT /v1/branches/{branchSlug}/rebase`

### `KnockManagementContracts2.V1.ChannelGroups`

- `list(_:)`: `GET /v1/channel_groups`
- `get(channelGroupKey:)`: `GET /v1/channel_groups/{channelGroupKey}`
- `upsert(channelGroupKey:_:)`: `PUT /v1/channel_groups/{channelGroupKey}`
- `delete(channelGroupKey:)`: `DELETE /v1/channel_groups/{channelGroupKey}`

### `KnockManagementContracts2.V1.Channels`

- `list(_:)`: `GET /v1/channels`
- `get(channelKey:)`: `GET /v1/channels/{channelKey}`

### `KnockManagementContracts2.V1.Guides`

- `list(_:)`: `GET /v1/guides`
- `get(guideKey:_:)`: `GET /v1/guides/{guideKey}`
- `upsert(guideKey:_:_:)`: `PUT /v1/guides/{guideKey}`
- `archive(guideKey:_:)`: `DELETE /v1/guides/{guideKey}`

### `KnockManagementContracts2.V1.Guides.Activate`

- `callAsFunction(guideKey:_:_:)`: `PUT /v1/guides/{guideKey}/activate`

### `KnockManagementContracts2.V1.Guides.Discard`

- `callAsFunction(guideKey:_:)`: `PUT /v1/guides/{guideKey}/discard`

### `KnockManagementContracts2.V1.Guides.Unarchive`

- `callAsFunction(guideKey:_:)`: `PUT /v1/guides/{guideKey}/unarchive`

### `KnockManagementContracts2.V1.Guides.Validate`

- `callAsFunction(guideKey:_:_:)`: `PUT /v1/guides/{guideKey}/validate`

### `KnockManagementContracts2.V1.HeadlessAccounts`

- `create(_:)`: `POST /v1/headless_accounts`

### `KnockManagementContracts2.V1.HeadlessAccounts.Challenge`

- `create()`: `POST /v1/headless_accounts/challenge`

### `KnockManagementContracts2.V1.HeadlessAccounts.Claim`

- `callAsFunction(_:)`: `POST /v1/headless_accounts/claim`

### `KnockManagementContracts2.V1.HeadlessAccounts.Status`

- `get()`: `GET /v1/headless_accounts/status`

### `KnockManagementContracts2.V1.Members`

- `get(id:)`: `GET /v1/members/{id}`
- `remove(id:)`: `DELETE /v1/members/{id}`
- `list(_:)`: `GET /v1/members`

### `KnockManagementContracts2.V1.PreferenceCategories`

- `list()`: `GET /v1/preference_categories`
- `upsert(name:)`: `PUT /v1/preference_categories/{name}`
- `delete(name:)`: `DELETE /v1/preference_categories/{name}`

### `KnockManagementContracts2.V1.PreferenceCenter`

- `get(_:)`: `GET /v1/preference_center`
- `upsert(_:_:)`: `PUT /v1/preference_center`

### `KnockManagementContracts2.V1.PreferenceCenter.Reset`

- `callAsFunction(_:)`: `PUT /v1/preference_center/reset`

### `KnockManagementContracts2.V1.ReusableRequests`

- `list(_:)`: `GET /v1/reusable_requests`
- `get(reusableRequestKey:_:)`: `GET /v1/reusable_requests/{reusableRequestKey}`
- `upsert(reusableRequestKey:_:_:)`: `PUT /v1/reusable_requests/{reusableRequestKey}`
- `archive(reusableRequestKey:_:)`: `DELETE /v1/reusable_requests/{reusableRequestKey}`

### `KnockManagementContracts2.V1.ReusableRequests.Discard`

- `callAsFunction(reusableRequestKey:_:)`: `PUT /v1/reusable_requests/{reusableRequestKey}/discard`

### `KnockManagementContracts2.V1.ReusableRequests.Unarchive`

- `callAsFunction(reusableRequestKey:_:)`: `PUT /v1/reusable_requests/{reusableRequestKey}/unarchive`

### `KnockManagementContracts2.V1.ReusableRequests.Validate`

- `callAsFunction(reusableRequestKey:_:_:)`: `PUT /v1/reusable_requests/{reusableRequestKey}/validate`

### `KnockManagementContracts2.V1.Schemas`

- `list(_:)`: `GET /v1/schemas`
- `get(itemType:_:)`: `GET /v1/schemas/{itemType}`
- `upsert(itemType:_:_:)`: `PUT /v1/schemas/{itemType}`

### `KnockManagementContracts2.V1.Schemas.Validate`

- `callAsFunction(itemType:_:_:)`: `PUT /v1/schemas/{itemType}/validate`

### `KnockManagementContracts2.V1.SourceProviders`

- `list()`: `GET /v1/source_providers`
- `get(key:_:)`: `GET /v1/source_providers/{key}`

### `KnockManagementContracts2.V1.Tags`

- `upsert(name:_:)`: `PUT /v1/tags/{name}`
- `delete(name:)`: `DELETE /v1/tags/{name}`
- `list()`: `GET /v1/tags`

### `KnockManagementContracts2.V1.Templates.Preview`

- `callAsFunction(_:_:)`: `POST /v1/templates/preview`

### `KnockManagementContracts2.V1.Translations`

- `list(_:)`: `GET /v1/translations`
- `get(localeCode:_:)`: `GET /v1/translations/{localeCode}`
- `upsert(localeCode:_:_:)`: `PUT /v1/translations/{localeCode}`
- `archive(localeCode:_:)`: `DELETE /v1/translations/{localeCode}`

### `KnockManagementContracts2.V1.Translations.Discard`

- `callAsFunction(localeCode:_:)`: `PUT /v1/translations/{localeCode}/discard`

### `KnockManagementContracts2.V1.Translations.Unarchive`

- `callAsFunction(localeCode:_:)`: `PUT /v1/translations/{localeCode}/unarchive`

### `KnockManagementContracts2.V1.Translations.Validate`

- `callAsFunction(localeCode:_:_:)`: `PUT /v1/translations/{localeCode}/validate`

### `KnockManagementContracts2.V1.WarehouseSyncs`

- `list(_:)`: `GET /v1/warehouse_syncs`
- `get(warehouseSyncKey:_:)`: `GET /v1/warehouse_syncs/{warehouseSyncKey}`
- `upsert(warehouseSyncKey:_:_:)`: `PUT /v1/warehouse_syncs/{warehouseSyncKey}`
- `archive(warehouseSyncKey:_:)`: `DELETE /v1/warehouse_syncs/{warehouseSyncKey}`

### `KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery`

- `callAsFunction(warehouseSyncKey:_:)`: `PUT /v1/warehouse_syncs/{warehouseSyncKey}/retry_delivery`

### `KnockManagementContracts2.V1.WarehouseSyncs.Run`

- `callAsFunction(warehouseSyncKey:_:)`: `PUT /v1/warehouse_syncs/{warehouseSyncKey}/run`

### `KnockManagementContracts2.V1.WarehouseSyncs.Runs`

- `list(warehouseSyncKey:_:)`: `GET /v1/warehouse_syncs/{warehouseSyncKey}/runs`

### `KnockManagementContracts2.V1.WarehouseSyncs.Settings`

- `update(warehouseSyncKey:_:_:)`: `PUT /v1/warehouse_syncs/{warehouseSyncKey}/settings`

### `KnockManagementContracts2.V1.WarehouseSyncs.Validate`

- `callAsFunction(warehouseSyncKey:_:_:)`: `PUT /v1/warehouse_syncs/{warehouseSyncKey}/validate`

### `KnockManagementContracts2.V1.Warehouses`

- `get(warehouseKey:_:)`: `GET /v1/warehouses/{warehouseKey}`
- `upsert(warehouseKey:_:_:)`: `PUT /v1/warehouses/{warehouseKey}`
- `archive(warehouseKey:_:)`: `DELETE /v1/warehouses/{warehouseKey}`
- `list(_:)`: `GET /v1/warehouses`

### `KnockManagementContracts2.V1.Warehouses.Test`

- `callAsFunction(warehouseKey:_:)`: `PUT /v1/warehouses/{warehouseKey}/test`

### `KnockManagementContracts2.V1.Webhooks`

- `list(_:)`: `GET /v1/webhooks`
- `create(_:_:)`: `POST /v1/webhooks`
- `get(id:_:)`: `GET /v1/webhooks/{id}`
- `update(id:_:_:)`: `PUT /v1/webhooks/{id}`
- `archive(id:_:)`: `DELETE /v1/webhooks/{id}`

## Laws

- `Knock.API.Laws.reads(_:)`
- `Knock.Management.API.Laws.reads(_:)`

## Left out

- Checking the signature `x-knock-signature` of Knock's webhooks and fetch requests: the descriptions hold no call for it.

## Notice

`Tests/Fixtures/` holds Knock's own descriptions of its API (118 operations) and of its Management API (170), copied unchanged from [knocklabs/docs](https://github.com/knocklabs/docs/tree/455f24f33/data/specs). They keep their own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Knock, which neither makes nor endorses it.

`Knock` calls the API at `api.knock.app` and `Knock.Management` the Management API at `control.knock.app`, each also in the region `eu`. `Knock.client(at:key:user:branch:over:)` with `Knock.origin(in:)` sends an API key, with the user token and the branch where they are given. `Knock.Service.client(at:token:over:)` with `Knock.Service.origin(in:)` sends a service token.

Neither description states a streamed reply. `swift run --traits Generator "Knock Generator" generate --description Tests/Fixtures/api.yml` writes the API again, and with `--description Tests/Fixtures/mapi.yml --profile Tests/Fixtures/profile-management.json --record Tests/Fixtures/record-management.json` the Management API; `coverage` in the place of `generate` lists what is missing.
