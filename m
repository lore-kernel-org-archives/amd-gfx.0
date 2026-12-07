Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B3A606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EMc9Clsn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A556D10F15B;
	Mon,  7 Dec 2026 10:18:50 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010056.outbound.protection.outlook.com [52.101.61.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E008410F15B
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:18:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qzs5FMlnZPPVpltYwpinQXyAFiLl01sHvDzdkw3kTxLwU4Im2Z09BW0jN6+FLK9u/izvqbFkfkEZn5G7no4xLK0ZCq+STiBK32qPyOGTOk1CZY7bELTa7+y+Shb42iiWpGrWVW+9BOKeKGefaj1OOtBfojS0v4R97lwmwJfWY/cLnk6pSsCxTo5v9enw2s4sZFi3Nk6Xi40wI3WUltYvXAzHSUH8FdycdcTMXAqB0Ik+6imfLHByQMLD9twZLN4YS6Ojcm5HQuQM16bt6uKfJwFLj2ZUx+FbvhODCPqHcKb4UKdX+BH3YAnBFbe9i4KNgcw7zxuf84WDAl2vftaUug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zLODh/CWOntq/9imaqyfBrQDII6R8kWEDIYaPWEkiEI=;
 b=Lb1Ojhkqj5NpgZzOJHQ+04G1WSDvFldhqv7QiO84q+pR5U83d48vXNWXwVWvK6PxnaBuHkvLBjhGWZffyN+lUp2/Bso3GV17vqtm4v5ogdBVtXpi5hUPKFvkPTPPDyXewFPWWv5x1nv45CZYGbW8klN1EBRX3x9wwHEevElLXHbQiTiImmQwYcjKGpDBoqmOkCaqsM1Vemnx9gAHcmomlMI+DMmJ/mMVPtxJU6DfpgQ7U5Pj4S77aRf+SNoiUHe1sHFxj+wRqcpfii0zAflbeyhI5iF2uPu/WUB5W4HiMNR+I28LRtjCm5U+js1vlcrlngAvn3ZxYoh6ha+Tv2138g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zLODh/CWOntq/9imaqyfBrQDII6R8kWEDIYaPWEkiEI=;
 b=EMc9Clsn48ZVtUJDHzVx4G5v40LGHkvQtDodi/LqLqbLg/8Okwy1ExFC9wThaEoIt+LzUrCw+qQjKXkm6UOy1DDBnIKSo5scZTsNGuO/0+iu9R7mRRezqOIoRyqKC6ZHKWy5Zl7PKMIC+U3LlANZAT5Pwzx3/ow/uGbnYOkh2/s=
Received: from SJ0PR03CA0226.namprd03.prod.outlook.com (2603:10b6:a03:39f::21)
 by PH8PR12MB6914.namprd12.prod.outlook.com (2603:10b6:510:1cb::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:18:39 +0000
Received: from PH5PEPF0000002E.namprd04.prod.outlook.com
 (2603:10b6:a03:39f:cafe::80) by SJ0PR03CA0226.outlook.office365.com
 (2603:10b6:a03:39f::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:18:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002E.mail.protection.outlook.com (10.167.243.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:18:39 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:18:38 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:18:37 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 16/69] drm/amd/sriov: skip MES unmap when the
 PF is not running
Date: Mon, 7 Dec 2026 18:18:36 +0800
Message-ID: <429a80b80d33dc03bc321dd956b4f604e75d71a8.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002E:EE_|PH8PR12MB6914:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e1d866a-2747-4c0f-66b9-08df544b762a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: mWLxqW1d6LTE+P3C//yXDyrh3YAHYo2W8rsYSOx02ZJ/067Ridr4dlQS2xPEwUISTRE2X+pW9/t97HXhBVn4PfcQUkpSns0ZHdybt2++KOGJVpmByFoQnFbOe3OVj+PdJPQ+2ZueAEadsFZNCgRiZdI202JmrWV+Cdt4LB1RJcSOS9xRYEQMhVH15XS+0nc74VXydoUuV93c30tsWync9LaYMQp/EWpdmGfDzKUPrUqCUxKglM0e5rMg8nTMD10yzyZSfw5bYl7ukXPXRNEjibWPOYBknDZfWAu2QTDA835nkjFPA2iGBMrdAhnb9VA0Ue8OgHwI9o5QA1Xt8PwIQFFRGziw1JtYIOZYOfWXJY0j8H1W4jDtxfZsJzYPJUgBknjsni45EfAQSq1Lp2XpgnDeE3lKzwNd9l7wtYf2WESlBhuAzEMnHKnpTMvGrRrLdPj4B7ao3mAf0JPDfQlSJnbJyoHY60O2nKG5ySf90JGDFNOyee4Y8azt+T9UiTsiTjZyJ0VgVA/WapQhRg+PSG5boTWToPvDA0Z5OEPJS/aL42icRKJ+6vVCGwkva3QR8SMdjf6+KPqH8lq510XHw5vlLd2oWg6bEmzYYoCrE1dkk609qxmbROpw02ju9n0qt0ZGY//Uje3EmN/pbANfEL/LUWm7WB0s1Bpa9Ui3qekjPqykASwr4rkW5YmyIccob5vEwhlxsG/Cq1Vsce34Pw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zF5pyoRW3D8K5jrPJewIDi9Rwp5KozSKmeLCsgbg/O6CA089yj4pZEJOdHBkenISFwFaJqDJDDmRvxLCME0bDRFxFFZHKzmqKQwEzKUDdDtDW9tSgLX26KjpRxc71jitgWPYdMyLtwC7xIjGWfikQMe4zhAji99eZhROa1BGwIb3HGHlHq17/N6Numd+TEm46DVQR0fT5h5LrJnkRU4KPeUIFUibD9w/UUiboM9ZWOl6yat0jPLJehOkhYZ2lohT2vu4vgqjCW5881L2MjrkGAfHssgwPg+tqYsGZLWY3wNavdkiGusqrMKOvqXsN+pxP2bCbkJtATQIpkPg8IGTuKuY3i17y9N7aj7Jx1yUOCCXZ/DEiffPCrFwKsw89lL/nyX0ZEEuaNBoPW83Z5Jn9hpcd3aSpBOV0yTx333LBDk315m5tc1UVoQ8Daa6LPKH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:18:39.0842 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e1d866a-2747-4c0f-66b9-08df544b762a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6914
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MES hw_fini unmaps the legacy queue and dequeues KIQ. On the PF host
that runs after world switch has left RUN, so both calls touch a
scheduler that is already stopped. Skip them unless GFX is running
on the PF.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c       |  3 +++
 .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |  1 +
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c        | 14 ++++++-----
 drivers/gpu/drm/amd/sriov/sriov.c             | 25 +++++++++++++++++++
 4 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index 27d6371d8d79..ba47135c2bad 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -430,6 +430,9 @@ int amdgpu_mes_unmap_legacy_queue(struct amdgpu_device *adev,
 	struct mes_unmap_legacy_queue_input queue_input;
 	int r;
 
+	if (amdgpu_sriov_pf(adev) && !sriov_host_pf_running(adev))
+		return 0;
+
 	queue_input.xcc_id = xcc_id;
 	queue_input.action = action;
 	queue_input.queue_type = ring->funcs->type;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
index 1320b7e10fc0..808f7f3d1b1c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
@@ -34,6 +34,7 @@ struct amdgpu_sriov;
 
 int sriov_host_reserve_vf_vram(struct amdgpu_device *adev);
 void sriov_host_vf_in_use(const struct pci_driver *pdrv);
+bool sriov_host_pf_running(struct amdgpu_device *adev);
 extern const struct amdgpu_ip_block_version sriov_host_v1_0_ip_block;
 
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
index 680618b32d70..90f3bae09ca6 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
@@ -1727,12 +1727,14 @@ static int mes_v13_0_kiq_hw_init(struct amdgpu_device *adev, uint32_t xcc_id)
 static int mes_v13_0_kiq_hw_fini(struct amdgpu_device *adev, uint32_t xcc_id)
 {
 	if (adev->mes.ring[0].sched.ready) {
-		if (adev->enable_uni_mes)
-			amdgpu_mes_unmap_legacy_queue(adev,
-				      &adev->mes.ring[AMDGPU_MES_SCHED_PIPE],
-				      RESET_QUEUES, 0, 0, 0);
-		else
-			mes_v13_0_kiq_dequeue_sched(adev);
+		if (!amdgpu_sriov_pf(adev) || sriov_host_pf_running(adev)) {
+			if (adev->enable_uni_mes)
+				amdgpu_mes_unmap_legacy_queue(adev,
+					      &adev->mes.ring[AMDGPU_MES_SCHED_PIPE],
+					      RESET_QUEUES, 0, 0, 0);
+			else
+				mes_v13_0_kiq_dequeue_sched(adev);
+		}
 
 		adev->mes.ring[0].sched.ready = false;
 	}
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index f3eb5c99103c..69c334694dc0 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -519,6 +519,31 @@ static int sriov_hw_fini(struct amdgpu_ip_block *ip_block)
 	return r;
 }
 
+bool sriov_host_pf_running(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched;
+	struct sriov_sched_ws *ws;
+	unsigned int i;
+
+	if (!adev || !adev->sriov)
+		return false;
+
+	sched = &adev->sriov->sched;
+	for (i = 0; i < sched->num_ws; i++) {
+		ws = &sched->ws[i];
+
+		if (!ws->enabled)
+			continue;
+		if (ws->sched_block != SRIOV_GPUIOV_BLOCK_GFX)
+			continue;
+		if (ws->curr_idx_vf == SRIOV_GPUIOV_PF_FUNC_ID &&
+		    ws->curr_vf_state == SRIOV_GPUIOV_CMD_RUN_GPU)
+			return true;
+	}
+
+	return false;
+}
+
 static int sriov_suspend(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
-- 
2.34.1

