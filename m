Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFED606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DC4rPtLT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5667810ECD6;
	Mon, 28 Dec 2026 02:54:22 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013009.outbound.protection.outlook.com
 [40.107.201.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01CBB10EC0C
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bW+d2hM3caBZIHrXdF17U9xS++ePoNAae+UGu48riflYyD2h3hCEVbVZSdvkAGueBwmpNtuVX4kp/bqcCg0qNJeDCu4DZHnnw201tBijTf/UfZ2HJvKsgMw6+OoCSMqVfWTi13Z+YArkCm8+wbke+hbhtjeuHbYhJu+bRvznhp+mmypIt+ueUA2U6AU4HeZCJTU7WyPE20bFCtwAOA+Pubfdz+cAoFdOrQzJ+sISPCARGXTfzjbbUta2ffiNJrET4HegRx/2OdBuFZo8HI//FcfiGAQPzdZetSLTmkLnXZjMvSpi/u9nbpx3p6Avsu27ZtVHQj5VTiMisU47r9IbFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6l0ZLr0TEQ76wAuy0pzu0qKwzDWtaALD1PIw3h+uQLI=;
 b=t4i1yDIbELH6DpNDOI+EI0BwouFK1sXg6IfHnpNMgsUuLvd6GFLJD4ral6GpqkhQATaF0LWaAQExaz9ua4tA+pNrfvGg2VZ4aIRUibOXMY/vWbVT1n8HHDBlDuHbc9u0Fh8njxn9PrbmevcPp0/bkrTeIUT4WkP7EufjjorQMhs7aT+KNwH2hfPAuLPHJJUeKjbpuj5JMasnXUgsNVedmSccvoKt31uN9U63d+e81lQuWGiJZDPNwZqqVdYakw+I8XccTwx0KxNtT5SNSU8EkOSRAmztgJavRaAuj1YhVJ8DJKBOeI1fkDVfxcxL9FZTQIJaTb95Kst7vNEd3dZe7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6l0ZLr0TEQ76wAuy0pzu0qKwzDWtaALD1PIw3h+uQLI=;
 b=DC4rPtLTI070O3oxRZ8fXYLWiTTqbnPJJT86OOoos32HrBc0WrbXzzD2bPNwRlSQSHYd1sHDTA/ehxN7ZaUAfvDDCClu5Y2pNRHk/nTuJjKdgg7BnbKJ6a5+yrJZ9YBK0tKB43+ZYqeqPjPRRAi3xNSBRmVOBQ1jdAsvQI+S6lY=
Received: from MW4PR04CA0116.namprd04.prod.outlook.com (2603:10b6:303:83::31)
 by DS0PR12MB6488.namprd12.prod.outlook.com (2603:10b6:8:c3::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:09 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::10) by MW4PR04CA0116.outlook.office365.com
 (2603:10b6:303:83::31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:08 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:06 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 23/38] drm/amd/ras: add RAS table messages for SMU v15.0.8
Date: Mon, 28 Dec 2026 10:51:21 +0800
Message-ID: <20261228025136.2488454-23-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|DS0PR12MB6488:EE_
X-MS-Office365-Filtering-Correlation-Id: 17c3907f-6ff8-46c4-588e-08df648dd82d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|18002099003|22082099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: PDpo3V8fOWIV8zEBsRRc7deR35ygWcf54W1YFunuaKavQ+8oqEW94A/9PzbDhHfJja1NuKALCvoJr5oVNH5hAfKs403rZNj53d4+PUdXqPct/1bap8vH+3yxS6jlKjo7+95/yh8dL9uIGJybgqzZmA80IaRnbGZE3d2Fdj4REgRXsoN89X6rCVx+NtDaYbxq3RT9Rk5QEd2fGQDM9P67G/3u6cVmbSWiAT/6p5FgCLjNmrGJcPZExyvQpm5VQUgJpXQSsBkXEc5SHwt73V7Hx18wGq04algdU6Z6vIFe4LfQdJ6womgmFZ7dM4OVARlIjhzcPfn1Erhd8WxloYg2j+EfubKvyPIPIMVjHyhZSGjlSzJS8UnjGQnscsIXcw6n33/gOd2tp8o0U1B+LjnTO4DwDSFE76ZIaMT3WF3BQIG7Moa0uZelg4H4HvwYHm//pJkrwr15LNunCdYz/u/w2tfVI68BrnV28cw//L8jmko3ohF3bjZ519FeBkYCbUjykoM8WlQv8FO1ukzpdE+9vY9P1WKgaMZtt6ZEaNc8GdSG6k3WQ9mkkol6vrOQx/XxQdrCNFxOqLzIZjqmiD873wpeWfToHYH2qsr+zp2q2f0DGhiTe15X7gR/1ISbOWVSBzypUAdrn/JX9GV/jNJkg5gXeTUfBb+3xlprTFD6zkAxd8aoXo75EZcPHu8s65xt70JQBXBRQsaWUOulzFYVIw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FS/PNPfet17vbwZo5f9LND7ervGk9zEMV8f4HOSGoaLRZVYivPE5PMPeA2sffT7Zkc/ggXaNe4Amuy3bptVEddD0tV30kpspSYz+7VgK55CLAcz2Mb6DSPyc8++FsnEWmLHk/aeB/MWU2VeEeH9vx5hFhmk6iZcTc4I2RFgPJLc4RCRB4r4AnQGQDJvD1pcazxxkBezKQXPd7Wu86bAQ0SAS+V8CdMI0PgleoxqRa1l/yvQmWTrXNNZ1jEhQBgmjyZiThjTt7sic8MYpnN1/L78xvWnyE3v7BtOBLictS14W4HsWtwsZOj3P427p6Ri9X9EEnF8nUC/FkvuRlYcpJvKhTSbw8RILz0NadzpjRSQ21IvoWG1das+GP0d4bNtcCkWIPEAvN/nHSWDFVOwzVjsgWQylA4oqrI0vxxwENBUWp90b6p4lp75UT2kj+7o4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:08.8536 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17c3907f-6ff8-46c4-588e-08df648dd82d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6488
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

Map the bad page count, bad page MCA address and RAS policy messages
for SMU v15.0.8 and add a ras_send_msg callback, so the RAS core can
query the PMFW-managed bad page table through the SMU.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |  1 +
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c  | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
index 0ed9b4039186..6e8f36e59517 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
@@ -293,6 +293,7 @@
 	__SMU_DUMMY_MAP(GetTimestamp), \
 	__SMU_DUMMY_MAP(GetBadPageIpid), \
 	__SMU_DUMMY_MAP(EraseRasTable),  \
+	__SMU_DUMMY_MAP(GetRasPolicy), \
 	__SMU_DUMMY_MAP(SetFastPptLimit), \
 	__SMU_DUMMY_MAP(GetFastPptLimit), \
 	__SMU_DUMMY_MAP(AllowZstates), \
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
index af86c882a0c7..c2876155b571 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
@@ -126,10 +126,13 @@ static const struct cmn2asic_msg_mapping smu_v15_0_8_message_map[SMU_MSG_MAX_COU
 	MSG_MAP(SetThrottlingPolicy,                 PPSMC_MSG_SetThrottlingPolicy,             0),
 	MSG_MAP(ResetSDMA,                           PPSMC_MSG_ResetSDMA,                       0),
 	MSG_MAP(GetRASTableVersion,                  PPSMC_MSG_GetRasTableVersion,              0),
+	MSG_MAP(GetBadPageCount,                     PPSMC_MSG_GetBadPageCount,                 0),
+	MSG_MAP(GetBadPageMcaAddr,                   PPSMC_MSG_GetBadPageMcaAddress,            0),
 	MSG_MAP(SetTimestamp,                        PPSMC_MSG_SetTimestamp,                    0),
 	MSG_MAP(GetTimestamp,                        PPSMC_MSG_GetTimestamp,                    0),
 	MSG_MAP(GetBadPageIpid,                      PPSMC_MSG_GetBadPageIpIdLoHi,              0),
 	MSG_MAP(EraseRasTable,                       PPSMC_MSG_EraseRasTable,                   0),
+	MSG_MAP(GetRasPolicy,                        PPSMC_MSG_GetRasPolicy,                    0),
 	MSG_MAP(GetRmaStatus,                        PPSMC_MSG_GetRmaStatus,                    0),
 	MSG_MAP(GetStaticMetricsTable,               PPSMC_MSG_GetStaticMetricsTable,		1),
 	MSG_MAP(GetSystemMetricsTable,               PPSMC_MSG_GetSystemMetricsTable,           1),
@@ -2501,6 +2504,30 @@ static int smu_v15_0_8_enable_thermal_alert(struct smu_context *smu)
 	return amdgpu_irq_get(smu->adev, &smu->irq_source, 0);
 }
 
+static int smu_v15_0_8_ras_send_msg(struct smu_context *smu, enum smu_message_type msg,
+				    const u32 *params, size_t num_params,
+				    u32 *read_args, size_t num_read_args)
+{
+	if (amdgpu_sriov_vf(smu->adev))
+		return -EOPNOTSUPP;
+
+	switch (msg) {
+	case SMU_MSG_GetRASTableVersion:
+	case SMU_MSG_GetRmaStatus:
+	case SMU_MSG_GetBadPageCount:
+	case SMU_MSG_GetBadPageMcaAddr:
+	case SMU_MSG_SetTimestamp:
+	case SMU_MSG_GetTimestamp:
+	case SMU_MSG_GetBadPageIpid:
+	case SMU_MSG_EraseRasTable:
+	case SMU_MSG_GetRasPolicy:
+		return smu_cmn_send_smc_msg_with_params(smu, msg,
+				params, num_params, read_args, num_read_args);
+	default:
+		return -EPERM;
+	}
+}
+
 static const struct pptable_funcs smu_v15_0_8_ppt_funcs = {
 	.init_allowed_features = smu_v15_0_8_init_allowed_features,
 	.set_default_dpm_table = smu_v15_0_8_set_default_dpm_table,
@@ -2540,6 +2567,7 @@ static const struct pptable_funcs smu_v15_0_8_ppt_funcs = {
 	.set_performance_level = smu_v15_0_8_set_performance_level,
 	.od_edit_dpm_table = smu_v15_0_8_od_edit_dpm_table,
 	.get_thermal_temperature_range = smu_v15_0_8_get_thermal_temperature_range,
+	.ras_send_msg = smu_v15_0_8_ras_send_msg,
 };
 
 static void smu_v15_0_8_init_msg_ctl(struct smu_context *smu,
-- 
2.43.0

