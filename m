Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F232B606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 03:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cA4u2CZY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5575210E537;
	Wed, 16 Dec 2026 03:53:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BE5B10E52E;
 Wed, 16 Dec 2026 03:52:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29C26618B0;
 Wed, 16 Dec 2026 03:52:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797393167;
 b=sQIY8ASZ+TSWKAhtIycaYGgsKIcQgu9+dSZJ8BZQQY+LFZSpv/EE3mUZiojaUV2XHkgu
 mEwvyjSxZu+TKr31ixNqASNAvS2QXvTWM9b02SHNsjVLFnyWcZrJEy+iuDFCE9Vn7dcwq
 klst7L5pS3JYfVIBhaYBTI26bA1V9q/ZEqdWgOQcog05SmoyNrEiNdYcuxGK0cH6ehx1N
 3P+8NZddvLwZdQYrXweT3ZRWO2OQQc9wYm7BBYoSZeGuipU79bgjC9aLGsTupsXbEY4u4
 RgkXr3PIOALlNz+ODoMC9INjqzNuF7Nn4bS5+2Z+tgoP7Fg74F4R/jZM9B5yHiB85fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797393167;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=EkXelDso/RPz/yFN6iQUVdVJd9wCfsUdO3LVvRNtZV4=;
 b=TARFA41qlsSMro9t9gHsF74prFSZN5c/MxzUEbFGt+eB3Lkz+M9wGL9YqfZRpFBkXnRM
 JssTw2lBYu21QYT1EHJJT8Uh65P0/U0IQ/jqYhNVlWUk+M4jQtwpVTglGTCqTrDa8BIUq
 1P2Lidh2V1r0TeA6cQdUWxuWsqJlWNefva359TsRhhfg8hgsUKCLG3j8tVxc0uab8Vjk0
 Vw17Ax4xlA8bwblssxtcMShRPmX5Q3P7qBXzxf1UxekuimeGnz5J5yypmZ3Mj2eF75/jm
 KuNHNH4YL9SYMEk7BjxU+m84PUiV7iz3kpr4fWAijiiWj5ThUxDm9ePWz4g6I9cs/+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8E1511F01567;
 Wed, 16 Dec 2026 03:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797393167;
 bh=EkXelDso/RPz/yFN6iQUVdVJd9wCfsUdO3LVvRNtZV4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=cA4u2CZYIswSB2590mwFeSE6rjMb7AXtWKRo9FqDK4lFNESETTHOitmTVpALYi4d+
 mbCRQ6lOdse2wc/fkr/u+CnB+wOpjoOyaaUG50Oyl4hQIzvvkZp08WwvJUwtW3DC3R
 jTt2nG7UZqXqDz91TJEtuYMV30RjgeIFZUs0Fgaid7lseDy441xXWTMR2NMMMrI8YU
 6RIBJJvg7DuQmfrLH0UXrwpQs+XbL7ZqDaFGrx1esjSzgwrn1L6N2py1BRBb4h7vY3
 /EBePBIzc6tqj2s+NWIRzbpfg1BVR0ZO0ZOviLdYdH0dcyznHK32bzjRJSgtFQtdGm
 6bXDl96Zbyh0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1CEF2544D6;
 Wed, 16 Dec 2026 03:52:46 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 22:50:12 -0500
Subject: [PATCH v6 4/5] drm/amd/pm: allow editing the smu8 overdrive sclk table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v6-4-0182380f79f6@etsu.edu>
References: <20261215-smu8-overdrive-v6-0-0182380f79f6@etsu.edu>
In-Reply-To: <20261215-smu8-overdrive-v6-0-0182380f79f6@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Melissa Wen <mwen@igalia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797393164; l=14479;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=s7Fma7avfAraE3s6P2wCd5GpmdMsiy0bHdFNKx4juS0=;
 b=KM9Sbp7mx6V6b/nVsoz2mys4oPFWbOOozf6iKnIfupJn1r/vnf9F4fDqWvJwH2JashyaAx16x
 VzbDGKGByFdAR5wcZwUB6fA43cb2+Wa3kRLZkPcmFremjvUcyUeTpre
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

Implement the "s <level> <MHz> <mV>", "r" and "c" commands of
pp_od_clk_voltage for Carrizo and Stoney.

