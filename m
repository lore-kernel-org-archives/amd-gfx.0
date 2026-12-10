Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A91606A32F
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 10:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5qJVmGH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3843311206F;
	Thu, 10 Dec 2026 10:23:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6156811206F;
 Thu, 10 Dec 2026 10:23:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0DFAB4374C;
 Thu, 10 Dec 2026 10:23:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97261F0092B;
 Thu, 10 Dec 2026 10:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796898209;
 bh=LRuEvwbhwZz4FUE68+bttwR8w1tzUg4xNcehmJ5RJGg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=g5qJVmGHsvOs3cK9uiCZ9Xm6/wuxP9RbgmK4AEnAczBNd+AdnGTco+2RgYOyOlDD2
 NB8xdj6b+p5zx48jxjFxOD7n/0gNUKaPKJ811GH6WnsuIHb5qGih+KCcha/SaDg8J6
 TQVzSTmCoRpNpgZzf1sYMoshTcpMRcBuqXuX13DfV64kT/TG7mZyhUM0IFq8swlUcW
 s/QOdbjvSxLAoUdaN/3RYSeaWajhmLIgiFPwxAjAmq8txrc66OZk7dVPX2LzW8A9Ib
 RvlIFwDOHu/VDmcXUE2hf4esWUJ/Ex85qOlED+4bprxUZ19IbBEeyLPmnNZTn/7pBi
 BF/gf4BmwbUlg==
Message-ID: <sashiko-outbox-260799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] drm/amd/pm: show the smu8 overdrive sclk table
To: "Joshua Horne" <hornejd@etsu.edu>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-smu8-overdrive-v4-1-24f71f1ad13a@etsu.edu>
References: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
 <20261210-smu8-overdrive-v4-1-24f71f1ad13a@etsu.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:23:29 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/pm: OOB read in smu8_init_od_settings() when
  num_of_pl is 0
--

commit af411423de11b2c0c130a9737c5fa343f38f8be1
Author: Joshua Horne <hornejd@etsu.edu>

drm/amd/pm: show the smu8 overdrive sclk table

This commit initializes OverDrive SCLK state for SMU8 from the VBIOS
dependency tables and emits OD_SCLK and OD_RANGE in smu8_emit_clock_levels(=
).

> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/driver=
s/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> index 5a3f697a37a25..15a820b1e6b75 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> @@ -862,6 +862,51 @@ static int smu8_set_power_state_tasks(struct pp_hwmg=
r *hwmgr, const void *input)
>  }
> =20
> =20
> +static void smu8_init_od_settings(struct pp_hwmgr *hwmgr)
> +{

[ ... ]

> +	/* the VBIOS table can list more levels than the SMU enables */
> +	od->num_of_pl =3D min(vddc_table->count, smu8_get_max_sclk_level(hwmgr)=
);
> +	data->od_min_vddc =3D U32_MAX;
> +	data->od_max_vddc =3D 0;
> +	for (i =3D 0; i < od->num_of_pl; i++) {
> +		mv =3D convert_to_vddc((uint8_t)vdd_gfx_table->entries[i].v);
> +		od->entries[i].clock =3D vddc_table->entries[i].clk;
> +		od->entries[i].vddc =3D mv;
> +		od->entries[i].enabled =3D true;
> +		data->od_min_vddc =3D min(data->od_min_vddc, mv);
> +		data->od_max_vddc =3D max(data->od_max_vddc, mv);
> +	}
> +
> +	/* without an overdrive limit in the VBIOS, only allow underclocking */
> +	if (!hwmgr->platform_descriptor.overdriveLimit.engineClock)
> +		hwmgr->platform_descriptor.overdriveLimit.engineClock =3D
> +			od->entries[od->num_of_pl - 1].clock;

[Severity: Medium]
Can od->entries[od->num_of_pl - 1] read out of bounds here when od->num_of_=
pl
is 0?

smu8_send_msg_to_smc_with_parameter() treats any non-zero response register
value as success, so an SMU or MMIO read fault returning 0xffffffff leaves
data->max_sclk_level at 0xffffffff, which smu8_get_max_sclk_level() then
wraps to 0:

smu8_hwmgr.c:smu8_get_max_sclk_level() {
	if (data->max_sclk_level =3D=3D 0) {
		smum_send_msg_to_smc(hwmgr,
				PPSMC_MSG_GetMaxSclkLevel,
				&data->max_sclk_level);
		data->max_sclk_level +=3D 1;
	}
	return data->max_sclk_level;
}

When od->num_of_pl is 0 and overdriveLimit.engineClock is unset,
od->num_of_pl - 1 underflows uint32_t to 0xffffffffU and reads out of bounds
past od->entries[].  Even with a non-zero overdriveLimit.engineClock,
hwmgr->od_enabled stays true with od_min_vddc left at U32_MAX and od_max_vd=
dc
at 0.

Checking !od->num_of_pl right after computing it and setting
hwmgr->od_enabled =3D false would avoid the out-of-bounds read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-smu8-overd=
rive-v4-0-24f71f1ad13a@etsu.edu?part=3D1
