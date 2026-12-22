Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA25A606A68E
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 14:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gEoGajLa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58BC610EFF3;
	Tue, 22 Dec 2026 14:29:33 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013000.outbound.protection.outlook.com
 [40.107.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C471610EFF3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:29:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=emYgi7jryzvnNJmqBM/Kzgwro6W6XrNo4jU0eiFXjneRXR6B0y1XXtIbu50Fo56xu/NAJLby8xpErOi0VPChixI5G6yhn51KMN9317L/2u2Wy1bBh5agHChwIBxUZaX5Hd5Sc81f2t1dBDVpbagq8bwj5yNrS8SPlb0IiZ7RsGYXyIhYCugFxuWIiFZQvYk9FWWP+c0FgCQUCUAoU8Fp1Knz8e2GuSlQb65+a9QmSygukA6PNhd25BOgIwlCeaZ/sug8RE4aXofSRNZndlZZ/QK2eEhwXHPaW8DyUQGdSobw4ACCQazyZqRYyCAXbEANFlke6drFNIRXSmSvNYO/TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NWymqCjHl7RcKc5BH8y0lkld4FoweVKeVFNK+UN/54Y=;
 b=CFXZgHp331m8vMQBJe0d5zJ/tGvZYelqmxJmEvCwuzb8228msoOeJHFMXsPCftPNhp/Z/kdMvRpkBz3DxgvAZTOzW3QpmaWlq45/ygTyJBtOixC4G08D0E5TZQK9oVuQcZJLJieijlGaoDih37ll1d79FLqj2307di15C6JJ4S6MOOuXF87tvuwSSaE4RqsE3USbXHmiKbJ7pSNWlDOGZtuHJ8C6Kdq0pvuGbo1u39TbQ0ZKW8ntTMJCzmVF24gsoMhacyDBjFCjBpGbJydJfYLXluwODRoNe9kNsylntTdUnp+Y/do2HIDxtjY0GIrtp64wBnvK5+BysjqN87roYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NWymqCjHl7RcKc5BH8y0lkld4FoweVKeVFNK+UN/54Y=;
 b=gEoGajLaWNc0Jqgqv8Tfj0phdG/uVgS4rM04thI3zrdvgRkgG+dSVBLmPE+dXp8ns60uVXOY8tXxHGb00kJSl122TYKIjNliJWWzlXqsbzCMNf+d03LumdkMxCftd5+dCDWomY5VAyphfYDWI072FpUP8I5B1sSKxpEG5ruQ2BU=
Received: from IA4P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:558::16)
 by BY5PR12MB4260.namprd12.prod.outlook.com (2603:10b6:a03:206::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 14:29:21 +0000
Received: from BN1PEPF0001806E.namprd04.prod.outlook.com
 (2603:10b6:208:558:cafe::3) by IA4P220CA0007.outlook.office365.com
 (2603:10b6:208:558::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 14:29:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN1PEPF0001806E.mail.protection.outlook.com (10.167.245.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 14:29:20 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 08:29:19 -0600
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 22 Dec 2026 08:29:18 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Lijo Lazar
 <lijo.lazar@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <Jesse.Zhang@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v7 1/2] drm/amd/pm: don't wait for the ring fences in
 amdgpu_dpm_compute_clocks()
Date: Tue, 22 Dec 2026 15:28:39 +0100
Message-ID: <20261222142840.18992-2-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
References: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
 <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001806E:EE_|BY5PR12MB4260:EE_
X-MS-Office365-Filtering-Correlation-Id: ebbb50a5-fa2c-4678-4140-08df6037f799
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|56012099006|11063799006|5023799004|4143699003|261009221227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|22082099003|18002099003|261026140227099003|261102123227099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: YYxJrPniwEYU01fS5BWAQHMOrO+i0eqlx33HdeuNeEKGMU2s+faQcbFIZ3wupeBFs6hQMoz6WSvFjM6VtxK0HBNDiNOs7KvuUlZenf4xqfDkTMbCf78UBADGiOs4TbrsKTP3UgSMS7wYNNlwqlaAJtzKEYqKyYPc29hkVp+gzg83hyYa2QxoWpPMzykKyjRc5tNuqY1uZtmxRNVhCZ4oqeeunLRDB0fFZYXG34LlFIfSOXJzWtnS+Xmole7HyrhBZMLodlFrq4CtGIH6ZSdquHtI1Sgz+IL3Hzl6WDgAeLoha6ZqzpjXTdaN0+62pjzqz25gDGv/cOwewa+vswdTLJcI8HcsUsr4qYA2u7jaaLolXJ3ff9MSQidtjaoUdnzZCkGGqfKKhP5S0UGmGV+mdfIks4sckT13dOECg1BQaq+OI4MJ3M/qOw6S9X+nla2j/O1PaboLsTJC/TcnG+NMsYhB0VvkaQ3XHJEb3/loW9eoSKJvVrX4T//Zo8Vg8/5RVIM2bxdAKpB4Y13s1SYGMYM9MCJAdJzKRWjRA+3dO5xIGsoSCqcR1bOlANH8QBZnlPZ/g5iWb2lNfx82YLs9yUg9myuindcBecqbOTk8BHQR8b0PGbV+xOscA712mwQj1Cei5J24X3p/wPW8SZo5wg+m7sZ+gNMkriCk9O493mCQMi5fmCoAV9fu4/754mwQ4H2hvthbdnglix9xf2LN7Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(5023799004)(4143699003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UiEg8mypUvcusl8Ttjgpk23GbaRWDUz2eSs87VWzru9beWYm5yQHszWOnPwF4gdnpTdRGCiQg/Asz85wRC+COChrdDQ3CrgsOEh7bdij2vrMflYDXpeEtctkzDevpo0Eb2VvdFkXzKgUfstdbh1RUeKNvlY98Fduo/V7HNmsxiEsq7nX4QKRnoKs+Ydn26NwvfDGbJGykcvc0kC5ibPGpC6k85WLISxzAKwDHQcX3OO3wkj7uurMjAjUCq+XuIT26E7+85VIX50EwJj6XpV9xKobDl0A6wtTkb6AQnET64dveypA3SP1y86PQsvl9561nrQhQM/MvrD2jGm9iW6/wKeaVfyKIlZsjYOCU183Mz1uFQYn6CJ+FTmDdghVEutnK0Aquc+ANsAQO8Ly3bsr5rccBuF8i/XLVVjni6Ss/PPnL5fTS1I1sjqm6QHRxxWb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:29:20.2962 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ebbb50a5-fa2c-4678-4140-08df6037f799
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001806E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4260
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

[why]
amdgpu_dpm_compute_clocks() waits for the last fence of every ring
without a timeout before it reprograms the clocks. That doesn't keep the
GPU idle while the clocks change, since nothing blocks new submissions
meanwhile. But with a hung ring it blocks its callers, the display
commit and the SI UVD/VCE idle work, which a GPU reset has to wait for
when it suspends those blocks.

[how]
Remove the wait.

Suggested-by: Timur Kristóf <timur.kristof@gmail.com>

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
---
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
index 50ab2b690e7d..35bd3fbc272d 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
@@ -578,7 +578,6 @@ int amdgpu_dpm_set_apu_thermal_limit(struct amdgpu_device *adev, uint32_t limit)
 void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
 {
 	const struct amd_pm_funcs *pp_funcs = adev->powerplay.pp_funcs;
-	int i;
 
 	if (!adev->pm.dpm_enabled)
 		return;
@@ -589,12 +588,6 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
 	if (adev->mode_info.num_crtc)
 		amdgpu_display_bandwidth_update(adev);
 
-	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
-		struct amdgpu_ring *ring = adev->rings[i];
-		if (ring && ring->sched.ready)
-			amdgpu_fence_wait_empty(ring);
-	}
-
 	mutex_lock(&adev->pm.mutex);
 	pp_funcs->pm_compute_clocks(adev->powerplay.pp_handle);
 	mutex_unlock(&adev->pm.mutex);
-- 
2.53.0

