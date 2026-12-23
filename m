Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C71606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 15:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbfC32PA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C13810F20C;
	Wed, 23 Dec 2026 15:16:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B81DC10E06B
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 15:15:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1724660E2A;
 Wed, 23 Dec 2026 15:15:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA591F000D9;
 Wed, 23 Dec 2026 15:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798038956;
 bh=EOlmf3FN8X/h4aiIdtIE9OxrfkZrsLa1q3IySLVC+BY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XbfC32PA+x7XwHWJ3hfu71/WyxzjNVSQfXErUd03RN890qJFqnCyU8ZfzGi77n2jy
 0meb4x4ckUTTudoOJ1Ft8NS6OhZkyaUzBovpkR9xYG8vKwDGLIvtTBoVpHXE9clcne
 NPRtN22n+Sk+/Ej08NC+xIJCCvyIf7ydn/NefukPJG/uZA1n560WE6t5udE5E7HhHZ
 sdSdBvEKzzMUUus/1OfJIyhhESzRwxSLfcTKzfXKfqaFNzJVu4TjksnrLQDeZ16wtL
 UEQNAhI9kpugtUkNPrHK1I6DEh6trzqF5hT2/0T8aPMvaRiBUqNJN7gQrlAAqoYeXs
 Vj0eRmbLtg+9Q==
Message-ID: <sashiko-outbox-286334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Refuse partition modes the memory
 partitions cannot split
To: "Siwei He" <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261223145035.3975547-1-siwei.he@amd.com>
References: <20261223145035.3975547-1-siwei.he@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 15:15:56 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: unchecked amdgpu_xcp_init() return in soc_v1_0.c
- [Medium] drm/amdgpu: missing rollback on amdgpu_xcp_init() error in
  partition switch
- [Low] drm/amdgpu: missing Fixes trailers for partition validation bug
  fixes
--

commit d70f495d017ad4c164fd4418acec5f479d368296
Author: Siwei He <siwei.he@amd.com>

> drm/amdgpu: Refuse partition modes the memory partitions cannot split
>
> Add more partition mode check when NPS mode is also used.
>
> Signed-off-by: Siwei He <siwei.he@amd.com>

[Severity: Low]
This fixes divide-by-zero and out-of-bounds memory partition ID bugs.
Should this include:

  Fixes: 3aa37922c66a ("drm/amdgpu: Use compatible NPS mode info")
  Fixes: d26ea1b346e7 ("drm/amdgpu: Add xcp manager num_xcp_per_mem_partiti=
on")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_xcp.c
> index f833cf1540e81..1fb444f329a3e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
> @@ -150,6 +150,20 @@ int amdgpu_xcp_init(struct amdgpu_xcp_mgr *xcp_mgr, =
int num_xcps, int mode)
>  	if (!num_xcps || num_xcps > MAX_XCP)
>  		return -EINVAL;
> =20
> +	/* The memory id of a partition comes from dividing the partitions
> +	 * among the memory partitions, so refuse a layout the memory
> +	 * partitions cannot split instead of dividing by zero below. Callers
> +	 * that pick the mode themselves check this first, but the SR-IOV guest
> +	 * takes the mode the host set with no check of its own.
> +	 */
> +	if (!adev->gmc.num_mem_partitions ||
> +	    (num_xcps % adev->gmc.num_mem_partitions)) {
> +		dev_err(adev->dev,
> +			"%d compute partitions cannot be split across %d memory partitions\n",
> +			num_xcps, adev->gmc.num_mem_partitions);
> +		return -EINVAL;
> +	}
> +
>  	xcp_mgr->mode =3D mode;

[Severity: High]
Does this new -EINVAL return leave soc_v1_0 stuck in AMDGPU_XCP_MODE_TRANS?

In drivers/gpu/drm/amd/amdgpu/soc_v1_0.c, __soc_v1_0_is_valid_mode() still
accepts adev->gmc.num_mem_partitions =3D=3D 0 for AMDGPU_DPX_PARTITION_MODE
(num_mem_partitions <=3D 2), which occurs on GC 12.1.0 when
amdgpu_gmc_init_mem_ranges() is compiled out.

soc_v1_0_switch_partition_mode() ignores the error from amdgpu_xcp_init(),
runs amdgpu_xcp_post_partition_switch() against stale XCP state, and
returns 0.  Because __amdgpu_xcp_switch_partition_mode() only restores
xcp_mgr->mode on a non-zero return, it stays stuck in AMDGPU_XCP_MODE_TRANS.

Should soc_v1_0.c also reject zero or non-divisible num_mem_partitions in
__soc_v1_0_is_valid_mode() and check the return value of amdgpu_xcp_init()?

> diff --git a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c b/drivers/gpu/drm=
/amd/amdgpu/aqua_vanjaram.c
> index ec8b0c8f5e6d3..3f91c1e9aa736 100644
> --- a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
> +++ b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c

[ ... ]

> @@ -403,7 +416,9 @@ static int aqua_vanjaram_switch_partition_mode(struct=
 amdgpu_xcp_mgr *xcp_mgr,
> =20
>  	/* Init info about new xcps */
>  	*num_xcps =3D num_xcc / num_xcc_per_xcp;
> -	amdgpu_xcp_init(xcp_mgr, *num_xcps, mode);
> +	ret =3D amdgpu_xcp_init(xcp_mgr, *num_xcps, mode);
> +	if (ret)
> +		goto out;
> =20
>  	ret =3D amdgpu_xcp_post_partition_switch(xcp_mgr, flags);
>  	if (!ret)

[Severity: Medium]
Can jumping straight to out: on amdgpu_xcp_init() failure leave hardware
partitioning out of sync with xcp_mgr->xcp[] and KFD torn down?

AMDGPU_AUTO_COMPUTE_PARTITION_MODE bypasses __aqua_vanjaram_is_valid_mode(),
so an incompatible mode (such as odd num_xcc with num_mem_partitions =3D=3D=
 2)
can fail in amdgpu_xcp_init() after amdgpu_xcp_pre_partition_switch() has
torn down KFD and gfx->switch_partition_mode() has reprogrammed hardware.

On error, __amdgpu_xcp_switch_partition_mode() re-queries hardware and
stores the new mode in xcp_mgr->mode while xcp_mgr->xcp[] and
xcp_mgr->num_xcps remain un-updated.  KFD is also left destroyed because
AMDGPU_XCP_OPS_KFD is only set in the callee's local flags.

Validating the auto-selected mode and *num_xcps before
amdgpu_xcp_pre_partition_switch() (or rolling back the hardware switch and
restoring KFD on error) would avoid leaving the device half-switched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223145035.3975=
547-1-siwei.he@amd.com?part=3D1