The levels given in one write are checked against OD_RANGE and applied
all or none. A new clock is rounded to the one the engine PLL produces,
as reported by the ComputeMemoryEnginePLL table; if that lookup fails,
the write is refused. OD_SCLK and OD_RANGE show whole MHz, so a level
written back with the clock OD_SCLK shows or with its VBIOS clock keeps
that exact clock, and the OD_RANGE maximum stands for the exact limit.
A voltage between two VID steps is rounded up by convert_to_vid().

A commit is refused unless the clocks increase from level to level, as
the level lookups search them in order. The power states refer to the
levels by clock and can also refer to the levels that the SMU does not
enable, which keep their VBIOS clocks. So two levels cannot share a
clock, and a changed clock cannot be that of a level the SMU does not
enable.

As on smu7 and vega10, a commit only marks the table as pending. It
keeps a copy of the checked levels, and only that copy is uploaded, so
an edit written between the commit and the upload is not uploaded
unchecked, as smu_v13_0_0 and smu_v13_0_7 do since commit 39b867f6a463
("drm/amd/pm: preserve committed OD features for SMU 13.0.0/13.0.7").
The power state readjustment that follows the commit writes the clocks
and VDDGFX voltages into the dependency tables and uploads them through
smu8_upload_pptable_to_smu(), the path used at init and resume, so the
settings also survive suspend. GnbVid keeps its VBIOS value. The power
states refer to the levels by clock and are read by
amdgpu_dpm_get_sclk(), so update them as well, like
vega10_odn_update_power_state() does.

If the upload fails, the dependency tables go back to the table the SMU
has and the commit stays pending, so the next power state readjustment
tries again. The power states are only updated after a successful
upload, and the rest of that readjustment still runs, for the table
the SMU has. User space is not told: power_state_management()
ignores the result of phm_set_power_state().

smu8_update_sclk_limit() sends the display's minimum engine clock to the
SMU as a level index, but only when that clock changes. A successful
upload sets the cached clock to U32_MAX, so the minimum is looked up
again in the new table. With the highest level underclocked below that
minimum, the lookup has to select the highest enabled level, which needs
"drm/amd/pm: keep smu8 sclk level lookups within the table" and
"drm/amd/pm: keep smu8 sclk level lookups within the enabled levels".

When DPM is enabled, also on resume, smu8_program_bootup_state() limits
the SMU to the levels of the VBIOS bootup clock. If that clock lies
between two level clocks, which an edit can cause, the lowest level at
or above it is higher than the highest level at or below it; send the
lower one as the minimum as well. Without overdrive, this changes the
levels sent only for a VBIOS whose bootup clock lies between two level
clocks.

The SMU accepts the new table at runtime.

Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    | 287 ++++++++++++++++++++-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h    |   2 +
 2 files changed, 277 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index 9b502e158be8..258e8d981f6b 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -864,9 +864,100 @@ static int smu8_update_low_mem_pstate(struct pp_hwmgr *hwmgr, const void *input)
 	return 0;
 }
 
