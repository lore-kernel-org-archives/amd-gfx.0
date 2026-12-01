Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EC0606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 00:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GeEnvfWr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37B0710E05A;
	Tue,  1 Dec 2026 00:15:04 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011063.outbound.protection.outlook.com
 [40.93.194.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E39BF10E05A
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 00:14:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nDMNii9nldnF1AmlhuQJHs04VxV7qSyXvO8gB5oOCTp4lCbiMt51iRcA+1QkNIP99qE5Umb624c0454csMV0tnqEp4+eMlQB5k8pPNz1KPbh4WyXNf5vev2afWE+AvXGAC47lXJm8OM7L4My24SIUveAL3f6uaKeQqcRI1o5DpwtFwbgFUq42rS0UTdStQsyPvo2HaUvdWJVcsrnJQyfHRYSX3z3vEpIi8FwszVSa+fA1UrBgAR6bLT1bijmTajPYV3fG6k36u8z26rSvo3Uqspbr2v1l//+j6CYGg5juPYONqm8u7Y4OTi+CZcP7hV44KVOTN9ATtkc6K3B9tOawg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jLuAm8ese55Og857MtN1CaqKc+403sYLTV//BlgHlEM=;
 b=GZr2kOlEfv4FmGyMbfb+J1MQZLygj3WEJANwhlvdOKSMbFUCbaNG8c82vk9Cs+T494UEg3wNh8mWzsgG1w8xPifQb2aHau0TSUuflePTDIFxcQEU3dRHWWfHmNZ3h899FccR0bV12WMNNhDEUfqhYL9S0MlbvSfK0fEz+J2inbxHvvhx25G22/hrCHZFBFmCNfBdgO+e/ecLi5KXeIv24DTiozQIrorNpnkz1OLLNP2RqJJnpDDywMPXlXTohmEY5bXDUVoN70BcSQRPQi9T+8ZzKLjcO89wgjfU/osz45Pjd93FGwbjVvkM8LyDngjys/xE/tTMgz/voBs29waxUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jLuAm8ese55Og857MtN1CaqKc+403sYLTV//BlgHlEM=;
 b=GeEnvfWrIWAyqoi/e+8j7Y3fvq5BCEdqgFY0ArXddemx8MyT1ODgcHRLx663/cRrsCsJmLFBUOQJbPk75iVktBSg3jPG87rD6t8842kJ1GXSoUpe56/mMsVki77RjqqxOEgtZcABjX3saiyBc4LUrbgEzuZZO58dOUuGd4PvOj8=
Received: from SJ0PR03CA0300.namprd03.prod.outlook.com (2603:10b6:a03:39e::35)
 by SN7PR12MB6929.namprd12.prod.outlook.com (2603:10b6:806:263::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 00:14:47 +0000
Received: from PH5PEPF0000002F.namprd04.prod.outlook.com
 (2603:10b6:a03:39e:cafe::2d) by SJ0PR03CA0300.outlook.office365.com
 (2603:10b6:a03:39e::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 00:14:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH5PEPF0000002F.mail.protection.outlook.com (10.167.243.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 00:14:46 +0000
Received: from MKMFKUEHLIN01.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 18:14:44 -0600
From: Felix Kuehling <felix.kuehling@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <william.palacek@amd.com>, <matthewkrebs8@gmail.com>, <jm5905938@gmail.com>
Subject: [PATCH v3] drm/amdkfd: Check ownership of device pages for DMA mapping
Date: Mon, 30 Nov 2026 19:14:18 -0500
Message-ID: <20261201001418.26904-1-felix.kuehling@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002F:EE_|SN7PR12MB6929:EE_
X-MS-Office365-Filtering-Correlation-Id: c75b39ec-ab83-41a5-08d8-08df4f401b59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|261009223027099003|18002099003|13003099007|261022105027099003|10067099003|11063799006|56012099006|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022113327099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: BCulmIGJ2UjDyHAEsCl9luAunABHtfOIcZHSmIqmdJMOQwJQBDBKu1Yl/4TVLTFnbrVCYbJNtz7MmUGHBthjhRKwnKdxQFl034LJaP0OaowVX4fZX/HOzLH7hiNrwTcMuuoTziAHoHKeqfUmP/vytimrE/dlG4gzPf5BbJF8mfmBp6nSWfA3OVeIIXDqH+54H8jG3PlGtfqHiHCqBP6pcBpwgy17y9xdQIh3PMCRfqJil9Hfx+6bkGTlK1MSHYLLyxQWimAnSRQdwh9uCPx0oiOWZ6qIGFrOoZnElN5Yap/JM8K2I9iZ2ee8ngjdYmMWT5TYNEecWppUFGNyW0YXEqpHKtwxkxgTPiiOCGBGalKsKVkDNAlkux37Nsk2idlqSZg9ud1iE/EAhFkfmP2yb+bdbjzfgll6RCp9bZVHoK2V2bGcNlbpz2QQErOclvWZ19BtKSzi2Mm5YbqY2TRumrbobbGYfS5TrV8NuYJHGe9l9oFBkjfOo2dn/fjjujV+OYXquo1E8xodAM9wpcRvBsf1DEqoBIi0AhlaEoGzwN2NhIVsiJLGDZJOIrpZsOC+76QgvLct9JxwzojkukxPtF/BpxYame2U59XLQA1ff6nnqx7C1sj0ZleOd67Zz6tbMxExr0NMi9SVhTZ0pv1xIg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(261009223027099003)(18002099003)(13003099007)(261022105027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022113327099003)(261026121527099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4htciXcmFFFC6SJPz/Zc1Dl3u/YJ8QgKw4c72Wc7CISpamJJZJK7CFHZIPznTocSkRkS8oqmE9JCzRN5WBIImxRxPc7eqgFJiPTQexNqM9/85mcANT76zsqA+WLFKHuR0cE1zmqZ+YadpFXi+uELWrEgjVrMhn+hb3ZXdDMw+gvXZqYwybn9oqpAjkECXbwQAETjx33ohAY+GTHimeJelX/mhKxXwmc7QWTJMkW0JbYAks0+CWUfg4/CXgPV5uLy4+2F3KhBqJU0ihK6Gl4gSZyzMmAZWdE2xh1FIbM9RuQ67Z1ZnCbWQnBOJfyzTbicD2XUMlN8xGVkFzZXTxebO8A7m5IoIO4eooTrqQRuWE5gIud2mcyKIsJv4Nf5YOqA2HaHbreiyViZ2beClXMmhXpJ3kIbm7fbH+fU4R+PysVq7z00v/PLD70qIIJ1W40b
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:14:46.4042 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c75b39ec-ab83-41a5-08d8-08df4f401b59
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6929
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

This issue was raised independently in two contexts: pages from DAX
devices and pages from other GPU hives or inherited from other
processed. This patch addresses both concerns together along with
Sashiko comments raised for one of the previous reviews:
https://sashiko.dev/#/patchset/20261103-kfd-svm-foreign-vram-20261103-v1-1-d6282053cad3@gmail.com?part=1

Before treating a page as a zone device page belonging to the SVM range,
check that it actually belongs to that range based on the
zone_device_data. Non-private pages belonging to other devices or ranges
can be treated like system memory for the purpose of DMA mapping.

Cc: matthewkrebs8@gmail.com
Cc: jm5905938@gmail.com
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>

---

v2: Addressed code review comments from Sashiko
v3: Optimized to avoid mutex lock/unlock in inner loop
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 32f2ca5b1fdf..0421cbdea519 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -164,6 +164,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 	enum dma_data_direction dir = DMA_BIDIRECTIONAL;
 	dma_addr_t *addr = prange->dma_addr[gpuidx];
 	struct device *dev = adev->dev;
+	void *zone_device_data;
 	struct page *page;
 	int i, r;
 
@@ -174,13 +175,22 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 		prange->dma_addr[gpuidx] = addr;
 	}
 
+	mutex_lock(&prange->lock);
+	zone_device_data = prange->ttm_res ? prange->svm_bo : NULL;
+	mutex_unlock(&prange->lock);
+	/* prange->svm_bo may change after this. If that happens, it implies
+	 * some kind of invalidation that would be detected by an HMM range
+	 * sequence number change before the page tables are updated
+	 */
+
 	addr += offset;
 	for (i = 0; i < npages; i++) {
 		if (svm_is_valid_dma_mapping_addr(dev, addr[i]))
 			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
 
 		page = hmm_pfn_to_page(hmm_pfns[i]);
-		if (is_zone_device_page(page)) {
+		if (zone_device_data && is_zone_device_page(page) &&
+		    page->zone_device_data == zone_device_data) {
 			struct amdgpu_device *bo_adev = prange->svm_bo->node->adev;
 
 			addr[i] = (hmm_pfns[i] << PAGE_SHIFT) +
@@ -189,6 +199,16 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 			addr[i] |= SVM_RANGE_VRAM_DOMAIN;
 			pr_debug_ratelimited("vram address: 0x%llx\n", addr[i]);
 			continue;
+		} else if (is_device_private_page(page)) {
+			/* Device private memory from another driver or range.
+			 * This should never happen in practice but it's
+			 * theoretically possible after a process forks,
+			 * creates a new KFD context and, maps the same page
+			 * after the parent got a new COW page.
+			 */
+			pr_debug("Trying to map device private page from another device or range\n");
+			addr[i] = 0;
+			return -EINVAL;
 		}
 		addr[i] = dma_map_page(dev, page, 0, PAGE_SIZE, dir);
 		r = dma_mapping_error(dev, addr[i]);
-- 
2.43.0

