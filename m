Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF729606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Xrhta0GA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5381210E4CC;
	Mon, 21 Dec 2026 06:49:23 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012032.outbound.protection.outlook.com [40.107.209.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14DA010E4CC
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BjhRDmkTDzs3MaWXcY1JYZJV3cEkiVANFvUjLs23caY4eqtaX+5DdqUFazjEj7cFgkgr2r/nY1sX0QvY32/vSw6JH2mZMqWaqIKkDsOfQ6elvkEgN/NXrVGR8as98mZfSMGOTJaGRLyaeZKfWeTBR0S8U11UpNwKe4COqErSsSqOY8aLKjBaB8T7uUiU7Pe16LoWctAkhgDnt8sJ2psJYWDTksok/uDa5FbtZ1Nznl2wKWjMzd/zgOI/gBmAY4MEiIUwz9alYl3DegDALslH/Numxs+wvlLMFY0/yjZt0QgvL0yXU4SFFdRQt8TBopUKCJ6yknWjGHa9oDG+Vi6WXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ahyidr64ShojeIslpwPaf6J+tBusWLkqidIMrVwa4bY=;
 b=E30AFipiCapVkV+j44icU4hiYhle4mdl8ACVZyqV9U0+foymCMJZRa87l7qcYLLkzhiD4GfIY6j5ZgWpCBp+y6AFIW4SPDDVGENJFt5a3bnEVtx4W/cPHgw7hvWLKg7RD2FGCqEtWRHht5WbUi7t65w/NysI1+RfEwGoJfSjLn5ms6r4kjGPX4b4a/gLZNZpj87S8F1XfM8V03gaIeloJutL4pVwyXRGkt479z1n36eARl7zBQCiIjdLeVDh5g5ji+nfr7ZcX0ndxbHjgChtturdrFdLE01Z6CGHlSect5XRQ0TTvViVUqfdB9ow3Ytd/jWJBlBI7BxEzGT5mBh3kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ahyidr64ShojeIslpwPaf6J+tBusWLkqidIMrVwa4bY=;
 b=Xrhta0GAQs+/0k/HBkOIclJhMT6Z5mcnaokRdICAYc15yznB/2MseOGLEV7rRseU+qwDGgQznJvaPELDfz7JxRLxrFlmE3i7tXIkyR7Mf8+NSUcXKJs6T7yu8ukfT7TvpMmmmi4oe2oVyUY2gagcO4GcfwPS+YJW2Ck3IdWA2eU=
Received: from DM6PR10CA0008.namprd10.prod.outlook.com (2603:10b6:5:60::20) by
 BY5PR12MB4097.namprd12.prod.outlook.com (2603:10b6:a03:213::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:14 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:5:60:cafe::90) by DM6PR10CA0008.outlook.office365.com
 (2603:10b6:5:60::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710A.mail.protection.outlook.com (10.167.23.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:14 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:10 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 12/30] drm/amdgpu: use uniras poison capability in uniras mode
Date: Mon, 21 Dec 2026 14:47:44 +0800
Message-ID: <20261221064803.1501415-12-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|BY5PR12MB4097:EE_
X-MS-Office365-Filtering-Correlation-Id: 36aa6e70-c630-4034-3088-08df5f2e86d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|18002099003|22082099003|10067099003|3023799007|261009223027099003|261009221227099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: VxEgAxpk1zfF+OFjN55K5OgbuOqwypdgjCzWFwJ78mRerkL+Fe1RWQYzp8DA+ADKZI4Deo6TRxVmB7Oa14lnfygfECMvywtlRtv3bQLKdsjho33/qhdGN4WBJ1QVOJuF5Huf2ai+Dw+O4szPSdSIvRpsrNfJFRZBeDfdp4hi77o2To1C9cWgpd3hOYd3yz+HYOhQkyB1QqIQdt1DssYlhhX3BNuCShOXgTFRuOexAizL4PbUji1tV85WKJrZYPQX4HUNXu9BnZIKGJ0r8toU2Rhmb6Y7yjyJqXRCBE5tWp0lYwmypdSVKr64zPZ0KbWJh4RSPTiGlPW5GM6PkDjgWKXFT/kL0ukZoX924gygXSU4DBaub0t/upkJuexjPbHrixg+mej8B2jvLloQGc2p2RkHhDH7q6XZLTMwrnv36nrYRgYMpzqkXpqnBeoBQx+PugF1f2KPPe+A88YnNYIsFkVgltEVpODS4gIIzFOm7ufh5HmcE3pPDkqtJU679r7F5t1Cz2265bfIPxhyEt4/Y0RdEd/Nu268HYH1SN0jjwUxuPgxfbxrDQod59oQ0vFZPw4l4P3M2aDoZ/3wcuyF5RH7Rzl+c33Qyt6487I+IRXhhofF44Obwwr0Qr5aycZjAvgia626vMBk5Zwt7lIoIwp9rHuQnT7tOkUUSuupHmufU6MT9+F1ySA2FVFCUoeqLw7yAnJ1EyOPnMs9P9zQ3Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(18002099003)(22082099003)(10067099003)(3023799007)(261009223027099003)(261009221227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: B66CG98DwVNW1FINzy8RWpqAygTvGIWTAnLwpnH6W/1oEbL5P0TRr6LnC/K6QaERXHdmWFmu2Rk0PZwJ0r/SKI6t1I5hGJ9PqcYwStagMuplCl+xtvqvXEphMyBjFP/toE6pWaSm8CWSxiLupeIM09Ky36sDFJL5CwerI57ex6WgZ8drE+rffUsOgrBOpA0odgamQkPVydw1JauLntrx4Jkv0aW6cuv/PuIVnmNqwKJl6jU7GS9QeMZT6nmfpKrWtjwg2LanUzZSWOSft4gotcYgUi0owif4EjokWM3/q01cyQysk63w3tGPzku1QZ1gX/r/pDAAZAcJWHcfLPa33lPESpp9WMyRlFA4NfvL5dSF2jXAFWNV/7c3dk0GzI7twqMicMREi4Ilb/xP8VJCDAjmTPj2guTowpys8zl8YBrWt+LGfpX17Yd++0WQKk7+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:14.4186 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36aa6e70-c630-4034-3088-08df5f2e86d3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4097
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use uniras poison capability in uniras mode.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c          |  3 +++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c | 10 ++++++++++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h |  1 +
 3 files changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index 115741e3df73..132aab9a22d5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -3781,6 +3781,9 @@ bool amdgpu_ras_is_poison_mode_supported(struct amdgpu_device *adev)
 {
        struct amdgpu_ras *con = amdgpu_ras_get_context(adev);
 
+	if (amdgpu_uniras_enabled(adev))
+		return amdgpu_ras_mgr_poison_supported(adev);
+
        if (!con)
                return false;
 
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 411f3b561a3c..72e97fdb6ec1 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -767,6 +767,16 @@ bool amdgpu_ras_mgr_is_rma(struct amdgpu_device *adev)
 	return ras_core_gpu_is_rma(ras_mgr->ras_core);
 }
 
+bool amdgpu_ras_mgr_poison_supported(struct amdgpu_device *adev)
+{
+	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
+
+	if (!ras_mgr || !ras_mgr->ras_core)
+		return false;
+
+	return ras_core_poison_supported(ras_mgr->ras_core);
+}
+
 int amdgpu_ras_mgr_handle_ras_cmd(struct amdgpu_device *adev,
 			uint32_t cmd_id, void *input, uint32_t input_size,
 			void *output, uint32_t out_size)
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
index 3ee0b874a3ba..85ae9463d4cd 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
@@ -82,6 +82,7 @@ int amdgpu_ras_mgr_get_curr_nps_mode(struct amdgpu_device *adev, uint32_t *nps_m
 bool amdgpu_ras_mgr_check_retired_addr(struct amdgpu_device *adev,
 			uint64_t addr);
 bool amdgpu_ras_mgr_is_rma(struct amdgpu_device *adev);
+bool amdgpu_ras_mgr_poison_supported(struct amdgpu_device *adev);
 int amdgpu_ras_mgr_handle_ras_cmd(struct amdgpu_device *adev,
 		uint32_t cmd_id, void *input, uint32_t input_size,
 		void *output, uint32_t out_size);
-- 
2.43.0