+static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr);
+
+static void smu8_od_update_power_state(struct pp_hwmgr *hwmgr,
+				       struct pp_power_state *ps,
+				       const struct phm_clock_voltage_dependency_record *old)
+{
+	struct smu8_hwmgr *data = hwmgr->backend;
+	const struct phm_odn_clock_levels *od = &data->od_commit_sclk;
+	struct smu8_power_state *smu8_ps;
+	struct smu8_power_level *level;
+	uint32_t i, j;
+
+	if (!ps)
+		return;
+
+	smu8_ps = cast_smu8_power_state(&ps->hardware);
+	if (!smu8_ps)
+		return;
+
+	for (i = 0; i < smu8_ps->level; i++) {
+		level = &smu8_ps->levels[i];
+		for (j = 0; j < od->num_of_pl; j++) {
+			if (level->engineClock == old[j].clk) {
+				level->engineClock = od->entries[j].clock;
+				break;
+			}
+		}
+	}
+}
+
+static int smu8_od_upload_sclk_table(struct pp_hwmgr *hwmgr)
+{
+	struct smu8_hwmgr *data = hwmgr->backend;
+	const struct phm_odn_clock_levels *od = &data->od_commit_sclk;
+	struct phm_clock_voltage_dependency_table *vddc_table =
+				hwmgr->dyn_state.vddc_dependency_on_sclk;
+	struct phm_clock_voltage_dependency_table *vdd_gfx_table =
+				hwmgr->dyn_state.vdd_gfx_dependency_on_sclk;
+	struct phm_clock_voltage_dependency_record old_vddc[SMU8_MAX_HARDWARE_POWERLEVELS];
+	struct phm_clock_voltage_dependency_record old_gfx[SMU8_MAX_HARDWARE_POWERLEVELS];
+	struct pp_power_state *ps;
+	uint32_t i;
+	int ret;
+
+	for (i = 0; i < od->num_of_pl; i++) {
+		old_vddc[i] = vddc_table->entries[i];
+		old_gfx[i] = vdd_gfx_table->entries[i];
+		vddc_table->entries[i].clk = od->entries[i].clock;
+		vdd_gfx_table->entries[i].clk = od->entries[i].clock;
+		vdd_gfx_table->entries[i].v =
+			convert_to_vid(od->entries[i].vddc);
+	}
+
+	/* on failure, the update stays pending for the next readjustment */
+	ret = smu8_upload_pptable_to_smu(hwmgr);
+	if (ret) {
+		for (i = 0; i < od->num_of_pl; i++) {
+			vddc_table->entries[i] = old_vddc[i];
+			vdd_gfx_table->entries[i] = old_gfx[i];
+		}
+		return ret;
+	}
+
+	/* the power states refer to the levels by clock */
+	ps = hwmgr->ps;
+	for (i = 0; i < hwmgr->num_ps; i++) {
+		smu8_od_update_power_state(hwmgr, ps, old_vddc);
+		ps = (struct pp_power_state *)
+			((unsigned long)ps + hwmgr->ps_size);
+	}
+	smu8_od_update_power_state(hwmgr, hwmgr->current_ps, old_vddc);
+	smu8_od_update_power_state(hwmgr, hwmgr->request_ps, old_vddc);
+
+	smu8_populate_umdpstate_clocks(hwmgr);
+
+	/*
+	 * The SMU gets the display minimum as a level index, which may differ
+	 * in the new table: make smu8_update_sclk_limit() send it again.
+	 */
+	data->sclk_dpm.hard_min_clk = U32_MAX;
+	data->od_update_pending = false;
+
+	return 0;
+}
+
 static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const void *input)
 {
-	int ret = 0;
+	struct smu8_hwmgr *data = hwmgr->backend;
+	int od_ret = 0;
+	int ret;
+
+	/* if the upload fails, the steps below apply to the table the SMU has */
+	if (data->od_update_pending)
+		od_ret = smu8_od_upload_sclk_table(hwmgr);
 
 	smu8_update_sclk_limit(hwmgr);
 	smu8_set_deep_sleep_sclk_threshold(hwmgr);
@@ -876,7 +967,7 @@ static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const void *input)
 		return ret;
 	smu8_update_low_mem_pstate(hwmgr, input);
 
-	return 0;
+	return od_ret;
 }
 
 
@@ -1029,23 +1120,26 @@ static int smu8_stop_dpm(struct pp_hwmgr *hwmgr)
 static int smu8_program_bootup_state(struct pp_hwmgr *hwmgr)
 {
 	struct smu8_hwmgr *data = hwmgr->backend;
+	uint32_t min_level, max_level;
 
 	data->sclk_dpm.soft_min_clk = data->sys_info.bootup_engine_clock;
 	data->sclk_dpm.soft_max_clk = data->sys_info.bootup_engine_clock;
 
+	min_level = smu8_get_sclk_level(hwmgr, data->sclk_dpm.soft_min_clk,
+					PPSMC_MSG_SetSclkSoftMin);
+	max_level = smu8_get_sclk_level(hwmgr, data->sclk_dpm.soft_max_clk,
+					PPSMC_MSG_SetSclkSoftMax);
+	/*
+	 * A bootup clock between two level clocks, which edited levels can also
+	 * cause, makes the minimum level higher than the maximum.
+	 */
+	min_level = min(min_level, max_level);
+
 	smum_send_msg_to_smc_with_parameter(hwmgr,
-				PPSMC_MSG_SetSclkSoftMin,
-				smu8_get_sclk_level(hwmgr,
-				data->sclk_dpm.soft_min_clk,
-				PPSMC_MSG_SetSclkSoftMin),
-				NULL);
+				PPSMC_MSG_SetSclkSoftMin, min_level, NULL);
 
 	smum_send_msg_to_smc_with_parameter(hwmgr,
-				PPSMC_MSG_SetSclkSoftMax,
-				smu8_get_sclk_level(hwmgr,
-				data->sclk_dpm.soft_max_clk,
-				PPSMC_MSG_SetSclkSoftMax),
-				NULL);
+				PPSMC_MSG_SetSclkSoftMax, max_level, NULL);
 
 	return 0;
 }
