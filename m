Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C129606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnsOEd7E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8E591125ED;
	Wed,  9 Dec 2026 19:26:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22D5E1125EE
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:25:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E5A69450C4;
 Wed,  9 Dec 2026 19:25:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79DD1F00936;
 Wed,  9 Dec 2026 19:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844354;
 bh=rab/FXf+KjZJF9uBqoTj8DGhm75SpXBfspVOeip2cxo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XnsOEd7EM3JfbXtfI0KEwsAMZiPyy0NxUjpzCpVg+BqE+6sb363M22qSxiDGxwZ1r
 wfGJ2ck5rtDxM1Jxi/Ubq9C9gx9ao5353+2HwZsOxDwqohv7SHV92dr/sl25tYSOlb
 98Vg4GEVt8+UZggkxPiUwQJbYQ2cCpD0sicFLNYcWngg7Cxt7zMPewDT4YN4U3CSqb
 B8BVCFVHvzSatyW7HJ9RFw/e5L2I0GE0kHXNfdllE1lJfrujBFhZxiX9tXzsiat7h+
 MdQaVB5JxDyYOCBIxJC8qLalfQNl447A6K6Fl+xUgoHiAz7U21yEWflmCyDkRJK9iM
 gGiSt0QuU4lIQ==
Message-ID: <sashiko-outbox-259454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/52] drm/amd/display: Validate link rate set index in
 edp_ilr_write
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-4-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-4-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:25:54 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: invalid second arg programs ILR index 0 in
  edp_ilr_write()
- [Low] drm/amd/display: missing Fixes trailer for edp_ilr_write() bug
  fix
--

commit aac8ac956d50ebee4298f2c3ade0afad4251f7d0
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Validate link rate set index in edp_ilr_write
>
> [why]
> edp_ilr_write() bounds the user-supplied link rate set index only from
> above, and kstrtol() accepts a leading minus sign. "echo 4 -1 >
> ilr_setting" makes entry wrap to 4294967294, so the reads of
> supported_link_rates[entry] and [entry + 1] land about 4 GiB past the
> 16-byte stack array. A single-argument write leaves param[1]
> uninitialized and reaches the same read.
>
> [how]
> Initialize param, require two arguments and reject negative indices,
> so entry stays within [0, 14]. Invalid input takes the existing
> rejection path.
>
> Found by CodeQL (CERT-C INT31-C, INT32-C and INT30-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes an out-of-bounds read and an uninitialized stack read in
edp_ilr_write().  Should this include:

  Fixes: 70487a99eeff ("drm/amd/display: Add debugfs entry for ILR")

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> index dc7d5c19eb6c9..0cbcffad0a2d8 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> @@ -3837,7 +3837,8 @@ static ssize_t edp_ilr_write(struct file *f, const =
char __user *buf,
>  	/* 0: lane_count; 1: link_rate */
>  	int max_param_num =3D 2;
>  	uint8_t param_nums =3D 0;
> -	long param[2];
> +	long param[2] =3D {0};
> +	long rate_idx;
>  	bool valid_input =3D true;
>  	uint8_t supported_link_rates[16] =3D {0};
>  	uint32_t entry =3D 0;
> @@ -3874,10 +3875,9 @@ static ssize_t edp_ilr_write(struct file *f, const=
 char __user *buf,
>  		break;
>  	}
> =20
> -	if (param[1] >=3D link->dpcd_caps.edp_supported_link_rates_count)
> -		valid_input =3D false;
> -
> -	if (!valid_input) {
> +	rate_idx =3D param[1];
> +	if (!valid_input || param_nums < 2 || rate_idx < 0 ||
> +	    rate_idx >=3D link->dpcd_caps.edp_supported_link_rates_count) {
>  		kfree(wr_buf);
>  		DRM_DEBUG_DRIVER("Invalid Input value. No HW will be programmed\n");
>  		prefer_link_settings.use_link_rate_set =3D false;

[Severity: Medium]
Can an invalid second argument now silently program ILR index 0 instead
of taking the rejection path?

parse_write_buffer_into_params() ignores kstrtol() errors and still
returns 0 with *param_nums unchanged:

drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c:parse_write_buffe=
r_into_params() {
    ...
	r =3D kstrtol(sub_str, 16, &(param[param_index]));

	if (r)
		DRM_DEBUG_DRIVER("string to int convert error code: %d\n", r);
    ...
}

Because kstrtol() leaves param[1] unmodified on error, writing an input
such as "4 foo" leaves param_nums at 2 and param[1] at its zero
initializer.  When edp_supported_link_rates_count is non-zero, rate_idx
passes the bounds check and programs ILR index 0 into hardware instead
of rejecting the input.

Initializing param[1] to -1, or propagating kstrtol() errors from
parse_write_buffer_into_params(), would ensure invalid inputs take the
rejection path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D3
