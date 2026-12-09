Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA43C606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QmMUabqY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43041112598;
	Wed,  9 Dec 2026 19:09:23 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013015.outbound.protection.outlook.com
 [40.93.196.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4393C112599
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L10ZMJICQj/K4ucX9zpOGiZhIhQ+VCb0BORMRbuYviS1yYv6LeA7vylA5cERKQf7Snn1i2JbR+dHC/vikJROxDdD4GIsrR56TkusoaBVurN9TWLFxtRYWXq6/U9+R3pcVMtgmWCfGVK6b/IgOBPwQ/4kOyFyp1dZwCCNiwQNeF5C31QaCcTZuuiyrFXnk3+YZa8o+ezFTeDZndCv1s9aMqT86WfkdHtjqTfv/LIJNItTywbUMAuzNdrVWQFlQM5BZgd2Y6Gw6DCNTziBDR+mmIAVwpO27HJpbJoG5GHYoKGDAeQ6TqnJItQSnfed5lwg1bt8mWuWt/P4kgc1ESLH5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oB6m86X1v7OaxSgJe6Ori4EYj5la3iUaDlnzLDzypc0=;
 b=kdPmljcBbSMx9r0EKrSGdm1gjd0EpvFwbBY3EIEKAHV8TsnFbV/DW1TIXodjNLJ2nH0i6Am3D+ds5TuDnsSa2rJM46n0lYkVLZz+zNow++rMfvpmAKb/YQsd5Zs7ilhVKKp4+NbFzSAXg5oQWo+DdPDAKNRIRbo1+C5GAd60VDHJhFSvFky7Dr9lj1nEte6cWMqQ5y0eM5S3u8hOljU+mLbhkZywKgtalT9bDKDWR71r4lHb+6mHWduVIJsOQ87rqeQhi9/PS/iAsdvY9L51m5BZixVpWUg1Lgh7CX7iWwcgQFV5PRQ7YZHmoyyyVmwzoX+Zwq0hrAZKNJyRY3hdZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oB6m86X1v7OaxSgJe6Ori4EYj5la3iUaDlnzLDzypc0=;
 b=QmMUabqYLCbOq1Pa5dbKimLbz0Y/J7R14cpEIEZpGj4FpBcuKezayGKm6VDFo84cSHAL39mZ9Lh/qdGzBY7OOhx4fYk0ec+mNxQJTlMCES1Dxy7h+qumwyGWJe9KYiaBE7xeincFgWStJGUzF2qZZpjjKcoL1fTcF+dLyLttPn8=
Received: from MW4PR04CA0157.namprd04.prod.outlook.com (2603:10b6:303:85::12)
 by DM4PR12MB6541.namprd12.prod.outlook.com (2603:10b6:8:88::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 19:09:05 +0000
Received: from SJ5PEPF000001E8.namprd05.prod.outlook.com
 (2603:10b6:303:85:cafe::8b) by MW4PR04CA0157.outlook.office365.com
 (2603:10b6:303:85::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001E8.mail.protection.outlook.com (10.167.242.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:01 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:00 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:55 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 14/52] drm/amd/display: Give an unallocated MST payload no old
 time slots
Date: Wed, 9 Dec 2026 14:04:02 -0500
Message-ID: <20261209190716.1867917-15-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E8:EE_|DM4PR12MB6541:EE_
X-MS-Office365-Filtering-Correlation-Id: 6709112e-c78e-4a9c-6e20-08df5627e2c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|36860700016|82310400026|18002099003|22082099003|56012099006|261009223027099003|11063799006|10067099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: owkN6lFHdRhGLUw7JuKnQd32ybhH/sbvaJo7pwp0ZSXeywcL+LGgrn6sYAdOEI0jql9cbZR6xld7YaPh/HPE1RbTGmgfZrB49SLHWD6xSLX6IVS4hZp1gm87WoTpWWDQ8gt6WApf+fbe/XQKaPgpjpSUPD2tMDGeAqJNQuYNBFPPxahdom4/2dKelpKVY7Zn3Vj2WoPha7lDc7hQbsj890Nzk36sHo5pzhz4peDF7VHMFxMIaWiRMLxcQZ4mffadbBr9xDeh+oFRK18qiCQUK/qjN2sGV8kJw2GFikFMmi99om2cyyQywaifz0BDRJ6RcD3prPSLh9GG6XezMeSdETpOzoVjf1Rjsup1CfDXEnDi6+KHj2zFG/EScKMC/9jR8BIIOwCHf14uEdUXGl/G50HIZxZEgg+dSbREnQ8ImZ7PMb2A61L7OIR6GQEAC/zfiRLg01x8WESV2Px3CF5XU/mN8E9UPRQlG/hoylcOy1i7CQ2+u087mExMAlBQW1UFstx+Hfexl65kaZ7yoJ1CQm8+unEIU5dad9FajBUapJISBLYlHJy/jO3eZr3fVuxcYrkCzRh06ylDaV0DzaRdnuQRgKNzl2sghTQec02eghsg1xh7V/eLUMNOLbYvV+QLfy2+wmGf5Jqhqw/lykmUeGN6uSFZa2V8uij8S4ApZasKp3JUTFB5tal1owfM2llQh/0cWrZkP9kEMobbpi4slA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(18002099003)(22082099003)(56012099006)(261009223027099003)(11063799006)(10067099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VfR3J7IgReIuzImCgozSlWzELeZYe1QtrGPc7eFWaavFPMx0YWdmofQh1WW1BHDKbcx/GzPbyreyOiLxMK/KsK7f9Epq3xSJ9HI6F3bwzd95A/uRH3iDA3AVaA6Lyxv8+vOQeCDatFxiAyHml965KPuoLCOJAuLB+2fGvmuW0eJFcG33d2lMRoyScHGJ9QjxlkjGvBgD3Ro53G1Ch+Tn5+qa3EMd0vSUIRI95Bb9kBGfp7+7KbV6QbJbN8N3wFPlFKTDZy4ei3HXPG0ht2Evb5m29K3A+0CIKvq3X2Buf1FPie/TExblksJGvbmENlj0mjElJTkZvZXV3dLfnny1yhKMJYoxpxYRUhDkg488gYt6tlqMLkLq5AZ3WKlz8KOGv9W6Dk2H67/Rhh/VqO7KaKBeKxw8wO6rsK8KVhnIYqBZ1wYnsmbIsNuYTvSIG7Kq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:01.7300 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6709112e-c78e-4a9c-6e20-08df5627e2c2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6541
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
dm_helpers_construct_old_payload() stores the payload start slot in a
u8. A payload that was never added still has vc_start_slot == -1,
which becomes 255, so the rebuilt time_slots wraps to
next_start_slot + 1. drm_dp_remove_payload_part2() then subtracts that
from mgr->next_start_slot and from every other payload's start slot,
corrupting the slot accounting. This happens when a stream whose
payload was never added is removed.

[how]
Give such a payload zero time slots and zero PBN. Payloads with a
valid start slot are unchanged.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 0863628c9d67..6feea1af74b8 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -375,6 +375,12 @@ STATIC_IFN_KUNIT void dm_helpers_construct_old_payload(
 
 	*old_payload = *new_payload;
 
+	if (new_payload->vc_start_slot < 0) {
+		old_payload->time_slots = 0;
+		old_payload->pbn = 0;
+		return;
+	}
+
 	/* Set correct time_slots/PBN of old payload.
 	 * other fields (delete & dsc_enabled) in
 	 * struct drm_dp_mst_atomic_payload are don't care fields
-- 
2.43.0

