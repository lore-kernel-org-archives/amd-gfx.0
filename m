Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C6A606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nhdgKLTM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73A8B10E82E;
	Mon, 30 Nov 2026 08:31:01 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010054.outbound.protection.outlook.com [52.101.85.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A5AB10E82E
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xxoqdh0bUgOBbPtDYI84kGwePsCLReHaoa1LVV1n16Xk8qmz4YFE+dpuusKsJco1G3jb80yhlnwiMjgMeFwsFXW/m+Sn7Isprg3r7ulIyq7lSprIdbHyOdcw/csE7q4E71RD0gDCWW5vlqIwf63nr5KT+Amf7YioAfyBl/qwvVCA7lillowWFHZ4vyyeq1ln/19Hh7upf7OAxN/L/2XgSWficYUdNdc0inNhA7dw/MBUhgX8satxBHTCyXWKmDEBvF0peV9GcEnWpngNo7px8E3VyHxffwf0/Qq3scyz4XPJ8oM2hfRnRMhLZaBsVhSA0Ng+zOL72FN7KdSagW++vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bf7A3UAoTQP3TvU7c19PY0qCnv08CG3hCMtTjwfwJ0A=;
 b=j0ZeGgPSIIcKWEGNCuSSbgjn1QVa72ENbWAW+b6v4D9cWWsAD3msp5U43obV++kWKI87CGHn2Qu1TI4BaTVHUwbRq/h7mjFN5OUQAc5qYFjyxszk46doqhNX5iXpIRzOa3o6TQQHJXWQ3qSe5cFYxMswSwUdBMMvgG1kym9vaPgHq70o8IA0xkwuKrPmZnRdCUlH/k0M+MHHmUR0stHOOjezQzgBq/pTFT/G5YF5hjTyw51tn1f8M351egpfnkfReJmbzZXuY6Q/m1Ct+/X9ZTrvxToe8B/NXZhpJCh6DKXlK5k/7UJmh/LdDkr3IkXnTQ6DpV0oRmha9uhpxYuweQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bf7A3UAoTQP3TvU7c19PY0qCnv08CG3hCMtTjwfwJ0A=;
 b=nhdgKLTMOwjqxj1+LbqZ232dF9kcuekyje0NZFqBG1m4XqnTk4o7s0oisk9zD6yIDffypMELC4VJ0po9D0DWY01fQT6BBKX0j3sehBHb/glDORpotVALPhadytSB/r83yVB5IGjPkYhTMVhFj0MmwOVfL57XOrDrvQo0ODv3mUY=
Received: from BN0PR04CA0026.namprd04.prod.outlook.com (2603:10b6:408:ee::31)
 by DS3PR12MB740446.namprd12.prod.outlook.com (2603:10b6:8:43e::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:30:45 +0000
Received: from BN3PEPF00022BCB.namprd03.prod.outlook.com
 (2603:10b6:408:ee:cafe::8f) by BN0PR04CA0026.outlook.office365.com
 (2603:10b6:408:ee::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 08:30:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BCB.mail.protection.outlook.com (10.167.248.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:44 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:41 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 08/11] drm/amdgpu: Clear PASID ownership before event manager
 teardown
Date: Mon, 30 Nov 2026 14:00:08 +0530
Message-ID: <20261130083011.1744608-9-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
References: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCB:EE_|DS3PR12MB740446:EE_
X-MS-Office365-Filtering-Correlation-Id: e2093946-6c45-41b4-3833-08df4ebc3a09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: i8K1/U/5lPpg5BCewwcBSNeBet1rIRl9k6X9bz8jKEioYbVhBze90YoCpuvflh0S2rKzqIJwwXFiBTfol8Cdjn9V/xzll9/c1IAmW4D0LuYKEB4V7GFQFXs2vebng99s582TkkZLW2K/xM8NvKZiZVYQC+UNWtz+8qRe/k8vB/mirW3P3+clumnyO2L+KurzO3hQf5U2W0hzC3qxI4jldLV9/hNEqT6GJFLN3sH4QTiV5B7AlexzanDjwWkfE+nNxvUd/G3IphXiiKYMFjZrm5YqDaxLVvjMK95RpHyS0gCpuqy6mIzpAg3LhUVARWGX7ZrN8c4REtYyFHkcqjO9S+Oh3eUQ/ZnIeyDUScZkf2xySUZU4O3yGFdDDxu6huGn8r62SHMnp49Dio3hjCdnninTEndO1IIgCnjeB5yb2xLIrrDSyu5w+IlqQsaa/0kDgYWIpAubEgFOMmt67wy/CLFdpP0ZgrFC6vREbbGQAT4UVvRQJy8Ahrh24Ga8vn8nmlfQ0nTlSw6uy32iiIMj1zfHIWivVRAPNWI+GnvrHQZN60f77LiInhFWWUWyC/uauJ0O5vwOZs6kprJ6b8m9XxuGM4tQv34yd1QMLlXl340PQCiHuyg0eF6ZFsItXvAu+uNTwi01sraqe9fD3VfaWFjZJeaoBBYQXeTHqDsvA4BwqHmNl0+HFKkzscmyCqdipBILSAbRslz217WnBI6YKA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eYkZLNqekReVmE/1rUh29ZV9UfaQNNe450EPKPsQTxTrXIoT2LcB+BOh8J/dmw70HI7iEKryEHBHIqOclkUbyS08elCrzw3VJLOEAjhu/DszdqZ+oO8w5kQSKQiRBAkbd5i6DfhNejYtM6LmE5K4/gWDG6T9wJsXXz9YszN0ddi4DtfApV96OVeNp7Dam14FuItzNQVDZFgBSQRCrZTxV1K6dyLc6ngktgteS10nTgY/oK+4PhRo3XQajhzZASNf2h1Gthkak4FtyqQrKBpQnHe8UgB3VTnkhhFLJ8+XQbnip4iwKHBKxuexoSwjC5yvTRRPaOX6Rbkyf3NQvD94lwnlRyi9bqg1cuYofk9FFx/Rdq+ha0rHa5lenwHhw3X4wSyTA0yBQFcm6H5PZOqvZnPWaRkSAALYdnHcmYFOy0HageGksYwwGdCPEaYzP6MC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:44.3966 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e2093946-6c45-41b4-3833-08df4ebc3a09
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB740446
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

Memory-fault notifications resolve fpriv through the PASID mapping.
Postclose currently destroys the event managers before the delayed
PASID free path clears that mapping.

Expose the existing owner-clear helper and call it before manager
teardown. Its PASID lock synchronizes with active fault handlers and
prevents subsequent lookups from reaching the closing file.

Preserve delayed PASID release and its fence-based reuse protection.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c | 8 ++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h | 1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 3 +++
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
index 9c879ac68352..f35d47e1ea20 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
@@ -112,11 +112,11 @@ static void amdgpu_pasid_free_cb(struct dma_fence *fence,
  *
  * Replace the stored owner with NULL while keeping the PASID allocated.
  *
- * This is used by the delayed PASID free path so that future PASID
- * lookups cannot resolve a stale DRM file-private object while the PASID
- * is still waiting for outstanding fences before being released.
+ * Serialize with PASID-locked users and prevent new lookups from
+ * finding the owner. Call before tearing down per-file event managers.
+ * The PASID remains allocated until the normal free path releases it.
  */
-static void amdgpu_pasid_clear_owner(u32 pasid)
+void amdgpu_pasid_clear_owner(u32 pasid)
 {
 	unsigned long flags;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
index c134000eecfd..af9947e7e0e2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
@@ -117,6 +117,7 @@ struct amdgpu_fpriv *amdgpu_pasid_get_fpriv_locked(u32 pasid);
 int amdgpu_pasid_drain_irq(struct amdgpu_device *adev, u32 pasid,
 			   u32 *ih_fence, unsigned long timeout);
 void amdgpu_pasid_drain_irq_done(u32 pasid);
+void amdgpu_pasid_clear_owner(u32 pasid);
 void amdgpu_pasid_free(u32 pasid);
 void amdgpu_pasid_free_delayed(struct dma_resv *resv,
 			       u32 pasid);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 42fe741ef9ca..45061d5a8e0c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -1826,6 +1826,9 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
 	if (!fpriv)
 		return;
 
+	/* Stop PASID-based notifications before tearing down the managers. */
+	amdgpu_pasid_clear_owner(fpriv->vm.pasid);
+
 	/* Drop eventfd subscriptions and pending wait-event records. */
 	amdgpu_eventfd_mgr_fini(&fpriv->eventfd_mgr);
 	amdgpu_wait_event_mgr_fini(&fpriv->wait_event_mgr);
-- 
2.34.1

