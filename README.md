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
