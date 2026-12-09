Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EF9606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wE5uqMO7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F8CE11259B;
	Wed,  9 Dec 2026 19:10:05 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013047.outbound.protection.outlook.com
 [40.93.201.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D52C1125A7
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ab/QhGBsgBc+KynF+6bq1sIXQVGMgNLJw6YFfKfrbd9Cj309Osj0m6jxR8HLELDa1D7OzH0ZBgKUO3spt5eweJehC3LpNg/b/9VBja0hiphn/AtY0X87hK4dPxMNj2P/GpyYV2OTHVMC0UcJ6QMHgoMT9zNkeybLrQu3QqvTHK9lopiP1lP+ywWa/J4kkRD+HoSNZMmmUq/YWKTOLXX4UyDEVRtO7wRGFoBFhy/7gudQ4UjOvURPYcCkvERBwzSLH2BGNRjgfJNMTfUYEEom2cVP559oaVQqM/0WRofCpHlkP2FIozvH69YIiPZ90gemx1KsLO+JcYEQlLOPudQVPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2kjMkIAuQCSffQv3+UBiYDzwxaOCEtPxEBO5Ejgwvyc=;
 b=RD+M2pSSgMTtl6X+LKJvRkR9ImIuwptTuW6JAGZDL5gfG7H1pc6JRf4lPS7iWpakGqWgCcS2/05XYKU2MA9nd49EnRsfPssXGOvy0cnYXyV0Ixt00PvOeuEaZz/IO1V2uEU1YOPgoRGC6bH2JvIVihf5DoeV9h4IWVB1GcOxGs0BxxGh98VWSgOXsanHn4If7FDQOcJhBWT1JxRq2pcyQRLWxnvDphvfXAJqhubgTg6m0bhYG0R3wnVMNMRlWYotMJX3NhCEUySAhMkat21+9BhqSyKU5aVZfmLDY+bnMIigQutg7bAVhaO5gFHMiqwjonwad2xHAiYkdvCml7f0qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2kjMkIAuQCSffQv3+UBiYDzwxaOCEtPxEBO5Ejgwvyc=;
 b=wE5uqMO7YfVmSbe9sHJuB8sCU0e2WqQn7HzgKWRzMwRl8UZwGF2UFQDu/VWk3lZ61hYT7kRrTJ0GhjzQSRG8snEfwZfNE+abCmdflYeKusQPzJbQXt7RnSEoINcHbUnHcs6w/wySwBWrxKaWR0hM/EXV2zUYwxPpELJODu1nIAg=
Received: from BYAPR05CA0052.namprd05.prod.outlook.com (2603:10b6:a03:c0::48)
 by DS2PR12MB432622.namprd12.prod.outlook.com (2603:10b6:8:70b::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:09:50 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::27) by BYAPR05CA0052.outlook.office365.com
 (2603:10b6:a03:c0::48) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:09:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:49 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:39 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:38 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:33 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 31/52] drm/amd/display: Keep the freesync mode vtotal
 difference signed
