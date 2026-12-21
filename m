Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9D1606F678
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 18:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNRHFVes
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 409AB10F999;
	Mon, 21 Dec 2026 18:48:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9558110F999;
 Mon, 21 Dec 2026 18:48:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6E28860F07;
 Mon, 21 Dec 2026 18:48:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076AB1F000D9;
 Mon, 21 Dec 2026 18:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797878902;
 bh=NV1+BgBtqgUsxLgKhWMNm8Ja326hNIjtNtLcKS1s2y0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NNRHFVeslvn2zXrApl3wKSlGLjhN2odajdcDUmHpeJTXMAkIYgkfmQYlX7SlpU2lc
 KmI0s/M2BxEXUEkqktw+yPrjcMDOdspGoP50EkL5dHwfBbRmPGkW+JIk0QmUGCypJ6
 ced3kusCwI3dFyypkbB9eA3Wx0xkPDL6F+Kv7p6akkYihKYXFCrw0CjVRlMZzPIoSu
 q0+IOg0xxrkCTHSwkWb/6gWjN4QnK/1uKbXZWjt4nYhM895+q6bfJLzpeMQQ+uQdTB
 gmpu6OJpAJUd2NFZPLbYEVp7wr1YG2DW2Qo4mwfmoO1Oj36uvHFACMdVHOh71jsqBu
 HVfYt4ZQdDp0A==
Message-ID: <sashiko-outbox-282565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amd/display: Update HDMI link rate and
 DSC handling for DCN60
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-494-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-494-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:48:21 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: double-counted dsc_padding on DCN60 ODM DSC
  updates
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] drm/amd/display: invalid downcast in dsc401_validate_stream()
  [1]
--

commit 0043191cd0564b5e48e72644a08e0cab11dd0cfb
Author: Relja Vojvodic <Relja.Vojvodic@amd.com>

drm/amd/display: Update HDMI link rate and DSC handling for DCN60

This commit adds 16 and 20 Gbps HDMI FRL link rate cases, updates DCN60
DSC max_image_width and slice_width calculations, switches DCN60 HPO FRL
stream attribute programming to the DCN401 helper, and honors
skip_detection_link_training for HDMI FRL detection.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c b/drive=
rs/gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c
> index 0cfedd4268c67..5bb4ed1d1ba73 100644
> --- a/drivers/gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c
> +++ b/drivers/gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c
> @@ -60,7 +60,7 @@ void dsc60_construct(struct dcn60_dsc *dsc,
>  	dsc->dsc_shift =3D dsc_shift;
>  	dsc->dsc_mask =3D dsc_mask;
> =20
> -	dsc->max_image_width =3D 5184;
> +	dsc->max_image_width =3D 5760;
>  }
> =20
>  static void dsc60_init_reg_values(struct dsc60_reg_values *reg_vals)

[Severity: High]
This problem wasn't introduced by this patch, but does
dsc401_validate_stream() [1] ever see this updated max_image_width
value on DCN60?

dcn60_dsc_funcs wires .dsc_validate_stream to dsc401_validate_stream(),
which downcasts the struct dcn60_dsc instance via TO_DCN401_DSC().
Because dcn60_dsc embeds a larger dsc60_reg_values member than
dcn401_dsc, max_image_width sits at a different offset.

As a result, dsc401_validate_stream() reads zero-initialized padding
instead of 5760, so the pic_width > max_image_width check unconditionally
fails and prevents DSC modes from being enabled on DCN60.

> @@ -181,7 +181,7 @@ static bool dsc60_prepare_config(const struct dsc_con=
fig *dsc_cfg, struct dsc60_
> =20
>  	// TODO: in addition to validating slice height (pic height must be div=
isible by slice height),
>  	// see what happens when the same condition doesn't apply for slice_wid=
th/pic_width.
> -	dsc_reg_vals->pps.slice_width =3D (u16)(dsc_cfg->pic_width / dsc_cfg->d=
c_dsc_cfg.num_slices_h);
> +	dsc_reg_vals->pps.slice_width =3D (u16)((dsc_cfg->pic_width + dsc_cfg->=
dsc_padding + dsc_cfg->dc_dsc_cfg.num_slices_h - 1) / dsc_cfg->dc_dsc_cfg.n=
um_slices_h);
>  	dsc_reg_vals->pps.slice_height =3D (u16)(dsc_cfg->pic_height / dsc_cfg-=
>dc_dsc_cfg.num_slices_v);
> =20
>  	ASSERT(dsc_reg_vals->pps.slice_height * dsc_cfg->dc_dsc_cfg.num_slices_=
v =3D=3D dsc_cfg->pic_height);

[Severity: Medium]
Can adding dsc_cfg->dsc_padding here double-count dsc_hactive_padding on
DCN60 ODM updates?

On DCN60, dcn50_program_front_end_for_ctx() unconditionally runs the
block-sequence path, reaching hwss_dsc_calculate_and_set_config() via
dcn401_update_odm_sequence() -> dcn401_add_dsc_sequence_for_odm_change(),
which passes dsc_hactive_padding in both pic_width and dsc_padding:

drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c:hwss_dsc_calculate_an=
d_set_config() {
	...
	dsc_cfg.pic_width =3D (stream->timing.h_addressable + top_pipe->dsc_paddin=
g_params.dsc_hactive_padding +
			stream->timing.h_border_left + stream->timing.h_border_right) / opp_cnt;
	...
	dsc_cfg.dc_dsc_cfg.num_slices_h /=3D opp_cnt;
	dsc_cfg.dsc_padding =3D top_pipe->dsc_padding_params.dsc_hactive_padding;

	/* Set DSC configuration */
	if (dsc->funcs->dsc_set_config)
		dsc->funcs->dsc_set_config(dsc, &dsc_cfg,
			&params->dsc_calculate_and_set_config_params.dsc_optc_cfg);
}

Whenever dsc_hactive_padding is non-zero during an ODM update,
slice_width is inflated by the extra undivided padding.  This causes
DSCC_PPS_CONFIG3.SLICE_WIDTH and dsc_optc_cfg.slice_width to mismatch
PIC_WIDTH and the PPS sent to the sink, corrupting compressed output.

Setting dsc_cfg.dsc_padding =3D 0 in hwss_dsc_calculate_and_set_config()
would match the other dsc_set_config() callers.

[1] https://sashiko.dev/#/bug/linux-ecda8c3d-89f6-4218-998f-202b2fbfdab4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-494-sashal@kernel.org?part=3D1
