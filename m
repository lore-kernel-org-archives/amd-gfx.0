Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8162606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=quaDYqFl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 590B51125C8;
	Wed,  9 Dec 2026 19:11:20 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010040.outbound.protection.outlook.com [52.101.61.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42BB41125C6
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CCXZmk9QlMVOYfJhzmMD9BEamcO0ygENRUar9MBlb4mUpZnHA/u+5oRtJU4+C9DJn6VV7jN5OsMmx1QUpBS56k+1sxcihAIBydvdjxhBLsvj5U15kGrFU/fiSSuabFIOf/pIn3x5C4rwRZWELTYAHsPUJcLKKxyiPRzlgHeNJI2DPLEntmRv5W/aOBfG9kevkAKQNb8rA3wOkwv4NemtTak/8H3tFEdsZqsJr4JuQNPgod7VbUs5GMXv+PV6jTIW/sPd8mneGTRSz5zZ50I5jYTFWBx9FqAPtUPgotNzQjQv05a6Xo2TqAdVXNZWlNEwhE4D7TRw1XE5Rcmd5Z/Jcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OzpCo5Oy4zgyOZURcFdqRlShkskmAceA7rB5tL3BADA=;
 b=hIbnvYABNvP4lbiKmCXmKWRwI1yM/h+6FMoaG0Uy51cf+EychjGp+Ga+uP9nEWHqaDc4OrZO1mqunjv+ULO/HIkYiETbu6qB3kauK7KZXAzg8iHtoUpo5peV9yCbKO2r5uibrYrkQvbWxFtGvbBC/LFd3uLFlAiQ8VvSA4iMBc/6e/Re8/kwMAMPl1YbtNerAO1rAfhu0LHQDvllyXB9c5QPqhR0wVoyBywUbKFQqAf+mOkVl0APArOb2i9yJ7DFBQG0BxodGgmpxH2o31N+/UhgBUDD2eXGmvU9wILy5vLyTTpFy4YxsNcMsvzsUU4oPEeqd9ObHpndjS1EfxN3Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OzpCo5Oy4zgyOZURcFdqRlShkskmAceA7rB5tL3BADA=;
 b=quaDYqFle+aHV8gjdAN6nu7ucQ7bGkJ//3xSJn+DG8o3+pUpK67dsouU89MbZa+3TRFCie7oVAORbU7K7QDzfoOfuMCje/BNMhuHxdTjSrtv3R0136zlKvbc2TUyMRMHLnvXbZvIOHD1scVEiTkHzZf0DUNTn/7JaeusEXN9C0w=
Received: from MW4PR04CA0127.namprd04.prod.outlook.com (2603:10b6:303:84::12)
 by CH3PR12MB8910.namprd12.prod.outlook.com (2603:10b6:610:179::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:11:01 +0000
Received: from SJ5PEPF000001ED.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::3) by MW4PR04CA0127.outlook.office365.com
 (2603:10b6:303:84::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 19:11:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001ED.mail.protection.outlook.com (10.167.242.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:11:00 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:55 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:55 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:54 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Michael Strauss <michael.strauss@amd.com>, "Wenjing
 Liu" <wenjing.liu@amd.com>
Subject: [PATCH 46/52] drm/amd/display: Update cable ID precedence to match
 spec
Date: Wed, 9 Dec 2026 14:04:34 -0500
Message-ID: <20261209190716.1867917-47-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001ED:EE_|CH3PR12MB8910:EE_
X-MS-Office365-Filtering-Correlation-Id: b13e059a-53e8-4d68-8a35-08df56282994
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|5023799004|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: ZD2iw7t2E/zBaeXE6f9EyuKwMri8wUM6Yip2WeneEoswQrtWhJhwqB/A4pUbgsv8V0Ufg6ZXJN6KdTV1bfxrU4twtMQJfck87B/a7Vk3WqloXu9J3TlzGiw9Oxoc4H6lpyNdNyjDu+In7K4ZYgsNJcVhhG57w0pEJxAhE2KYRZi7l/gbrwkEXhSDiWxj3fR7aNL4m7xGDBFQC0LdZoihe1Bqie0pf9wjK37WvWkaVaehfhd3DLQZRbCpdGTMbg7zFAEc9vQ++Qwkk3PymzRf7XZkoXvscEtmuzyeSyP6u4ppOLev4h+RUPvUclZ0bJHVmpH77S/Bg34zIqCDB6xsE2LB57VOBk0Sh+55UETqh/ao751tD0Awn6twEUPsCqfg51e14ASBL1UZZqcMwQ75mXeM2qr2EkZw6A+Rjaw1b4B8M8qsZLrgidkabW7tYkCNEaP/MsEzaompCvNm4oFjc54eWMOVlOMT2GJSZ8dTcDikwcEhxToSUH920CwXGpIWx2A8RJC7Ike4Y0/kSWrqsMtVSviwKBWz0yAlPD83Ixfb75Z8EyFOM3yuCYCF/u5y0SFmvZQ+k6iqQyKlKI4Xh2Nu89SibijsBq7rgQnkd9QraY5EDJRsn3sKL5HKQCQAgBS7zNbMSLzAdW/3sTSrPGsApwjcfD6KAwz/ohG2ObYPtbPloR1+XUIU8UUyIc3e
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(5023799004)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +x6L/JiCfv/ezQvzs2VWBwm6uuW02MhFeB6kHRUh6kGcQQZNbp52QlJ0Ql4JATuYCZWMqwhfMobqg+atWoJ5Vcru7SsYUU5dwI6Xl2NibVDUEasfgQHbgRzdxUH0Opgp9i5GOBkl2wBJCDZ62YxWGzasdl81wp9+kCtdnEjZZZZyD3YnCHgD/DTFmZHoEz2SrY7xz4fgH3vdaIDepCgtxuFuvLqwNkynh+ImCArgP3t3qY+r6UXRZiDS4MM1Lr3Ookvlv9Ooiqm2JHeGYJvnd65HaYi2gAGSfSpSXkCllD9cBpHc+cjsJJDArMKCP6JF8QrEYZVHBaX2D2/s9NvaViIFGkduBxvVsSZwl96U0qGjEBWUBHINzya9sKyubPBcv4gpzbya5gZpkup4yyngAA6xCxuz/SKXkDuGntZh41bMNCrQ1GOU7ff/AYAqmUEe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:11:00.5074 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b13e059a-53e8-4d68-8a35-08df56282994
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001ED.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8910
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

From: Michael Strauss <michael.strauss@amd.com>

[WHY]
retrieve_cable_id() took the minimum of the UHBR caps in DPCD 02217h and
the USB-C cable ID from DMUB. DPAM v2.1b section 5.3.2 resolves conflicting
cable attributes by precedence, with USB PD information above the DPCD
registers (Table 5-15), and DP v2.1b Table 5-22 marks 02217h "don't care"
for a USB-C DPTX on a USB-C-to-DP cable. A DPRX that left 02217h at 00h
therefore discarded valid USB-C cable caps.

A cable ID that reports neither a cable type nor UHBR support is treated
as ambiguous and UHBR stays allowed, since some UHBR-capable displays
report 00h in 02217h. Those displays have only been seen to report all or
nothing: 00h, or valid caps for both the link rate and the cable type. A
cable ID with a known cable type but no UHBR caps is therefore a valid
non-UHBR report, yet it was also treated as ambiguous, so a non-UHBR
USB-C cable trained at UHBR20.

[HOW]
On a USB-C DPTX, use the DMUB cable ID when DMUB returns one with a cable
type. Otherwise, log it and fall back to 02217h. 02217h is still read
first, as the spec requires the DPTX to read it before writing 00110h.
Remove intersect_cable_id(), and add enum dp_cable_type with the Cable
Type values taken directly from the DPCD 02217h definition in DP v2.1b
Table 2-260, treating the reserved types as unknown.

Keep get_cable_max_link_rate() returning unknown for a cable ID without
UHBR caps. Such a cable ID is ambiguous when it also has no cable type,
and UHBR stays allowed. Otherwise, as driver policy, dp_get_max_link_cap()
blocks UHBR rates. DPAM v2.1b section 2.3 requires cables that support
UHBR10 or higher to declare it.

Cc: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Michael Strauss <michael.strauss@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/dc/dc_dp_types.h  |  8 +++++
 .../dc/link/protocols/link_dp_capability.c    | 36 ++++++++++---------
 2 files changed, 27 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc_dp_types.h b/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
index 9353292edc0b..fe9ba0ade6b6 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
@@ -1080,6 +1080,14 @@ union dp_cable_id {
 	uint8_t raw;
 };
 
+enum dp_cable_type {
+	DP_CABLE_TYPE_UNKNOWN = 0,
+	DP_CABLE_TYPE_PASSIVE = 1,
+	DP_CABLE_TYPE_LRD = 2,
+	DP_CABLE_TYPE_LTTPR_RETIMER = 3,
+	DP_CABLE_TYPE_MAX = DP_CABLE_TYPE_LTTPR_RETIMER,
+};
+
 struct dp_color_depth_caps {
 	uint8_t support_6bpc	:1;
 	uint8_t support_8bpc	:1;
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
index 74954702c5a9..e9ac5f154e79 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
@@ -241,20 +241,6 @@ static enum dc_link_rate linkRateInKHzToLinkRateMultiplier(uint32_t link_rate_in
 	return link_rate;
 }
 
-static union dp_cable_id intersect_cable_id(
-		union dp_cable_id *a, union dp_cable_id *b)
-{
-	union dp_cable_id out;
-
-	out.bits.UHBR10_20_CAPABILITY = MIN(a->bits.UHBR10_20_CAPABILITY,
-			b->bits.UHBR10_20_CAPABILITY);
-	out.bits.UHBR13_5_CAPABILITY = MIN(a->bits.UHBR13_5_CAPABILITY,
-			b->bits.UHBR13_5_CAPABILITY);
-	out.bits.CABLE_TYPE = MAX(a->bits.CABLE_TYPE, b->bits.CABLE_TYPE);
-
-	return out;
-}
-
 /*
  * Return PCON's post FRL link training supported BW if its non-zero, otherwise return max_supported_frl_bw.
  */
@@ -1534,21 +1520,31 @@ static bool get_usbc_cable_id(struct dc_link *link, union dp_cable_id *cable_id)
 			cmd.cable_id.header.ret_status == 1) {
 		cable_id->raw = cmd.cable_id.data.output_raw;
 		DC_LOG_DC("usbc_cable_id = %d.\n", cable_id->raw);
+
+		/* Every PD cable report has a cable type; a reply without one carries no cable data */
+		if (cable_id->bits.CABLE_TYPE != DP_CABLE_TYPE_UNKNOWN)
+			return true;
 	}
-	return cmd.cable_id.header.ret_status == 1;
+
+	DC_LOG_DC("%s: no valid USB-C cable ID from DMUB, using DPCD 02217h\n", __func__);
+	return false;
 }
 
 static void retrieve_cable_id(struct dc_link *link)
 {
 	union dp_cable_id usbc_cable_id = {0};
 
+	/* The DPTX reads 02217h before writing 00110h, even when USB PD provides the cable ID */
 	link->dpcd_caps.cable_id.raw = 0;
 	core_link_read_dpcd(link, DP_CABLE_ATTRIBUTES_UPDATED_BY_DPRX,
 			&link->dpcd_caps.cable_id.raw, sizeof(uint8_t));
 
+	/* USB PD cable attributes take precedence over 02217h (DPAM v2.1b Table 5-15) */
 	if (get_usbc_cable_id(link, &usbc_cable_id))
-		link->dpcd_caps.cable_id = intersect_cable_id(
-				&link->dpcd_caps.cable_id, &usbc_cable_id);
+		link->dpcd_caps.cable_id = usbc_cable_id;
+
+	if (link->dpcd_caps.cable_id.bits.CABLE_TYPE > DP_CABLE_TYPE_MAX)
+		link->dpcd_caps.cable_id.bits.CABLE_TYPE = DP_CABLE_TYPE_UNKNOWN;
 }
 
 bool read_is_mst_supported(struct dc_link *link)
@@ -2438,6 +2434,12 @@ struct dc_link_settings dp_get_max_link_cap(struct dc_link *link)
 			link->dc->debug.disable_uhbr)
 		max_link_cap.link_rate = LINK_RATE_HIGH3;
 
+	/* Misreporting RXs have only been seen to report 00h, so a typed cable ID is a valid report */
+	if (!link->dc->debug.ignore_cable_id &&
+			cable_max_link_rate == LINK_RATE_UNKNOWN &&
+			link->dpcd_caps.cable_id.bits.CABLE_TYPE != DP_CABLE_TYPE_UNKNOWN)
+		max_link_cap.link_rate = MIN(max_link_cap.link_rate, LINK_RATE_HIGH3);
+
 	return max_link_cap;
 }
 
-- 
2.43.0