Date: Wed, 9 Dec 2026 14:04:19 -0500
Message-ID: <20261209190716.1867917-32-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|DS2PR12MB432622:EE_
X-MS-Office365-Filtering-Correlation-Id: 9261246f-2b8a-40f1-ee40-08df5627ff89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|11063799006|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: WreUC+Q4a8qtqg/01v3ccfV6iFP6/a9JwRtRQBoPrGrGCteGMFIiYsrfDlNos3hmr0AaLOrktpd4kUPrybPbtkglcJS0OZ/pXNNCPEZ2ZZapBIR/LcWV8l2jCjY7dFb9Vjssw4MtFt66TnKF1j3yJVFPLAr4+DL5caKw+TJpfemoenuWUe+aOjYN7KiN4UhNsy8qfz/k4dt1ctb243jlaQzsYbu3SyVh8JPrCPcuAOaXn+C9KMVGJ5BeXyAA1dqFwD7PR0nGRYK11VtP7bTwydOg2M75rW8XMlz450gUSUDX8DMfD2JfXCefeH3gOK/Wp/ZL18mKmLoQDyYegPmZuLH0hTEtT6/E/IQcXPf3lBKNyn6K/ZGQINspufuWSpwjKSN4DCI0uB0xfLOkyVKVOuNAF6No26RwGOywBoc4Ab44ZqlBs3JxljE59eANVD4Iw3/lTxWqWWPQ0vuBFTyqtNpBtMqqEidl/SJxbH08MnwoWHY6YIPvxewQDLg1I55rdBwK57X1/YmTuqcp3EXfeUfHjdwtux2uk7CxcouEOjhh6f8SJWmVCd+u+JMnrwNqwckxRjaVhFnGAQ1WifqcmPdy/pfshY5ZY1maAoqjdtIvM8d6ntX/nHc+7UX7WF6m1jKOr2OIMRgIcv5kG/dcspfdBWLr1szA9Mt7BRMpOh4CdeNBnM2Qru0FkMCgo32gQROJqqcviWtZsz9HSVf/1w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ucIvprDRpZPY0aP1zyTx8z7MvKF79OxZk2QE3bInbZK9nmyXlvKlRiQv/BnPqk5GVTyDNhXxSeTw1CaDH9bqs+l5w3P7K8JH8sY9bqXizcevGxZuwzlCySrVFgQlQQx5PdgLAo3pIDgtMNUZn/Jd7c1gJRWaZXAEkHn4jRhihJW8gcV2QlxFiHZHR2CVl0V3uKsO2PmzY3S3oMbEqxAd8lqu+lssQOsU4Pzf0JkNg3eHYOtH9to5rkJ5XOj+buIj4G9ed9woE2KPbGqxxJuzSP/YVqgjnwmDbEad29GhzO4aWCHwC3fsujuJsNPS4l9rBopv0nnqvl4wsTW6pdk7hodqqHhgZTWI8nWs+PL7RMs3krg47VElaVMdp472nDxQ01JIKncZQqdiaHlhjirzOupQImmShodcqDsn4CgnizvdJa/l9F+TzpBU25ozJ3YN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:49.9744 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9261246f-2b8a-40f1-ee40-08df5627ff89
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB432622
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
add_fs_modes() computes target_vtotal - m->vtotal in u64. target_vtotal
can be below vtotal, since drm_mode_vrefresh() rounds and doubles the
rate for interlaced modes. When the difference exceeds vsync_start or
vsync_end, the illegal-mode checks wrap past their bound and accept the
mode. The new timings are also u16, so a target_vtotal above U16_MAX is
truncated.

[how]
Skip a rate whose target_vtotal does not fit u16, and compute the
difference and the checks as int. Every mode generated before with
valid timings is unchanged.

Found by CodeQL (CERT-C INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c    | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 6d04d7de5d0c..203e98af8990 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3122,7 +3122,8 @@ STATIC_IFN_KUNIT uint add_fs_modes(struct amdgpu_dm_connector *aconnector)
 		return 0;
 
 	for (i = 0; i < ARRAY_SIZE(common_rates); i++) {
-		u64 target_vtotal, target_vtotal_diff;
+		u64 target_vtotal;
+		int target_vtotal_diff;
 		u64 num, den;
 
 		if (drm_mode_vrefresh(m) * 1000 < common_rates[i])
@@ -3135,7 +3136,9 @@ STATIC_IFN_KUNIT uint add_fs_modes(struct amdgpu_dm_connector *aconnector)
 		num = (unsigned long long)m->clock * 1000 * 1000;
 		den = common_rates[i] * (unsigned long long)m->htotal;
 		target_vtotal = div_u64(num, den);
-		target_vtotal_diff = target_vtotal - m->vtotal;
+		if (target_vtotal > U16_MAX)
+			continue;
+		target_vtotal_diff = (int)target_vtotal - m->vtotal;
 
 		/* Check for illegal modes */
 		if (m->vsync_start + target_vtotal_diff < m->vdisplay ||
-- 
2.43.0

