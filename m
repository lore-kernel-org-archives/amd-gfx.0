Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CB1606A326
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jCFioESf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 859B510F1A3;
	Mon,  7 Dec 2026 10:25:29 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011052.outbound.protection.outlook.com [52.101.52.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C7DF10F1B2
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:25:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HRWn/L8CNy8wfvxT/qt80s5I4B5cP1ibxiQipnWp/GgvCZzWGyDlUZKsedE+24RnWvw29EDLOya8f6hzJii7mLGtItp+LV0hUHwo6K1MjDa/7X8EGNTkEaSFAtLdLKrdeNiqrWTHC+CnQ+3xHRmP893fnMgI/lp+7tEKNV4c1jtJqmyh5eHB90NniHSyTZXQoqrr6GhmzU2rM1KuRCNKDXSCU08ym3BeOR96fBDTjqJb1tHf3nWXnupTBNoRSNI0aVzKkm9vphitImpezZNZ0EB7GY7kLP+pRyRc1qsU8P4KgaOGxxjilqO+EQ+j1znvF/xKcHUkTq/WNgjHhs/EHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=brNnDHZaXzKz2c4LaxofENrctYE45jzRgvXMwkwh6Ls=;
 b=AICCbg2XOPLvUgC7u9Dlsp/9r0kRrUszBv5pU8c3vhFZoiyzuusaoVBMuG12D1blepj9HZXHwpK+B0rXwAnc4rlvy+REf452pgyBhqpfGFmRwBkyYrJdsVXakbW6V3mJMRTDUqIZ6Vg4tO6ge9/YuhGv9NDrjOgZfMlq2CurUhL9I8CQ/+crHd4Wr8mgVL/RW5OM+CwKUOQu8hS5CaOtrTtqLs72Mn446FcVpguMqU/dXUyb4pfKpabwycAgSE6kdEV3Z3PiL4tWr9UJtQT4fvKABQEXE/VLuO80LJJ24/lUO1rLEC3Nj6wTTQVF6TWZo7bYulJ0S10nF3lRtCjTTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=brNnDHZaXzKz2c4LaxofENrctYE45jzRgvXMwkwh6Ls=;
 b=jCFioESfUhRhVIZmPLFpyUOg1tuxSGK238MA7zjEwKT5bRWuy81iU2ox3JPAAJAO2SzmabgSBAT+OX34AjgLt/OKPwi0gj0rVJLE/STr2tlnRylouMiwfZ2quWL/3oTKhK9L7qpxU+euRLTrXay19DNThXGlJgxihqYpOE7kQig=
Received: from DS7PR03CA0077.namprd03.prod.outlook.com (2603:10b6:5:3bb::22)
 by SN7PR12MB7909.namprd12.prod.outlook.com (2603:10b6:806:340::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:25:19 +0000
Received: from CH7PEPF00000016.namprd21.prod.outlook.com
 (2603:10b6:5:3bb:cafe::79) by DS7PR03CA0077.outlook.office365.com
 (2603:10b6:5:3bb::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:25:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000016.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:25:18 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:25:18 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:25:17 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:25:16 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 58/69] drm/amd/sriov: allow PF reset-on-init
Date: Mon, 7 Dec 2026 18:25:15 +0800
Message-ID: <18bad061a9dbec0f5e831905663daf3e39e84484.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000016:EE_|SN7PR12MB7909:EE_
X-MS-Office365-Filtering-Correlation-Id: 82d26910-ed91-4240-a29e-08df544c647a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: +jwPaI7RT33Ay1H/YOY6tgHC4F9Bb2CTNzOyICcuELqQh3zT7Di52dQY/32SzxgO//qICUNoc6ZZLvZYNWfCOCvamVWFedV0bFpwkM7J4SJMuBRDG4wjEvyt3AOzffwzqILWpOrczs5BXMnBvGf0dkkyY4nedHhNBwzBGJYMbbjuhklVMu6LAtGJEGtj3N69qBb2hMRdyyC/oDM/Zk2IgV1EsPhU3AgkQdVWXMzY3BLiUiDwKPFZCqm2qVdcMQrZrAM6w9nIu/nbqgcPHK2fnN1zTeDssmlYJ8286xI/X1ElgrgTGqxUp6rNh7WXf/0mV3gEIXxrgPdpO5d2L9uTdaDCBpJduPTit4BICorPWCa9hpMLT1cZErmPrulw7ysfm+mEOXswm3SbOF+lVwLOVWTQv/iaM3gqeaAvbTWq/IaZ/I187qDYKsjBtJn2XaXCCVyC+f8sK5qZATeAgEtCReH82WtOfIGMxmW/wSdOOQ+6cP8PlzUE45U3qkQDH1mFtSEdMBAyTuS8TfxP3pGcrNYlw/GFBY+BvqMO9aIdQTWRyTlpq+7v7gZMBhEcjothtH9k1yLn0KTXanlCc8XP76DcJJ48ZfnDddK+un8ZW7v+PaLL+6BPckDn81BRNMF4eTEYo71rF554/koa5jjrHdfgBb17OjPd5ANO+rRCgPEIdVJ6m4cqoZXlWc7yMMBCyZGgYlyx+VMEImSsjW333w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ahC7hr5H87TKLRW2NFYfrxXIOEu2tNePbl7USPb66TvxCWubqNe+4Zs45uYiT95QspUkKn2XNvncfLWcudec9H83iJBjjsD8l75PZQglLBkSjLvNeOBLFTjlTRbyhtDOpke/3YpgIIafda1KvC72L4oky9uvE2FNN3X4NVkta/qkf/H6ciJWbkTnvPMjpD1tJW6oyxYF8v2mSKhonaTbToxuE+KPbRQYvJWoj/deK6nqy2vwdtwqfY19EZlit2TG1+arA1jDS2CiajogFYIoPUxCtn1liHonk339m9setWmBEqf8eUWe+pvs7pP/mKHuViIo1VSWj4DMP+G11ISI2Peaivac6OmkMRJjbAubyHEeNI/5dQwhZNWp6mQk3kGEvW8g697hErvh7v9y9xCNRyy8JF+fXRKcPzsRQiercf/nZuKSmoOU5NMBlBFZpRGY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:25:18.9349 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82d26910-ed91-4240-a29e-08df544c647a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000016.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7909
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

Let the PF take the reset-on-init path when the ASIC was not shut down
cleanly.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index a40ad908c1eb..2ed4a607eb89 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4221,7 +4221,7 @@ int amdgpu_device_init(struct amdgpu_device *adev,
 	/* check if we need to reset the asic
 	 *  E.g., driver was not cleanly unloaded previously, etc.
 	 */
-	if (!amdgpu_sriov_vf(adev) && !amdgpu_sriov_pf(adev) &&
+	if (!amdgpu_sriov_vf(adev) &&
 	    amdgpu_asic_need_reset_on_init(adev)) {
 		if (adev->gmc.xgmi.num_physical_nodes) {
 			dev_info(adev->dev, "Pending hive reset.\n");
-- 
2.34.1

