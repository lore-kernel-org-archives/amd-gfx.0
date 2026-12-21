Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD5E606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Zhncoj0Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF3B110EA29;
	Mon, 21 Dec 2026 06:49:53 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012016.outbound.protection.outlook.com [52.101.48.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFA3A10E914
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xqVRb8BI+27Wru7GdEnTl8+aNuB6/BJHlejiJ6MmSmOkx/2mhavf/cqGQ7YAe4K6pepucKWibGyvlcA4TjR+kr9CUK5eqehL1MFhVvgRWLCYVHHMMsFTxAhYNo2zqHlgGmMJhCCIHdMy/C78PSy2ELv7pQ7YFNOU9wSFkT9puWByrJQpemrxe/864CuCFgpf1wSvSW/PjY3ZGj+38rYnP1Job979vBdxVZfGmwld2tXAvlmrAIXNF+j5BTmcBxolDpbm4dQ1Mt2GUeNfqIKLXbhylarQ9KOPKtAvhO4F7oEV4XQOP54ECp918TUiL3horWreQjLE3/FciqnO27lbYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1StNN/v4tcDL5+7hy1/ZO42+h05DYrBc/A2ny90yxhk=;
 b=r5/Snc/kp8OEM+7TBdR5DvoQHM1RcYA9MZ0UFz0mTm27iqagOqwmgogpNWxlkDGNExSCsy19x6Z4c/6IDuXmNBl+z9JyxAR2TRZhuq7vT9QhgvTzWK34+FdgoLdDlWvh+/3VuFDSVQJY8uxACQzzCA5xslKY5Fng9hRMQlaJ9JWPRY1lX+bD0+zsom4o8zd2hFDzVT/OLpHeJFwUxfuTzfNiKEbPP1P2L0Vns4gqjGHwIUo+hMkf7J1NK5yMHwyFNDqrErXvNxvGmOe74A3UTUVNSqr4jprC92LUAgSDgQc40lkuElr8CLFJi6qjzPjjMuHWrjFBm8apPmHKQWohsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1StNN/v4tcDL5+7hy1/ZO42+h05DYrBc/A2ny90yxhk=;
 b=Zhncoj0Z0DgkAetv4I9+ayyNSzAFWEN93g5TTAIdKgENX66eNGEMRruzdiciEvyywK+IqUubXbaaDx0ia26yQqXExqoytS47bLE2G0XTzC37P2CHfhpUj13FTmY3KmRq/u3HFd2a0HxEC2tJNSt+Cc6Cc2Kok91+bvNYTqbqIFE=
Received: from DM6PR03CA0085.namprd03.prod.outlook.com (2603:10b6:5:333::18)
 by LV1PR12MB509357.namprd12.prod.outlook.com (2603:10b6:408:516::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:40 +0000
Received: from DS2PEPF00007105.namprd05.prod.outlook.com
 (2603:10b6:5:333:cafe::43) by DM6PR03CA0085.outlook.office365.com
 (2603:10b6:5:333::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007105.mail.protection.outlook.com (10.167.23.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:40 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:37 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 25/30] drm/amd/ras: Guard MCA FRU text read on
 MCI_CONFIG_FRUTEXT
Date: Mon, 21 Dec 2026 14:47:57 +0800
Message-ID: <20261221064803.1501415-25-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007105:EE_|LV1PR12MB509357:EE_
X-MS-Office365-Filtering-Correlation-Id: e929d32b-a82c-49da-ac05-08df5f2e9625
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|18002099003|22082099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: SPpdw8cx9A8j2/5Osb1o4/C8tM/1koLbViZ46UVGYflIgQaxz1GRcrAKKbhpv10wsUSvnAcnRnfKt1wh+F8/B+/P/kBFOSVBHnseWNKRISb0NrTq+oNvDMcHvgyTKV6Ue8sD74ewd4261tHt426PleR+qvfgwYlRvM0opU6ydpWP25cchzbfiUX7PYE6B8CQk/f0V6I4kpi+p4nKupjEZRwnpncQWx9njmTndtpYu0D66KTQhC6iGbciUmw+ZwCUuQC+vAN68c96/v/EjTI5C13Va7x5hhvGXyt5lAh2vKumMY8wBfWsTe16JCfUbG2j2RwNGk6vux+eCJrWtYiJytIctg10RLhf+UkUArffOADAXegxRkVmNzzyeSIlkI8Nu427v6jVNYc5I3kGaYcVe+osYeE9+MFNAKNHf43IpzlYfOiACoqhYYeXrihARPH+jtNuLbtnhCWRS6HzZ72OXmKPI6sExl9Y/mr8L0NI+TqzV8RQ8vi8lhcrl+2AQln/GSpe0GNsUvmEN+M89HDAGtW08OA1SlfEkhTnsbrT1JR8SlYHivHJDf9uLcu/qQGjySIx7Nodp2kWxntyQ6Ank4KbvDhZkvBMv2CGyCAowhSAFXHdxsGvdiguWWcE0o/+Rlr9U3AaePge4fB2+UNm4b7qAopiA2YeUXL74FEDIWcr6dhltiCSTqfAHFibzJYWSjnALYOIvf5m3o1S7ac5Qw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2dNxk5exkz+y5/WFtN5Tx8xODcg8X9+WPakhkbqdDFF8BH04i9NvNisj+L9OJwfTV0Nq7dr2ycA23r9O6xhRdtG4lc+KP+IIXAu/2fNBAC+GzuEXNMwsfYqLS/JJFhWbaBq6aMYsYrDwyZuxXZj8jMGSHSCe3ZdpHn3NE4P9lUvoiDm9D1rdRtWSy+JHPvs9jFtNCmyHrb1Gk7s4eTiBkBUsWXK44Uh6ZckqZWOOEpYV/x8BwO5Ums8hGt51AA1A8yKxig12Wt1WwCVT4t//Apktw3TNi8dLVcOiG4DOr0eCFQeMgmqoT3S5c42l2m3e0XR7mS1Alyhh5KXbx1H2FLKemEhL2tUjfau09kIxqF7CbO3QV2OnjMddq+lMNeh99o8CRCRSPBQoivJQ/i3/Gwqqr+VOAGjZi2tY6uqtiAQUYcZVT2oNJzTeqI3hP2e9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:40.1276 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e929d32b-a82c-49da-ac05-08df5f2e9625
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007105.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB509357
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

From: Xiang Liu <xiang.liu@amd.com>

struct mce_hw_err, its AMD SYND1/SYND2 fields and MCI_CONFIG_FRUTEXT
are only available on kernels that support MCA FRU text. Build the FRU
text read only when MCI_CONFIG_FRUTEXT is defined so the driver builds
on older kernels.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index d03626a6eafd..1e5c508557c6 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -187,7 +187,9 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 	aca_bank->regs[ACA_REG_IDX__IPID] = m->ipid;
 	aca_bank->regs[ACA_REG_IDX__SYND] = m->synd;
 	if (bank_type == MCE_BANK_TYPE_CPU) {
+#ifdef MCI_CONFIG_FRUTEXT
 		struct mce_hw_err *err;
+#endif
 		u32 ctl_lo, ctl_hi;
 		u32 config_lo, config_hi;
 
@@ -199,6 +201,7 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 				&config_lo, &config_hi)) {
 			aca_bank->regs[ACA_REG_IDX__CONFG] =
 				(u64)config_hi << 32 | config_lo;
+#ifdef MCI_CONFIG_FRUTEXT
 			if ((m->status & MCI_STATUS_SYNDV) &&
 			    (config_lo & MCI_CONFIG_FRUTEXT)) {
 				err = to_mce_hw_err(m);
@@ -208,6 +211,7 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 				       &err->vendor.amd.synd2, 8);
 				aca_bank->mce_fru_text_valid = true;
 			}
+#endif
 		}
 	}
 }
-- 
2.43.0

