Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6D1606A32A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 14:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X4+Afoo5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D53411227D;
	Wed,  2 Dec 2026 14:56:21 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010053.outbound.protection.outlook.com [52.101.201.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FA7211227D
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 14:56:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nxVmagHJDsW9q9x7UhvEyc0KGggQSBoVQYNlKN7C9uuJ4LIY9/VxSV7OapVIxgI+4TnB/7YfrLHDuSjHcY/mAmyYcOFS0BheQXjRAeTMIHNx+LDIHo9eFpT2pmddEamSG7hxuLRjT48a5ZzzA8/TJ8zxwAPvmlw7OzXvB17/unm7FBGH/YokZLAyDq9TpuQyJXXwt3dvix856gZonRxJRoSC2gYywFlwCyHoyY8zua/aoBLom20lgKUHdCETYfXLTXn5XgvazZaC0sL+6yHWdvijohe643rqUtnS27VSFctIVwxFCZNpcbfR4YxGtFKfa3RHnuBw+Vg80RiRSD16XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=In/THMPZT9Nty4EYrXAIVKLwZKK/8EAmN5Yama8hKXA=;
 b=qMfOQdvq4PTwvXR3m0S2m9fyElqU7koT8mitw31yAWlFU7+TukN26bWrojm1pIiNwwGIB+03nyiWwUtjfTvA2O+AfvQvY6TxBI1ovW/Ot7F2bVjhUi6SYGHK1w7qv6hQTuWLxkVsBOL5LlYQBIMBkWLn3Sx2+xlon25G7gaWXtr9vwbqSLllrBt0oLKDMG/2L8lXjJhb2IvJxiyBnBi2WuKuNiEcyWDuets7QnIja1cDXbF77aKIYrZ1i5QyjkcQ2cBq+h3MknG4V19/jxIQTZ8mMsc77xFlVy/OWjSgsVeTwhnvkNwG5lD/lwsf+w/ag7B0DPvB02S8NtPOJrcl3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=In/THMPZT9Nty4EYrXAIVKLwZKK/8EAmN5Yama8hKXA=;
 b=X4+Afoo5YtAxRDIN8xbjJRkWDCdRor8PHKMrxGRfl76C4IQeGOmQx5K7hTmhxRrQEvPjtH1b97coOhN0e61xQd0jSNwXQuMQxaje2EBw8NtDt2Q3YJXKbIF96OcmHHE89BTwzQZtjWCp+CJHaIo+dVzotkFx4DoEfWhZOJd2s9I=
Received: from BY5PR04CA0019.namprd04.prod.outlook.com (2603:10b6:a03:1d0::29)
 by SA5PPF80B25317E.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8d2) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 14:56:09 +0000
Received: from BY1PEPF0001AE1B.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::98) by BY5PR04CA0019.outlook.office365.com
 (2603:10b6:a03:1d0::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:56:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0001AE1B.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:56:06 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 08:56:02 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 08:56:02 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 08:56:02 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 1/2] drm/amdgpu/gfx13: remove frame cntl
