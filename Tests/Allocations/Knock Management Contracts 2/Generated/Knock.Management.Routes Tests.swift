#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Knock_Management_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KnockManagementContracts2.V1.Audiences.Discard.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Audiences.Discard.Run.route) }
            Self.record("KnockManagementContracts2.V1.Audiences.Unarchive.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Audiences.Unarchive.Run.route) }
            Self.record("KnockManagementContracts2.V1.Audiences.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Audiences.Validate.Run.route) }
            Self.record("KnockManagementContracts2.V1.Audiences.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Audiences.List.route) }
            Self.record("KnockManagementContracts2.V1.Audiences.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Audiences.Get.route) }
            Self.record("KnockManagementContracts2.V1.Audiences.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Audiences.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.Audiences.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Audiences.Archive.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.Run.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.Run.Run.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.Settings.Update.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.Settings.Update.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.RetryDelivery.Run.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.Runs.List.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.Runs.List.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.Validate.Run.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.List.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.Get.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.WarehouseSyncs.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.WarehouseSyncs.Archive.route) }
            Self.record("KnockManagementContracts2.V1.Domains.Verify.Replace.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Domains.Verify.Replace.route) }
            Self.record("KnockManagementContracts2.V1.Domains.GetQuery.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Domains.GetQuery.route) }
            Self.record("KnockManagementContracts2.V1.Domains.GetHostname.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Domains.GetHostname.route) }
            Self.record("KnockManagementContracts2.V1.Domains.Replace.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Domains.Replace.route) }
            Self.record("KnockManagementContracts2.V1.Domains.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Domains.Delete.route) }
            Self.record("KnockManagementContracts2.V1.HeadlessAccounts.Challenge.Create.route", expected: 3) {
                Benchmark.consume(KnockManagementContracts2.V1.HeadlessAccounts.Challenge.Create.route)
            }
            Self.record("KnockManagementContracts2.V1.HeadlessAccounts.Status.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.HeadlessAccounts.Status.Get.route) }
            Self.record("KnockManagementContracts2.V1.HeadlessAccounts.Claim.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.HeadlessAccounts.Claim.Run.route) }
            Self.record("KnockManagementContracts2.V1.HeadlessAccounts.Create.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.HeadlessAccounts.Create.route) }
            Self.record("KnockManagementContracts2.V1.ReusableRequests.Discard.Run.route", expected: 4) { Benchmark.consume(KnockManagementContracts2.V1.ReusableRequests.Discard.Run.route) }
            Self.record("KnockManagementContracts2.V1.ReusableRequests.Validate.Run.route", expected: 4) { Benchmark.consume(KnockManagementContracts2.V1.ReusableRequests.Validate.Run.route) }
            Self.record("KnockManagementContracts2.V1.ReusableRequests.Unarchive.Run.route", expected: 4) { Benchmark.consume(KnockManagementContracts2.V1.ReusableRequests.Unarchive.Run.route) }
            Self.record("KnockManagementContracts2.V1.ReusableRequests.List.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.ReusableRequests.List.route) }
            Self.record("KnockManagementContracts2.V1.ReusableRequests.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.ReusableRequests.Get.route) }
            Self.record("KnockManagementContracts2.V1.ReusableRequests.Upsert.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.ReusableRequests.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.ReusableRequests.Archive.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.ReusableRequests.Archive.route) }
            Self.record("KnockManagementContracts2.V1.Translations.Discard.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Translations.Discard.Run.route) }
            Self.record("KnockManagementContracts2.V1.Translations.Unarchive.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Translations.Unarchive.Run.route) }
            Self.record("KnockManagementContracts2.V1.Translations.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Translations.Validate.Run.route) }
            Self.record("KnockManagementContracts2.V1.Translations.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Translations.List.route) }
            Self.record("KnockManagementContracts2.V1.Translations.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Translations.Get.route) }
            Self.record("KnockManagementContracts2.V1.Translations.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Translations.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.Translations.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Translations.Archive.route) }
            Self.record("KnockManagementContracts2.V1.Tags.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Tags.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.Tags.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Tags.Delete.route) }
            Self.record("KnockManagementContracts2.V1.Tags.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Tags.List.route) }
            Self.record("KnockManagementContracts2.V1.Schemas.Validate.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Schemas.Validate.Run.route) }
            Self.record("KnockManagementContracts2.V1.Schemas.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Schemas.List.route) }
            Self.record("KnockManagementContracts2.V1.Schemas.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Schemas.Get.route) }
            Self.record("KnockManagementContracts2.V1.Schemas.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Schemas.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.ChannelGroups.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ChannelGroups.List.route) }
            Self.record("KnockManagementContracts2.V1.ChannelGroups.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ChannelGroups.Get.route) }
            Self.record("KnockManagementContracts2.V1.ChannelGroups.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ChannelGroups.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.ChannelGroups.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ChannelGroups.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KnockManagementContracts2.V1.Channels.Validate.Replace.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Channels.Validate.Replace.route) }
            Self.record("KnockManagementContracts2.V1.Channels.Analytics.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Channels.Analytics.Get.route) }
            Self.record("KnockManagementContracts2.V1.Channels.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Channels.List.route) }
            Self.record("KnockManagementContracts2.V1.Channels.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Channels.Get.route) }
            Self.record("KnockManagementContracts2.V1.Channels.Replace.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Channels.Replace.route) }
            Self.record("KnockManagementContracts2.V1.Channels.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Channels.Delete.route) }
            Self.record("KnockManagementContracts2.V1.ApiKeys.Exchange.Run.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ApiKeys.Exchange.Run.route) }
            Self.record("KnockManagementContracts2.V1.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ApiKeys.Delete.route) }
            Self.record("KnockManagementContracts2.V1.ApiKeys.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ApiKeys.Get.route) }
            Self.record("KnockManagementContracts2.V1.ApiKeys.Create.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ApiKeys.Create.route) }
            Self.record("KnockManagementContracts2.V1.Members.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Members.Get.route) }
            Self.record("KnockManagementContracts2.V1.Members.Remove.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Members.Remove.route) }
            Self.record("KnockManagementContracts2.V1.Members.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Members.List.route) }
            Self.record("KnockManagementContracts2.V1.ApiLogs.GetRequestId.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ApiLogs.GetRequestId.route) }
            Self.record("KnockManagementContracts2.V1.ApiLogs.GetQuery.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.ApiLogs.GetQuery.route) }
            Self.record("KnockManagementContracts2.V1.Webhooks.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Webhooks.List.route) }
            Self.record("KnockManagementContracts2.V1.Webhooks.Create.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Webhooks.Create.route) }
            Self.record("KnockManagementContracts2.V1.Webhooks.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Webhooks.Get.route) }
            Self.record("KnockManagementContracts2.V1.Webhooks.Update.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Webhooks.Update.route) }
            Self.record("KnockManagementContracts2.V1.Webhooks.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Webhooks.Archive.route) }
            Self.record("KnockManagementContracts2.V1.Warehouses.Test.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Warehouses.Test.Run.route) }
            Self.record("KnockManagementContracts2.V1.Warehouses.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Warehouses.Get.route) }
            Self.record("KnockManagementContracts2.V1.Warehouses.Upsert.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Warehouses.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.Warehouses.Archive.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Warehouses.Archive.route) }
            Self.record("KnockManagementContracts2.V1.Warehouses.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Warehouses.List.route) }
            Self.record("KnockManagementContracts2.V1.PreferenceCenter.Reset.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.PreferenceCenter.Reset.Run.route) }
            Self.record("KnockManagementContracts2.V1.PreferenceCenter.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.PreferenceCenter.Get.route) }
            Self.record("KnockManagementContracts2.V1.PreferenceCenter.Upsert.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.PreferenceCenter.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.Billing.Summary.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Billing.Summary.Get.route) }
            Self.record("KnockManagementContracts2.V1.Branches.Rebase.Run.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.Branches.Rebase.Run.route) }
            Self.record("KnockManagementContracts2.V1.Branches.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Branches.List.route) }
            Self.record("KnockManagementContracts2.V1.Branches.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Branches.Get.route) }
            Self.record("KnockManagementContracts2.V1.Branches.Update.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Branches.Update.route) }
            Self.record("KnockManagementContracts2.V1.Branches.Delete.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Branches.Delete.route) }
            Self.record("KnockManagementContracts2.V1.PreferenceCategories.List.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.PreferenceCategories.List.route) }
            Self.record("KnockManagementContracts2.V1.PreferenceCategories.Upsert.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.PreferenceCategories.Upsert.route) }
            Self.record("KnockManagementContracts2.V1.PreferenceCategories.Delete.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.PreferenceCategories.Delete.route) }
            Self.record("KnockManagementContracts2.V1.AuditLogs.List.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.AuditLogs.List.route) }
            Self.record("KnockManagementContracts2.V1.Analytics.Messages.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.Analytics.Messages.Get.route) }
            Self.record("KnockManagementContracts2.V1.SourceProviders.List.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.SourceProviders.List.route) }
            Self.record("KnockManagementContracts2.V1.SourceProviders.Get.route", expected: 3) { Benchmark.consume(KnockManagementContracts2.V1.SourceProviders.Get.route) }
            Self.record("KnockManagementContracts2.V1.SigningKeys.Get.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.SigningKeys.Get.route) }
            Self.record("KnockManagementContracts2.V1.SigningKeys.Create.route", expected: 2) { Benchmark.consume(KnockManagementContracts2.V1.SigningKeys.Create.route) }
        }
    }
#endif
