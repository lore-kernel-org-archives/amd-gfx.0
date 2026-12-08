Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F356D606A33B
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 23:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Arq3QpHt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 824F010E91D;
	Tue,  8 Dec 2026 23:22:00 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011034.outbound.protection.outlook.com [52.101.57.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34D1510E037
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 23:21:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lzM7k9OfPObYAqnvn8Z/4b+5F6ddqRXHqzrYlFuAVkZTq7h958fFK+0SPoAbixGfuFf2MckGrW9AH5uLH3e8rGqksd0Eb2yMbAn2LFsWxscRLq9uLFqICpf+IEYOXFh59rdrJxobQs6PxexNyJMFEIK6z3IKccpyfaY2vN9VHDae+CAOagqdgzNro6RXuSnmqNMLhUFcJIC3lfzcdM3Nw4xZasZx7JRoy8DIxD/zlCS7JE5mWpL5us3Gg3x+67CMMemHAIOdO+BC7+nGFPA0pN8w+0M7Ki111CiNb8vXQ6k3CDWFjJSql1iRuSUYSfbzIBsNZnsil0iUkAUoG/typw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pv12edrIu3Dt7LvzDgYRi/V65H5tfFUE90VBgh47sLQ=;
 b=xACr5az3dex4hNGVLCtw4BZE9FjLV+22g0XPvNAEHUR2N6IB6ENhsuE3cES5lBEa1+2Cye9DfuyQFcfMGRdNevmSNbw3LAOp3KuGMduQS9CBtdc+LbH14nXnCH+pPJYJoLDQcIyeV6St/ix8KCB/rcJiLyyTC9zmdBxp3Bgks6mcsdrnoE9dsO5vRgVk+UXV1TSk5i06T4KTd8gFsvglnipdwY1URGgymralIXXuqU5B5eeutjMR8ocdKa8rBXGpo6OZZpzi7zHYGpmfojda8v6/VoL4erB1d265tRBUYCerDB9T4soNAYZ3bGIy5ULXtR6HpYf+rtfSTgdOhWr5qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pv12edrIu3Dt7LvzDgYRi/V65H5tfFUE90VBgh47sLQ=;
 b=Arq3QpHtMSpC1A+t0MNq0PkEogD7x1BpKWQ5k8emxjsQUFSr7QG19GN8/8kgJ2tfIgDlDJc1blIJF9ZPFnI22QDW3SvAUd+PZjfeFRIpi9vqbw1ka+4HWrxsg/zMS44655FxoYV9cXEr1G85p5jz1yZ7bTnEIAU1PO93j2+rcbQ=
Received: from CH2PR12CA0022.namprd12.prod.outlook.com (2603:10b6:610:57::32)
 by MN0PR12MB6270.namprd12.prod.outlook.com (2603:10b6:208:3c2::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 23:21:45 +0000
Received: from BL6PEPF0006C3DF.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::2c) by CH2PR12CA0022.outlook.office365.com
 (2603:10b6:610:57::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Tue, 8
 Dec 2026 23:21:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL6PEPF0006C3DF.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 23:21:44 +0000
Received: from mukjoshi-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 17:21:44 -0600
From: Mukul Joshi <mukul.joshi@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Harish.Kasiviswanathan@amd.com>, <amber.lin@amd.com>, Mukul Joshi
 <mukul.joshi@amd.com>, Kent Russell <kent.russell@amd.com>
Subject: [PATCH] drm/amdgpu: make halt_if_hws_hang a bitmask of halt points
Date: Tue, 8 Dec 2026 18:21:02 -0500
Message-ID: <20261208232102.1280769-1-mukul.joshi@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DF:EE_|MN0PR12MB6270:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fe3f008-44e3-44d9-7983-08df55820657
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|56012099006|261026121527099003|261028144727099003|261021123027099003|10067099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 3aPz1ouumkDdTR/KaFOIoe3FVyZCLYdfW4P1cPXb4NJmLXn8yOLuDDTL9nsCMdixTnq/agXikwWKqu8nbZ83Rk/k6v8DA5KVBh8dqlJaqeDoteXCtkaSwaFJ+CAr53f6l+XJvy60xzYFqz59sImSWAiBj0iOjHwIO2lPEvF2JMKkmlAT0cB7HvvakY74CcazD2z9uHp4DlsYpCOd99Kk52THjTluFK1v/ZoETL/4DTxx3p/dno9r09iNEe8Nn/12lKcZPmDo7rs53qyZDXFXsc0kJKbAcLGmmRn02PZ1qTNjgggaPt1xt4S5TgNHc2Al889V//sBiD8l3FiBVKVaNd/rtZ+MCRnHO5bNx/SCz8smssNZGr1aK3c6O1n5lQA5coQfds/NY43Ae/wsLlbsWz1LI3G6eCVIKIi8LEw89N/Fw3Xdt5ArWlR/j4rHQBFgQBxluk/BmVyBBJMCZDU4kVV9Bz1xAD0Zzo/UEMWBnDYlWcj42Lt7RMiL7E4pm6y3nEVFugTdIeoP01RNgw6U75AbMXnaMVRDUW913XB7XHyMZJme+laHTWiZIe8k4lDZKaUbztJj/KZAON2yx0HpHlVOLa3sebvJ292wyx1JS50a9BQ45To7z2kGS7MQCFPtri+Rus6M6IfeR4KziH2eEuOYv4Ad8aQQZpT0ZAoiBGieyrP6PJeYTPPB9LqilNLCoxaIk3/bV43Z+81D6Lna8w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(56012099006)(261026121527099003)(261028144727099003)(261021123027099003)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uJDgcudbxa3I9FFESaX/EAUXwJT/5jyztTgBMewm1CLF48whEiOF+jokGBL85m4udVmRfcMKqm332YEQo1jRgglIkjBQcXnSj04GrPRE7TSVgQum4y0WZB3+QUuwdJOOZK9jycW1ETx4Q2rh/RRIUC5yEcD/dMJkSO/rP1Huo8AMCBcm5ecbc2Ty/fcgniIuHMxXMjwTwu1zPCtTC7SAPTD64hS0BLOQgH4Tr2YExBpiB1d+7tAaDo5ciAZ6DNPslNVlTGYAhiU5JdaDJVwB+OuA3bRBXIzFIR+oX1CX0hlDPB5Pi9L5I+HO+PFdqPPX/K42b+srDe1yLVUYeaKdEfaWwu1cXj6LpdObaIPmaWBaGhwfKQvNbS/afciZ7AY030TEOn38j009xwWve9p3tm47ZaKLEIDut1jnwP6Dgseq+FvKluMbM4rYzEGd09PP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:21:44.9957 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fe3f008-44e3-44d9-7983-08df55820657
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6270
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

halt_if_hws_hang currently halts the driver at every place a HWS/MES
hang is detected. When debugging a specific failure it is useful to
halt only at the point of interest, so that CP/MES state is preserved
for scans at exactly that failure.

Turn halt_if_hws_hang into a bitmask:
  0x1 - queue remove failure (MES REMOVE_QUEUE, or HWS unmap/preemption)
  0x2 - MES SUSPEND failure, including a failed SUSPEND_ALL
  0x4 - queue reset (HWS: before resetting hung queues; MES: RESET API
        failure, or a failed KFD queue reset during MES hang recovery)
  0x8 - any other MES API failure

-1 halts at every point. On HWS (non-MES) ASICs a value of 1 keeps
halting at both the unmap fence timeout and before the hung queue
reset, as before.

Add an amdgpu_hws_hang_halt() helper and convert the KFD halt sites
and the MES v12.1 submit path to it. The MES v12.1 path maps the
failed packet's opcode to the corresponding halt point.
Also halt when SUSPEND_ALL or a KFD queue reset fails, for any reason
and on any MES version.

Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Reviewed-by: Kent Russell <kent.russell@amd.com>
Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h             | 12 ++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c         | 14 +++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c         |  4 +++-
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c          | 17 +++++++++++++++--
 .../drm/amd/amdkfd/kfd_device_queue_manager.c   | 14 +++++++++-----
 5 files changed, 50 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 9d7fa1aa63a0..ee64efdce2ae 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -240,6 +240,18 @@ static const int __maybe_unused halt_if_hws_hang;
 extern bool pcie_p2p;
 #endif
 
+/* halt_if_hws_hang bitmask: places where the driver halts on a HWS/MES hang */
+#define AMDGPU_HWS_HALT_REMOVE_QUEUE	BIT(0)	/* MES REMOVE_QUEUE / HWS unmap failure */
+#define AMDGPU_HWS_HALT_MES_SUSPEND	BIT(1)	/* MES SUSPEND failure */
+#define AMDGPU_HWS_HALT_QUEUE_RESET	BIT(2)	/* HWS hung queue reset / queue reset failure */
+#define AMDGPU_HWS_HALT_MES_OTHER	BIT(3)	/* any other MES API failure */
+
+static inline void amdgpu_hws_hang_halt(u32 point)
+{
+	while (READ_ONCE(halt_if_hws_hang) & point)
+		schedule();
+}
+
 extern int amdgpu_tmz;
 extern int amdgpu_reset_method;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 60d1c194d8cf..d671471fb698 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -789,12 +789,20 @@ MODULE_PARM_DESC(send_sigterm,
 
 /**
  * DOC: halt_if_hws_hang (int)
- * Halt if HWS hang is detected. Default value, 0, disables the halt on hang.
- * Setting 1 enables halt on hang.
+ * Bitmask of places where the driver halts (spins in schedule()) when a
+ * HWS/MES hang is detected, so CP/MES state is preserved for scandumps.
+ * 0 = disabled (default), -1 = halt at every point.
+ * 0x01 = queue remove failure (MES REMOVE_QUEUE, or HWS unmap/preemption)
+ * 0x02 = MES SUSPEND failure, including a failed SUSPEND_ALL
+ * 0x04 = queue reset (HWS: before resetting hung queues after a
+ *        preemption/SDMA hang; MES: RESET/hang-detect API failure, or a
+ *        failed KFD queue reset during MES hang recovery)
+ * 0x08 = any other MES API failure
  */
 int halt_if_hws_hang;
 module_param_unsafe(halt_if_hws_hang, int, 0644);
-MODULE_PARM_DESC(halt_if_hws_hang, "Halt if HWS hang is detected (0 = off (default), 1 = on)");
+MODULE_PARM_DESC(halt_if_hws_hang,
+		 "Halt on HWS hang, bitmask (0 = off (default), -1 = all, 0x1 = queue remove, 0x2 = MES suspend, 0x4 = queue reset, 0x8 = other MES ops)");
 
 /**
  * DOC: hws_gws_support(bool)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index 9ff3c1dd4842..504cfa022946 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -366,8 +366,10 @@ int amdgpu_mes_suspend(struct amdgpu_device *adev, u32 xcc_id)
 	amdgpu_mes_lock(&adev->mes);
 	r = adev->mes.funcs->suspend_gang(&adev->mes, &input);
 	amdgpu_mes_unlock(&adev->mes);
-	if (r)
+	if (r) {
 		dev_err(adev->dev, "failed to suspend all gangs");
+		amdgpu_hws_hang_halt(AMDGPU_HWS_HALT_MES_SUSPEND);
+	}
 
 	return r;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index 378d4278377c..54657c958dc5 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -154,6 +154,20 @@ static const char *mes_v12_1_get_misc_op_string(union MESAPI__MISC *x_pkt)
 	return op_str;
 }
 
+static u32 mes_v12_1_hws_halt_point(union MESAPI__MISC *x_pkt)
+{
+	switch (x_pkt->header.opcode) {
+	case MES_SCH_API_REMOVE_QUEUE:
+		return AMDGPU_HWS_HALT_REMOVE_QUEUE;
+	case MES_SCH_API_SUSPEND:
+		return AMDGPU_HWS_HALT_MES_SUSPEND;
+	case MES_SCH_API_RESET:
+		return AMDGPU_HWS_HALT_QUEUE_RESET;
+	default:
+		return AMDGPU_HWS_HALT_MES_OTHER;
+	}
+}
+
 static int mes_v12_1_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 					    int xcc_id, int pipe, void *pkt,
 					    int size, int api_status_off)
@@ -251,8 +265,7 @@ static int mes_v12_1_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 				"MES(%d, %d) failed to respond to msg=%d fence_wait_ret=%ld status=0x%x\n",
 				xcc_id, pipe, x_pkt->header.opcode, r, *status_ptr);
 
-		while (halt_if_hws_hang)
-			schedule();
+		amdgpu_hws_hang_halt(mes_v12_1_hws_halt_point(x_pkt));
 
 		r = -ETIMEDOUT;
 		goto error_wb_free;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index f79d678760af..3070650cb7c6 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -500,11 +500,16 @@ int kfd_reset_queue_mes(struct device_queue_manager *dqm, int queue_type,
 			int pipe, int queue, unsigned int db)
 {
 	struct queue *q;
+	int r;
 
 	q = find_queue_by_doorbell_offset(dqm, db);
 	if (!q)
 		return 0;
-	return reset_queue_mes(dqm, q, queue_type, pipe, queue, db);
+
+	r = reset_queue_mes(dqm, q, queue_type, pipe, queue, db);
+	if (r)
+		amdgpu_hws_hang_halt(AMDGPU_HWS_HALT_QUEUE_RESET);
+	return r;
 }
 
 /*
@@ -2745,8 +2750,7 @@ int amdkfd_fence_wait_timeout(struct device_queue_manager *dqm,
 			 * in order not to mess up CP states before doing
 			 * scandumps for FW debugging.
 			 */
-			while (halt_if_hws_hang)
-				schedule();
+			amdgpu_hws_hang_halt(AMDGPU_HWS_HALT_REMOVE_QUEUE);
 
 			return -ETIME;
 		}
@@ -3039,8 +3043,8 @@ static int reset_queues_on_hws_hang(struct device_queue_manager *dqm, bool is_sd
 {
 	struct amdgpu_device *adev = dqm->dev->adev;
 
-	while (halt_if_hws_hang)
-		schedule();
+	amdgpu_hws_hang_halt(AMDGPU_HWS_HALT_REMOVE_QUEUE |
+			     AMDGPU_HWS_HALT_QUEUE_RESET);
 
 	if (adev->debug_disable_gpu_ring_reset) {
 		dev_info_once(adev->dev,
-- 
2.56.0

