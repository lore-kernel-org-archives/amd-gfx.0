Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7584B606A322
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 09:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYZTNQ5R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05EBF10FCD2;
	Tue, 15 Dec 2026 09:32:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9B4410E2A1;
 Tue, 15 Dec 2026 09:32:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 338384492B;
 Tue, 15 Dec 2026 09:32:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797327128;
 b=Q0+LPyTyXtqVXogFPBqtcJUj+OfAvhm6EvtvPHR+GZJyszC1q1EkOhAdbuUUSmszWYRC
 DovvW7OB07LM5B4la2ARNIkyD0ogsZLb8nS/x5EQHXch/9kQa9930LmTFsfR2gk+owvpq
 b88GutKfMm0+6HBgnDHGDPFfnD3MBO26+3mkeC7W+hPtyAWhxV4VTPsQQAj2tJpDMEeX3
 eNzIX/Dw9UVM1bwyW3BSuoGnrSzY1450fNv/pDiiksNOO7ZbwsMgz7/he5bZwM6jiByBl
 iieoyyLH/lZfSOXOOZX3YR+6oBlvMsl/rleW3bZJ9zFx/tIuuH+exS54Us0PAxUAT1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797327128;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=FBLZfGWD68qey+bWiB0vEbHvbesCVLCrsM4CkscY7Wc=;
 b=1jae463hBRvKdjbl3Fb2XKQ5sSs4aks8tMNM3+vz5MwIZOioEhnNma391mHcY2JDY3uM
 A+KRq0ErS1I//EzKe+K5BYWDp3NuEhkSgmEo7JVdbX31jjDO+h/2yZYIkBmij6rdkxWfi
 jG5Xr60RA7uVtPbshDY1XZVQxj/hqq7LWDhOM96L4CopUQ9emWO8RfZZp3ZwQz/Ej/sDz
 d7LwVBEl1PToYCrfTCE6hvI+fZwXjgZRFvb0X6qooOWtCZxkdKxH6ns7AF4jfX2EGrjl/
 rSYhj+JJIr/NbTsSYoqb/IuA7vvLZrTW8jfskMqsG3eN8T39i6i/nDITvXlvYH4/GTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DEDFB1F0156A;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797327128;
 bh=FBLZfGWD68qey+bWiB0vEbHvbesCVLCrsM4CkscY7Wc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=IYZTNQ5RPuDBYUGJPUmhMlNHTrAGZDIPORUtyxDFIUfCNchvOhw4nf0s1c5SFXGUo
 QlQmFNEgNv8Qf8sKXSCsL/VJabhOfxFwVk7okqr1CW+697u11dWKjZDr5MAYKniESC
 +GS+Hm2HntFnKQosPls8/wnA9/96HBjZsOy2EN3ejrEoVqc/CCgkvyGPgqnth9ibRW
 xqWL2v6QfMvvqq0WvFq60tCnP4YO+I3I4qe3NYsy3MDiFlCVVQJ75JYu+1XR15wYBg
 bSi0YkAcsMevlN3Io/1aGEVlXY7eBzlYBzMf0vEW/o8zcEncUW9tAy+be9suBDFTh3
 AUX96LcygNz1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 649C054087;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 04:30:45 -0500
Subject: [PATCH v5 3/5] drm/amd/pm: show the smu8 overdrive sclk table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v5-3-e67f37990220@etsu.edu>
References: <20261215-smu8-overdrive-v5-0-e67f37990220@etsu.edu>
In-Reply-To: <20261215-smu8-overdrive-v5-0-e67f37990220@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Melissa Wen <mwen@igalia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797327124; l=6450;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=TWV5uTKNkQ3yC0B06J/X7Z29VSgGuj87LL+NrdiECg4=;
 b=fBtA8Jga6hMV0wuXm30PxdPxWwJSnY2t5IaQjnnMxB2+h7uKFqwoq0N8ZaL/+wT3bs38GYzhh
 I7sbUUQb16MDQSyEd8jFc162pGw7TvC1SEAhj+vFZL7Eyd9zMLb7rBl
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: hornejd@etsu.edu
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

Carrizo and Stoney upload up to eight graphics DPM levels to the SMU,
each with an engine clock and two voltages from the VBIOS dependency
tables: GfxVid for the graphics (VDDGFX) rail, and GnbVid.

Prepare overdrive support for them in the pp_od_clk_voltage format of
smu7: keep the VBIOS levels and the user's edits in struct
phm_odn_clock_levels as smu7 does, and print the edits as OD_SCLK and
the allowed ranges as OD_RANGE. Only the levels that the SMU enables
(PPSMC_MSG_GetMaxSclkLevel) are used, as the VBIOS table can list
more levels than the SMU enables. If the level count from the SMU wraps
to zero (a reply of 0xffffffff), overdrive stays disabled.

The engine clock may range from the lowest level up to the overdrive
limit of the VBIOS. Without a limit, the highest enabled level is used,
so only underclocking is possible, as smu7 and vega10 do since
commit 46defdd6fff7 ("drm/amd/pp: Allow underclocking when od table is
empty in vbios"). The voltage is limited to the range the VBIOS uses
for these levels and kept in mV as on smu7 and vega10, converted from
the VID with convert_to_vddc().

The levels are read after the first upload of the clock table to the
SMU, where the existing code first asks for the enabled levels, and
only once, so that a resume keeps the user's settings as on smu7 and
vega10.

Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    | 78 +++++++++++++++++++++-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h    |  7 ++
 2 files changed, 84 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index 0451988231fe..f8428c24fa71 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -880,6 +880,58 @@ static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const void *input)
 }
 
 
