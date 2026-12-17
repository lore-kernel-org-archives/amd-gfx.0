Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00370606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 16:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5KTJ61Pe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9276D10EA76;
	Thu, 17 Dec 2026 16:52:39 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012009.outbound.protection.outlook.com
 [40.93.195.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EECFA10EA76
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 16:52:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WZj1CRqIwzMj7/ZUaBBW4GdyjnoJOefdDBEiw036Z1UxY8KXTSGP/em6vWnP/Cl7Y7zJzYw2Tp9MkR9RAlQkOD1vMRIw4Ie+V/v1d1fP87hGma+pvTP17/WOWb2eSR1ohz3HOc9vssdGoNY302uN1D3iB7AcCDyeU7YS0rsJwuMexIGeVvsN6dIVOdyGA3QBpfu7qPzFdKeuTgJwJvEU7Zxeoxiq4puZ+O1HFpl7oRQMW47tl39ffv0oD+OcTk8GhplYDQh5DnkVC3H0alGe670I3bPgXFZuEwLo77dli4sDkQmM1flC9KUbKnrVzGc2hU776Fuis54DE1oTzjjj1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jC/GyW7mo7tb3Xw4ZIFMZdf//C5Up7zBpesKn8i08XQ=;
 b=MJ7lCU8neeHoMkVsOrYJGBGXnOmAc8lGZDPn+Bo3gDTT8+wSlD6nw5XiRT92enaoZ2vNYAwx6GFOMB+agZ2UCIBah3OdvCmzRXi1si7c4jYuJXMv7nc3uBhLv9CPgcUHM4CyXQF/0XtAw8OuvCW3YcpsSVLfyMvgNVRqTXaC2BO4/ca/+vRvogfIvE857p8TmwvMRx5Ykhx0vJFGjxC8eh5QeTxIwMaqQiUE41gD9cmqrHrCUTVPQ7sRDv3BJxPInBGoMzubXG8cv0/Pk36N0qFqNhOJy0nruFU3PpZD4yDSJk2urKJjAAm6b1g/R5I0d83NaV5mwWWpExtsgoGdMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jC/GyW7mo7tb3Xw4ZIFMZdf//C5Up7zBpesKn8i08XQ=;
 b=5KTJ61PevleLRq4e6BVfiWcepa6xO3PGiJfi7ecGXSSy65fWdDOjuBnnzb3gu2UC08H+WSPaFnVEYZ9AaCjU6MOOYu7KWV5oO68z0sjl27EuF+0noe5hJa4H6WPSywrCDn25Qwf/8PQMbLE6H0b/TsPDXSq5NQniZkn7x+9NkL4=
Received: from BN9PR03CA0789.namprd03.prod.outlook.com (2603:10b6:408:13f::14)
 by SA3PR12MB7999.namprd12.prod.outlook.com (2603:10b6:806:312::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 16:52:24 +0000
Received: from BN1PEPF00018072.namprd04.prod.outlook.com
 (2603:10b6:408:13f:cafe::6b) by BN9PR03CA0789.outlook.office365.com
 (2603:10b6:408:13f::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 16:52:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN1PEPF00018072.mail.protection.outlook.com (10.167.245.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 16:52:23 +0000
Received: from MKM-L1-THONTHA7.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 10:52:23 -0600
From: Thong Thai <thong.thai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Thong Thai <thong.thai@amd.com>
Subject: [PATCH] drm/amdgpu: give JPEG decode rings their own VM invalidation
 engine
Date: Thu, 17 Dec 2026 11:52:03 -0500
Message-ID: <20261217165209.1686-1-thong.thai@amd.com>
X-Mailer: git-send-email 2.47.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018072:EE_|SA3PR12MB7999:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f9b2bf0-5a38-4889-2476-08df5c5e1fa2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|18002099003|261028144727099003|10067099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: rw7nthzRYOCo1CiILQigRTa+nw92suhkRDEZuUSS5NbzIfKeC2iQspvjV8I62txNGKMTus3ZnYJjYl7NQt57mo5g2T0M438HUDtNJyRvV/8ibxlVSoYXY9dFh5A5miAbyVxXSWiN5/4zrzYLdMJYMLtzpr7q4pXkHSBQmHXB8ipgfLZzAVsYU5cYMnV0fkKNwrBvkJPu1y2bF5KI8gvkHyL9nHwBnklgrA9VnYcfQVlforLWyOfS5Plm4FqoASz7L4iAzKuTwWXcyZohjHEpak6qzt96WBAbcF93EDmgKwYNzamwxGYNqXEQLbTFZbqdECDl70TNlKKomnnnTtB9rR30uYmv7mhUKdgVHu41lIgL1VAjlIGMux3YcEHuDYJdQXeGIAq1nat7OSFiwnoV9wa7qtUf6lFQlOqOjE+W5o/5fmHep9zLP2W7iELa297UVfzWgrGyKzOYPJtGkrbPJNPOSIDYAJ+rHM2Mdg2hgGwH/sBFZV7IK+spjVafOISDJDwn9rr6suC4yp7+sbQSE9k3tByvGwWgJQm/Rq2tAfWiD6kCWgxIcvBeW76HqufefD6KYxoq7VUAfMQTwcQ/Lwew6BU+pYgJbVuPqI67DdSNvsAKxqW6R+kLjgttCghT4e2iIkbT9dVXOzx3lymQ5qcqUvxKWluybWIuv5L4u51DifGw+Snsy8V+1qqFTWyL4SxnGxftF/g2I8Y7qjF1gA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vetpXawkLyJ5NcNDok0Xv44mKB/1HZa4gZ7U/MJAzb5JY8DXzWILXfFDTq9Op4ZmNJ0xGDZPg6Tk9MZWq8RRQrwBI9gGfxb1m5IpWOxfUJYJ4N1vdGpVDR10FvUvrhKbK493/gKK4tbGXtbRQqPUsIK9D6CJKn5H1CmVTNQ2JoqVT4mxAfyPepoJRRIm52szNgWDVy2/3tGzGGKTx6DTXgsBnzBh6kYOj5gbUsFR9KS9dbiqTzyA0kWGzMw9EMf9HrIHQoAT/CNjTsrotgYbxufjpYtL9wG1sJSxm4DZH+SRlgPqd3RbUNLpO0UzVfEIPuH2zrjdg2Em9dF+j1gbYneMyvt1hLHSDo8GkFIso/Ug3zzgJjgMsQBr7Tttu05WIqre1fDVzCMX3jDI9IecYIUEIdY+oOV/OfhMWTb+JJm9ZYjEcgD1I+nej8Tu1nd1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:52:23.6855 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f9b2bf0-5a38-4889-2476-08df5c5e1fa2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018072.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7999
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
the remaining JPEG decode rings. Allocate them pipe-by-pipe across
instances sharing a hub, rather than consuming them in ring-registration
order. This distributes the spare engines more evenly. If none are left,
the rings retain the existing sharing behavior.

v2: Assign left over invalidation engines only to MI355X JPEG
    Assign invalidation engines pipe-by-pipe

Fixes: 5bdae605d039 ("drm/amdgpu: Jpeg uses shard VM invalidation engine")
Assisted-by: Cursor
Signed-off-by: Thong Thai <thong.thai@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 54 +++++++++++++++++++++++--
 1 file changed, 51 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index 7c05545063346..e00400da39ec7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -639,6 +639,49 @@ int amdgpu_gmc_ras_sw_init(struct amdgpu_device *adev)
 	 */
 #define AMDGPU_VMHUB_INV_ENG_BITMAP		0x1FFF3
 
+/**
+ * amdgpu_gmc_alloc_jpeg_inv_eng - give JPEG decode rings an engine of their own
+ * 
+ * @adev: amdgpu device
+ * @vm_inv_engs: per hub bitmap of the VM invalidation engines still free
+ * 
+ * Hand out the engines that are left once every other ring has one. A ring that
+ * finds none keeps sharing the engine of the first ring of its instance.
+ * Visit each pipe across instances before moving to the next pipe, so instances
+ * sharing a hub get a more even share of the remaining engines.
+ */
+static void amdgpu_gmc_alloc_jpeg_inv_eng(struct amdgpu_device *adev,
+					  unsigned int *vm_inv_engs)
+{
+	struct amdgpu_ring *ring;
+	unsigned int i, pipe, vmhub, inv_eng;
+
+	for (pipe = 1; pipe < adev->jpeg.num_jpeg_rings; ++pipe) {
+		for (i = 0; i < adev->num_rings; ++i) {
+			ring = adev->rings[i];
+			vmhub = ring->vm_hub;
+
+			if (ring->pipe != pipe ||
+			    !amdgpu_jpeg_is_shared_inv_eng(adev, ring))
+				continue;
+
+			inv_eng = ffs(vm_inv_engs[vmhub]);
+			if (!inv_eng) {
+				dev_info(adev->dev,
+					"ring %s has no separate VM inv eng; sharing eng %u on hub %u\n",
+					 ring->name, ring->vm_inv_eng, vmhub);
+				continue;
+			}
+
+			ring->vm_inv_eng = inv_eng - 1;
+			vm_inv_engs[vmhub] &= ~(1 << ring->vm_inv_eng);
+
+			dev_info(adev->dev, "ring %s uses VM inv eng %u on hub %u\n",
+				 ring->name, ring->vm_inv_eng, ring->vm_hub);
+		}
+	}
+}
+
 int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
 {
 	struct amdgpu_ring *ring;
@@ -704,13 +747,18 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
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
 
+	/* Give JPEG rings their own engine only where flushes are not serialized by the semaphore */
+	if (amdgpu_ip_version(adev, JPEG_HWIP, 0) == IP_VERSION(5, 0, 1) &&
+	    amdgpu_is_multi_aid(adev))
+		amdgpu_gmc_alloc_jpeg_inv_eng(adev, vm_inv_engs);
+
 	return 0;
 }
 
-- 
2.47.0.windows.2

