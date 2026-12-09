Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41A7606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXHHu5Ht
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B3F81125DE;
	Wed,  9 Dec 2026 19:33:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2AF31122A2
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:33:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B6039618CF;
 Wed,  9 Dec 2026 19:33:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572B81F0092B;
 Wed,  9 Dec 2026 19:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844785;
 bh=cVlQ33LsIZo+ADpHT/C7NCYI29RapfxpQJYPCpYAXRU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IXHHu5Htne9RSNHRPS7HZPYXlmUlMkKf4aU8aygi8ghfXaK5h5+KpbM4klkj0SwaL
 3n1yHCD3DI1iSfFMNSS9VcorrvwJvWunxMJ2uq0KdW0nTJo+V17rJDALhjBjQj/yaT
 n8jJrCY4HUU1avnyMiMAyRJ6XoFNDNzFlQdDpq2cDAf3M0MchB+om6N9dPN43XkSio
 ClDEaezJur7tbnVelPLDr3MdHP/hJB+IKiwZuQC2c2lWGi06wgzXqQpmQpnADePj7y
 CYZfAFlEeHRAfwBIGexd3CLWwtrZ709nDf6KKX3lH5j8p8HcugOISeuMEFVorz42ET
 P8YvIoI/rBfgg==
Message-ID: <sashiko-outbox-259483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/52] drm/amd/display: Add Alternate + DRR p-state
 strategies for DCN6
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-22-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-22-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:33:05 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: omitted 3/4-display Alternate+DRR strategies
  drop valid modes
- [Low] drm/amd/display: commit message claims unincluded FAMS2 schedule
  test change
--

commit 0702f1108f9099104ebce34dd3f9df047c208699
Author: Alvin Lee <Alvin.Lee2@amd.com>

drm/amd/display: Add Alternate + DRR p-state strategies for DCN6

This commit adds mixed Alternate + DRR UCLK P-state strategies for 2-4
display configurations on DCN6, builds a separate DRR metadata variant to
hide svp0 + svp1 when alternate is active, and restricts alternate copy size
and time calculations to alternate planes.

> - Let the FAMS2 schedule test check alternate streams in mixed configs.

[Severity: Low]
Does this commit actually modify a FAMS2 schedule test? Neither
dcn6_is_pstate_schedulable(), dcn6_is_timing_group_schedulable(), nor any
test file is changed in the diff, so this bullet appears to describe an
out-of-tree test or a dropped hunk.

> diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml=
2_pmo_dcn6.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml=
2_pmo_dcn6.c
> index 23bd073f18893..606949794b9a1 100644
> --- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_d=
cn6.c
> +++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_d=
cn6.c

[ ... ]

> @@ -102,11 +108,26 @@ static const struct dml2_pmo_pstate_strategy base_p=
state_strategy_list_3_display
>  		.allow_state_increase =3D true,
>  	},
> =20
> -	// Even-Odd
> +	// All Alternate
>  	{
>  		.per_stream_pstate_method =3D { dml2_pstate_method_alternate, dml2_pst=
ate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_na },
>  		.allow_state_increase =3D true,
>  	},
> +
> +	// Alternate x2 + DRR
> +	{
> +		.per_stream_pstate_method =3D { dml2_pstate_method_alternate, dml2_pst=
ate_method_alternate, dml2_pstate_method_fw_drr, dml2_pstate_method_na },
> +		.allow_state_increase =3D true,
> +	},
> +
> +	// Alternate + DRR x2
> +	/*
> +	 * No modes are lost by removing these combinations. Remove them to red=
uce the number of base strategies
> +	 * {
> +	 *	.per_stream_pstate_method =3D { dml2_pstate_method_alternate, dml2_p=
state_method_fw_drr, dml2_pstate_method_fw_drr, dml2_pstate_method_na },
> +	 *	.allow_state_increase =3D true,
> +	 * },
> +	 */
>  };

[ ... ]

> @@ -136,11 +157,32 @@ static const struct dml2_pmo_pstate_strategy base_p=
state_strategy_list_4_display
>  		.allow_state_increase =3D true,
>  	},
> =20
> -	// Even-Odd
> +	// All Alternate
>  	{
>  		.per_stream_pstate_method =3D { dml2_pstate_method_alternate, dml2_pst=
ate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_alte=
rnate },
>  		.allow_state_increase =3D true,
>  	},
> +
> +	// Alternate x3 + DRR
> +	{
> +		.per_stream_pstate_method =3D { dml2_pstate_method_alternate, dml2_pst=
ate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_fw_d=
rr },
> +		.allow_state_increase =3D true,
> +	},
> +
> +	/*
> +	 * No modes are lost by removing these combinations. Remove them to red=
uce the number of base strategies
> +	 * // Alternate x2 + DRR x2
> +	 * {
> +	 *	.per_stream_pstate_method =3D { dml2_pstate_method_alternate, dml2_p=
state_method_alternate, dml2_pstate_method_fw_drr, dml2_pstate_method_fw_dr=
r },
> +	 *	.allow_state_increase =3D true,
> +	 * },
> +	 *
> +	 * // Alternate + DRR x3
> +	 * {
> +	 *	.per_stream_pstate_method =3D { dml2_pstate_method_alternate, dml2_p=
state_method_fw_drr, dml2_pstate_method_fw_drr, dml2_pstate_method_fw_drr },
> +	 *	.allow_state_increase =3D true,
> +	 * },
> +	 */
>  };

[Severity: Medium]
Can commenting out the multi-DRR combinations in
base_pstate_strategy_list_3_display and base_pstate_strategy_list_4_display
drop valid 3- and 4-display modes?

dcn6_calculate_alternate_params() accumulates svp0_max_bytes and
svp1_max_bytes for every alternate plane, and
dcn6_ms_check_alternate_channel_size_support() fails validation if either
exceeds alternate_dram_carveout_size_mb.

On a 3-display setup with one non-DRR stream and two DRR streams where one
alternate stream fits in the carveout but two do not, All DRR fails on the
non-DRR stream while All Alternate and Alternate x2 + DRR exceed the
carveout, causing valid modes to fail UCLK P-state optimization.

Uncommenting these entries keeps both tables within
PMO_DCN4_MAX_BASE_STRATEGIES and removes the commented-out code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D21
