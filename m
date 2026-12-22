Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23F2606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a8ui+4vg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F76510EA2C;
	Tue, 22 Dec 2026 09:07:05 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010051.outbound.protection.outlook.com
 [40.93.198.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4A9310EA0B
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:06:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KKdMBNJ/UQWsgKHfv0kQFFI1/BshLfYDQo0Np/Te84Bk5ZV9giF64lTFrQl14l6oGXnvHijf45Un3KTBYYPYiux0mcEeCcs06zHlXFsxrpWCTxn9JiJeGshxw8mULm5NubrCp4rIH1t+DbpJK3hb8k6bQBPTsqeOR1B5K6W4mp0vUXG54ynPTyLUtU2WxN71Rybo+u061axCiXhCleH2giUY9R8213DSaK8AywGJVK9VgmN1SqS0EiqESKX2k1an51qudSssst36W+Hl098hUVYlHB6PxRUz5PNa3i+e22eBj0EqqSXwOwfeZy1ccv+OsXSn7rznzhYheTn/55yMxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/YsSIRrTCBiEYbN93lR7OinmuLjD7ZPTb5NOS1AgKf0=;
 b=o01sDi3zr0ydcriBO2iiVB+qLpknBPaON62qfhA6y316VSBG4W52ETLj5cGRJhDiVC1+UG29ee+nF0BZTVJ9cRoulc188+Z/RKrX/F2KdLA8UHyHO+lseKwcnIadvwEdHtwnvcRt6lK/S7lfGVuaFop8Uyoo6ZjPJZzppf2g7e9kfxny6f2/nO5VxMtrxg1ZJ+8dRFDTv3JqfiI6JtRJgbzttxBV0Ptk+8/qaTq2mvh45tr2ZG78/Y42eozOOBMVwlKUD93k4UGAtKqT+yu85oFEbngCfbv5ZwuLd34voh99ZKXxZJPRKvENia+uKrsNKyIlCoHZpn0+DmqwKslGbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/YsSIRrTCBiEYbN93lR7OinmuLjD7ZPTb5NOS1AgKf0=;
 b=a8ui+4vgxfaXfd3iqmtHzvLIkbf/p5YyTSuvdb5fhAg2Xql21pe6uQCZ0qkzJUpBCpWqUGYapPPPxBvF1kOCPRLqgMTRJO1LKb4tXz2S3AWRxvQ8A0ahl6LipDLRTNamGwUNjLQ5y1csz/RkAm4zNp5u4o1nRs0X2KrPf3hL6cM=
Received: from BL1P221CA0026.NAMP221.PROD.OUTLOOK.COM (2603:10b6:208:2c5::27)
 by SA3PR12MB7781.namprd12.prod.outlook.com (2603:10b6:806:31a::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 09:06:55 +0000
Received: from BN3PEPF00022BC0.namprd04.prod.outlook.com
 (2603:10b6:208:2c5:cafe::a0) by BL1P221CA0026.outlook.office365.com
 (2603:10b6:208:2c5::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 09:06:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BC0.mail.protection.outlook.com (10.167.248.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 09:06:54 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:54 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:52 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 10/11] drm/amdgpu/gfx12: enable the gfx engine soft reset
Date: Tue, 22 Dec 2026 17:05:38 +0800
Message-ID: <20261222090629.653594-10-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222090629.653594-1-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC0:EE_|SA3PR12MB7781:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b277d20-b9b6-47a9-e1a5-08df600aecc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|22082099003|18002099003|10067099003|261009223027099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Qm/tOn0wwSZeJ5jISTCCtI9JIAMzqkbbhix9HZSR4U6hIjwA+q1rI5kfbYvf1QXMEXh12PAn8as6iRKCbfLqRDkB7+ABksUPkpjCRqg7vIoEPDYaFYLDRq7wTUYYCixZdktn4b4RPsoaujT0lMCUCn3kqEAzsqdKCbLYufV++2ognOSYItt01ibG5LkzFYKJaeCMcLO5B5vsQwBB3OQNxPqZW3y15aoGUVm4T1L05f95RtJm0e0jD5d7jlyy89oOq6DRpZBSDMuihgZcXK/diVCA5fzwyopQZwPQp1OGF5ShbxulO1EeUDN7qEXqjPbPRftOF/oEKH4++8P+Wjpv9KO2y+x+2yDTVsgD0F5j+sAXOHyGFQe6O77bmZxyKlBz6Cad/MM5q7qT8xuhNInjxBtef7sIb0XyTu/k8DA+5Y79M1YycHtYews2R72SvxnEzcpmC52T+AdYHbizvZl9nUS4fb3NOz+E4l4GL2kCHl0VxsDgmred0i5KwJN2qOgaoNhUgIdVw6j5VnC2kOGuCoQcy8MUHlRt6ZIjvSQFbgAps71rJiiG+zG6zm3kbbZCLU0yN3liPeG2oFYveCRMvu3yCWh2KL5l882ShnGGXx92yJBfWpdHpj01yYsYUynlEG07E7sgaFS1FhRnoeh1znksgIciwtVOI2wr6UOCz2Hrb2ZeWhobdZwC9Qs/iJUYENbdqOde5nQNFQfNJR8Z4w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qgYgULYtjFZjJmxi6p+mff90Z5AZcwKiL2DlcV1meovtfYHA30iPaG79LeSMdpWAr5ts+Dj9kw3IO/TW/u5x2KxCi1ERs1vt7xe9wPaPqoqg0E4jhJh5aN0IJJ+dy7HmqlQTx7z2KdiXNzARaKRy2AjJubJqGyYEh3q0Ed1HwVlP47E1I+moaoBOLuNdWo3i5O4fjEGoSNeJ4FSvvVRW05ZBU2vrl8/kBiIR4G7t4jVLJ/Rru/9Qeyl/qD3qFR93x7ljrWFm/SYR9hRNnMLbgfn8sCjrd21lURXkOyN3SVSeAc1ufb3wasxIN4i+Vocd9u88LCA9ftqk5xV/4dCiRrUpn+njwqZrdPMksr7ko7/XH8LOCIA9ni3CDYo6RnC/6eXzORXOswBfAYo3Kwk9Lbm81tCKCVad6V70GxUMMebmF+z5yal7daYkfAdn/Bk9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:54.8035 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b277d20-b9b6-47a9-e1a5-08df600aecc8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7781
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index d6b39d3085ff..70c8340a40cb 100644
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

