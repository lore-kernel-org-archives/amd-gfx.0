Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E329C606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 18:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/elcsaI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7412A10EB13;
	Sun, 27 Dec 2026 18:09:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC18A10EB10;
 Sun, 27 Dec 2026 18:09:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51ABD6024D;
 Sun, 27 Dec 2026 18:09:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11E11F000DA;
 Sun, 27 Dec 2026 18:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798394953;
 bh=gsElXq/Z8tfuA0LZHvr3r8V0jOVmTqFwAt7ysWADpfQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c/elcsaIdGbK7UCg4lySngCvMYj+x+itKqxvAnpHaoJS/JaRyVf0GSOteMc9Z7+pf
 hvi6mXvzToEgFuVZu7MYbGUxQozsKEE10U37H8shrm1Dis3dVyQw2aJ1GbR8MwPKXj
 C2GFyEcpa6fZ/5aPMhmH/h3YBN+vNP2VuwNs5YEyejJXIw2g5uhOiwWR389BUIMHcb
 J6YD7mwYVFeX5IOogX7LEx9nxNRyDverRqb2f9yQMBDttf2JVyP3GpExn1gziiy/VE
 1RKtobl5eTtR4h6lGHff2S26q+XED4fLyFblho/V9dopaKqbopheq3qfuqfRihVhvd
 zEFSxIB10gC3g==
Message-ID: <sashiko-outbox-289723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/amd/display: Set enable_legacy_fast_update to
 false for DCN1
To: "Avishek Sen" <x0rzavi@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261225173013.11377-5-x0rzavi@gmail.com>
References: <20261225173013.11377-1-x0rzavi@gmail.com>
 <20261225173013.11377-5-x0rzavi@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 18:09:12 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amd/display: live regamma LUT overwrite in
  dpp1_cm_set_regamma_pwl()
- [Medium] drm/amd/display: fast out_csc updates dropped on DCN10
- [Medium] drm/amd/display: fast 0-plane stream updates dropped on DCN10
--

commit e7e96ac84abd7cbe80c10a3e28911d55601f6d68
Author: Avishek Sen <x0rzavi@gmail.com>

drm/amd/display: Set enable_legacy_fast_update to false for DCN1

This commit sets enable_legacy_fast_update to false in DCN10's
config_defaults so that CTM and regamma changes take the fast update
path instead of triggering full updates.

> diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource=
.c b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
> index 8e584c259bca2..5785efcbbf409 100644
> --- a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
> +++ b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
> @@ -588,7 +588,7 @@ static const struct dc_debug_options debug_defaults_d=
rv =3D {
>  };
> =20
>  static const struct dc_check_config config_defaults =3D {
> -		.enable_legacy_fast_update =3D true,
> +		.enable_legacy_fast_update =3D false,
>  };
> =20
>  static void dcn10_dpp_destroy(struct dpp **dpp)

[Severity: High]
Can routing regamma updates through commit_planes_for_stream_fast()
overwrite the live regamma LUT bank during active scanout?

With enable_legacy_fast_update false, out_transfer_func updates take
commit_planes_for_stream_fast(), which skips
wait_for_pipe_update_if_needed() and
set_wait_for_update_needed_for_pipe().

Unlike DCN20+, dpp1_cm_set_regamma_pwl() does not read the hardware
active-bank status (CM_RGAM_CONFIG_STATUS) and instead toggles a
software boolean after programming CM_RGAM_CONTROL, which only latches
at VUPDATE:

drivers/gpu/drm/amd/display/dc/dpp/dcn10/dcn10_dpp.c:dpp1_cm_set_regamma_pw=
l() {
	...
	dpp1_cm_program_regamma_lut(dpp_base, params->rgb_resulted,
				    params->hw_points_num);
	dpp->pwl_data =3D *params;

	re_mode =3D dpp->is_write_to_ram_a_safe ? 3 : 4;
	dpp->is_write_to_ram_a_safe =3D !dpp->is_write_to_ram_a_safe;
	...
}

On a color-only GAMMA_LUT commit without a framebuffer flip,
dc_get_flip_pending_on_otg() is false, so amdgpu_dm_commit_planes()
completes the event without waiting for VUPDATE.

A second regamma update in the same frame then flips
is_write_to_ram_a_safe back to the bank still being scanned out,
corrupting the live LUT and causing visible color glitches.  Querying
CM_RGAM_CONFIG_STATUS to pick the inactive bank would avoid this.

[Severity: Medium]
Does switching to commit_planes_for_stream_fast() silently drop fast
output CSC updates on DCN10?

On CRTC color_mgmt_changed commits, amdgpu_dm_commit_planes() sets
stream_update.output_csc_transform as UPDATE_TYPE_FAST.  For
update_flags.bits.out_csc, hwss_build_fast_sequence() emits MPC-only
steps instead of calling dc->hwss.program_output_csc.

DCN10 implements output CSC in DPP (dcn10_program_output_csc()) and
leaves set_output_csc, set_ocsc_default, and power_on_mpc_mem_pwr NULL
in dcn10_mpc_funcs.  The fast path therefore drops these updates and
clears stream->update_flags, bypassing the rear-MPO RGB bias workaround.

Using hwss_add_program_output_csc() in hwss_build_fast_sequence(), as
commit_planes_do_stream_update_sequence() does, would keep the DPP path
working.

[Severity: Medium]
Are fast stream-only updates on a 0-plane CRTC now silently dropped on
DCN10?

When an active stream has no planes and receives a fast stream update
such as HDR static metadata from amdgpu_dm_atomic_commit_tail(),
top_pipe_to_program->plane_state is NULL.  hwss_build_fast_sequence()
returns early with zero steps on "if (!plane || !stream)".

commit_planes_for_stream_fast() then clears stream->update_flags without
programming the hardware.  Previously, commit_planes_for_stream() ran
commit_planes_do_stream_update() before its surface_count =3D=3D 0 exit, so
stream-level updates like infoframes and dither were still applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225173013.1137=
7-1-x0rzavi@gmail.com?part=3D4
