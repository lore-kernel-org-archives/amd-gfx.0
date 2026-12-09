Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27890606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pEa5H7my
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAF811125BB;
	Wed,  9 Dec 2026 19:10:46 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011055.outbound.protection.outlook.com
 [40.93.194.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F6AC1125C0
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OjzhG3QcXeh9RObv6VZRH3FnzSCydfiaUZJclYjhhFl0Zm/myUlRk2Cp5SsrstvznTyFDQrQBGrMT+o/SDREpGqRfdR3SxAIZ6Kgfp7zcgVesw+ENvE6OqyDy+A3w8SyMuVM3L2N7o0OwXgCASQeM2Pn+Afkb85Pci7qoVW/Bd1cmMGiw9UKhqSGZWXwp9hHQO3AN7cYEUkpLAFoCXwEf9CAIey+9pqwT0Eo85um6yN5NHg7173FimL7/nQNNIKNdu+nQtBrpZL9AgaxYdYbvsVfqWHkvhmncMBHjRjKDkEtKcXp5SAzpWZuZ2UfDNcOHXz65LTzT5VQKN7EMOkHuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xxb25Vxhw8RGL7MDRk1HfJAmEc/l+7Lk27cxsa7XGYs=;
 b=Y59MBCCk61zrDKMj18j+rqBPt3pvguQX3D+xkGXmPt5bP3vl9QjeUo4IAqEW1QtJfsDWSlnsER/kYUcXN910MGB1iT5UbQOuZvWmY/U4AZriDXEZVqRjwS2rIFgxLKxDXMMjtis+cfzPkmcXXGrkE4LXjeQRzGSyQRTtBdkVnLTAZvlzPeON3SvriIkC/qTIOTWv3lNdJOAOV5Tv2A2bETh3kHt6UuXQ1QS80vgIv8emdJEF7mDVyg8xHzL68EQk7PF5WYMkTgVNI0AE5yRkpNPVhT8zFJLxXT9tK5fPOOwQTDuUaUh6dae3kQlG/bWAMnI8pZ4GWJ8WDKUyCpQSZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xxb25Vxhw8RGL7MDRk1HfJAmEc/l+7Lk27cxsa7XGYs=;
 b=pEa5H7myVnG7A45ZYjiPnYP/Ub+/WL75lJyoZHv6rH8jrL+wRWdCKmCM0pkfShjM7ky5QUK73o0oSQLyFqrldzKi60hi4BVDlbMYwuSl0OPj7ANFTuSWlhZO2tmYfV/bsVDYp1lUQPP7UD99IxX2ffxghwgrnWqdAAoGYnjcQbc=
Received: from BY3PR10CA0002.namprd10.prod.outlook.com (2603:10b6:a03:255::7)
 by DS7PR12MB5862.namprd12.prod.outlook.com (2603:10b6:8:79::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 19:10:31 +0000
Received: from SJ5PEPF000001EB.namprd05.prod.outlook.com
 (2603:10b6:a03:255:cafe::2) by BY3PR10CA0002.outlook.office365.com
 (2603:10b6:a03:255::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 19:10:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EB.mail.protection.outlook.com (10.167.242.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:30 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:24 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:19 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 39/52] drm/amd/display: Compute the refresh rate in 64 bits in
 set_master_stream
Date: Wed, 9 Dec 2026 14:04:27 -0500
Message-ID: <20261209190716.1867917-40-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EB:EE_|DS7PR12MB5862:EE_
X-MS-Office365-Filtering-Correlation-Id: b5d4ed27-239a-4efa-c450-08df562817da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261102130727099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: lyqkxOMze1HjqWmkr5ErXKxY3NaZYo3oT6KfKeohU5CfoUl3I0Anx22+63wHjavQ5Tkmo2pL0NN4bTV28q+T/yawoIUptGuJXJVUCF0iW9NCgIFCd3WScl0a+egs2bktwDbLmMEcc75dZ/gYFiPenQQEdkPHfQwaQwZ0nL8XMKO9lKlB3KMVzzctKeXQ7mSuaHkF4/eqn6twG/qL5ZrAu3yng2CWsZjnVjAfWAnUikuBYLFEIw/3RXGTUvzjfQslqdkPTkHgdwdCHZuTxSRvh2T5gRybLh/Gz0H26ZCfifhwLyQD0dxY25JCKAHf7zalSvUqvbta4/yzkhRPZAMeYdgbP0RvCYEbXIefl4lMkfTMD4BTMtGGSi3MdU8IqwdhVLHCfLLPXVDzsWCgAR1MiLFzdjB63jE77imrynUaPeYfmng/nVVwyDQ8f1OuTiX9qLQxtLY+0hrKlhfRYeCgyV4ForT42Zl4QOShgNoqlohwgvYR2tD80RJncYc3HWslVGTOO126pxEByXzA5gXTX/tp7PfF0lHA27NJy7OwkHbKuD/0KwD4wvc/1ugH9fhEvVUHbcvC9BG2J17UnhKwuOhvQXrRXzG3H+mprhFxudM5y9uldax3DImy2eGEt/0D2DcV5oBbkdNA+MtjCEIMxZ0KTP6D9KXtvf+v1qKnHYyzg8NtNFAqLxXR5e7NJdusfw6vZWLT9pQLAZRopWJjbg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102130727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AIOGWjlpysdBc1kByU04jDp8CXHSK21oQYraAz+VsrHaQ3HE2HBX/naS82BIPSjLmro9y8ZfM6t4pCpQqJ94miAmArkuuQj8CAKrl3r6NfX3CiIm2sFTcTvIrRXHia1QP8A53gAiJ2eRKT6ycmC/M9ZoN70NkgzhtFh13frRL63Ft+Odrro02MvXZtLDo682rqe+DasZl/H0oA2kc5+8M6CdsQYb5VBkjcZwploegh/uYEyZbcykklDWY4RpkxPPcmqTqJIrTIM+qUuvjvJLEj5MflA5AzTbw+VxdhVZzkp1RbQkatQF2/XeVjuEx6oFAPiYYryCECz1muFxoHBUYsKwPdkRK6gP/zjKO6Mg3ULaewp4DrR3adR4L1Lg0vvNb7PP3JajNF3Lx/wP3S4n88ArtyryJFg7hvkfPvXhnU8Qnx7OPkiwVyk6b5Zk9YbS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:30.8034 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5d4ed27-239a-4efa-c450-08df562817da
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5862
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
set_master_stream() computes pix_clk_100hz * 100 in u32, which wraps
for a pixel clock above about 4.29 GHz and ranks the streams by a wrong
refresh rate.

[how]
Multiply in u64, divide with div64_u64() and keep the rates in u64.

Found by CodeQL (CERT-C INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index f3fe64288312..83eb5a7a15c6 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -5401,14 +5401,16 @@ EXPORT_IF_KUNIT(set_multisync_trigger_params);
 STATIC_IFN_KUNIT void set_master_stream(struct dc_stream_state *stream_set[],
 					int stream_count)
 {
-	int j, highest_rfr = 0, master_stream = 0;
+	int j, master_stream = 0;
+	u64 highest_rfr = 0;
 
 	for (j = 0;  j < stream_count; j++) {
 		if (stream_set[j] && stream_set[j]->triggered_crtc_reset.enabled) {
-			int refresh_rate = 0;
+			u64 refresh_rate;
 
-			refresh_rate = (stream_set[j]->timing.pix_clk_100hz*100)/
-				(stream_set[j]->timing.h_total*stream_set[j]->timing.v_total);
+			refresh_rate = div64_u64((u64)stream_set[j]->timing.pix_clk_100hz * 100,
+						 (u64)stream_set[j]->timing.h_total *
+						 stream_set[j]->timing.v_total);
 			if (refresh_rate > highest_rfr) {
 				highest_rfr = refresh_rate;
 				master_stream = j;
-- 
2.43.0