Date: Wed, 2 Dec 2026 09:55:49 -0500
Message-ID: <20261202145550.640607-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1B:EE_|SA5PPF80B25317E:EE_
X-MS-Office365-Filtering-Correlation-Id: 7573c2ea-dc5c-40c1-a20f-08df508464f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: E45ziDrfcost2vk8Ef0fblbAsH54kzHJdEU3x/ZAo/jmVQ1SpX3aXuIijtbutY8AoseIsvxyipzlP91z+RR8VYVKs6dceJTZzr/eJ1LcCVJ2j/Agaj3ZXB0yQUWBko5y8mvCdRrLqWYxkG/WR4xd0GduY6nlXPQOjv1RfZvG/uIl54UYogc4RC1iD1KWCV4jJSA2FF2Qooum7pNnY85sd6h5cFcTzc7r5QJc0fIE/Cek0fRV3YhBUlewqZAC0lGC8Q5H9pIRlL5BcMh4CfpZeKG9ONEvyVT+sw431OdZ4p/lYSBrG57g4H76Eeo4Od4tSa0mbeTLW7rgHRiqxUVZvWHlZriyhCFzlASfCGBQLhOpP+FHm1H8g0rnTgeAoO9Bq8dlu167bJqtusLzovWrvRKZhnVis/HZW2SKT841/9dNIkR4CtTcO/XA5GfL5giSWTXLunbIHtj5DmAFsJlyPXnl0i2Vf72iacsAdOBPLITPcYnfUlzh1nH0qS+k6GZOGZZWooykMZEooGVS4F7hvXm+yFlP0PxjmJFb7wW9znW7ZH18KLlnMsB1P+cy0JuWM9AY3SdTYQd/XecdaIX0wvh+3Cl5FjWalifZ46/zEPXal+r5k+m495Yw8wFRaubqupSm6prIGQF7x9NWFVQtdLz5p4+OK5jUhtamXd7WDNgJCFzvsWpXPBQ3dCwn+G8UI6m5OWxvjryIc4tr46JhyA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: l8BuGgfl5Yzg+ksyWXsB1g8iVgu2eyRwGtM/otx3KfVZSii679BBxaHDoDLb0VnvF7uNqKXMOZT6TnIkO2SfVnM/mfjuaOcmbhtzcZhNGwjW9uAZj8FucUSjNus7Rk15u/5sUE2/q+5tsVxWH5tqBzzRNz4wvvGRrTLc4F/aKxAI66jjA/2a7oYoKGP9sVOOYpsbaO/REcOt7T5xr/fcsB3q3NswYxT+sslZ+6w7+oL4iiw95u6maiY0+ZOVFJshb8hmBJah2R8gX8PF7iah71sGO5vEUqKosii3KkgbfLctrLIl77a6AG4GEA1OL85hSteBzO2x3wtgjnhmYmgARxAI31YFeRXPmYxc8ijFocbPMQwKa09bdAK3t8EtvbbOtxxEV77SMyHBKh0UTPLQGp6rfotFEgO0XvBfZqZ68fOdVVXuKQif2O1VrhJmL0ZP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:56:06.8110 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7573c2ea-dc5c-40c1-a20f-08df508464f1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE1B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF80B25317E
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove emit_frame_cntl function for gfx v13.  TMZ is
only supported via secure queues, not via frames.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index c06fa6b9b2991..456de681b570a 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -268,7 +268,6 @@ static void gfx_v13_0_select_se_sh(struct amdgpu_device *adev, u32 se_num,
 				   u32 sh_num, u32 instance, int xcc_id);
 static u32 gfx_v13_0_get_wgp_active_bitmap_per_sh(struct amdgpu_device *adev);
 
-static void gfx_v13_0_ring_emit_frame_cntl(struct amdgpu_ring *ring, bool start, bool secure);
 static void gfx_v13_0_ring_emit_wreg(struct amdgpu_ring *ring, uint32_t reg,
 				     uint32_t val);
 static int gfx_v13_0_wait_for_rlc_autoload_complete(struct amdgpu_device *adev);
@@ -4650,16 +4649,6 @@ static int gfx_v13_0_ring_preempt_ib(struct amdgpu_ring *ring)
 	return r;
 }
 
-static void gfx_v13_0_ring_emit_frame_cntl(struct amdgpu_ring *ring,
-					   bool start,
-					   bool secure)
-{
-	uint32_t v = secure ? FRAME_TMZ : 0;
-
-	amdgpu_ring_write(ring, PACKET3(PACKET3_FRAME_CONTROL, 0));
-	amdgpu_ring_write(ring, v | FRAME_CMD(start ? 0 : 1));
-}
-
 static void gfx_v13_0_ring_emit_rreg(struct amdgpu_ring *ring, uint32_t reg,
 				     uint32_t reg_val_offs)
 {
@@ -5538,7 +5527,6 @@ static const struct amdgpu_ring_funcs gfx_v13_0_ring_funcs_gfx = {
 	.emit_cntxcntl = gfx_v13_0_ring_emit_cntxcntl,
 	.init_cond_exec = gfx_v13_0_ring_emit_init_cond_exec,
 	.preempt_ib = gfx_v13_0_ring_preempt_ib,
-	.emit_frame_cntl = gfx_v13_0_ring_emit_frame_cntl,
 	.emit_wreg = gfx_v13_0_ring_emit_wreg,
 	.emit_reg_wait = gfx_v13_0_ring_emit_reg_wait,
 	.emit_reg_write_reg_wait = gfx_v13_0_ring_emit_reg_write_reg_wait,
-- 
2.56.1

