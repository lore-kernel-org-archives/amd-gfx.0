Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF90606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 10:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ZnicnR4p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6968010E55E;
	Wed, 30 Dec 2026 10:08:52 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazolkn19010016.outbound.protection.outlook.com
 [52.103.32.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F4A910F553;
 Tue, 29 Dec 2026 22:34:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oJfY3FcDcGjLr372O+Kr6FuYSPzRBqDEGdg0ABKPb8Lq+sXZ6c4IYbyv4XuKFTfIqtYxeGriQvmNfB/CT0eJhKizcUzbcacOwetYGfSHiuL51Ujl510aT2XGoggYWvOXD8h7gYuUvHuPDk8ZkerciyJc7z+DNMUxjdbcW3mJ7uwG6IHwwc/KO/8YCtStEll9yB8tK5PzGsFHu0DcEvnO61Jt4833YeCYPBDRvGIm0De0EYksNyUpbN2eHgs9HBogFcjevxNNftXITbSkSIdmxOCttSNw9UY7TmvXPo6qsfoB3HxmfkVFAF1UXDnzPKiLCO0io8iSdSUWBHGY+2kl6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nbOQfiAf1ZjdLzdZA0PY6Yd252E6yiFsxx4aE9KsHZo=;
 b=OgyIJnN9zwQHpaj+tsEGMCE7GGAoOKIHJjEVOXSYeKNGx6bmHYVqIm69kTwma0Y/Rysn/0GLbHUknXJFRFzL2ciG8sCGuEJWs4uXTywMbINbhUSsXjK+fV4puB6fUW8pckliIDcEzYacUfeYGJVpCeaQEc4df7M+cCOStSsTRs16aYtHl5DF9iD+jJO5eWfzBRGN74BdHznHAJZGr89eHotyvl3Iv7qXMXP8z/E+P1TFiH6t/ZMDPXRuB6/jNWrylVP5+hYr2RAXIEflOO7oX+ScIUgkrpnI/aNcF/G3EwxMvTXrIdMUm8r2I2nehy05oRBv1B1coEtOWxnX/x1UgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nbOQfiAf1ZjdLzdZA0PY6Yd252E6yiFsxx4aE9KsHZo=;
 b=ZnicnR4pgcKHVspz0qGLBPxh/TxXoo7GPkqtKzwBzUJc7s/TFRuUgw3HCZJn/yIJisqGzQUEiQ9GpplIjwJt5CknO3w9cCc0CqYouNGTcUkcUQt6IOumdhJ0rExhs099i0PWkoXqR99F8/ty0MfeW/mwPuB2RSAOTsnpT2kJ2XqXGtH9k8POT+qxx6Ww0tzIXHCdKE/rCADdFMMaLYJP978HOZibZLv9mPgqWIuuxz7Rs+21cUiXmI2Sjyed4yL4X7vz1Ctc4ThuxH+neFp96vL29P2TTnpGrPgLW/JDtGb5UsvURe0K0UQwyo26z9gTuzB3bZe06ZtHfVi1JZ3qzQ==
Received: from DB9PR05MB10328.eurprd05.prod.outlook.com (2603:10a6:10:450::6)
 by GV2PR05MB12349.eurprd05.prod.outlook.com with HTTP via P2P;
 Tue, 29 Dec 2026 22:34:09 +0000
Received: from DB9PR05MB10328.eurprd05.prod.outlook.com
 ([fe80::acf5:24bc:f300:adc3]) by DB9PR05MB10328.eurprd05.prod.outlook.com
 ([fe80::acf5:24bc:f300:adc3%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 22:34:09 +0000
From: Paul Friedrich <paul.friedrich.dev@outlook.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: [PATCH] drm/amd/display: Scale backlight level for the 8-bit BIOS
 scratch field
Date: Tue, 29 Dec 2026 23:34:02 +0100
Message-ID: <DB9PR05MB10328CEAC481E3EB052F0AE02CB21A@DB9PR05MB10328.eurprd05.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0031.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::18) To DB9PR05MB10328.eurprd05.prod.outlook.com
 (2603:10a6:10:450::6)
X-Microsoft-Original-Message-ID: <20261229223402.62801-1-paul.friedrich.dev@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: DB9PR05MB10328:EE_|GV2PR05MB12349:EE_
X-MS-PublicTrafficType: Email
client-request-id: 86513430-a082-480f-b085-9d0b2b6bf31a
request-id: 5436ad33-c449-4e32-7fa4-08df65fbda99
X-MS-Office365-Filtering-Correlation-Id: 5436ad33-c449-4e32-7fa4-08df65fbda99
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|19110799012|20031999006|5072599009|39105399006|4140399003|25010399006|15080799012|24021099003|23021999003|5062599005|260925184616899003|261223233016899003|8060799015|1602099012|40105399003|23121099006|440099028|4302099013|3412199025|10035399007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?8B/uOG8u+WNrqZ0Dt/0BCuAMMvyZaBGuAl48YKNzLJ6peHTFBlwOKcbbm4AD?=
 =?us-ascii?Q?gitKiH9tXBLbWXp4eBhl6ZduDzabBQxIFzgKGpuKVgWFEcxcqmts5tB8lUJi?=
 =?us-ascii?Q?BA8i+/kFZ4ANpkQl8mfCIoqCA3ycb1yaO5wxKr5U5yi88v+bQ/H6OkqbtJXj?=
 =?us-ascii?Q?C+FG63F+Pj1VdBp08LaEJ4XotW68i+SKAQRUaHH4dYcbFcOyf144axyyg5kG?=
 =?us-ascii?Q?P75x1fouTMcuWm4fEdWTYNFDsNXZXh9S6XjwIojExkWkJz2DJl++dLHiCaEr?=
 =?us-ascii?Q?Y09+QIq4+l9wrQxrns1c+w/y3aMIgqx/h2aFyTFDRM0SxPmnZj4H/uBvzOTH?=
 =?us-ascii?Q?+v/mTsxINVbrSdCW3R1+R5Kb7ZbCRSId35uHQIPmZ1iSQYrQdZAPUSGwLtoy?=
 =?us-ascii?Q?rANdsgVbsjDyyVdCTs/WXHz9FZN9bME0XFGbjp44wpRMv3853gl6Ho9lYtRp?=
 =?us-ascii?Q?3WSCog4mSOMc4tr6wtzpESxccbdUYv2ryybR0fhJ87sw6od0wiJ83iVaD78P?=
 =?us-ascii?Q?tHZ+JX+QGOrb2wPG/J0p/Vht9ScSvo6jGyH/Y0qQOisoOG8xK3zfx3RLaVXq?=
 =?us-ascii?Q?I2nRRB1ZXLtc/uIOEgPl/kjuS+hEbjQ3dBROJIGdx6evYeLoavhp8z10TmuJ?=
 =?us-ascii?Q?RchER/c4JxHOFmgIPxjCOc/MPxlg7fHt2NKHcgT9ihLzqN62UoO1CYMetMF1?=
 =?us-ascii?Q?IDAe+rY+MZccAJq+lsOwbzUsgMmS7bqMnKSzdcLb/2rX7f80vbyPzpaNLN9p?=
 =?us-ascii?Q?+X/Tq2cuNJYt1NKHrn4U1NX7Rw3pjz4C3TDZLd0ZKzmUaDuMv3DTizzCFlRB?=
 =?us-ascii?Q?qbZ4DQbweLwl/apRPPdRfdF0vo0oW7FJlH6AE0blkY7YbnudoXm9f8KyCiFU?=
 =?us-ascii?Q?/CFB+eADJs10kgaVIfyqtmC/xNmw1zdVZ+9r7JuLsBPMqQL7iEohIBpZFpMp?=
 =?us-ascii?Q?tvNeYIgbpFCgMxTQHQEFnExciBw9FXV2XIvGX7wr7EDwVzR72WNGWL36gRa5?=
 =?us-ascii?Q?tNZ9nDBB4RGctfK8a4E+lZq88jnPSxIC95M4ueWRbKd5vJyGa0Yw+80iDZLO?=
 =?us-ascii?Q?dNhSeG6V?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zEGfPUhmzZVOjs/KLrOgc9yyeg5RZlKaXFtVM7Fg07Bt4aZUITjxVAGr46+Q?=
 =?us-ascii?Q?al/i1jqDPsyeKpGE6KnasRmlDXIf0OJ2CE1aPrniijHjd2GmKGq8ipJHpHSS?=
 =?us-ascii?Q?E+oQEtQhPJ0QQAW3UDXVe3kh+yMa3Aa9WL3ePxyg06Q0lccHBmnxk95NRe6P?=
 =?us-ascii?Q?RBwa91Qvlp54O5LZJpy6lCQymtQwG0YE8Z4nsTkvt4+Hd1iu72znTyBpwU9a?=
 =?us-ascii?Q?y7RwfKwrUrvphMeFR0m/R2MhAZpYm26H7OdsPLjt48VaoTpMd7K02J99wcOu?=
 =?us-ascii?Q?6y388FJ1vm7kIMWiaOUldAPrW4HHwU/D9WTdkMGqBlS1d0eaBqjwBPI4Tz3t?=
 =?us-ascii?Q?dTU8sJXesqiPhYwHCze/Sw9lREdO2b/LxBcOHdg/okZnxlchLVB92fWsNPY5?=
 =?us-ascii?Q?FbdlLPEBjTZRPasoXoYQ7N7qtQ6hQqxHls6pdZVp7jysfRdYnF7Gd5ho8rAd?=
 =?us-ascii?Q?8fvbe96BbjeH1xzcss3h22yup2FoZMwIIQGrqehkic53/YiBBBVAHJCqzhi3?=
 =?us-ascii?Q?IBlVuPK02SJpqVudM3O5Ym8N15Zga7I2wy690tVYsgXr3kI4BiBqfbOPj7rB?=
 =?us-ascii?Q?t9t//0OhnLx2y7gY0Mzfcdvs8iW2gWDuPO9zE6F1jafO3KhOwuitqurXvNCn?=
 =?us-ascii?Q?Eyirh65jfbvzud2+klfWFftW02tQXiQ3wZMkWRN4Aw2tA//xxR62VC3vyCiw?=
 =?us-ascii?Q?oPgtkB4P5ZOlyiTj2YLC0/Gl3s3WbvAiDtKlplUscq8NSQQOaVjW0KcsntuZ?=
 =?us-ascii?Q?qLix+MgBBGdwLXsaar53ZMaAMDr+/N3MxB4FfoXqkb9L1BWpTYyQ6mo0TvU7?=
 =?us-ascii?Q?cabxr8yAIQMwv0zSmCfZzWu2zpluQ0XnORE8TxbjZ1GkhC69J2Jwq+K3hkKX?=
 =?us-ascii?Q?IPMZKKGUgWoGdRxvlIeOz/HaHx4iXAqt1uRXDcSQhshkrhYBN0/m+p1WLHtg?=
 =?us-ascii?Q?iI1UcCVttst4fZj+Jg5C73TaeRHIXL5w93pk621Q+cvYF+pvivOQ0UhnUxxg?=
 =?us-ascii?Q?51r+3XykuDxN7gVxz+EIklC3CJT+H1dxg/kWfBzbvCCSACI6/8cep/K7ml36?=
 =?us-ascii?Q?MVRKW/plwPdGM2jceKipu6pvGifvYm8XWFUBuXcUsvzSrHIP2URXpvApFcx0?=
 =?us-ascii?Q?qJQgRIHI3FiE7cKe4isTU5WiNYOENWWjLPiuzqLhrI0TFZOW8lWxQjWCjyoT?=
 =?us-ascii?Q?61V6TQWuMXBc8RSSmMDzXDi5U1HpTFRpL3UsFxQXnpa56IH6wbFp6asVM75e?=
 =?us-ascii?Q?gs4+AwtSsPJVYYJ6qWK47TeUam0FKfWEyKI/NWBjaq/lmm6Sl7Nyly3X2eyO?=
 =?us-ascii?Q?xsd9mml3ED759G4lxdAGQwYdoSCFdg1zBv+MQZE6p2acKIv9B5d436oZCzOr?=
 =?us-ascii?Q?dLkeLjfBpLnSR7NAEKJ9xY/iHKRCYfDtrfyrIesFT/z1jZufQUBI5G7ppx2n?=
 =?us-ascii?Q?k5PCvDE3JvmV+wBjjrBYpVHBgMYVPWxvbZA74egyQqYhjQWT1XS7hg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5436ad33-c449-4e32-7fa4-08df65fbda99
X-MS-Exchange-CrossTenant-AuthSource: DB9PR05MB10328.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 22:34:09.0898 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR05MB12349
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:50 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 16dc8bc27c2a ("drm/amd/display: Export full brightness range
to userspace") the brightness set by userspace goes up to 0xFFFF instead
of 0xFF. amdgpu_dm_backlight_set_level() still passes it unscaled to
amdgpu_atombios_scratch_regs_set_backlight_level(), which stores it in an
8-bit field (ATOM_S2_CURRENT_BL_LEVEL_MASK). Only the low byte is kept,
and it is 0 at 50% (0x8000) and 25% (0x4000).

Some firmware reads this field in its brightness hotkey handlers. On the
Lenovo IdeaPad 5 15ARE05, the handler for brightness down turns the
backlight off if the field is 0. Pressing the key at exactly 50% or 25%
therefore turns the screen black, and the next press of brightness up only
turns the backlight on again, without raising the level.

Scale the level to 8 bits before writing it to the scratch register.

Fixes: 16dc8bc27c2a ("drm/amd/display: Export full brightness range to userspace")
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6385
Cc: stable@vger.kernel.org
Signed-off-by: Paul Friedrich <paul.friedrich.dev@outlook.com>
---

Notes:
    Tested on a Lenovo IdeaPad 5 15ARE05 (Ryzen 5 4500U, Renoir, BIOS
    E7CN51WW) with the distribution kernel 7.3.10 plus this change. Brightness
    down at exactly 75%, 50% and 25%, and step by step from 100% to 1%: the
    backlight stays on, and the first press of brightness up raises the level.
    On amd-staging-drm-next, the changed file was only compiled (W=1, no
    warnings).
    
    Levels below about 0.2% still become 0, as they did before the Fixes
    commit.
    
    Patch 05/13 of "Add support for a DRM backlight capability" (v13) changes
    the same "if (bl_idx == 0)" line, so one of the two needs a small rebase.

 .../drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
index eabda0174f58..9a09b3484928 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
@@ -244,9 +244,16 @@ void amdgpu_dm_backlight_set_level(struct amdgpu_display_manager *dm,
 	caps = &dm->backlight_caps[bl_idx];
 
 	dm->brightness[bl_idx] = user_brightness;
-	/* update scratch register */
-	if (bl_idx == 0)
-		amdgpu_atombios_scratch_regs_set_backlight_level(dm->adev, dm->brightness[bl_idx]);
+	/* update scratch register, its backlight field is only 8 bits wide */
+	if (bl_idx == 0) {
+		unsigned int min, max;
+		u32 level;
+
+		if (!get_brightness_range(caps, &min, &max))
+			max = MAX_BACKLIGHT_LEVEL;
+		level = DIV_ROUND_CLOSEST_ULL((u64)user_brightness * AMDGPU_MAX_BL_LEVEL, max);
+		amdgpu_atombios_scratch_regs_set_backlight_level(dm->adev, level);
+	}
 
 	link = (struct dc_link *)dm->backlight_link[bl_idx];
 	stream = dm_find_stream_with_link(dm, link);

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1
