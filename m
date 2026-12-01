Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5748A606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=by3IO7p0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E484010FCDA;
	Tue,  1 Dec 2026 20:26:44 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010008.outbound.protection.outlook.com [52.101.85.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 991FA10FCD5
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t5q0LIEmbNU24m4F04pJ1yWkcWVnvBTWlxIIJidAOWyDBaOkuo2VrSfdvlPrN9Z9acIUrg+Ut4j9WCl5RLWHkvjkW9/gxufOlh7rYCTwHAlJ1pQifKbqazIYazS6eFra0u1anHok3o31gVXzEHHv9Muej/p7bGelGJpH05CBpTtrwY3ZL5w24QoaU1hHElaf1YjmTYN/ygzhAV5Azcj+ZgMUkbLf5PlWFufXRPCdytnm0xJLD7pQg5hHbuRD5ODRUhlJPEaEBM/boHOoldvLrId/L7QBoeeyhe2PLJMO1fkjknYXkdGVOCtDY22TrQHMhibDgG77lrDsAPHEkD7KOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hMarxPXpMA8HjeeDt7UAFDSaUyif8n3TnwBmZCi4r+0=;
 b=xDigVgVvO3NmZSyfHTDp8D6MHYswfpqA9wtkzztAmtLeyvAbccscfCpA951SbHFq9xg/ikxw0xWeayy1cE7u2fYtdM5doIQ91Sp9tm0px87rWNQhQErKC134TIdcSqCLmrqMAX8Ittwuxqw4aJzFaUIzLeWkJ2B+rfbvFyVSszmdt22Zw/5oJXXG273BpdD6FJQeYA9MuxYVhklwzr+hOZM2dudlwvn4iv/jQ5FT6WnDqSRGfgWcSnS75loNwFqDLZHEEfyGSEmImvHwnUKKCts4vza9VHt3hs78sR6NH2HSWKhvdd+1AjtMrS3cwYdiHgOBdXwtARFQ642ovFxTgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hMarxPXpMA8HjeeDt7UAFDSaUyif8n3TnwBmZCi4r+0=;
 b=by3IO7p00ZzZ7gzCgc1+XJRjcobafKBBo0wZGdxY2h6t298lGpOxw4tLGtq02cJIesVzpGxGO6qIcMAA2Y49H7cQDxOIYGjW0B+JO/8KQ9m3+RfhXn2olIbylfoabnj0Rpo9zAvsedZXV82qYNdF6K7ARnRlUwOMGvK4fhB1aUY=
Received: from DS1PR06CA0025.namprd06.prod.outlook.com (2603:10b6:8:23e::12)
 by CY3PR12MB9555.namprd12.prod.outlook.com (2603:10b6:930:10a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 20:26:30 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::43) by DS1PR06CA0025.outlook.office365.com
 (2603:10b6:8:23e::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:29 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:23 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 06/30] drm/amd/display: test the DMUB AUX write status
 reply copy
Date: Tue, 1 Dec 2026 15:22:40 -0500
Message-ID: <20261201202451.463794-8-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|CY3PR12MB9555:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c46c45d-e597-4d47-7315-08df4fe961e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|261009223027099003|22082099003|18002099003|3023799007|11063799006|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 2Yvo6UW1u/6nx0cJ3nOY3FMh9DxwIeXZmjtBJBStr44EoOLIDpf9B+4q01xz4YLPas3FdEm+XL4uUOYrMFeqvvH2cF8p3dM/2PwekcvisJ4VfuID/KRWv64uspMyOvJVMrV5W/Yr4mzxWEhIYLUxvRgEGccK/B8FZVYkyj5Ll5C5KOn2ZKH+F2WKbZiZs2ofiKUhf5ar2KgNyRUI4cRWsvzdJw+E4WYNnstaSiCGWOdlM2DnDJFrca6KwbJ92I2a2xM2rWMRxptJvRIcErRr1+2LYGUZJCas0zFlNEWVZVozlnC9LiyeoOTzZVJsWqmvNWLfl4sVehM7s2xinEqK2YThxbM7qNRkZ8cziEEbrshpfVQ7k6eqCcsHgb5tDTtyDxdbNccLZciI2zgtL+cGVeZ7tvXhkpUW3jfBIy/G2CZQ6IFqt69au35OmHahP8qyaVfWrhR9Qx4Q7xN4s1c/93VW4v5hvbcBiuIPV2ajp76O5wjxRnpVuuwhu7Syw4jh7tQlhHOnTAUwghciRrSKgORDpggJ1whKZh9XSgXX/4ijmsbBpX5iI2VGUTZYR9f3mrE7OxT2AHfONiSyOD12zmRhdUFSHcWnJiPGaIBsmyy62XB29DXg+ht4V40mfc0J1ZlJ6A0FxqeTDrdnoCVBfn82re7lEzkX9GSJ9yt178I=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(261009223027099003)(22082099003)(18002099003)(3023799007)(11063799006)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: E0aNMlFwkJKC92+pfvKN1eLcJv4aynzsXn4JONlHxZm9pWkEjszSfzUv9gAVD4Vy79T2fhPfXWtWFIiqkfodZUSmk1mQZrLbejZ2SZXfnkf6JDIuOk0Yr8JFFRLf0+PbqBybKQFAT+Rp92IJNGqeRAVs3zFIQJC4iELU2WcOi/Mp3lHrqpkVfRFrPli23VFRMSfPGd5VaiGKlcA8Bj1LTF+llq8WW1JkoL97VnUdXTW1ciolQqAkupznc5DVOCyGREBm0tl4A9fNOiuJ4MvsG14YFNut3pdmESHelZI4uaZaLPv0XenkGn/NOzhllmfyy2/eG7vHJrq0wbv9CeP3vRl5CTurBObtK33DRsXw6nJHZc4Ada7z7IeGfCVqOt2qIbaYyrwv+O6Dv4y3V6lsT2vZi1ydTBdbSLJtXqqv73tl6W/o5UhPRZjIpJEC8q48
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:29.7436 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c46c45d-e597-4d47-7315-08df4fe961e0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9555
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
No test covered the write status retry path fixed in the previous
commit, where a 16 byte reply overwrote the caller's buffer.

[how]
Add a KUnit case that answers a write status retry with a 16 byte
reply and checks that the call returns 1 and copies only the status
byte.

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
index 9c0171b86c67..b2b4bb6df0a0 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
@@ -1335,6 +1335,86 @@ static void dm_test_process_dmub_aux_transfer_sync_copies_data(struct kunit *tes
 	KUNIT_EXPECT_EQ(test, data[2], 0x33);
 }
 
+/**
+ * dm_test_process_dmub_aux_transfer_sync_write_status - Test AUX write status reply
+ * @test: The KUnit test context
+ *
+ * A write-status-update retry still points payload->data at the caller's write
+ * buffer, with payload->length zeroed. Only the partial-write status byte may
+ * be copied there, however long a reply the sink sends.
+ */
+static void dm_test_process_dmub_aux_transfer_sync_write_status(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct dc_context *ctx;
+	struct dc_context *dc_ctx;
+	struct dc *dc;
+	struct dc_link *link;
+	struct ddc_service *ddc;
+	struct aux_payload *payload;
+	struct dmub_notification *notify;
+	enum aux_return_code_type result = AUX_RET_ERROR_UNKNOWN;
+	u8 data[16] = { 0 };
+	u8 reply = 0;
+	int ret;
+	int i;
+
+	adev = kunit_kzalloc(test, sizeof(*adev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, adev);
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	dc_ctx = kunit_kzalloc(test, sizeof(*dc_ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, dc_ctx);
+
+	dc = kunit_kzalloc(test, sizeof(*dc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, dc);
+
+	link = kunit_kzalloc(test, sizeof(*link), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, link);
+
+	ddc = kunit_kzalloc(test, sizeof(*ddc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ddc);
+
+	payload = kunit_kzalloc(test, sizeof(*payload), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, payload);
+
+	notify = kunit_kzalloc(test, sizeof(*notify), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, notify);
+
+	link->ddc = ddc;
+	dc->ctx = dc_ctx;
+	dc->link_count = 1;
+	dc->links[0] = link;
+	dc_ctx->dc = dc;
+	dc_ctx->driver_context = adev;
+	dc_ctx->dmub_srv = NULL;
+	ctx->dc = dc;
+	ctx->driver_context = adev;
+	spin_lock_init(&adev->dm.dmub_lock);
+	adev->dm.dmub_notify = notify;
+	mutex_init(&adev->dm.dpia_aux_lock);
+	init_completion(&adev->dm.dmub_aux_transfer_done);
+	complete(&adev->dm.dmub_aux_transfer_done);
+	payload->data = data;
+	payload->reply = &reply;
+	payload->length = 0;
+	payload->i2c_over_aux = true;
+	payload->write_status_update = true;
+	notify->result = AUX_RET_SUCCESS;
+	notify->aux_reply.length = sizeof(notify->aux_reply.data);
+	memset(notify->aux_reply.data, 0x5A, sizeof(notify->aux_reply.data));
+
+	ret = amdgpu_dm_process_dmub_aux_transfer_sync(ctx, 0, payload, &result);
+
+	KUNIT_EXPECT_EQ(test, ret, 1);
+	KUNIT_EXPECT_EQ(test, result, AUX_RET_SUCCESS);
+	KUNIT_EXPECT_EQ(test, data[0], 0x5A);
+	for (i = 1; i < ARRAY_SIZE(data); i++)
+		KUNIT_EXPECT_EQ(test, data[i], 0);
+}
+
 /**
  * dm_test_process_dmub_aux_transfer_sync_zero_length - Test AUX reply with no data
  * @test: The KUnit test context
@@ -2253,6 +2333,7 @@ static struct kunit_case amdgpu_dm_dmub_tests[] = {
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_engine_acquire),
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_protocol_error),
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_copies_data),
+	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_write_status),
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_zero_length),
 	KUNIT_CASE_SLOW(dm_test_process_dmub_aux_transfer_sync_timeout),
 	/* amdgpu_dm_process_dmub_set_config_sync() */
-- 
2.56.1

