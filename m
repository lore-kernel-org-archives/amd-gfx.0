Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75F5606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 08:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oL4eQill
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8523F10E356;
	Fri, 25 Dec 2026 08:41:09 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4054010E0C1
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 08:41:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=urZUSrhhs4sn01tqgbu98JhR9867ju0g9yFOD93u/tQsFecDEsQjn3JgOW5yWuarH7ySEU9dfbftQfwXIfW1UGHbKf/Tbh6cbOBFwNxAoHGG1rUSZiG9mlMQ3nCAVhbwB2WvA1emxGftpvEgU6yE2YvDVG56gKxm94K17BdTk7wo6ykgukahl7Z3bxXV60E39L5mntc7pQMz/+kE+9JuKCAv0hYXAf33qQp3+XbWkZkmw4AkDlFzYd3OZsyoBePjcqnW0j5Rsr9+Uv/ieBQoZPMr4A25Z0ejtkOE6oURpyUcYoc0UsXNEV8rn2CSn1n9AjmKUCjdMftRoi5dns/0PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3k8MMMZA6bqIhL7mi2+zIQaO05hDSzsALfsq/H/rqlA=;
 b=Oa173nLtMovFnX6KbWhGW3rFn+6Mo2hka04lHO7zByNwFPJGbkBEMr2+QuDH22fVew5+lA0nyYtR/BEYotjAbMPW4VV6mYbOgXbdcMdxPdGVqUW1pQI46g+mdcwZDIRzWYzORGutNgQ4NcEZfCfxSBpe0eqht+o9uurIn7JnwOoINkWFRm/+eGcXF22Bd1Bn8n9RFh7G6777gtsGRNBKsvYq0gznobq6xs+ESw5Uuai9svDHQeMGaB/9yeJhZYNNBU+PMrJhjrYI4DkJw4I5nhFMORDu3QWgFxGSPhOLAoSqMVWNl+zh8xDOgz3fYk+CP3tHYO3JxlV0RQdgU5ih+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3k8MMMZA6bqIhL7mi2+zIQaO05hDSzsALfsq/H/rqlA=;
 b=oL4eQilleVbqlWj3FI1YRw3zKF5R8lSlJVLGHjvCA9fSlLE2twwSfXudHHxKEBurfC6HgpUuMfyg++GnC8yuUp0eTqk2yQ/WyGjEkHfQkBAniY9Ex8yO7mV3S5Ar8WPXaBi9VG7Zwfw6Q8WbwAW7Ijgd/clHyeEF5cK1jaxK68U=
