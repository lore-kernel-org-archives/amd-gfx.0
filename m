Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ED2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ahxfB+8s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 346441122B7;
	Tue, 15 Dec 2026 21:16:22 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013066.outbound.protection.outlook.com
 [40.93.196.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9723D1122B7
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:16:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I4DGwCt4hTKWbQuzwyhLCKFHpid+lRRaptMggLMrWi/rsUbsIrrVdihNHAc0szB28CgPB9wkGCUw8xNksnED297TR1lUQUaNla14OANKsWHvkLlxBztyiY3Bf62GG67YFI7VzK4CUNnkndAEgSuEXtPQoUSebOfoYrcXuyZ5Iihr5ByYwbw6ieQr3w+6m3zYJq5Bc0ngPNR8sDGxUsYN4jrXdmny9s6gzdaMlRh7DotmIB0Du9obHdyZ0YASKYYwsMzXCf65vq+SS3bmDotOCVGCbuTDajITENArfl6yTOshLe4x/7UlhgjtTSfWdXkxzBEce1nG4biR9XubkrEVpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tVxuBOy9wMk6uQtgAE8WlKAvsSoUtqox4MiDB1iF6CQ=;
 b=KRNj/ZZ/8/+BYyUHn496uTHpUaI2EjvSbYQ08s0TPLQ0aUx0cyX4eiIVGZao/8nqFXUfmH7+Rn8KHkd40wb7tk8xMdQfSAtg+yCh+aiw3kAOjjkzL+vevci22s9GFO95oUmkX6jgigY5AHlFftPn46+c2hTU+Ou/XgzfGn43JTZOfYaR3IVZxlCCgTLVesIj9fydynCdjWv7xlZPtjNyBiBeg6L+dmRjyEPQeBX1iaJhfGeZieprtgy1rhHcnjgay6B1OO2IoCVDU1mPAHnGp1CT7EHb+v4t7XLbTfhiABc5aKiizqkqj/pE4z1nZsXLv5gD2NsdE8vgUP2Z2CfhHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tVxuBOy9wMk6uQtgAE8WlKAvsSoUtqox4MiDB1iF6CQ=;
 b=ahxfB+8s+aiZqANxCJV0f8v9MLH8zvse+Z54zbbtvKY42HpWQqSAAGFfe/pqIT9WMpM2BGWp+MbRlzhJh9umTx8sPr4uXUDCUi5BIDhtndU1xasjLc8KZLEV5kvteKv3kVqUMC36z7DptAzmyLQz0qmda/BM4ZoGTUElvj9scTA=
Received: from CY5PR22CA0097.namprd22.prod.outlook.com (2603:10b6:930:65::22)
 by CY3PR12MB9702.namprd12.prod.outlook.com (2603:10b6:930:103::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:16:11 +0000
Received: from DS2PEPF00006E22.namprd05.prod.outlook.com
 (2603:10b6:930:65:cafe::54) by CY5PR22CA0097.outlook.office365.com
 (2603:10b6:930:65::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:16:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E22.mail.protection.outlook.com (10.167.23.215) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:16:11 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:16:09 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Wenjing Liu <wenjing.liu@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>
Subject: [PATCH 05/29] drm/amd/display: Disable temporary DCN60 UTM overrides
Date: Tue, 15 Dec 2026 16:14:58 -0500
Message-ID: <840d24557ac291001e62980ad5d50fbad289ee04.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E22:EE_|CY3PR12MB9702:EE_
X-MS-Office365-Filtering-Correlation-Id: bf1d84d2-38d3-47d2-1cc2-08df5af0a4de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261028144727099003|261102123227099003|261022075727099003|261021123027099003|261026140227099003|261022113327099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: FNnj/2j+N5Xxsl2u5BEI8MINY3S3iIfI2TrAHarXXLJ4ElnTyKMnCOXApDbK687VmZYy+hnovx3DIVkcnWh5xgfmg300tMaT7s1f1uF9mf1JHEJYD8uklSTfS/59AD59xfHxz8RvQUAH2EoBlj6gU1yDnoUrgllyV0OA7H/V3ZEUVwy9lM4Wv9bi4mMHu2kavftWY3or/JckTUpg6R3S3AbBoyJGxaz+xszmuEiVoEK1eF8DxEGwueITMpzzSQ+vlRGhfBcgsoDhpBsjN4P/yFto2Jzxl8HV+lBKO6UquRnriCZk9zVe13FOcJiZHiKDxFZRuSp1/5+c5kaMZg7SA1nWuKiAUedt6c0id3ABhJv3UA/emtZ1W8vk/aLZSNQg71Lm9x/9J+0EOI7SFwDuEd4Y2iOUHLOFooFgiyvGnR3wTHKQb4fGgT2WQsjLf9i141C0DIXH5V4psNIfhGZTz6yjXkK8G1hH9fMmBolU+E1HqDgbOwlvqrllYk8HxnmtfyZa7+dNC9OWa/BD/lEHO9ecWwZiZ71NU4b/jTcgKm1pYwwjqfKMOvzuOgw6O6xCXuvVZxjp8RE623fSnBWO4q0/LndtKaFxKHbCI4qfru6Ge/eXlV0TUJTZfE7UzQkFw7eJnw2rldUNoJ6KHpqPZOpdxDSmJRnY8C94V1/N/SEy+3yxMpS8oceCF/3GkeMIdO6fEtWliJrApJCgoGAbfg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1yNZ4gxE2oS0Ae0AWCIKl9wKSNq5J8MkfEncKgOL28yBKFJaiu65eJjXZVK/x8wkd6fEFENTi1vxvFK5W/POErYTkrwyfLelcBmQmUh8OoCLtcoinvho6sFcV9oKcgETFExG34h0XljZ3DSCurcvtHmbBKPn5Nz0NdqSLfF+obKLhzRFW4PD80kbWNh88vtPeQ0OvTJrFpu4dcFhYvnl/0/iCP7U7l7UEfxa3oFFHe5wTDSpwMvEU/npoqdZw6cKZ/QguW15RU9NxX5WFtOPAWQQ/ywc5WvPZvk75P+ARp8Vq9XCrTXekNgCxxNNC3Lk0elKW5bPxsbmhGzYbqh5Ty2Y8z1t5n0Bg9EhrFvFMROt4tV44QJ50lu6KWT13Rx+o7VguNw2ZETziyxUNRDOTmw71hFfVDzJd70PP9BQTDJ+V1+Iwc+NEjf87wsqQvIQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:16:11.2985 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf1d84d2-38d3-47d2-1cc2-08df5af0a4de
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E22.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9702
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

From: Wenjing Liu <wenjing.liu@amd.com>

[Why]
The SMU now supplies the UTM table through the DAL init interface.

[How]
Disable the temporary override and preserve the firmware-provided
UTM table and memory-channel configuration.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c
index 4b73dd8b5382..1d978ca9dfc5 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c
@@ -120,8 +120,8 @@ static const struct clk_mgr_mask clk_mgr_mask_dcn60 = {
 #define TO_DCN60_CLK_MGR(clk_mgr)\
 	container_of(clk_mgr, struct dcn60_clk_mgr, base)
 
-/* Temporary UTM override used to unblock DCN6 testing. */
-static bool dcn60_should_apply_temp_utm_override = true;
+/* Use the SMU-provided UTM table by default. */
+static bool dcn60_should_apply_temp_utm_override;
 
 static bool dcn60_is_ppclk_dpm_enabled(struct clk_mgr_internal *clk_mgr, PPCLK_e clk)
 {
-- 
2.53.0

