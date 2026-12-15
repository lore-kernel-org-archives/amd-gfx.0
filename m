Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D88606A324
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 09:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNW49ZW+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28E6810FCE8;
	Tue, 15 Dec 2026 09:32:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D733C10E854;
 Tue, 15 Dec 2026 09:32:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BAC9644F6F;
 Tue, 15 Dec 2026 09:32:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797327128;
 b=yw3nII7erz8EumkmHXnjgLj+tQ33SICw2OSeWi5aULe7BevR+8uAQQP8wAY61oaweYa1
 77gf/Cy6EIj6lZu970FpCHuUbAsp8GCW4APEfX3N+tJii8topvIUFDzyN+NdDAyF2zaet
 fB7+oVUsjNXs2jfgra2bdt1a3ToJFoE1jZWxSK++9n/jRaIspP0JenAWevzR9NxbCESQA
 Naupc6thUREWI1A150iuGG2CJyRkBC6aNb10E+Wa72Z7vIZZIw+keGrq1dMtUvPZ4LBkH
 TqNQ/vR7jO+g1ExzhZHXvAo7UAqBYLX2Wj1fIGWzG7EyvuEYYM+cNg2LzMEkaJ3orFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797327128;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=a1D5VmN+V0nWXxQ/kxdCK+oCLzMGplpwe+AzOsIu7Ac=;
 b=EGYk8Wt1ambWqJyOC9TtOyVINAo1xQ/l78b5oQBS9gfb1TcMvMwcmsKXDjVmsCl9OLQb
 2tFCqsWnrtIil5zyxUvq7E6roAPgUqpqD3jVDy7ARs5VSRyNVzZpQcbGZIMvj41JLPeY3
 T+Q4OSnwXUD6UkAPNNtD3GpFTV9WZpm2nMNeahB1sUxEfC6H2KQXIvi5e+tHcbd9Lj82n
 eyzzh/Or1Uw2R+LXffsHDHEQ8/ZPUXJijKB0VEeWKdwcJ02+ruEYpR/oi9w0x7bV4JQDH
 p5P7YAnhGUXbNXCZcdg3+FdXphFo4NTjFBbnDvyxB+QwnjDWyKQwupjCmCAr34LhWUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1725C1F01568;
 Tue, 15 Dec 2026 09:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797327128;
 bh=a1D5VmN+V0nWXxQ/kxdCK+oCLzMGplpwe+AzOsIu7Ac=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=jNW49ZW+AM6Yfqt9PrxwK8Fh3We2riOyhHJsvSiELpcnuVsVoW6wkjB44f9xM5Xiw
 U5xmkYacyATO7MvscGFwmrT0jqlwQfzIqhpTpIS2ub0XKBFoFjPWjl9bXBeZpRP45g
 +WxJxWsx4sKFRJwThGn8TYyS3Q8RzGDxYh7WMWIPNvYSobGHY44YRJp5alG3B5mcTO
 ln025/3XnAWts7mnjQx6m+p8zGsL4OwOOaBkPYVoCdamE/f7DclcGqVHTBz6/VadfD
 Rh5mPwhvag5qSHQjOQhotovKLvjbRK0hGxk0uLhvAI8yVgTbAt1l81KmAm7pGiZ8LF
 39ocNJm1XRIHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9310C5408B;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 04:30:46 -0500
Subject: [PATCH v5 4/5] drm/amd/pm: allow editing the smu8 overdrive sclk table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v5-4-e67f37990220@etsu.edu>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797327124; l=13793;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=LmtgHc9/CP+GTTAo3AMJ3ptoRORaFWFetH70gcmjDlk=;
 b=jxIgn5EsuS1DPN3tiQH2DQVcCncODyOzJ1R0ng9TcrcfL8co0H63HTEen873E/SFyfSv6/Nbu
 ffETtYFsmogC1fO31145KGc6Ktm422ZvHw0ULWxb+yiJ6lCxU0jZQCP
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

smu8_update_sclk_limit() sends the display's minimum engine clock to
the SMU as a level index, but only when that clock changes. The upload
clears the cached clock, so the minimum is looked up again in the new
table. With the highest level underclocked below that minimum, the
lookup has to select the highest enabled level, which needs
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
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    | 279 ++++++++++++++++++++-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h    |   4 +-
 2 files changed, 272 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index f8428c24fa71..c89058083392 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -864,10 +864,97 @@ static int smu8_update_low_mem_pstate(struct pp_hwmgr *hwmgr, const void *input)
 	return 0;
 }
 
