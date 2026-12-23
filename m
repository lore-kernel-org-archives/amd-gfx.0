Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3BB606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 11:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDGUmRv0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 515F810F0DE;
	Wed, 23 Dec 2026 11:06:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B83B10F188
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 11:06:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 843DF60E1F;
 Wed, 23 Dec 2026 11:06:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263F51F000D9;
 Wed, 23 Dec 2026 11:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798023963;
 bh=065yUXaUHqa0vBiqSRyhoJzW0SGvM3uZ8HaPOYYhrik=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LDGUmRv0ycvcoFeSN65hO/qBTHOr3H12WPa3KxMU6qwoIwWP/LTBAJmwWfBHtgZ+k
 BLf0+YIcqbtmQky6wldQsfJRWnkKSa95aOOiEjerP+Notm0PV1IJuCR7YGqYu6/SvG
 R6L7iBnpiYUnixgiS4/xwoeyPdpWeuHG9Fzv0e+rdB67Q8znsWBS4SxTSZ5w5QoG6+
 XGEvvr1Ap7k45RGgDy5BOG4ZAfYBw5j691sRK+PmTHCKJK8v/thSSjpKdZNqSHzXI5
 vkx6cL3c6e64h+nZmSUcoH/FiL2sz8dG6YHtOC7oz7/ouwqwb4qLTCztNBArjTChSM
 YlZKE/apNwGpw==
Message-ID: <sashiko-outbox-285950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] drm/amd/display: Simplify debugfs token parsing
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261223105606.31553-3-tvrtko.ursulin@igalia.com>
References: <20261223105606.31553-1-tvrtko.ursulin@igalia.com>
 <20261223105606.31553-3-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:06:02 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amd/display: parse_params() return check breaks eight
  debugfs writes
- [Medium] drm/amd/display: DP settings debugfs writes return count
  instead of -EINVAL
- [Low] drm/amd/display: uninitialized param[1] read in edp_ilr_write()
- [Low] drm/amd/display: uncapped userspace size in parse_params()
  memdup_user_nul()
--

commit 0a392f6d732fa8cb484c198eb3009573e514898a
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amd/display: Simplify debugfs token parsing

This patch replaces parse_write_buffer_into_params() with a single-pass
strsep()-based parse_params() helper that handles user buffer duplication
and token parsing, and converts the AMDGPU display debugfs write handlers
to use it.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> index 3d6ff0944ac17..77ddfd033a224 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> @@ -67,76 +67,48 @@ static const char *const mst_progress_status[] =3D {

[ ... ]

> +static int parse_params(const char __user *ubuf, size_t size,
> +			long *param, unsigned int max_params)
>  {
> -	char *wr_buf_ptr =3D NULL;
> -	uint32_t wr_buf_count =3D 0;
> -	int r;
> -	char *sub_str =3D NULL;
> -	const char delimiter[3] =3D {' ', '\n', '\0'};
> -	uint8_t param_index =3D 0;
> +	char *buf, *tmp, *token;
> +	unsigned int i;
> +	int ret;
> =20
> -	*param_nums =3D 0;
> +	if (size =3D=3D 0)
> +		return -EINVAL;
> =20
> -	wr_buf_ptr =3D wr_buf;
> +	buf =3D memdup_user_nul(ubuf, size);
> +	if (IS_ERR(buf))
> +		return PTR_ERR(buf);

[Severity: Low]
Should parse_params() cap size before passing it to memdup_user_nul()?

Before this change each caller capped its buffer to 40-100 bytes.  Without
an upper bound, a large write to any of these debugfs files triggers a
multi-megabyte contiguous GFP_USER allocation in memdup_user_nul() and
linear strsep() scanning over whitespace-padded input, even though callers
parse at most 11 hex longs.

[ ... ]

> @@ -232,36 +204,18 @@ static ssize_t dp_link_settings_write(struct file *=
f, const char __user *buf,
>  				 size_t size, loff_t *pos)
>  {

[ ... ]

> +	r =3D parse_params(buf, size, param, ARRAY_SIZE(param));
> +	if (r !=3D ARRAY_SIZE(param))
> +		return r;

[Severity: Medium]
Does this return a positive parameter count to VFS when fewer than
ARRAY_SIZE(param) tokens are written?

When userspace writes a single token, parse_params() returns 1, so this
callback returns 1 instead of -EINVAL.  VFS treats that positive return as
bytes written, reporting silent success on a 1-byte write or a bogus short
write on longer input without updating or clearing preferred link settings.

dp_mst_link_setting() and dp_phy_settings_write() have the same check and
should likewise return r < 0 ? r : -EINVAL.

[ ... ]

> @@ -1158,29 +1045,15 @@ static ssize_t dp_dsc_passthrough_set(struct file=
 *f, const char __user *buf,
>  				 size_t size, loff_t *pos)
>  {

[ ... ]

> +	r =3D parse_params(buf, size, &param, 1);
> +	if (r)
> +		return r;
> =20
>  	aconnector->dsc_settings.dsc_force_disable_passthrough =3D param;
> =20
> -	kfree(wr_buf);
>  	return 0;
>  }

[Severity: Medium]
Should this check be r < 0 instead of r?

parse_params() returns a negative errno on error or the positive parameter
count (at least 1) on success, never 0.  Because r is always non-zero,
every valid write returns early with 1 without updating driver or hardware
state, and VFS treats that 1 as a 1-byte write (retrying any trailing
newline and failing with -EINVAL).

The same if (r) return r; check makes the body unreachable in seven other
handlers: trigger_hotplug(), dp_dsc_clock_en_write(),
dp_dsc_slice_width_write(), dp_dsc_slice_height_write(),
dp_dsc_bits_per_pixel_write(), dp_max_bpc_write(), and edp_ilr_write().

[ ... ]

> @@ -3618,40 +3368,23 @@ static ssize_t edp_ilr_write(struct file *f, cons=
t char __user *buf,
>  				 size_t size, loff_t *pos)
>  {

[ ... ]

> +	long param[2];
> +	long rate_idx;
> +	int r;
> =20
> -	if (param_nums <=3D 0) {
> -		kfree(wr_buf);
> -		return -EINVAL;
> -	}
> +	r =3D parse_params(buf, size, param, 2);
> +	if (r)
> +		return r;
> =20
>  	switch (param[0]) {
>  	case LANE_COUNT_ONE:
> @@ -3664,9 +3397,11 @@ static ssize_t edp_ilr_write(struct file *f, const=
 char __user *buf,
>  	}
> =20
>  	rate_idx =3D param[1];
> -	if (!valid_input || param_nums < 2 || rate_idx < 0 ||
> -	    rate_idx >=3D link->dpcd_caps.edp_supported_link_rates_count) {
> -		kfree(wr_buf);
> +	if (r < 2 || rate_idx < 0 ||
> +	    rate_idx >=3D link->dpcd_caps.edp_supported_link_rates_count)
> +		valid_input =3D false;

[Severity: Low]
Can rate_idx =3D param[1] read uninitialized stack memory when only one tok=
en
is written?

Removing the =3D {0} initializer leaves param[1] uninitialized if
parse_params() parses a single token (once the if (r) check above is fixed
to r < 0).  Although the r < 2 check short-circuits before rate_idx is
used, reading param[1] beforehand is undefined behavior and can trip
sanitizers or -Wmaybe-uninitialized; either keep param zero-initialized or
read param[1] only after verifying r >=3D 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223105606.3155=
3-1-tvrtko.ursulin@igalia.com?part=3D2
