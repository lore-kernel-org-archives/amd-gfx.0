Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFEF606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VRc7Yyp4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 465F710E504;
	Mon,  7 Dec 2026 10:17:03 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012062.outbound.protection.outlook.com [52.101.53.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B80F38825E
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:16:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eBH7NsWK2eb34pRzKDiEdwPfY6DWQ/ParVtJMEX9xSA3tGDMHM3LfI6Gi2/hIfFffecqa1hmfvfbxSbgkZwsKwg1pTZZ5bWg0IcI9Y1oWs1l7dMjpEk5CmB+ubHpdsvv+t6ld6eVfXReaXO/RJgN82sdOLfRu7sToxqTkx7gmdqjzhIf4+c7SDUtzus0G0e1q09SwPHgr46rAZRMSxJs5oo8aRxP00Qr2OFfifPco/0nCJ8YgVhEUuOHwznAmmT4PiBsC88l+VKgRx8h1bu1bbkarGk3WcGEdlS9WkOiPTVAWUpYCsvwE1FoojJ5GA9s7EWNa5bX3q29COpdE/V2SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ubP3hzYJfYmqMTMP1mMqmWzeEZLwhyWKvPUpdPtxZms=;
 b=xt3FlqP1xxIic2qwoDsY7CBhXe2ijU9Z5ZDz597ScnTpYaHGyTvBAnIqgLhLt636sgV1RlQTPWZ5NRztDts1KFuHvDww0yxy3bAQSm+25eccvXawNgEu1x4Wy9mKPA7mobAAPt7PnUWTLGsJi7UO7v7RuWiwQ1x47lrHcqh4TBWZX4HtTsDcj10XiUyrVUmlhp3iSFJpSvRTKd2Zw+NdazQqYnLH3rrR3UGRVVG3w7ZZiqeffOw2sQFjPfPu8C7jAq6RofiK5qbXV0L8IIgQvMTpqi/VbA06TcByBGYnK+Aa6wxt6AI+5G7WM4qb/NUXd9I+VXhw4A3AhtFMnRccrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ubP3hzYJfYmqMTMP1mMqmWzeEZLwhyWKvPUpdPtxZms=;
 b=VRc7Yyp40Y7hRM4oaWRjSRmGakghpi1htRVVSN9WmWfdfb48v5oBd13n9l1hflkXraNjx0VRT2AdRhPaXAmpei9wbNcI1UsX4sWxVqMTHa/JM534asBK4L1Hl37x8p7Ff2XmbyCIbOHGIB8+PZJOJBqbKCglhRiZZUBWilTiP5Q=
Received: from BN8PR04CA0066.namprd04.prod.outlook.com (2603:10b6:408:d4::40)
 by PH8PR12MB6796.namprd12.prod.outlook.com (2603:10b6:510:1c7::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:16:52 +0000
Received: from MN1PEPF000793FE.namprd05.prod.outlook.com
 (2603:10b6:408:d4:cafe::96) by BN8PR04CA0066.outlook.office365.com
 (2603:10b6:408:d4::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:16:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FE.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:16:52 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:16:51 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:16:51 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:16:50 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 07/69] drm/amd/sriov: skip guest VBIOS
 VRAM_USAGE patch when out of range
Date: Mon, 7 Dec 2026 18:16:44 +0800
Message-ID: <57eb355adc1178cb091ba6f83dcaf11e73c26e9f.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FE:EE_|PH8PR12MB6796:EE_
X-MS-Office365-Filtering-Correlation-Id: d559dd77-8540-4b77-8fac-08df544b366f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|56012099006|261022075727099003|261022105027099003|261022115727099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: rCNUHRX/WcEENwRWL1zNNLsnnFebMZ2Nu6ElkN9bqEsy3bFJUu+N+RbSSuObMSGk8iK75kbsRQ4ilg1sHsGdQpUW3BZJW623S8dvHZujpBBonfHey8vEOj4+9HmQjTEjrxTp1goLZ4qNn6z15WsMzdHsp5EN0X0wkTS8K9qTcr0fRFrcZWK0teR1V4W42umYYYMV4X7svlz62A9ODH51aZOtd9K7GHYF2u/yE8uD+Gt4nCdG7XhqPo+qlvIlC+fPTcEb6TOxjFm0OQAhw6eHxWkrDD589uu+NClJAtCMWFyuzYgj57QGJ7LOGtBrlRXeQ7kdPREOxLNT/PXNDpWI4S0xCZYRoEeIOQUJteMCWt/38+Z4NbgMtiQYS8mLJLxiU5ZVZ0bDglRs2ygGtYNCkqXwYj58X5TL3xPm8UBx5UyVFJgFDN4aPCnTW/4bpTqf8LFsmK4H5HrHfcYwWGg7ATYAffW9ilCYxTX20Yl8S3a5W/ZL+8u3RTtY7P+NqH3NPLQBEVtcC4MIG3fluesFq18PASNrP6mAaa5b7+xG9FiiDx2UU7JtDuIHeedG+pEOXYVV8WKMDgaOVCz6Xpo+ykpwu4uYPLTVuUdd81weArk+iuQpEdtbFxel/chkSe3lRmmKxTqiBjRt7JrsT0EYNexGp0vX773OhvrgbomZE59jvqWhoII7+y1AG2PgOJgepqBFBr47o6uXiqmrdOsSXg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261022115727099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OvlMI0ATsbmcVpW3GFjqhrgPvtspkmRck5SeKRJfqDjCRSrFhdKBZlhHQSjVmHgWXur3aQMV16+lefGUOZktqgrqvqHA7pa/PFv0vNxEOY86B1Fy2aubYos88YkyAcp+f4tpTxLaRoNyega+RJKu+84KYN4K3emkpHco2joIMUeYL07Wxr/Ce0SyfPcwK5/DKr+bt2ZcAEEjRbleblSc9ClT3MZTCxYA9JGCc20b2RD7s0bWH8E8HJStKaFa7P759tVj9i+q3vEqaC0yvJQllrVBPy4a3/+kRIYm0z7dkw9JKsfkPrCuNvcPcFkUoMTD2FSQzvtHhdFGU6LV8hF04HAD/ugJozmBoxcvzqlJIxext+sFBpYEhrN2xBUwsIgiV6FOtDyALn4FojY46EE2JB7vSnuulkgjgsbnHgw1CnCPbGWXx6GOuDyGyZmXs/qP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:16:52.2021 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d559dd77-8540-4b77-8fac-08df544b366f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6796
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

Warn and continue without patching when the VRAM_USAGE v2.2 table is
outside the guest VBIOS image instead of failing VF bring-up.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index a7bd2384abb6..6f7c2bff149a 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -693,10 +693,10 @@ static int sriov_vfmgr_prepare_guest_vbios(struct amdgpu_device *adev,
 	}
 	if (data_offset + sizeof(*fw_usage_v2_2) > adev->bios_size ||
 	    size < sizeof(*fw_usage_v2_2)) {
-		dev_err(adev->dev,
-			"SR-IOV vfmgr: guest vbios VRAM_USAGE v2.2 out of range (off=%u size=%u bios=%u)\n",
-			data_offset, size, adev->bios_size);
-		return -ERANGE;
+		dev_warn(adev->dev,
+			 "SR-IOV vfmgr: guest vbios VRAM_USAGE v2.2 out of range (off=%u size=%u bios=%u), skip patch\n",
+			 data_offset, size, adev->bios_size);
+		return 0;
 	}
 
 	fw_usage_v2_2 = (void *)(image + data_offset);
-- 
2.34.1

