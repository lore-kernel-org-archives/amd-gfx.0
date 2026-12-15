Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273AB606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SM/eoU8n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD45A10E83F;
	Tue, 15 Dec 2026 15:28:38 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013018.outbound.protection.outlook.com
 [40.93.196.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B55F310E8EE
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:28:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KDSt+qJfSQZPtboE0aK7is2I2dvAXwodeT4LuG+K8Rtq55OWHsUotsOFlbQNRoLXaxBcMJeAccU3r/rLnUWoQhQpWZTewFo/gUqS7GDcLR8caoevakB+sbbyGPWgBiUM4g4ANqSnJLE69tF33esbXPKdbvb8ya/FdGbujTJFacjBGkSgnLIp5QI6OZ+zY9yGvl26Tb7n/AaZaQ/29XlpmqFpLR+hESzp4l2RJoHAztmghWkuU1a3/Jin3/jAfcevIP/vKebw8J/AP9rzu7MTSn+XRynFqywOq57pU/XHZs2pvfXKFfhGIS44cHKOxkC9gBpDT/nBekOy1gLFqf8D8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=leXjL6Zs0eMsMoAr7eKSAIj1AzCDfhY9osUJAc8aBBo=;
 b=Mvzk+yl+jf4sUXTXnkWrM1aUqN8dyaAD8225dHT3mF3o1nwOIU2MFcIfNxdgnWVOJ6VhJ6J4DAokjzDAFJgjYRUF0612ppk01YIfCOcuv/uvoYEfsrW4giak66cG8N4FvFH7X0ryM8KBfKntpA5sSTm5rrrth3USgj1PApxn4xkGbPnUgNYh+yhRLmD9hhnqFlYpLWWY4f8fq95O0ug9Ra6C877CjcbDJ4ExZGF8k4UaGW5dGiQQ+0ekBYQMylOHuIV4u91W9/+fgfdtx9YMjlLi6jPGk72KJiRfw+tmi9A0keK96KupJOcnEHS3aRc5Pzsi1sFoh+ZeuseiBBCMQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=leXjL6Zs0eMsMoAr7eKSAIj1AzCDfhY9osUJAc8aBBo=;
 b=SM/eoU8nlqSC/5UhSckyWnrgR63NjyC/lkAVTVH3M6G9XeUFFg0/WLMJLeT/IAxbT3f68yXizBu7peTdEINK0FhWg0k1Fcuh/7Mk6bgAA/itrOwkrPj3MzKkJnwwyTpNhmPQP3HM2zDU4RyTx5jxEosBcsQueM8zfcbjUsVsd/g=
Received: from BL1P223CA0043.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:5b6::9)
 by DS0PR12MB7629.namprd12.prod.outlook.com (2603:10b6:8:13e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 15:28:25 +0000
Received: from BN2PEPF0000A894.namprd04.prod.outlook.com
 (2603:10b6:208:5b6:cafe::7f) by BL1P223CA0043.outlook.office365.com
 (2603:10b6:208:5b6::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:28:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A894.mail.protection.outlook.com (10.167.248.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:28:25 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 09:28:24 -0600
From: Abishek Naathan <anaathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <mario.limonciello@amd.com>,
 <Maharshii.Patel@amd.com>, <christian.koenig@amd.com>, Abishek Naathan
 <anaathan@amd.com>
Subject: [RFC PATCH 3/3] drm/amdgpu: exit s2idle BACO in resume_noirq
Date: Tue, 15 Dec 2026 10:27:49 -0500
Message-ID: <20261215152749.1342-4-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261215152749.1342-1-anaathan@amd.com>
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A894:EE_|DS0PR12MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: 383352b2-27fd-4ff4-6968-08df5ac00fe2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|4143699003|11063799006|56012099006|6133799003|22082099003|18002099003|261021123027099003|261102123227099003|261009223027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: CxWIgc4QqlK6FYtBj/tnoktP9hNveireSmTe4H9ZJu9TARMUN735/krHMc6bjgtSZcScPxzhRpdrl8/wQC4x2KEpL4ZuRdyZ+uk+ELO3T9C8XaOPRXtljpEf0ioi1WvQV2/ecsa8Sx6LFoCev9Qf8P6pC37UvlTa8kZgptYwn/xlKoX2WX8QefUWN0hVXZZWLMg+1IEFOPBaLjSU16NDUeu33s9bnZqrGv8ZSBqARg1v1XlsHdfF4Bd1Cy0rH1is9E1a6aiJYExsxeCmuIyUwsOOPZ7DeM7Wjksm8wwjcBDqbVpOBEbbVbK86lxwwCHKe9U7Y+AMPFrwVm1t16k70mOu5t6a0jW6yWfWWfwVk0x5eoK+EOFbTRq9Vqlu2jGWXghRKAaXG1WvaUgekCj+3b3JnLVFoYy8XZ/c0EtACmMkAJ0yoVtHvQcs9M9dMFVy1tcMRCAt+1NhazrWi4aWsVKKVL7IaVIXDjt6KaC+K3XjhmelVjB6mbToDQvcGw6jA5RkV0AYYDTmS1eGob7LXbGfbjhwswPbGcrjWHvFUuU48ihhYjHvN/oUd0U/WJTp0qpB2pkDS5i4ocan5wh3WODeej79YDluvcAR4C3ZcqcNv9OTE0yUtq7k+6tk/YfkeI6ukD7asgMZt6qm2LpgZUfnvV0Ysp+dpIeTWiIwF8BzfKAY11wJvdwYd0iNVxLrS4sF1rOG9o2MdtKlv14Ifg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(4143699003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6ULOAZ5ZA7YKBQkbOKxaCPpr8XrDwXGR6x4Kr28KEsM9dNauFRBknIZTFDF1RzJTkTN1VrTn4rvRWV4Lofh33t9jeAT2DWAl5vqz5v9jlDfJ6AXZ5qDQZv36eu6V+pSuDlch1MzlprVKjZjIW8V4FMcFXmw5L50C15hlIMQOMTia6B44WyrHdgbpY/u97AT7fn2giV6FTFR6I7YGhGzFuiuLrPpgk6StuxpJPyyv3wryczFc8aOrCMV9qCTuSOcOPHxEXM2crBk2yL5TAv/3CaLqR5gntT4xETvplQL47erT9DFS8monECuGmIwgAFjfVW9V0OYHDfDtM5kx7O/AGR0yBcAnfb16SmCNcDvLXmfhkG164RO4qSN6GkRK7CLgbNcV0WLinmoMnQ/GDhg6A4ZWIH3FsHtPb/qjoe2a1Ca/N5VhgTdm/c491FJzzHzQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:28:25.6184 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 383352b2-27fd-4ff4-6968-08df5ac00fe2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A894.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7629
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDA (audio) function of the GPU restores its PCI state in its
resume_noirq callback, which runs right after the GPU's. With BACO
exited from amdgpu_pmops_resume(), the chip is still in BACO at that
point, the HDA state gets lost and the HDA driver reads all ones on
resume, producing an error:

  snd_hda_intel 0000:0b:00.1: CORB reset timeout#2, CORBRP = 65535

Exiting BACO from a new resume_noirq callback instead. The device link
between the two functions orders it before the HDA function's.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Abishek Naathan <anaathan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d88aa4334..56afb093e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2744,6 +2744,18 @@ static int amdgpu_pmops_suspend_noirq(struct device *dev)
 	return 0;
 }
 
+static int amdgpu_pmops_resume_noirq(struct device *dev)
+{
+	struct drm_device *drm_dev = dev_get_drvdata(dev);
+	struct amdgpu_device *adev = drm_to_adev(drm_dev);
+
+	/* Leave BACO before the HDA function restores its state in resume_noirq */
+	if (!adev->in_s2idle_baco)
+		return 0;
+
+	return amdgpu_device_baco_exit(adev);
+}
+
 static int amdgpu_pmops_resume(struct device *dev)
 {
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
@@ -2751,9 +2763,7 @@ static int amdgpu_pmops_resume(struct device *dev)
 	int r;
 
 	if (adev->in_s2idle_baco) {
-		r = amdgpu_device_baco_exit(adev);
-		if (!r)
-			r = amdgpu_device_resume(drm_dev, true);
+		r = amdgpu_device_resume(drm_dev, true);
 		adev->in_runpm = false;
 		adev->in_s2idle_baco = false;
 		return r;
@@ -3172,6 +3182,7 @@ static const struct dev_pm_ops amdgpu_pm_ops = {
 	.complete = pm_sleep_ptr(amdgpu_pmops_complete),
 	.suspend = pm_sleep_ptr(amdgpu_pmops_suspend),
 	.suspend_noirq = pm_sleep_ptr(amdgpu_pmops_suspend_noirq),
+	.resume_noirq = pm_sleep_ptr(amdgpu_pmops_resume_noirq),
 	.resume = pm_sleep_ptr(amdgpu_pmops_resume),
 	.freeze = pm_sleep_ptr(amdgpu_pmops_freeze),
 	.thaw = pm_sleep_ptr(amdgpu_pmops_thaw),
-- 
2.43.0

