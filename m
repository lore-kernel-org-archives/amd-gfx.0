Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67821606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g/bwfHcS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C1741122F6;
	Tue, 15 Dec 2026 21:23:18 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011020.outbound.protection.outlook.com [40.107.208.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A5A21122F6
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:23:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gsvt61q4bVbE2KO4WDdMMZPlIH4AlwqRxRb3tv5Dd2/CvJF+kEIH+r41ik0doTHwKiRZbRQPUxCzzVHPr9KGVdroR2K9tUYlb8Y7VYbiuXBqdojBwnehuG+wKkYK6ptZzB3PLJ3uuRehLc2dNkF5HdCmt32YBYlgM3DRTTfrycWq0ZN1JdgGo+xpBuIHx05L+h1tSqhKctBqaYCzJ0gkCh0SxkA66B07+iIAXkXSClx9wF9cQhW9llfGGS5QTB/UJfP83HnfgGeefTdtK0HBx6pXMYwktHDFT077nnuu3qDShX17zJp3xxDeK20sdhRwAllzK6V572DEWP84E++B5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R6tLdRFyywadbYrlp8zEnKpNo6aRF9+HhtnMCFV1+VQ=;
 b=pXe/53osgEgTf1GHXX0o8tDlu4H3P0wXaQSbBwKpYiQ6/ZkhYT3dqVEmu2SfkS6GAiiFRmkQTpwevrbl1XwZDBcCJlj6MGWx1q3aS7sQR4pfRwz2XK8XpAtS8SgwkrHiJ/BtHEZXpCQgJ/4gUFOwKir1WwqYwzIIjQ52gQXtyqI8eCqoz699GJCYjT0yCrcHKLylzADp2RbdscvKO9gn09qfMhO+bo/iPWSj4qZq6HBqau2pQRmV1Gq5BGyr3Qdt9euqNmff6VgveGnNZzgB03DnH5dBPLxff78rPck6HzEN54j510rk5DUrNHhB5CMRqCsEpAQHpMRe2/vvzTWW7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R6tLdRFyywadbYrlp8zEnKpNo6aRF9+HhtnMCFV1+VQ=;
 b=g/bwfHcSuBjHRsOvD0GEWRG4vM9tzTiJ9gWFGI7VKYousO3MX00lfqr2MwUzbl+1oMYYqr4r/d14N3jXGlfa6HXwvBeuSQF8bIRTEnge4LaymctdOLapt8niIR4592jewpjJdipUhjPxQfxbPkmHN9FaIqWS8rpyPuJBIA2a4g0=
Received: from MN0PR05CA0021.namprd05.prod.outlook.com (2603:10b6:208:52c::16)
 by FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:23:06 +0000
Received: from BN2PEPF0000A805.namprd02.prod.outlook.com
 (2603:10b6:208:52c:cafe::4f) by MN0PR05CA0021.outlook.office365.com
 (2603:10b6:208:52c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 21:23:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN2PEPF0000A805.mail.protection.outlook.com (10.167.245.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:23:06 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:23:05 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Taimur Hassan <Syed.Hassan@amd.com>
Subject: [PATCH 29/29] drm/amd/display: Promote DC to 3.2.412
Date: Tue, 15 Dec 2026 16:15:22 -0500
Message-ID: <89398184049581a3ef95bf7b15e06d51b18fbc59.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A805:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: e45bc4f8-4d7d-431e-cb9d-08df5af19c1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|30052699003|1800799024|376014|36860700016|82310400026|23010399003|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|261021121427099003|261021123027099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: kNEhMGTehVJvgStoucPVWSyJkQhwBV8y/caPrmMztmqr3GiSlXwnY7d9AtftGO7Z3JSqBW9m7dOqRBtLM887OAGoX2SMRP9ACEuiuWmSqfIINBT1Vtcws55xLpG0HQk8xGuJcyIA8ZoLZ36hJyimPZ/lCwY/3yU9703VXleEizLhbymqL4BK8ktkb/hQ2apBhgYpAjQuHgAg9NWrdLVIEjkP1DwYlJSgEPXkjzeOrvx0sbOpg7+CjSpyZP4Ks2YvLgKTHiIniP9kUbhhu/FKD4DDo5RFLyGZG1i1LhgvSnAaLAVgKHFYTwopf1X39+nSHUA4raAu4PVeUo/KoSpfTGTSPY3UoLldjzUoMNF8SN9Y+JxVGGEue/g7eWtVIYS31PE6MR47fYwUsKleb1RYyWOI+KUtpeZXd3pxWleI9IhM19HgX5lreiEZktErN4vMrclpvaEg39XXM7vyjn0pqpjBAdRrfKBMqq+BcAsdUNir96LeV6y/x9IKjDJCzwiCdcwIqhRa1LTiDz05OL/uAHbtPgLmB4Oxb4lKLpFSHappJhyTe5M2+wPThxvnOpZHV8m0UaAkhXUTxGagcvNx6XtDp6zO4yYD+EkHqwcIzXcjUwxQ/Gk2y7uYr1xUemBXxdtYgqEVXVEzvixptk3kgkYYL17SgIYMPr8piFZ/hLtMsRBC7st98R6Pt45ak91NtpdcItGZR3QTiivmCXJpYQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(30052699003)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ntTmxAMdSU09vX1gv/pKaKkbbTsHYX70Kd+KOnRts9y3jLR+kDPxXN4Qrpsq96aonTyAZKwvNvfjLEe47REoU3en7KV0tZireSlHkKm1C03fSuUbSeU+QccaeRZmab5Q2dWMn7Uf1LzgmF/uSaFW/wxNOPMJ/aRQnSqNsG2FrVWj+knUcrd3aYMAXwUmelk6Kc5+4d0bTJNX8Gu7xI5QbVg8xiRpN8qTcoVntJhwmlXdKAnTI0v6qCW6M0bPrzhkMqbAv+t3jyOPlD320K7XvOS2Ie/BZ+k9pFV+u57GlQKZ9+ljnTUnfvZOWCRJM1S0lnTAGYxnU1Wpe+KD23UxtOVxD0C2MA9VUKJy05yKbfktLolLjkWMUrl98KOWW493U7XIHFsGNX4umw/2kRH2CprL6Pdw1XqSG6EOQ0AJemZcbFYikECas6U37j/eOGV8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:23:06.2420 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e45bc4f8-4d7d-431e-cb9d-08df5af19c1f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A805.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062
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

From: Taimur Hassan <Syed.Hassan@amd.com>

This version brings along the following updates:
- Report alt-channel support in capabilities debugfs and probe latency
  sample count
- Only offer the ABM property when ABM can work and use the same check
  for panel_power_savings
- Disable temporary DCN60 UTM overrides
- Update reporting of P-state support for mandatory P-states
- Fix HPO HDMI DME instance on DCN42
- Set DPIA callbacks on minimal encoders
- Split cursor attribute, cursor position and output CSC programming
  into BLS block steps and add runtime logs for BLS sequences
- Add Smart Power OLED pause command
- Remove unused P-state force opcode
- Set DCFCLK hard min on DCN315 low power entry
- Fix DCN42B resource count mismatches
- Move info frame programming out of ASIC HWSS callbacks
- Fix uninitialized variable in DCN6 watermark calculation
- Rename DM_ISM_EVENT_BEGIN/END_CURSOR_UPDATE
- Disable/enable replay across GPU reset and add KUnit tests for the
  replay reset paths
- Report whether a cursor update is waiting for VUPDATE and read that
  status through the hardware sequencer
- Refactor TG_LOCK HWSS opcode
- Add SCALING_FILTER plane property
- Remove unused dcn10_dwb.h
- Disallow P-state during urgent probes and do not force urgency while
  P-state is off

Signed-off-by: Taimur Hassan <Syed.Hassan@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 drivers/gpu/drm/amd/display/dc/dc.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index e30dd1072f31..780e23bae752 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -69,7 +69,7 @@ struct dcn_dsc_reg_state;
 struct dcn_optc_reg_state;
 struct dcn_dccg_reg_state;
 
-#define DC_VER "3.2.411"
+#define DC_VER "3.2.412"
 
 /**
  * MAX_SURFACES - representative of the upper bound of surfaces that can be piped to a single CRTC
-- 
2.53.0

