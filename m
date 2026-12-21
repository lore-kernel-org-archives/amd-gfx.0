Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3300606A686
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YZfU0aFk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A2B210EA9C;
	Mon, 21 Dec 2026 06:49:41 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012002.outbound.protection.outlook.com
 [40.93.195.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05FC010E82B
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M6ibiWj0fAHhDfD+IgPHyAqX5c+Endt6f1cbu/jG781aYnbQDhefAlucTkotEN5uMzlQBvXA5DOYHb5eSLWQ8jTUXS6IccelSm3gmj1eP82tcMKdueyxGAq2MDQMAkpcgI7EiB67fsIFnrR4YxjUQ9usFXANDJY9wYIfXpb1t9isN7JRIzLyCn3y7yDJED8R+bNDI/AFPuiqsdtLnmmqH8aPF4c5lO/PwLi0zgZxTxCCCddFGIxMJiWTonpiPYf53hI8aCRz9I+eLJiboajuLwW+9EW4oOYOB6zFrwHbzYJc9H9E/UNj6BNZdrtMTVkueUZl+sj3CX4x6ZB0G/bDcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BxZkN9r4bbBNKWuWP74jz/mPVNwsrAJtZ8ZJDJpP0j4=;
 b=vfBtkxQYSHGje4wChy4qV3M9dwmpqgO5zHN0d2AAhMSJcoe+DmAumC0ynQ26N9An9r9Cd47N73Z7U6zWbLWnEVBInF2fgqlxrZObdCJ2BgvHE+1hu0L7+z7nVYKGAntOof2eQLhd41woDNlIo5GXa/b1Lb7iGKItPScgz6V7dhpXMZ9qRD/QUWILekTa2Anz2ZTH5P4KyVEYJuSVh86hKZtA83FB1WGf4yiTd5SZpobJBNFqZnM1MMBr67pjrZjKfgZFZjQBZXsQGjsfzo187y9EDabwOoG1fs67jwlPefh8Q9FOqSn8AmBH9UsniJ1bmec4/VFoMviuPhhQL/tVKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BxZkN9r4bbBNKWuWP74jz/mPVNwsrAJtZ8ZJDJpP0j4=;
 b=YZfU0aFkRWYIhBkU4QL1gkLwRGwRhX1+Lq4H7S1IRMl0rnuKX6fBjiuRJFqPjgRpA9kbxmgNxc6bVSeHqVqu0167jrbL7IgyxZ3z6bDC2jM9oL3SyG8uDdVtdorPze5ML4xanyL6uaKFOkd+0+2+/9CkD+Xx8LTx/PSplshPuas=
Received: from DS7PR05CA0085.namprd05.prod.outlook.com (2603:10b6:8:56::15) by
 CYYPR12MB8992.namprd12.prod.outlook.com (2603:10b6:930:bc::21) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.12; Mon, 21 Dec 2026 06:49:25 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:8:56:cafe::4e) by DS7PR05CA0085.outlook.office365.com
 (2603:10b6:8:56::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 06:49:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:24 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:22 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 18/30] drm/amd/ras: record CPU RAS errors on GPU with lowest
 unique_id
