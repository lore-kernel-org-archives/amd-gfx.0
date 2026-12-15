Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED86606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mfW071Yr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CDD61122F2;
	Tue, 15 Dec 2026 21:23:04 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013036.outbound.protection.outlook.com
 [40.93.201.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 155F91122F6
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:22:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X/hHJ+4WHpKpK//NOZrpHA19XZPUA/ycWf08/YnUZ6E+32hOIRj48BJvD/9jluHutRIRBA7arEjypaQ5SEQwAEUgaPZIled6wtlX8GGd0Ss5Q0vx+DNAP5EaBJFP9AB8jxhmaPM/p3ypONEPlzZYajL/DEsSXERHbZntLuS4EF9j4iG0r8UDEU8fAZDttH4376Ls6uikiXHYcxsAklmJ0qQpTImNYLWixwKs+Vp7XVy0AhGy3AxNfOoCfue1WIcD+2iMkMhY3totKYx++V4rrb462NrlW8UQzaFd6syqM3s910XOoOSphDYdbhAebesfbPhWcyJMUteKFtwluoakDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h37kE+RzC1+K1PxIBkpV5jHklhynQ5dYs7x4Yf/WAzw=;
 b=hVI512bCwsAdjR0xDKZQPChCX1UQT8A3fZ+epwvG6w+/8l0PAmhHZ9ssUUq38JkMuD+Sl/yTaPFb//bLx5VwVD9vdmCQEvvGJ/ZsrHQRtBo4mHfgcEdbrn3HWKTYSFzYQnN89CaytJ0J5yD4dXkUWDo32+8zjJ9o/c9GDpTxhb05HPsOX+jTCeDJWcLjv3MeczU/GyQaPMk/XWArEiPs5SgbtVRjUxkl+aBz42oIwR7/A7cm1hBspeL+KxZDHke5ByLJCDB1u+jonvX/cgQIBa12O6ae2Zz1NYBb6jJEu48SXXdJJGepvYwb0ceBDCyfg/AJG57chEeNtnOYzPJkYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h37kE+RzC1+K1PxIBkpV5jHklhynQ5dYs7x4Yf/WAzw=;
 b=mfW071Yr8f9awmmHxgvsWmI0t+sv3OUw4W4kCuxdUJcUSZprPxTSpHdBQU0Ob43IsKIIacxJIrrz2z30doaYwWzE37n0ytE+Co/T2QJxoCoE0BWm7VxiG5Q+oG0iFgz9DgJNtks45LwnSGM34viSfm+QaC3TZA3lVVX+v36/nW8=
Received: from BN9PR03CA0365.namprd03.prod.outlook.com (2603:10b6:408:f7::10)
 by PH3PPF0DA98EFAA.namprd12.prod.outlook.com (2603:10b6:518:3::204)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:22:55 +0000
Received: from BN2PEPF0000A800.namprd02.prod.outlook.com
 (2603:10b6:408:f7:cafe::63) by BN9PR03CA0365.outlook.office365.com
 (2603:10b6:408:f7::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:22:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN2PEPF0000A800.mail.protection.outlook.com (10.167.245.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:22:54 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:22:53 -0600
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
Subject: [PATCH 28/29] drm/amd/display: Do not force urgency while P-state is
 off
Date: Tue, 15 Dec 2026 16:15:21 -0500
Message-ID: <9017e5ad4fe9e9b1a2bef2596767354ca9ae2f0e.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A800:EE_|PH3PPF0DA98EFAA:EE_
X-MS-Office365-Filtering-Correlation-Id: 74ddf6fd-98e3-41bc-78aa-08df5af1954c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|30052699003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: YVpgi3WS1+0f9JWvB4uk/ExVXhathnl8LC0jtvW80WvcC3lg8Dk/1CHvD2l48lORJavgML59naaWcaVATgPN60V59fSqhIAWNFEoDdg9ixp84lbnm/eu8f+ZNTz6BlE8T4gBZxjyPtBxOjvGxBIgU5uV38B/eZ2bcoUFhNhyJLVg/Q4IowMq7TUrBL/SreTXJAkIzFhNJuh6/2dBoQ3OIOp418GlP50ZhFw0+axGZhN8uO6jnil6Zak1on+DXoZq6VQxhyL0OFIkifezHO0ACoOu4jusSykXjp1XSZ5vcrOGPcRHG4cK8Uza+fZ0ts/QgkC2C3zQ3QAeHGJ9jxPUuH+vVFNpQpr0VhGUDyzFSwUgMsGn8MR46t9X4dR83jYLrTi85PGWKiqSQOoQE3Fh/xU1OT2hWsXMf1kzWwpCWg4UZkQZsb7ulKzLEdisbHck/8w+5WO3eRCdmBywyl4zmCDZCF/GYO03QIMkar+0GWz7LQ0maNZhl1k52llrsEiWrIxn27oXvY7J9dZcHJWUx3qvJjkxamtS9Y6SrM8S0nfUoeco6tBcXE0OLzWjX199ba0oloLZj3ANE4cb1Ng+p3symBXgynjnJY0VIr7dcj+V+mVOUbYn348DV1kMkqqf/r/8h7i7W8n0u5Dj1D7NWOjyaKxRIAGjZRZAQaqfPmhkQCBbL4UD9nmCanrU3ERQElZHfZhpf9hFDiTbzdgr3g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(30052699003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JTkQzGHGAABGyHEDwUDlsKtMI/chbCkzkHiT4EIQ9mlQYFl3ANTR4uyxu+dcOvJoo1PJlZCq9auOrr5lTCGQ3JeLn1i9N6yVwhWqcfqOy6162+GjjlfhcTZw0zYc1oVwIMlILprk/xmQSJaJ1rKux8k4UsXt/p1rZ/B5yHUavxVPQQpFfXc7MTHJ8N8wmYa6v+bS/zwD+/jPljZSbDMOXEOgPvoqKAyTZdxouJxku4evRFsdqaVa3HsKh+G+mGCaCdIjegfuaJ++uCOFa08/HQVKkq2kxFE6YVjVEb6dTFkxUnhV+SF1F6VHLZt6cMkx0/piUtQzXiqb7e7e9zA+BiQ78xW2hSp2rBhlsDEAG58csE8t9X+zuX9vKgAGKxUZvzA2p0GdwRVYyERmSkvixJgN7BPcmcvzafAzh4TTAvMeefYv8BeeSsk8FVqVj6Pj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:22:54.7899 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 74ddf6fd-98e3-41bc-78aa-08df5af1954c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A800.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF0DA98EFAA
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
The arbiter goes urgent on a P-state change request, but no change
follows while the allow is forced off, so the urgency only raises the
urgent assertion count.

[How]
Set the arbiter not to force urgency during a P-state change request
while the P-state allow is forced off, and clear it on release.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../display/dc/hubbub/dcn60/dcn60_hubbub.c    | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c b/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
index 27006d23896d..559f599bb76e 100644
--- a/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
+++ b/drivers/gpu/drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c
@@ -1962,6 +1962,25 @@ static void hubbub60_reset_display_qos_profile(struct hubbub *hubbub)
 	REG_UPDATE(DCHUBBUB_ARB_QOS_FORCE, DCHUBBUB_ARB_UTM_FORCE_URGENT, 0);
 }
 
+/**
+ * hubbub60_force_pstate_change_control() - Force the P-state allow, and stop urgency from following P-state requests.
+ * @hubbub: hubbub instance
+ * @force:  true forces the P-state allow to @allow, false releases the force
+ * @allow:  the forced P-state allow value
+ *
+ * The arbiter goes urgent on a P-state change request, to fill the buffers quickly before the change. While the allow
+ * is forced off no change follows, so the urgency is only noise and raises the urgent assertion count. Do not force
+ * urgency during a P-state change request for as long as the allow is forced off, and restore it on release.
+ */
+static void hubbub60_force_pstate_change_control(struct hubbub *hubbub, bool force, bool allow)
+{
+	struct dcn20_hubbub *hubbub2 = TO_DCN20_HUBBUB(hubbub);
+
+	hubbub3_force_pstate_change_control(hubbub, force, allow);
+	REG_UPDATE(DCHUBBUB_ARB_QOS_FORCE, DCHUBBUB_ARB_DO_NOT_FORCE_URGENCY_DURING_PSTATE_CHANGE_REQUEST,
+			force && !allow);
+}
+
 static void hubbub60_override_utm_client_qc_profile(struct hubbub *hubbub, uint8_t qc_profile, int index)
 {
 	struct dcn20_hubbub *hubbub2 = TO_DCN20_HUBBUB(hubbub);
@@ -2005,7 +2024,7 @@ static const struct hubbub_funcs hubbub60_funcs = {
 	.verify_allow_pstate_change_high = NULL,
 	.soft_reset = hubbub1_soft_reset,
 	.force_wm_propagate_to_pipes = hubbub60_force_wm_propagate_to_pipes,
-	.force_pstate_change_control = hubbub3_force_pstate_change_control,
+	.force_pstate_change_control = hubbub60_force_pstate_change_control,
 	.init_watermarks = hubbub60_init_watermarks,
 	.init_crb = dcn60_init_crb,
 	.dchvm_init = dcn60_dchvm_init,
-- 
2.53.0

