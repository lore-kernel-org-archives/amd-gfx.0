Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7522606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 01:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4O8z65K8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87C2C10EAAF;
	Thu, 17 Dec 2026 01:05:44 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010035.outbound.protection.outlook.com [52.101.61.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC6BE10EF85
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 01:05:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tOIrFDUJL4uWfpasvUfLSWFT/Fu+cpmoXU5Q/RL5Wv12naGcN9Nq5qGjsu5xWlbuHZYgmTeQ4/wlDmyMPn4I/aqnayTa565eGfXon9JrbRv+6Rl48zJXOnIVRmyJLmPlM1WoJnlzoTEBKSR0GM2H1Zeh53GFpacqGEI0gOrIwt8KCADcGYYg1h6TsYltZGQQIm3WLi6yEryvIyXV73oNERzeE7zmr4Xj7QpWphulr9nV75Or/L+NxM7KOZkbcRg2S3AHct1HLXTdQAQsNs8XRGrADq0ugbp5c1/+OGguckY+23j275+NYenT8iGt3t4fqYK6V/rG7ICcX9gbfBHbkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lhImddnA9dbIzVR12x6QakpKF1duR0HZHxvM2/4FCMU=;
 b=Gbb7IG10bIhJKRYR585WypX3kMAI+KKKDEkPdDo6/WJxrz/pRAKvuyTi1A8eRHqv2Ak7H5t4iIoSlAD9vJHRbbinHoSfnPLk1OENvVZs68F3eCCCO/a94q8jIHAV7jYDfcMYExDlzYNbwXHd3gAHHcwNx0LINZ0chQSTHHrRlaFqshnEcNxQpisJyfP/fGzpY9klHBiGdb4RRs35PUZYTZmZRFEf+N5PufCEuY9prvBoIX5oJbkgDiaTkBt7O7jglLrWE9j+JZAdtczMGFiwkRMADV3yDUM/Xo5wC7oZ18PhM0HxNcqLr2J5j9+eHlCdEWa/OIHJgquOXiWoYM8Hxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lhImddnA9dbIzVR12x6QakpKF1duR0HZHxvM2/4FCMU=;
 b=4O8z65K8CMYWB409vE3fJwgXnCC4Z4m7/OVsNwuvoXvCUpiKfRTtKSKwSzve2dqRCH23hep7jxjq6hR70ZIIy0qU1PFlxOch4X1rpl66hD4f1h278a15llXFjU7f0ScMlHp6mTGxkg2hkgO3RU8B+8OAp5EJz6A8vdaLrWeGDfc=
Received: from CH0P221CA0004.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11c::14)
 by DS4PR12MB9820.namprd12.prod.outlook.com (2603:10b6:8:2a7::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 01:05:35 +0000
Received: from CH2PEPF000166BF.namprd04.prod.outlook.com
 (2603:10b6:610:11c:cafe::61) by CH0P221CA0004.outlook.office365.com
 (2603:10b6:610:11c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 01:05:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166BF.mail.protection.outlook.com (10.167.252.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 01:05:34 +0000
Received: from MKM-L1-THONTHA7.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 19:05:34 -0600
From: Thong Thai <thong.thai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Thong Thai <thong.thai@amd.com>
Subject: [PATCH] drm/amdgpu: give JPEG decode rings their own VM invalidation
 engine
Date: Wed, 16 Dec 2026 20:04:48 -0500
Message-ID: <20261217010458.50-1-thong.thai@amd.com>
X-Mailer: git-send-email 2.47.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BF:EE_|DS4PR12MB9820:EE_
X-MS-Office365-Filtering-Correlation-Id: f69f2c25-aeef-438f-2bed-08df5bd9dafa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|261021123027099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|11063799006|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: xDW8JWkf01QU97lAgH04EwpCigFNCkjfC5Csz+ZN35AlJM8Q4Eu78ceH04BR+9LadeVFEzrpZfWZCe++dkuXngWojWl6VEx6RBIwCb/bAS3N+Mj4SX0jYNtdaNc0HeYhNjjKl0akUsmnOS9AiHB+sVoDVQ4/ACHiZGIoNAlV1m2bM9Q/c1AFH9IYiIBRX91fxI4LRm/x0bxQ4XqxH+bPyVzugWmKHReMEZeaxSKH8wKryJLVLR752BCWXYW+E+E0HhQ4LzeUyBZBdKSE0Ei0gWpwZJorZHEz7ejLH1SI5Kcky99CGNS+5uGsXYHQ6BGH7EBYHbA7LOLZf+UHWoN9xV5nTxGW2ndELsUBt4zkDpwqgzEN3zwz6R6/Q2nQ2xmb5pGHBiJ4PDNCUZvLsNIS+L0mcPXFRYVUJuQoUnssiUgUUafzT7bGFTp5+eaumrDuhtAlcacSH6lm+u/g0jmWtBa8EkUPxfRj+eOq49Ohz0J/VCipdTHj0w+/lNIyLv1SlxJKzpEknkEFYPtmp02ZrthzSiOYjimF3df1K4v3qDmtVRIdHtCYqQ3X2c0b+R4xxyuIHb3NWRt+kWeLo+fjy69xwk00a42TKMful3Ku3y8KlTyw6IQReEZCVutbNjq3x5iEnjSgMiJwTOsXpBiscHW6BWHQQIIPPojw00dnpj9oqK4+1lzAm2hmi1vc9OwXwCWfvT0ljNJnw/MgM69+4g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(261021123027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(11063799006)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6cudpoRz/HvjDwItqj9sayM4ly7+I3SD0q67SfGeOG2ucvxccwJvUkqdqUH+Zx0UFPxavU3nB1gPebzzTeFDsQW5WJUERfelBx4NS0ph2x9JwzcCTIUzYwOegPfZzuEP7dcN4KUKk2P/fveDtR7LKFRUzON47nF7FfE0y9MMFffIfODH3AgOioItckfnb/Z4w4QgF51sU9vI+cdNKBDIjPjGHP1IyNvoZi6YCqpuPKpzOIk96ndbHKvYpV24y7yD5WnPVccQ9May1LWGlYzYtt89DVtEMfDW8JNYvNQSinq2vBrTCAV9U+IQv1sMfm+MQyTYE3L1wGdqXelOfnjo7BXDIXxml4UQTcg+kbjOL8OsXrfiDK8vmVakbnISYwpFHHrQIyU6k7wbv0tGuL2nOauLNzpUUiHaWlxpHYDYsNzfa3Z9OKU4egv/wKT6LJxm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:05:34.9218 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f69f2c25-aeef-438f-2bed-08df5bd9dafa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9820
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

JPEG decode rings in an instance share the VM invalidation engine
assigned to the first ring. On hardware that does not serialize
invalidation requests with the MMHUB semaphore, concurrent requests can
overlap on the same REQ/ACK registers. A decoder may proceed after an
ACK before its own invalidation has completed, then use stale VM
translations. This can leave the decoder waiting indefinitely and the
job unfinished.

After allocating engines to other rings, assign available engines to
the remaining JPEG decode rings. If no engine is available, keep the
existing sharing behavior.

Fixes: 07a70107fdcb ("drm/amdgpu: Jpeg uses shard VM invalidation engine")
Assisted-by: Cursor
Signed-off-by: Thong Thai <thong.thai@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 46 +++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index 20b623c5aeabb..fde91642e544e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -640,6 +640,43 @@ int amdgpu_gmc_ras_sw_init(struct amdgpu_device *adev)
 	 */
 #define AMDGPU_VMHUB_INV_ENG_BITMAP		0x1FFF3
 
+/**
+ * amdgpu_gmc_alloc_jpeg_inv_eng - give JPEG decode rings an engine of their own
+ * @adev: amdgpu device
+ * @vm_inv_engs: per hub bitmap of the VM invalidation engines still free
+
+ * Hand out the engines that are left once every other ring has one. A ring that
+ * finds none keeps sharing the engine of the first ring of its instance.
+ */
+static void amdgpu_gmc_alloc_jpeg_inv_eng(struct amdgpu_device *adev,
+					  unsigned int *vm_inv_engs)
+{
+	struct amdgpu_ring *ring;
+	unsigned int i, vmhub, inv_eng;
+
+	for (i = 0; i < adev->num_rings; ++i) {
+		ring = adev->rings[i];
+		vmhub = ring->vm_hub;
+
+		if (!amdgpu_jpeg_is_shared_inv_eng(adev, ring))
+			continue;
+
+		inv_eng = ffs(vm_inv_engs[vmhub]);
+		if (!inv_eng) {
+			dev_info(adev->dev,
+				"ring %s has no separate VM inv eng; sharing eng %u on hub %u\n",
+				 ring->name, ring->vm_inv_eng, vmhub);
+			continue;
+		}
+
+		ring->vm_inv_eng = inv_eng - 1;
+		vm_inv_engs[vmhub] &= ~(1 << ring->vm_inv_eng);
+
+		dev_info(adev->dev, "ring %s uses VM inv eng %u on hub %u\n",
+			 ring->name, ring->vm_inv_eng, ring->vm_hub);
+	}
+}
+
 int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
 {
 	struct amdgpu_ring *ring;
@@ -702,13 +739,16 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
 			continue;
 		}
 
-		/* All decode rings within one JPEG instance share one VM
-		 * invalidation engine (no-op unless ring is a JPEG instance's
-		 * first ring).
+		/* Each JPEG instance's decode rings initially share the first
+		 * ring's VM invalidation engine. amdgpu_gmc_alloc_jpeg_inv_eng()
+		 * assigns separate engines when available.
 		 */
 		amdgpu_jpeg_set_shared_inv_eng(adev, ring);
 	}
 
+	/* Hand the engines still available to the JPEG rings that are sharing one */
+	amdgpu_gmc_alloc_jpeg_inv_eng(adev, vm_inv_engs);
+
 	return 0;
 }
 
-- 
2.34.1

