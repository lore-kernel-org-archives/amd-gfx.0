Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188A4606A320
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PIzxYzz7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5C8C112A76;
	Thu, 17 Dec 2026 06:34:50 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010037.outbound.protection.outlook.com [52.101.201.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35CF81129DC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQ6i8vlpUTq0L3I47aIcIPRXdFsp/lNzt9BIHBeGkqDR1Fv/fhukp3C7A+Vtl/AAA/PNtvBmv7osiZcTSkmQVo3vZm0Aoc4h3fSB4fpn9DlLXUpwBopXi+fgfSQP3XAnMVnTb7f0RUYFKXIa9lkwCYATpBBYkT0oMDgVYll4FFGsRYz3sJRO4cFT/Lq4N6sAZZLHROlXhRkXPlbEwC9YKSHG0+jaKL0vvWHsLPd2+48Su5F1kb0/zUQuu7wDknt8ay3fo/EIOOZ4m1vBTPkNmsAm03LGujQGDF1MMgG9uqpy6X5SSn7eWK8biHpmODZTBN+/Aac4zgVuRN9TAD44nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mavWjwKotmUwaqCg2XdkI06v7pX0WnOUEwSdl3ZoPlk=;
 b=Std64C0ShZ/aV1oL5xQeC4R2s1MiJ1uuqzq84MB0/QhJTMB+1UdLlpQAmd8tc+ppLIbf7okGgnEN2WPY4ql0mNBOeFmr+NkD4kl61ZqSyFcJk1QK96PNBLud+j8kaNgV8oOQPwGK7MWoqVxq1qvl+SJWTrBI48AcdwQX4UZh1/lHYVtN1jfkvi17ghjUG3ZRjqJW01tAFgad0c/PsxDyrptjJ5I2h59DYhthf4g+T8PGuKd6RHJS/VHsBSdGSKHHdS6x/py5udrSmMyFzADfjUgs3J8zjIpGP54syVlDCRQqO7w4e6Bb+rmCvkDDNCRVvsQOlhBvxnrj8m/7t1A/tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mavWjwKotmUwaqCg2XdkI06v7pX0WnOUEwSdl3ZoPlk=;
 b=PIzxYzz7naXs59ECjwSK/N2pzUBctBnQGl1MifFkzrEXBzDi8m4GSpkyXkvQrFHhTpiRNLQZEcyOR6K/WeJG6jEpTqZF3AGHiaT9rmvySYgvrsLAv/hTE20SN75w5WNiY7z6w8KqSBdmFCNWfzQxzAVvZDScCn4BiumvSTNBYws=
Received: from DS1PR04CA0009.namprd04.prod.outlook.com (2603:10b6:8:44f::11)
 by CH3PR12MB8212.namprd12.prod.outlook.com (2603:10b6:610:120::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 06:34:36 +0000
Received: from DS2PEPF00006E25.namprd05.prod.outlook.com
 (2603:10b6:8:44f:cafe::57) by DS1PR04CA0009.outlook.office365.com
 (2603:10b6:8:44f::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E25.mail.protection.outlook.com (10.167.23.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:36 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:34 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 22:34:33 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:31 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 12/14] drm/amdgpu/gfx12: enable the gfx engine soft reset
Date: Thu, 17 Dec 2026 14:33:02 +0800
Message-ID: <20261217063402.2388301-12-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E25:EE_|CH3PR12MB8212:EE_
X-MS-Office365-Filtering-Correlation-Id: 15220432-0458-40ca-9ce5-08df5c07d1b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|56012099006|11063799006|261009223027099003|18002099003|22082099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: rbBNvSrkEXXiyYqv0e7NSx6rJTTSkx1dYitexE4UmxYG+XJmh2oGvnkqggCF7eVJerRQPPh4AoHZDIETuIWfkn7zoS5k51H++2YuL7zcMePMqU93xYgw6ZxLWS4JPShMzQGNLu02u/TNsBCTAPRighnoBeBmt7GbFDmKFr+OryMErIT+N7R8YZh/rmjr4wqaLi5yWH15F2NYtQPo24dU+TYKxncA7bUsYLK+DPg7qHORSXlax9pg1ge/JtkCJEAinBW6Xl4GxUnB34uDA7wdrxg7xTLIiYmYqFUo9id/OWB17bjhz9gKxmiQ1JjPkyM8+RMJkMQBYVWNJgSP7GE+IQBKaHQ441iGARIEUVgV177tu1NhD1JEfcsP1QNrApBJEmwF6tLGMYIGVir9lY0T3syH8thL1lKw3VGrxVYD7ytTwiFMbRJf5e0PzVw1lbz19KW7WVfMJjo/HCtqYQubzUo7qBw94YVmkvpAKUvzEsFl3BHtEvG/YDGOgYmPjeJpnlLl5Yo82XEYJBjgrN7VQ99NX/r4H6hvxKVYNQTrT1GihCYpjDAcBk4oX9JztFiliLuGfaWcs1JcH5sjfhDcTWrRW1xQs6cGiHnPJWRtHkhPJ6PBDAIqhcraOl/2OsbIMNA20ZgcBsBEyA9esuep1u4Ual031KlB2XQYwrRX6QsaSV1VUtpO9L7V6srjNnzqMUH+UMBfgcPiW66fIRAUtg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NkwXobowMEY6WEAfl7YV7DrBxlm+KcCKBh6oLolrdHKvf5ch+m686rjnzZBgeAo5eG5oFjn2V95EG/Q3/6AMYMkIHOv/lA5CWbPpdoIBKEpd7wHRehvQPDW+oFbi1kJWrjiHfvbmZill0YmEL4lTxA8na2JXuNF3DUsluDfo2uVA3aPkeE9XfQDJ0djRJJNMQu2B9z/ctsCnVQR6aiNP9RhHHSxHAhz0nzaPvblryhmGCV22uXl+6j9GAcUEzV8kzPjJHG20NW5QRa63I8n1LElzcPqgbv2vUqPalOMOPV/DMfS19v9h3Bm/e+hxhQ3hTuM05HbfPcGtHzs/lFn2oXWOqq5hGFukrzpfkq9+zF28DAhc1/3aax5JLCk++MgQkE5ZMYpxEMYwmtAN31Aa8lhaQxyjm4itmG95UHp8p6/0jT1KOVwtF045bHVS5n0A
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:36.2493 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 15220432-0458-40ca-9ce5-08df5c07d1b8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E25.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8212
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

Report AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET for the gfx rings with MES,
which the reset uses to map the kernel gfx queue again. Not on SR-IOV
VFs.

A failed kernel gfx ring reset can then fall back to a gfx engine soft
reset before a full reset.

v4: The soft_reset_engine() callback is set by the patch that adds it.
    No async gfx ring check: they are always used now.

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 697b05ba4db8..55b1e74a491f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -1600,6 +1600,10 @@ static int gfx_v12_0_sw_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
+	if (!amdgpu_sriov_vf(adev) && adev->enable_mes &&
+	    !adev->debug_disable_ip_block_soft_reset)
+		adev->gfx.gfx_supported_reset |= AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET;
+
 	if (!adev->enable_mes_kiq) {
 		r = amdgpu_gfx_kiq_init(adev, GFX12_MEC_HPD_SIZE, 0);
 		if (r) {
-- 
2.50.1