Received: from CH2PR11CA0001.namprd11.prod.outlook.com (2603:10b6:610:54::11)
 by PH7PR12MB6000.namprd12.prod.outlook.com (2603:10b6:510:1dc::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 08:40:58 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::78) by CH2PR11CA0001.outlook.office365.com
 (2603:10b6:610:54::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 08:40:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 08:40:57 +0000
Received: from pyuan-Chachani-VN.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 25 Dec 2026 02:40:55 -0600
From: Perry Yuan <perry.yuan@amd.com>
To: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <Yifan1.Zhang@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <perry.yuan@amd.com>
Subject: [PATCH] drm/amdkfd: Add checkpoint callbacks for GFX12.0 MQDs
Date: Fri, 25 Dec 2026 16:40:18 +0800
Message-ID: <20261225084018.125027-1-perry.yuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|PH7PR12MB6000:EE_
X-MS-Office365-Filtering-Correlation-Id: 9134478e-22d0-4f9f-a7cc-08df6262cbd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|82310400026|376014|261223233116899003|18002099003|10067099003|261021135927099003|261022075727099003|261102123227099003|261021123027099003|261009223027099003|261021130227099003|261021133027099003|261022105027099003|261026135527099003|261022115727099003|261028144727099003|261026121527099003|261026130827099003|261022113327099003|261021121427099003|261026140227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: WFVBxY2X1u+P0DekZ7ybjTPb4uTgqQ7EycuFZvsbf5PaixpCmYzqBbKPzihkBrm7MXIYmI82MViZRmRLNA1tZwqe7jJtG3Sj6273PcQhsXoBoe2WezYQVnCMbFQyU6N+1kmzTbNOF5e2XdorxO2IaYfvIFJe/wepeQfAdFglxu+Ec05n5spIkeVSrGl+mfk3z4TkUKRsd8+oz/ZYVu73XcmUX8vb4FzRhp0IkPVXRdGi3nIkHA/tAp73UTlArpVyg/XrYgswMlVmE6yArNdZy0TnpOGySiyJ+11EUU6u9r/6me7Y6pkfTJbFsIP4R4zxW2cgmXKCNPZ3H64Yi1PWbvXs9CoJOgBgQcMUHvwnxrjHIZdkZ7LAo8R5q13LDGtYnv34J6+iil+Qlv2+iSWKIo/rzqrbkUGpsfCD3K4aQ/tIe1URr6gD0En6gJxKXPRDZGFzDpS62dhilR2t3dqpPzv0gm7Rvb3NTJDvh4P36BFSJFJu2BwUFIjJ2TvyovScg9QOeJ41ckL4tCzMzHmiX6+yHVw3rhu0D0gwxoGomAwZs9Fw5myIu+/zlY0VxCwwfHIq+NxXCsEaLn2Hdw+/Qt/Zsqed7+sqgYF8GbPGlq8jaOFNB9tmCoXzkoG8qLdw51H3305IRBPYwU7PC5Lu8Z9eCeRppn2esAKGUSfSIMBLAV1J0gMLr5G9WF2KSgEh2mBoiiwDr/KK8OkT8KeskQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(82310400026)(376014)(261223233116899003)(18002099003)(10067099003)(261021135927099003)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021130227099003)(261021133027099003)(261022105027099003)(261026135527099003)(261022115727099003)(261028144727099003)(261026121527099003)(261026130827099003)(261022113327099003)(261021121427099003)(261026140227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Od0NS28OX+2DZ4Xp5lgB1rxucxa3Rbj+EVFRYYFoQxC7QB3DWBIEAMi07elkn79BUFfsj21zeDRtXOAojZ6ul39hHT2DqR+kzELElrSbDtp+sgmRbmLYTs1SdOp9NXjqCCotkAiV+GPLT1INe65eMWHBS+rcxVldMVXzTvcE1+SFcHh/n1WIfR23tUjcsXB9tNU9TOkHa9yrMJQ+sIwz7xyfjpFQJNbToUsJek8V4Q90x6PRafw93e+8YXf5b2B+J69MItAV3+UmAG1KeBrA4NxUz8keWXLXvO3aFMGybbGwdAGW39KZbjZD2H4be/1s7LI+HpwZ+nCUlWzFpWz2oT7RnWEiJvLLHqspDTRuR+UZh/gL2HpEexKd5RAGQl+1X6wYt1FAXFh5X+VrYZTeZR9UAO4WmqrGC3GFtgUnQBudRbGYwG83Jj4LkOqwo38v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:40:57.5605 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9134478e-22d0-4f9f-a7cc-08df6262cbd4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6000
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

CRIU cannot dump a process that has a KFD queue on GFX12.0. The restore
callbacks were added by "drm/amdkfd: implement restore_mqd callbacks for
GFX12/12.1", which left checkpoint_mqd to a follow-up. GFX12.1 got its
callbacks since, GFX12.0 did not, so AMDKFD_IOC_CRIU_OP CHECKPOINT fails:

  amdgpu: Failed checkpoint queue_mqd (-95)
  amdgpu: Failed to dump CRIU ret:-95

Add checkpoint_mqd for the compute and SDMA queues, as on GFX11. The
control stack is part of the CWSR area in user memory, which CRIU saves
with the process, so get_checkpoint_info is not needed.

Fixes: b1f9601237d0 ("drm/amdkfd: implement restore_mqd callbacks for GFX12/12.1")
Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 .../gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
index 1d9b4890909f..55cc2b5f02cc 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
@@ -381,6 +381,15 @@ static int debugfs_show_mqd_sdma(struct seq_file *m, void *data)
 
 #endif
 
+static void checkpoint_mqd(struct mqd_manager *mm, void *mqd, void *mqd_dst, void *ctl_stack_dst)
+{
+	struct v12_compute_mqd *m;
+
+	m = get_mqd(mqd);
+
+	memcpy(mqd_dst, m, sizeof(struct v12_compute_mqd));
+}
+
 static void restore_mqd(struct mqd_manager *mm, void **mqd,
 			 struct kfd_mem_obj *mqd_mem_obj, uint64_t *gart_addr,
 			 struct queue_properties *qp, const void *mqd_src,
@@ -414,6 +423,18 @@ static void restore_mqd(struct mqd_manager *mm, void **mqd,
 	qp->is_active = 0;
 }
 
+static void checkpoint_mqd_sdma(struct mqd_manager *mm,
+				void *mqd,
+				void *mqd_dst,
+				void *ctl_stack_dst)
+{
+	struct v12_sdma_mqd *m;
+
+	m = get_sdma_mqd(mqd);
+
+	memcpy(mqd_dst, m, sizeof(struct v12_sdma_mqd));
+}
+
 static void restore_mqd_sdma(struct mqd_manager *mm, void **mqd,
 			      struct kfd_mem_obj *mqd_mem_obj, uint64_t *gart_addr,
 			      struct queue_properties *qp,
@@ -467,6 +488,7 @@ struct mqd_manager *mqd_manager_init_v12(enum KFD_MQD_TYPE type,
 		mqd->mqd_size = sizeof(struct v12_compute_mqd);
 		mqd->get_wave_state = get_wave_state;
 		mqd->mqd_stride = kfd_mqd_stride;
+		mqd->checkpoint_mqd = checkpoint_mqd;
 		mqd->restore_mqd = restore_mqd;
 #if defined(CONFIG_DEBUG_FS)
 		mqd->debugfs_show_mqd = debugfs_show_mqd;
@@ -514,6 +536,7 @@ struct mqd_manager *mqd_manager_init_v12(enum KFD_MQD_TYPE type,
 		mqd->is_occupied = kfd_is_occupied_sdma;
 		mqd->mqd_size = sizeof(struct v12_sdma_mqd);
 		mqd->mqd_stride = kfd_mqd_stride;
+		mqd->checkpoint_mqd = checkpoint_mqd_sdma;
 		mqd->restore_mqd = restore_mqd_sdma;
 #if defined(CONFIG_DEBUG_FS)
 		mqd->debugfs_show_mqd = debugfs_show_mqd_sdma;
-- 
2.34.1