@@ -2085,6 +2179,174 @@ static void smu8_dpm_powergate_vce(struct pp_hwmgr *hwmgr, bool bgate)
 	}
 }
 
+static int smu8_od_real_sclk(struct pp_hwmgr *hwmgr, uint32_t *clk)
+{
+	pp_atomctrl_clock_dividers_kong dividers;
+	int ret;
+
+	ret = atomctrl_get_engine_pll_dividers_kong(hwmgr, *clk, &dividers);
+	if (ret)
+		return ret;
+	if (!dividers.real_clock)
+		return -EINVAL;
+
+	*clk = dividers.real_clock;
+	return 0;
+}
+
+static int smu8_od_edit_sclk_level(struct pp_hwmgr *hwmgr,
+				   struct phm_odn_clock_levels *od,
+				   long level, long mhz, long mv)
+{
+	struct smu8_hwmgr *data = hwmgr->backend;
+	struct amdgpu_device *adev = hwmgr->adev;
+	uint32_t min_clk, max_clk, clk;
+	int ret;
+
+	min_clk = data->od_default_sclk.entries[0].clock;
+	max_clk = hwmgr->platform_descriptor.overdriveLimit.engineClock;
+
+	if (level < 0 || level >= od->num_of_pl) {
+		dev_info(adev->dev,
+			 "OD sclk level %ld is out of range [0 - %u]\n",
+			 level, od->num_of_pl - 1);
+		return -EINVAL;
+	}
+
+	if (mhz < min_clk / 100 || mhz > max_clk / 100) {
+		dev_info(adev->dev,
+			 "OD engine clock is out of range [%u - %u] MHz\n",
+			 min_clk / 100, max_clk / 100);
+		return -EINVAL;
+	}
+
+	if (mv < data->od_min_vddc || mv > data->od_max_vddc) {
+		dev_info(adev->dev, "OD voltage is out of range [%u - %u] mV\n",
+			 data->od_min_vddc, data->od_max_vddc);
+		return -EINVAL;
+	}
+
+	/*
+	 * OD_SCLK and OD_RANGE show whole MHz: map a level's shown or VBIOS
+	 * clock and the OD_RANGE maximum back to the exact clocks.
+	 */
+	clk = mhz * 100;
+	if (clk == od->entries[level].clock / 100 * 100) {
+		clk = od->entries[level].clock;
+	} else if (clk == data->od_default_sclk.entries[level].clock / 100 * 100) {
+		clk = data->od_default_sclk.entries[level].clock;
+	} else {
+		if (clk == max_clk / 100 * 100)
+			clk = max_clk;
+		ret = smu8_od_real_sclk(hwmgr, &clk);
+		if (ret) {
+			dev_err(adev->dev,
+				"Failed to get the PLL dividers for %u.%02u MHz\n",
+				clk / 100, clk % 100);
+			return ret;
+		}
+	}
+
+	if (clk < min_clk || clk > max_clk) {
+		dev_info(adev->dev,
+			 "OD engine clock %u.%02u MHz is out of range\n",
+			 clk / 100, clk % 100);
+		return -EINVAL;
+	}
+
+	od->entries[level].clock = clk;
+	/* a voltage between two VID steps is rounded up */
+	od->entries[level].vddc = convert_to_vddc(convert_to_vid(mv));
+
+	return 0;
+}
+
+static int smu8_od_commit_sclk_table(struct pp_hwmgr *hwmgr)
+{
+	struct smu8_hwmgr *data = hwmgr->backend;
+	struct phm_odn_clock_levels *od = &data->od_edit_sclk;
+	struct phm_clock_voltage_dependency_table *table =
+				hwmgr->dyn_state.vddc_dependency_on_sclk;
+	struct amdgpu_device *adev = hwmgr->adev;
+	uint32_t i, j, clk;
+
+	for (i = 0; i < od->num_of_pl; i++) {
+		clk = od->entries[i].clock;
+		if (i && clk <= od->entries[i - 1].clock) {
+			dev_info(adev->dev, "OD sclk levels must increase\n");
+			return -EINVAL;
+		}
+
+		/*
+		 * The power states refer to the levels by clock and can also
+		 * refer to the levels that the SMU does not enable, which keep
+		 * their VBIOS clocks. A new clock equal to one of those would
+		 * move such a power state to this level on the next commit.
+		 */
+		if (clk == data->od_default_sclk.entries[i].clock)
+			continue;
+		for (j = od->num_of_pl; j < table->count; j++) {
+			if (clk == table->entries[j].clk) {
+				dev_info(adev->dev,
+					 "OD sclk %u.%02u MHz is the clock of a disabled level\n",
+					 clk / 100, clk % 100);
+				return -EINVAL;
+			}
+		}
+	}
+
+	/* the upload after a commit uses this copy, not later edits */
+	data->od_commit_sclk = *od;
+	data->od_update_pending = true;
+
+	return 0;
+}
+
+static int smu8_odn_edit_dpm_table(struct pp_hwmgr *hwmgr,
+				   enum PP_OD_DPM_TABLE_COMMAND type,
+				   long *input, uint32_t size)
+{
+	struct smu8_hwmgr *data = hwmgr->backend;
+	struct amdgpu_device *adev = hwmgr->adev;
+	struct phm_odn_clock_levels od;
+	uint32_t i;
+	int ret;
+
+	if (!hwmgr->od_enabled) {
+		dev_info(adev->dev, "OverDrive feature not enabled\n");
+		return -EINVAL;
+	}
+
+	switch (type) {
+	case PP_OD_EDIT_SCLK_VDDC_TABLE:
+		break;
+	case PP_OD_RESTORE_DEFAULT_TABLE:
+		data->od_edit_sclk = data->od_default_sclk;
+		return 0;
+	case PP_OD_COMMIT_DPM_TABLE:
+		return smu8_od_commit_sclk_table(hwmgr);
+	default:
+		return -EINVAL;
+	}
+
+	if (!input || !size || size % 3) {
+		dev_info(adev->dev,
+			 "OD sclk input must be <level> <MHz> <mV>\n");
+		return -EINVAL;
+	}
+
+	od = data->od_edit_sclk;
+	for (i = 0; i < size; i += 3) {
+		ret = smu8_od_edit_sclk_level(hwmgr, &od, input[i],
+					      input[i + 1], input[i + 2]);
+		if (ret)
+			return ret;
+	}
+	data->od_edit_sclk = od;
+
+	return 0;
+}
+
 static const struct pp_hwmgr_func smu8_hwmgr_funcs = {
 	.backend_init = smu8_hwmgr_backend_init,
 	.backend_fini = smu8_hwmgr_backend_fini,
@@ -2115,6 +2377,7 @@ static const struct pp_hwmgr_func smu8_hwmgr_funcs = {
 	.dynamic_state_management_disable = smu8_disable_dpm_tasks,
 	.notify_cac_buffer_info = smu8_notify_cac_buffer_info,
 	.get_thermal_temperature_range = smu8_get_thermal_temperature_range,
+	.odn_edit_dpm_table = smu8_odn_edit_dpm_table,
 };
 
 int smu8_init_function_pointers(struct pp_hwmgr *hwmgr)
diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
index 7ac821ed5bac..1adc76cb3364 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
@@ -311,8 +311,10 @@ struct smu8_hwmgr {
 	/* overdrive */
 	struct phm_odn_clock_levels od_default_sclk;
 	struct phm_odn_clock_levels od_edit_sclk;
+	struct phm_odn_clock_levels od_commit_sclk;
 	uint32_t od_min_vddc;		/* in mV */
 	uint32_t od_max_vddc;		/* in mV */
+	bool od_update_pending;
 };
 
 #endif /* _SMU8_HWMGR_H_ */

-- 
2.56.1


