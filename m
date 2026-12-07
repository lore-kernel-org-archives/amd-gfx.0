Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84061606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kB0rcPih
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20A8410F174;
	Mon,  7 Dec 2026 10:21:14 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012023.outbound.protection.outlook.com
 [40.93.195.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A01310F174
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:21:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=afEui7VCs7lbtyv8xkBB57k9HmLHu+pzVqiAxIbYkoaMICm1IXEt76MiG4mQPOHWIE2M8t2sBYZysPF/l8WoTjkPzmIaMJKlScqumUSpMA0KVrgwPFmCdcSTqAaqzt8c6EIMoVaeyhG3dzyPDy6UW3QSLmxpCd2N0Gxp68MwPWCVzZkYWA8FEmRKJJALqSRxm6KIiIJk2PbpqofeUvuf6BcLP7V/s1TTZlSMO2/MKkEWaH0nmUH24FDwKph6Ok5Cu3Eaw+J/I2cXtgS0qKCHH0uLStLCAXbXmTUSyc4eMF83ofQSxV6wQfI1rVQSv44ABm15KpMjkum2CeeVadWw5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X7CGN0aJD0JxXbnp+VxkAVzC8Bny2fA6wYwmrJcwKdg=;
 b=Xq+FJsm2ZsJEre6sFMZqHYfQLxoXs5fYYR1DQfvX9dnKb9At+IQND+s2P8qealPMPdi9SqreXMtaqo7lNeZhWPUxHb2278FRXnpguH3eUQvy/q2CRahoIIAP29KSAnIRKXrp0A+C/4WyB7vMq9mUElrpEI12Wj96kwou9LTsgdodaglVoyQp3wg74DCVIa9FITgXc6wH04MqF7fDzYm21qAUXJ9M67JpgX9hBEA0kd87o1vjYU2dTnUFKhZlSNJn2nd45BTzLnvAR1M+3slKaOh2KPpQtiAFm83d4LRpD534IoqwpipBcMiv6GvCcfqK7hDECEMbsQkxIx1qYYsnvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X7CGN0aJD0JxXbnp+VxkAVzC8Bny2fA6wYwmrJcwKdg=;
 b=kB0rcPih7eut7mgoNHJBO5v9VSEYcY7jGkzgDP3l2x4WbB5wUm/oe4bjqhYVbCMxeZ0wso4Ivc6JI3OliJz7etrOtzL9YQh9bX25GVp2faIzAHRuu4IPOya4vOsXKNWQvnLTfNp+ih6Nwc+4GhC2//Sn9k8b6Hp51jyFqBfFwf4=
Received: from DS1PR04CA0007.namprd04.prod.outlook.com (2603:10b6:8:44f::10)
 by IA1PR12MB7639.namprd12.prod.outlook.com (2603:10b6:208:425::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:21:00 +0000
Received: from DS1PEPF00053452.namprd04.prod.outlook.com
 (2603:10b6:8:44f:cafe::70) by DS1PR04CA0007.outlook.office365.com
 (2603:10b6:8:44f::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:21:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF00053452.mail.protection.outlook.com (10.167.23.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:21:00 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:00 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:59 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:20:58 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 31/69] drm/amd/sriov: add a
 mes_info_dump_enable debugfs file
Date: Mon, 7 Dec 2026 18:20:52 +0800
Message-ID: <620bc873346bbda3c6e7da92194c337eb544759e.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053452:EE_|IA1PR12MB7639:EE_
X-MS-Office365-Filtering-Correlation-Id: acae092b-bc75-4eb9-5b75-08df544bca75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: rPUeZmXaiEEDVL9v8j+IX2MtRAlVBT9beHYelpW1IskgME8/oMcnzW1dN5s8AytSZsjQ3+qEqXxlqN8BjhU02qLcTbRYngB1Xp1oSWarQIYMGOuJVGr5lw7vZIQimGGuC+zQotH/9cYgV3UFAcUj8QCjfDWaw9vvPtYH8d9kJzGk2Mc/uzAbZrmp5B1Yb94CI6aJFdEUtrjwlpdJVMXM1rp2VWtz5s1RqN3xSbolG+e4wU96L6HY7efpVYfcoT0q1wg/VQz9wfGjT+ur0sNS7cH4jOnZ9oFi01fINSJCURmEPOjAuAiooabUb2HM+Nz6GMJXkSAgPfh76H26iqmRilKS/6TqAGSj5ibtd7+STKHm+5h47VD9KoqI2FFbQSxoCBjIj5lcH6fiqLsQuyv/jfGgWqhgEgBxhzPJVVFLuV5rU7qYT89fxQKAtlbpWx+lUvtZh6/qcnlbXudxzWcOMKvPBTh8Se4HdFDaZ/svmY486rBwL4e0AyCK+KEcTLjYA0XFESDS860CPSFKlbmWomb2DwqycKVlvwzBx77nbmqzjpXVS65MzpcOKSDwVNXf7DyNMqp22h18oUZKOcYPi6D2xWXkOrDr6z0R2jWYX+gcIoe+ljwBOswtsdE9fRN9um0iUrqFSnriENoVXlgKVbjaP1O5Ow9OHcSIUQsQWUHADm9Mj9liUjem3U7sWsUzvehVa1LCvXhwuVdjo/pZrQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MslSNkr/ssbCzKGE070kne9oV1JqOTAy12/WxYs8Dyaljqw2CNBnJYfUDqVAJT/al3f63dhXFAdx+lc/e1ArnP98FHtyiS6hTfGyAgFc+KLOUpVvFy5LMbrisS8JAIMKbqUVvpvDitot5/1zQVBxA5QVRixMnAFf1oL4jI3oI9GN1dAvMCXmNJFP0SQkiCa6w/PeK0a9NUfo1MbRSsbEng4Y0yUIV/2rO4ldK8yValUt2FGdbiqoF+nSfU4E3tvZeddrREO22uNXsF8Qjc6PfrcyzIxJpmnYsJfYQQok/l1MopXyGM0oKgiB+0XsT6xOhCV2uhTwsGRvfeB2Am9iuEfMSq+1tyHH2pBfYqGIgdbkwVe84Fg+dD/12w+fRbs/DoO2QS69s0bowEDOV+n6RriUXHbulXtW48SLaxbOqwjYz0wQDKLn8I+P1qMTCRsv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:21:00.5063 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: acae092b-bc75-4eb9-5b75-08df544bca75
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053452.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7639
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

A non-zero write sets the PF2VF MES info-dump flag and refreshes
each VF message. Zero clears the flag on the next refresh.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h         |  1 +
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 30 ++++++++++++++++++++++-
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c   |  2 ++
 3 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 1b19839aa16d..8ec5bf05fc09 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -152,6 +152,7 @@ struct amdgpu_sriov {
 	const struct sriov_init_func
 		*init_funcs[SRIOV_MAX_INIT_FUNCS];
 	unsigned int num_init_funcs;
+	bool mes_info_dump_enable;
 	bool pci_vfs_enabled;
 	bool sw_init;
 	bool hw_init;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index fee63a020f51..c5646f3a94fd 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -26,15 +26,43 @@
 #include "amdgpu.h"
 #include "sriov.h"
 
+static int sriov_mes_info_dump_enable_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+	unsigned int vf_idx;
+	int r;
+
+	if (!adev->sriov)
+		return -ENODEV;
+
+	adev->sriov->mes_info_dump_enable = val ? true : false;
+	for (vf_idx = 0; vf_idx < adev->sriov->vfmgr.num_vfs; vf_idx++) {
+		r = sriov_vfmgr_update_pf2vf_message(adev, vf_idx);
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV mes_info_dump_enable: VF%u PF2VF update failed r=%d\n",
+				 vf_idx, r);
+	}
+	dev_info(adev->dev, "SR-IOV mes_info_dump_enable %u\n",
+		 adev->sriov->mes_info_dump_enable);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_mes_info_dump_enable_fops, NULL,
+			 sriov_mes_info_dump_enable_set, "%llu\n");
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
 	struct dentry *sriov_dir;
+	struct dentry *pf;
 
 	if (!amdgpu_sriov_pf(adev) || !adev->sriov)
 		return;
 
 	root = adev_to_drm(adev)->primary->debugfs_root;
 	sriov_dir = debugfs_create_dir("sriov", root);
-	debugfs_create_dir("pf", sriov_dir);
+	pf = debugfs_create_dir("pf", sriov_dir);
+	debugfs_create_file("mes_info_dump_enable", 0200, pf, adev,
+			    &sriov_mes_info_dump_enable_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index ee715486f623..2bc793dc2f8e 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -1230,6 +1230,8 @@ int sriov_vfmgr_update_pf2vf_message(struct amdgpu_device *adev,
 	flags = adev->sriov->flags;
 	pf2vf->feature_flags.all = 0;
 	pf2vf->feature_flags.flags.error_log_collect = 1;
+	pf2vf->feature_flags.flags.mes_info_dump_enable =
+		adev->sriov->mes_info_dump_enable;
 	if (adev->num_vfs == 1 &&
 	    (flags & SRIOV_FLAG_DISABLE_SELF_SWITCH) &&
 	    !(flags & SRIOV_FLAG_SMU_NO_SUPPORT_PP_ONE_VF))
-- 
2.34.1

