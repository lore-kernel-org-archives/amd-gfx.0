Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B45606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DhQQMYTP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5425210F026;
	Mon, 30 Nov 2026 13:32:10 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013010.outbound.protection.outlook.com
 [40.107.201.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B6E310F009
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oi1wi3ZlsnLOfJ8S0lA7sRksJAssO3qdGX5m5ULF9VYpIazqev8cspm7nWAjTD8WAjH0TZxC1rTC6NGGNCTCRH9Z10RcJCKKzh9eGcHX7uW0/drgtmMkKitvW5E7EJXwHolPdpPeizPUrQieGZYPwP3jAQHZeZJ7GU0CCVJ31Qe8sRD+huJGjJjTadXdJsA84rPa1SsMrbsrgdLWQ8u7zHkNRb+Q+PtmWCxXVoMJ6kwLmZQGjTfK6RSGjY7GuFnlw4+AXBaruWdwf8v+p0iXxFRRMRd5RC/5BOwFWfwzByQLZxRJ0tCbe6uNmVBdP2kbjSlzIAeK/p9INcWWbV66eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bvDcXWOkWU4SHujoagAql7wQIDXtL+JCCIMqjYleOkE=;
 b=RAD0+s1O55WAMnCaS9XgY6RkXyPQq2z+ErEFwAEHiG0owxFKHq+KyRZTwtWUCeSJX8uPbK2kX8O24ywdo2BPUFuiZoRA+5Ef4xJACltey0Sll2p1oaV1XkzWRR+Awf3nJaw4KJ6sUqhaUFgyBEgyyxpHD98XbAidr9SPYkW4mawn4zep6ER8o4aQINvj84UjDrZnXg+jAp3t42sQyHc6HLh8eclUu41uQN78lKZWAlfqF7npzPq5e4YQIzmoW3gNemrvEr4+AJwWEXjm0EOEdHi3Bf+/qmo5udqZIyaxdXjtnCAHTbpsV1YoVA0hoaeimdnEba9esLxDjwqxGBCnrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bvDcXWOkWU4SHujoagAql7wQIDXtL+JCCIMqjYleOkE=;
 b=DhQQMYTPcxyD9JqO3xq0cEutlFBQWEUVXmt6PTzgEWhM1qgfrUCQHY6xl0W9wWqq9ckpogPQjcyQcvTnoltQzG7H+yEbMOpTjl0TiXFNY6V+9BCJ769Hegb1KyoG2Gdj/nxsidxu3bpxa/APuYZtIZ3XLtCIHTPrFw8qQJkUC0A=
Received: from MW4PR04CA0059.namprd04.prod.outlook.com (2603:10b6:303:6a::34)
 by MW3PR12MB4443.namprd12.prod.outlook.com (2603:10b6:303:2d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:39 +0000
Received: from SJ5PEPF00000204.namprd05.prod.outlook.com
 (2603:10b6:303:6a:cafe::17) by MW4PR04CA0059.outlook.office365.com
 (2603:10b6:303:6a::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000204.mail.protection.outlook.com (10.167.244.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:39 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:38 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 13/28] drm/amdgpu: stop profiler features after the soft reset
 of an IP block
Date: Mon, 30 Nov 2026 08:31:02 -0500
Message-ID: <20261130133117.3281156-14-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000204:EE_|MW3PR12MB4443:EE_
X-MS-Office365-Filtering-Correlation-Id: 80357d91-ec8e-43d5-c7be-08df4ee6438e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|5023799004|11063799006|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 4O83LX55tFxULI4WifSArQbiPY3P7x8L0lsZdtoUtb7Orz/j19cU+UWRod831mXQd7vSchG+yUbgr6RyUSD9xXv3IEqD43fQgUzGaIcLAylZYHwSGi8OUG+zJ/fc+6PAqQQNvdHKorVYj0EqJKLpbKyrPsV3gm0RwGacrzL0xXhI7RV2P4AV1sFi54i00FNuhmGW732gSdTyoutbJxnQRNBDuHfYfGbEhJqTghqdjM1CogQGiwl3mAOC+YW6yfNl++c+tapCCDm+Mf5pGp2feHGlIEbgWvzhrdH6njfvdhu45tbtX+mhgShNt2ZFgj6oGuYT+tEXetlRMDBZz8PNGmAegxX4pG4oKmp39PfKnf/hP2Pxxuwsfv8pPFtfOf5f5PFX1VNHiZiuHm7AbWx7bS/6cWknJiyE6vzz7+9cmdcD6kva2Lf3UA0jsJf9T+Alym+4Xvva81iY4nyQg0XdwQ6x4q2xtiGowAnA2p3jDcezgjOhsc+YGt+96hEQyhQNuMjaSoPDE7xDspnQnmQ9KsDf+0dspFl1WvZqTXJOIOuNPqIH3qicNvm0x0m5ILm1TfldEhmG2jNkqjjPdbedd7U/L+xXYP2+42B1YEFdmnkFMzGiLIYAiUIMzzqehRqQ7kYKDgu1NLO9FpVsneIVqEvFDo6NmLF3H6P1v+fYzq+p3sVFoSapCbc2JKGt9nHhwbYJhwyJzOIe7/nRBG42+Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(5023799004)(11063799006)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SjqGScMkYagFRFjnQtFVgjQCwZGa0esBUcu2Q6uiBib92MrjGZMAC2CGGA+CiHLugVDIKkYF/7Rd6cjQvA9bPwyr/4uSX14IqgFOCDkHXno6ayhejE2I+yuSYHuzWvPa7fpB13Js1vPnYe+kzQMMgFGA0n5tvKQGxpz2ZksXRTAKrlUUTrw1+3EkCBEWx+L93f2jwsb0UxZSAwh97Ino2SFrW/GwHbqDiy3U5lJlwWlXQLrGiq1J5atJ7aXzDzRHsh8hlp72ldzT7A71CKHWiRCqe07pIiTEVKUl0JHqXIkCM11tvDmzKRDpQ9pcpA70tx9Igs5H+u/QL6pVGWDQHMcv5wqvoz3GIqBmsV+WxgbgF61sPri+sYt0GdH2Fe9cd6RCsfzTfhU5kTwCcAHXPx4tPsE01m2mh9OVMWmWIZNcpObzFDzExZn57jtxuANl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:39.2076 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 80357d91-ec8e-43d5-c7be-08df4ee6438e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000204.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4443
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

The soft reset of an IP block re-initializes it, so a profiler feature
that programmed it has lost what it programmed, as after a GPU reset.

Call hw_fini from amdgpu_device_ip_soft_reset() once the soft reset has
succeeded, for all the features: the framework does not know which IP
blocks a feature programs.

Unlike after a GPU reset, hw_accessible is true: what a feature
programmed in other IP blocks is still started and has to be stopped.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c       |  3 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 10 ++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h |  8 +++++---
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
index 734f2a0bc79a..c1a1701ad117 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
@@ -470,6 +470,9 @@ int amdgpu_device_ip_soft_reset(struct amdgpu_ring *guilty_ring,
 	r = ip_block->version->funcs->soft_reset(ip_block);
 
 	r = amdgpu_multi_ring_reset_helper_end(ring_type_mask, guilty_ring, r);
+	/* The IP block was re-initialized: the profiler features are stopped */
+	if (!r)
+		amdgpu_profiler_post_ip_reset(adev);
 	amdgpu_device_unlock_reset_domain(adev->reset_domain);
 
 	if (r) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index 638f1927dd19..b79304d1a95f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -348,6 +348,16 @@ void amdgpu_profiler_post_reset(struct amdgpu_device *adev)
 	amdgpu_profiler_stop_features(adev, false, "reset");
 }
 
+/*
+ * Called after the soft reset of an IP block has succeeded, with the reset
+ * domain held for write. Only that IP block was re-initialized, so the
+ * features stop their hardware, which is accessible.
+ */
+void amdgpu_profiler_post_ip_reset(struct amdgpu_device *adev)
+{
+	amdgpu_profiler_stop_features(adev, true, "IP block reset");
+}
+
 /**
  * amdgpu_profiler_hw_trylock - get access to the hardware for an op
  * @adev: the device
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 6c07ad42d160..793d36a10615 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -55,9 +55,10 @@ enum amdgpu_profiler_feature {
  *        does not support the feature.
  * @hw_fini: stop the feature on the XCP for all files. Nothing is restarted
  *           later. Called on device removal and suspend (@hw_accessible true
- *           unless the device was surprise removed) and after a GPU reset
- *           (@hw_accessible false: the hardware was reset or is not usable).
- *           Can be called repeatedly, and concurrently with itself and with the
+ *           unless the device was surprise removed), after a GPU reset
+ *           (@hw_accessible false: the hardware was reset or is not usable) and
+ *           after the soft reset of any IP block (@hw_accessible true). Can be
+ *           called repeatedly, and concurrently with itself and with the
  *           feature's ops. Returns true if something was running; the framework
  *           logs that. After a reset the reset domain is held for write: it
  *           must not call the amdgpu_profiler_hw_*lock() or
@@ -138,6 +139,7 @@ void amdgpu_profiler_device_init(struct amdgpu_device *adev);
 void amdgpu_profiler_device_fini_hw(struct amdgpu_device *adev);
 void amdgpu_profiler_suspend(struct amdgpu_device *adev);
 void amdgpu_profiler_post_reset(struct amdgpu_device *adev);
+void amdgpu_profiler_post_ip_reset(struct amdgpu_device *adev);
 bool amdgpu_profiler_hw_trylock(struct amdgpu_device *adev);
 void amdgpu_profiler_hw_unlock(struct amdgpu_device *adev);
 bool amdgpu_profiler_hw_enter(struct amdgpu_device *adev, int *idx);
-- 
2.56.1