Date: Mon, 21 Dec 2026 14:47:50 +0800
Message-ID: <20261221064803.1501415-18-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|CYYPR12MB8992:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bbd41cc-48fa-498d-b034-08df5f2e8d0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|82310400026|376014|10067099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261009221227099003|261026121527099003|261026140227099003|261102123227099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: RlBs0JjdTNjy4DYStFEFBZIQjl5/l7C572A755llUkJugtkBpnKFcMzgvKbSmphvTbO861NAQRkbMUnpJxUOREMBhC3wXwm6u5p/vFPuI5uvWj9rBJ6LYOb1jIMEO2UKswOpyPfPYdkdNASIDvWBlKOZVMjK5sD7p4oE0dC3J3o0ZqZ3TuPt+QN6JMuOX61JzJ0/NT/7lEC1R4wBaBx73qvnD+sqC24DJiijT4KHXlFHZ+LLJ9fxVYKZVZYLZ3hkW6X+CJTC+2ONaUuLjqNCuq+j8l9/oVZrj6+Z9wL3hbcvNKz+EQ013/cQSDbhI8t2QsMQv/JRqve6B/Squrv4DS5j9hZ+j24f7Q6pYcJnMFz7yt6olORUHTOsLWyZoVbvmMhSuNPUXsr2rZFxOgCcdBEfhtb5st0xxW1PzAAuOLriP1ZuxOPygWzvvJwSBra83FA+CEGuOFWM3Jkr+8kQW9pS4JOk9AMtQm1VQXpzVd6ednW1aSrZNCwoLQ7QzpXfM9Yj3TyyZ32XpHF7Kkvdk6Ema7CXX6AAFtbjTrEWES1Z+Lx1TNTFLzh8Sz5quDWe7dRHhRInC/hJv3Vd7q4mzWtVBbn2W2Wi8YVmBrLhGsBaCleM39CLf937zq3ljs8RTYntUEbNcIwpt1acxFS5+eu+E9Sw2sL+rGImQbkGC3eUVIVzvg7pA5QNerIcm+F6muZnESTn+marrwgkaDiCIA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(82310400026)(376014)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261009221227099003)(261026121527099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aSFhoELoi8o+y6JoNRl4SaWEwAOE7wqhI5Z/owCi0blkEtWXbiCgbe0Lf7T2E8EJfxRqNM1Yu884AhpQPSMKvuYkETQZMKsi38BmK0GE4S9suZJHqfbsvskAYJrC7uJuyzXD2MpbqJUMM00f2+E7CxC+kko93MSRLjId50PgQc9gZ2mJjebRqH9niuf5+Mq32F3K6qXUHs2G/7FoNId4wzfbpDh7giBqi4KEn0+BSjA7i9FZMvBL6kWOEnhuBoXa0qMZSsb7U0yJLkGDsAUC7CAvjjHaGz/W6TyUuEaqKnB3AxXxWWORUJPj1hr0DNJ95/eXqwRFhygZrR+8jQJ7HnqTQybV+fbSi3sPWK33yIc5znys8sBwl4MPzAW4yYoOKaYfzsiza79TgZwE3UqFWcHjdRzAqR8AOEh33qBuUpruxgxYL9NQbwJxVwQW8gNU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:24.8749 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bbd41cc-48fa-498d-b034-08df5f2e8d0f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8992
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

CPU RAS CPER records are now written exclusively to the GPU device
with the lowest unique_id across all present amdgpu instances.

This provides a stable, hardware-anchored anchor point that remains
consistent across driver reloads and system reboots, allowing users
to locate CPU RAS error records by looking up the corresponding RAS
CPER file on the GPU with the lowest unique_id.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras.h            |  1 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c  | 54 +++++++++++++++----
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c  |  1 +
 3 files changed, 45 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index 106330c10a95..d006d7f55910 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -255,6 +255,7 @@ struct device_system_info {
 	uint32_t device_id;
 	uint32_t vendor_id;
 	uint32_t socket_id;
+	uint64_t unique_id;
 };
 
 enum gpu_mem_type {
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index aa3bd47adea7..c9674574c748 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -31,7 +31,7 @@
 
 static int amdgpu_sys_mce_notifier(struct notifier_block *nb, unsigned long val, void *data);
 typedef int (*mce_notifier)(struct amdgpu_device *dev,
-			unsigned int id, unsigned long val, void *data);
+			bool is_primary_dev, unsigned long val, void *data);
 struct ras_mce_dev {
 	void *dev;
 	mce_notifier dev_notifier;
@@ -43,6 +43,7 @@ struct ras_mce_mgr {
 	atomic_t ref_count;
 	struct notifier_block nb;
 	mce_notifier notifier;
+	void *primary_dev;
 };
 
 struct ras_mce_mgr  g_ras_mce_mgr = {
@@ -52,6 +53,24 @@ struct ras_mce_mgr  g_ras_mce_mgr = {
 	},
 };
 
+static void *ras_mce_select_primary(struct ras_mce_mgr *mce_mgr)
+{
+	struct amdgpu_device *primary = NULL;
+	struct amdgpu_device *adev;
+	int i;
+
+	for (i = 0; i < atomic_read(&mce_mgr->dev_count); i++) {
+		adev = mce_mgr->devs[i].dev;
+		if (!adev || !adev->pdev)
+			continue;
+
+		if (!primary || (adev->unique_id < primary->unique_id))
+			primary = adev;
+	}
+
+	return primary;
+}
+
 static int amdgpu_sys_mce_notifier(struct notifier_block *nb, unsigned long val, void *data)
 {
 	struct ras_mce_mgr *mce_mgr = container_of(nb, struct ras_mce_mgr, nb);
@@ -61,10 +80,17 @@ static int amdgpu_sys_mce_notifier(struct notifier_block *nb, unsigned long val,
 	if (!data)
 		return NOTIFY_DONE;
 
+	if (!atomic_read(&mce_mgr->dev_count))
+		return NOTIFY_DONE;
+
+	if (!mce_mgr->primary_dev)
+		mce_mgr->primary_dev = ras_mce_select_primary(mce_mgr);
+
 	for (i = 0; i < atomic_read(&mce_mgr->dev_count); i++) {
 		mce_dev = &mce_mgr->devs[i];
 		if (mce_dev->dev && mce_dev->dev_notifier)
-			mce_dev->dev_notifier(mce_dev->dev, i, val, data);
+			mce_dev->dev_notifier(mce_dev->dev,
+				(mce_dev->dev == mce_mgr->primary_dev), val, data);
 	}
 
 	return NOTIFY_DONE;
@@ -110,7 +136,11 @@ static int amdgpu_ras_unregister_mce_notifier(struct amdgpu_device *adev)
 
 	for (i = 0; i < atomic_read(&mce_mgr->dev_count); i++) {
 		mce_dev = &mce_mgr->devs[i];
+
 		if (mce_dev->dev == adev) {
+			if (mce_dev->dev == mce_mgr->primary_dev)
+				mce_mgr->primary_dev = NULL;
+
 			mce_dev->dev = NULL;
 			mce_dev->dev_notifier = NULL;
 			atomic_dec(&mce_mgr->ref_count);
@@ -141,7 +171,8 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 	aca_bank->regs[ACA_REG_IDX__SYND] = m->synd;
 }
 
-static int amdgpu_ras_mce_notifier_v1(struct amdgpu_device *adev, unsigned int id, struct mce *m)
+static int amdgpu_ras_mce_notifier_v1(struct amdgpu_device *adev,
+		bool is_primary_dev, struct mce *m)
 {
 	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
 	struct aca_bank_reg aca_bank = {0};
@@ -178,7 +209,8 @@ static int amdgpu_ras_mce_notifier_v1(struct amdgpu_device *adev, unsigned int i
 	return ras_mce_add_aca_bank(ras_mgr->ras_core, &aca_bank);
 }
 
-static int amdgpu_ras_mce_notifier_v5(struct amdgpu_device *adev, unsigned int id, struct mce *m)
+static int amdgpu_ras_mce_notifier_v5(struct amdgpu_device *adev,
+		bool is_primary_dev, struct mce *m)
 {
 	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
 	struct aca_bank_reg aca_bank = {0};
@@ -193,16 +225,16 @@ static int amdgpu_ras_mce_notifier_v5(struct amdgpu_device *adev, unsigned int i
 	if (ras_mce_check_bank(ras_mgr->ras_core, MCE_BANK_TYPE_GPU, m->bank)) {
 		bank_type = MCE_BANK_TYPE_GPU;
 	} else if (ras_mce_check_bank(ras_mgr->ras_core, MCE_BANK_TYPE_CPU, m->bank)) {
-		/* For CPU bank, only the first registered gpu device needs to record bank */
-		if (id)
-			return 0;
-
 		bank_type = MCE_BANK_TYPE_CPU;
 	} else {
 		RAS_DEV_WARN(adev, "Unsupported mce bank: %u\n",  m->bank);
 		return 0;
 	}
 
+	/* Only primary gpu device can log cpu ras error */
+	if (bank_type == MCE_BANK_TYPE_CPU && !is_primary_dev)
+		return 0;
+
 	__fill_mce_to_aca_bank(adev, bank_type, m, &aca_bank);
 
 	if (bank_type == MCE_BANK_TYPE_GPU) {
@@ -223,7 +255,7 @@ static int amdgpu_ras_mce_notifier_v5(struct amdgpu_device *adev, unsigned int i
 }
 
 static int amdgpu_ras_mce_notifier(struct amdgpu_device *adev,
-			unsigned int id, unsigned long val, void *data)
+			bool is_primary_dev, unsigned long val, void *data)
 {
 	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
 	u32 aca_ip_version = 0;
@@ -237,9 +269,9 @@ static int amdgpu_ras_mce_notifier(struct amdgpu_device *adev,
 
 	switch (aca_ip_version) {
 	case IP_VERSION(1, 0, 0):
-		return amdgpu_ras_mce_notifier_v1(adev, id, data);
+		return amdgpu_ras_mce_notifier_v1(adev, is_primary_dev, data);
 	case IP_VERSION(5, 0, 0):
-		return amdgpu_ras_mce_notifier_v5(adev, id, data);
+		return amdgpu_ras_mce_notifier_v5(adev, is_primary_dev, data);
 	default:
 		RAS_DEV_WARN(adev, "Invalid aca ip version:0x%x\n", aca_ip_version);
 		break;
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index af0bdffca91e..f9c5cbd1d595 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -226,6 +226,7 @@ static int amdgpu_ras_sys_get_device_system_info(struct ras_core_context *ras_co
 	dev_info->device_id = adev->pdev->device;
 	dev_info->vendor_id = adev->pdev->vendor;
 	dev_info->socket_id = adev->smuio.funcs->get_socket_id(adev);
+	dev_info->unique_id = adev->unique_id;
 
 	return 0;
 }
-- 
2.43.0