+static void smu8_init_od_settings(struct pp_hwmgr *hwmgr)
+{
+	struct smu8_hwmgr *data = hwmgr->backend;
+	struct phm_clock_voltage_dependency_table *vddc_table =
+				hwmgr->dyn_state.vddc_dependency_on_sclk;
+	struct phm_clock_voltage_dependency_table *vdd_gfx_table =
+				hwmgr->dyn_state.vdd_gfx_dependency_on_sclk;
+	struct phm_odn_clock_levels *od = &data->od_default_sclk;
+	struct amdgpu_device *adev = hwmgr->adev;
+	uint32_t i, mv;
+
+	/* on resume, keep the user's settings */
+	if (od->num_of_pl)
+		return;
+
+	if (!vddc_table || !vdd_gfx_table || !vddc_table->count ||
+	    vddc_table->count > ARRAY_SIZE(od->entries) ||
+	    vdd_gfx_table->count != vddc_table->count) {
+		dev_info(adev->dev,
+			 "OverDrive not supported by the sclk tables\n");
+		hwmgr->od_enabled = false;
+		return;
+	}
+
+	/* the VBIOS table can list more levels than the SMU enables */
+	od->num_of_pl = min(vddc_table->count, smu8_get_max_sclk_level(hwmgr));
+	if (!od->num_of_pl) {
+		dev_info(adev->dev,
+			 "OverDrive not supported: invalid SMU sclk level count\n");
+		hwmgr->od_enabled = false;
+		return;
+	}
+
+	data->od_min_vddc = U32_MAX;
+	data->od_max_vddc = 0;
+	for (i = 0; i < od->num_of_pl; i++) {
+		mv = convert_to_vddc((uint8_t)vdd_gfx_table->entries[i].v);
+		od->entries[i].clock = vddc_table->entries[i].clk;
+		od->entries[i].vddc = mv;
+		od->entries[i].enabled = true;
+		data->od_min_vddc = min(data->od_min_vddc, mv);
+		data->od_max_vddc = max(data->od_max_vddc, mv);
+	}
+
+	/* without an overdrive limit in the VBIOS, only allow underclocking */
+	if (!hwmgr->platform_descriptor.overdriveLimit.engineClock)
+		hwmgr->platform_descriptor.overdriveLimit.engineClock =
+			od->entries[od->num_of_pl - 1].clock;
+
+	data->od_edit_sclk = *od;
+}
+
 static int smu8_setup_asic_task(struct pp_hwmgr *hwmgr)
 {
 	int ret;
@@ -887,6 +939,8 @@ static int smu8_setup_asic_task(struct pp_hwmgr *hwmgr)
 	ret = smu8_upload_pptable_to_smu(hwmgr);
 	if (ret)
 		return ret;
+	if (hwmgr->od_enabled)
+		smu8_init_od_settings(hwmgr);
 	ret = smu8_init_sclk_limit(hwmgr);
 	if (ret)
 		return ret;
@@ -1536,7 +1590,8 @@ static int smu8_emit_clock_levels(struct pp_hwmgr *hwmgr,
 	struct smu8_hwmgr *data = hwmgr->backend;
 	struct phm_clock_voltage_dependency_table *sclk_table =
 			hwmgr->dyn_state.vddc_dependency_on_sclk;
-	uint32_t i, now;
+	const struct phm_odn_clock_levels *od = &data->od_edit_sclk;
+	uint32_t i, now, clk;
 	int size = *offset;
 
 	switch (type) {
@@ -1567,6 +1622,27 @@ static int smu8_emit_clock_levels(struct pp_hwmgr *hwmgr,
 				(SMU8_NUM_NBPMEMORYCLOCK - i == now) ? "*" :
 								       "");
 		break;
+	case OD_SCLK:
+		if (!hwmgr->od_enabled)
+			break;
+		size += sysfs_emit_at(buf, size, "%s:\n", "OD_SCLK");
+		for (i = 0; i < od->num_of_pl; i++)
+			size += sysfs_emit_at(buf, size, "%u: %10uMHz %10umV\n",
+					      i, od->entries[i].clock / 100,
+					      od->entries[i].vddc);
+		break;
+	case OD_RANGE:
+		if (!hwmgr->od_enabled)
+			break;
+		size += sysfs_emit_at(buf, size, "%s:\n", "OD_RANGE");
+		clk = data->od_default_sclk.entries[0].clock;
+		size += sysfs_emit_at(buf, size, "SCLK: %7uMHz", clk / 100);
+		clk = hwmgr->platform_descriptor.overdriveLimit.engineClock;
+		size += sysfs_emit_at(buf, size, " %10uMHz\n", clk / 100);
+		/* VDDC is the graphics (VDDGFX) rail of these APUs */
+		size += sysfs_emit_at(buf, size, "VDDC: %7umV %11umV\n",
+				      data->od_min_vddc, data->od_max_vddc);
+		break;
 	default:
 		break;
 	}
diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
index 05a06083e1b8..490fcc352a8f 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
@@ -25,6 +25,7 @@
 #define _SMU8_HWMGR_H_
 
 #include "cgs_common.h"
+#include "hardwaremanager.h"
 #include "ppatomctrl.h"
 
 #define SMU8_NUM_NBPSTATES               4
@@ -306,6 +307,12 @@ struct smu8_hwmgr {
 
 	uint32_t max_sclk_level;
 	uint32_t num_of_clk_entries;
+
+	/* overdrive: the VBIOS levels, the user's edits, the VDDGFX range */
+	struct phm_odn_clock_levels od_default_sclk;
+	struct phm_odn_clock_levels od_edit_sclk;
+	uint32_t od_min_vddc;		/* in mV */
+	uint32_t od_max_vddc;		/* in mV */
 };
 
 #endif /* _SMU8_HWMGR_H_ */

-- 
2.56.1