+static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr);
+
+static void smu8_od_update_power_state(struct pp_hwmgr *hwmgr,
+				       struct pp_power_state *ps)
+{
+	struct smu8_hwmgr *data = hwmgr->backend;
+	const struct phm_odn_clock_levels *od = &data->od_commit_sclk;
+	const struct phm_clock_voltage_dependency_table *old =
+				hwmgr->dyn_state.vddc_dependency_on_sclk;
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
+			if (level->engineClock == old->entries[j].clk) {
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
+	struct pp_power_state *ps;
+	uint32_t i;
+	int ret;
+
+	/* the power states refer to the levels by clock, update them first */
+	ps = hwmgr->ps;
+	for (i = 0; i < hwmgr->num_ps; i++) {
+		smu8_od_update_power_state(hwmgr, ps);
+		ps = (struct pp_power_state *)
+			((unsigned long)ps + hwmgr->ps_size);
+	}
+	smu8_od_update_power_state(hwmgr, hwmgr->current_ps);
+	smu8_od_update_power_state(hwmgr, hwmgr->request_ps);
+
+	/* only GfxVid is edited, GnbVid keeps its VBIOS value */
+	for (i = 0; i < od->num_of_pl; i++) {
+		vddc_table->entries[i].clk = od->entries[i].clock;
+		vdd_gfx_table->entries[i].clk = od->entries[i].clock;
+		vdd_gfx_table->entries[i].v =
+			convert_to_vid(od->entries[i].vddc);
+	}
+
+	smu8_populate_umdpstate_clocks(hwmgr);
+
+	/*
+	 * The SMU gets the display minimum as a level index, which may differ
+	 * in the new table: make smu8_update_sclk_limit() send it again.
+	 */
+	data->sclk_dpm.hard_min_clk = 0;
+
+	/*
+	 * If the SMU did not get the new table, keep the update pending so
+	 * that smu8_set_power_state_tasks() tries again.
+	 */
+	ret = smu8_upload_pptable_to_smu(hwmgr);
+	if (!ret)
+		data->od_update_pending = false;
+
+	return ret;
+}
+
 static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const void *input)
 {
+	struct smu8_hwmgr *data = hwmgr->backend;
 	int ret = 0;
 
+	if (data->od_update_pending) {
+		ret = smu8_od_upload_sclk_table(hwmgr);
+		if (ret)
+			return ret;
+	}
+
 	smu8_update_sclk_limit(hwmgr);
 	smu8_set_deep_sleep_sclk_threshold(hwmgr);
 	smu8_set_watermark_threshold(hwmgr);
@@ -1030,23 +1117,26 @@ static int smu8_stop_dpm(struct pp_hwmgr *hwmgr)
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
@@ -2086,6 +2176,174 @@ static void smu8_dpm_powergate_vce(struct pp_hwmgr *hwmgr, bool bgate)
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
@@ -2116,6 +2374,7 @@ static const struct pp_hwmgr_func smu8_hwmgr_funcs = {
 	.dynamic_state_management_disable = smu8_disable_dpm_tasks,
 	.notify_cac_buffer_info = smu8_notify_cac_buffer_info,
 	.get_thermal_temperature_range = smu8_get_thermal_temperature_range,
+	.odn_edit_dpm_table = smu8_odn_edit_dpm_table,
 };
 
 int smu8_init_function_pointers(struct pp_hwmgr *hwmgr)
diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
index 490fcc352a8f..7414e816d0ff 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
@@ -308,11 +308,13 @@ struct smu8_hwmgr {
 	uint32_t max_sclk_level;
 	uint32_t num_of_clk_entries;
 
-	/* overdrive: the VBIOS levels, the user's edits, the VDDGFX range */
+	/* overdrive: VBIOS, edited and committed levels, VDDGFX range */
 	struct phm_odn_clock_levels od_default_sclk;
 	struct phm_odn_clock_levels od_edit_sclk;
+	struct phm_odn_clock_levels od_commit_sclk;
 	uint32_t od_min_vddc;		/* in mV */
 	uint32_t od_max_vddc;		/* in mV */
+	bool od_update_pending;		/* committed, not uploaded yet */
 };
 
 #endif /* _SMU8_HWMGR_H_ */

-- 
2.56.1


