Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7791B606A338
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 15:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rr0AEh/Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D96410FCDD;
	Wed, 23 Dec 2026 15:05:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A1C910FC9B
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 15:05:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 34FC961EFC;
 Wed, 23 Dec 2026 15:05:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9791F000DC;
 Wed, 23 Dec 2026 15:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798038323;
 bh=IIb1VpOIzX2cg5OckAFVd0Wfp1DOZFAwxbpMxfd4nzs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Rr0AEh/QBDuGU0hAdElafgIEoyYkDVtOliBcEOoijJs6vrVN0S/ArRAv7RVNLk9JS
 UfadVR6TO7ay9fn8iBJuOeLiKx6rq7C5n1cX851UfUrR/3eGwX/vlPdDY6/hf4UQkf
 B2hhjE5u4d5wsMqE9HvAl0hg4JgEWvEPSQSs6BwvQ1n8tqCoMxld+F9IMGCBoeM0Qa
 2JIpF6BildRSeNZTw+U+iiu24fzNThijXC99ZLpf00/JcydE9iu7uJh+GNX/LLnn/G
 qtrIw5D6EkmHUOQvNV9RK939fwJEj1bW5gP+eLKC0r/+kZAcszabT7jIbCsKjUZBUz
 wwzCITDV5EsTA==
Message-ID: <sashiko-outbox-286324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Refuse partition modes the memory
 partitions cannot split
To: "Siwei He" <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261223145141.3975865-1-siwei.he@amd.com>
References: <20261223145141.3975865-1-siwei.he@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 15:05:23 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu: late amdgpu_xcp_init() error in switch lacks
  rollback
- [Medium] drm/amdgpu: soc_v1_0_switch_partition_mode() ignores
  amdgpu_xcp_init() error
- [Low] drm/amdgpu: supported_nps_configs still advertises rejected NPS4
  modes
- [Low] drm/amdgpu: missing Fixes trailer for partition divisibility bug
  fix
--

commit 5944e0e343feb035df90f9e67a6ee27bf75b1969
Author: Siwei He <siwei.he@amd.com>

> drm/amdgpu: Refuse partition modes the memory partitions cannot split
>
> Add more partition mode check when NPS mode is also used.
>
> Signed-off-by: Siwei He <siwei.he@amd.com>

[Severity: Low]
This looks like a bug fix preventing divide-by-zero and out-of-bounds
mem_id calculations when compute partitions cannot be split evenly across
memory partitions.  Should this include:

  Fixes: 3aa37922c66a ("drm/amdgpu: Use compatible NPS mode info")
  Fixes: d26ea1b346e7 ("drm/amdgpu: Add xcp manager num_xcp_per_mem_partiti=
on")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_xcp.c
> index f833cf1540e81..c7eeb0a295d39 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
> @@ -150,6 +150,18 @@ int amdgpu_xcp_init(struct amdgpu_xcp_mgr *xcp_mgr, =
int num_xcps, int mode)
>  	if (!num_xcps || num_xcps > MAX_XCP)
>  		return -EINVAL;
> =20
> +	/* The memory id of a partition comes from dividing the partitions
> +	 * among the memory partitions, so refuse a layout the memory
> +	 * partitions cannot split.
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

[Severity: Medium]
Does soc_v1_0_switch_partition_mode() also need to check the return value
of amdgpu_xcp_init()?

In drivers/gpu/drm/amd/amdgpu/soc_v1_0.c, soc_v1_0_switch_partition_mode()
ignores the error returned by amdgpu_xcp_init().  On GC 12.1.0,
gmc_v12_0_sw_init() leaves adev->gmc.num_mem_partitions at 0 because
HAVE_ACPI_DEV_GET_FIRST_MATCH_DEV is not defined in-tree, and
__soc_v1_0_is_valid_mode() accepts num_mem_partitions <=3D 2 for DPX mode.

When amdgpu_xcp_init() returns -EINVAL, soc_v1_0_switch_partition_mode()
silently drops the error, proceeds into amdgpu_xcp_post_partition_switch(),
and returns 0.  That leaves xcp_mgr->mode stuck at AMDGPU_XCP_MODE_TRANS
with stale or uninitialized XCP metadata after the hardware has already
switched partitions.

> diff --git a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c b/drivers/gpu/drm=
/amd/amdgpu/aqua_vanjaram.c
> index ec8b0c8f5e6d3..cb9afa7584a2c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
> +++ b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
> @@ -331,6 +331,15 @@ static bool __aqua_vanjaram_is_valid_mode(struct amd=
gpu_xcp_mgr *xcp_mgr,
>  		return false;
> =20
>  	comp_mode =3D !!(BIT(nps_mode) & supp_nps_modes);
> +
> +	/* The memory id of a compute partition is derived by dividing the
> +	 * compute partitions among the memory partitions, so the memory partit=
ions
> +	 * have to be able to split them evenly.
> +	 */
> +	if (!adev->gmc.num_mem_partitions ||
> +	    (num_xcp % adev->gmc.num_mem_partitions))
> +		return false;
> +
>  	num_xcc =3D NUM_XCC(adev->gfx.xcc_mask);

[Severity: Low]
Will compute_partition_config/supported_nps_configs now disagree with
__aqua_vanjaram_is_valid_mode()?

__aqua_vanjaram_get_px_mode_info() unconditionally includes
AMDGPU_NPS4_PARTITION_MODE for TPX and CPX, and
aqua_vanjaram_get_xcp_res_info() exposes that mask to userspace via
supported_nps_configs.

On a harvested 6-XCC non-APU device in NPS4 (4 memory partitions), sysfs
still advertises NPS4 as compatible with TPX (3 XCPs) and CPX (6 XCPs)
even though this check now rejects them with -EINVAL.

Filtering incompatible NPS modes in __aqua_vanjaram_get_px_mode_info() or
aqua_vanjaram_get_xcp_res_info() would keep sysfs consistent with switch
validation.

[ ... ]

> @@ -403,7 +412,9 @@ static int aqua_vanjaram_switch_partition_mode(struct=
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
Does jumping directly to out on an amdgpu_xcp_init() error leave hardware
partitioning and KFD out of sync with xcp_mgr?

AMDGPU_AUTO_COMPUTE_PARTITION_MODE uses __aqua_vanjaram_get_auto_mode()
and skips __aqua_vanjaram_is_valid_mode(), so an odd harvested XCC count
with 2 memory partitions (such as 5 XCCs selecting CPX) can reach
amdgpu_xcp_init() and fail with -EINVAL.

By this point, amdgpu_xcp_pre_partition_switch() has already torn down KFD
(clearing adev->kfd.dev and adev->kfd.init_complete), and
adev->gfx.funcs->switch_partition_mode() has committed the new spatial
partition layout to hardware.

Skipping amdgpu_xcp_post_partition_switch() with no rollback leaves
hardware and xcp_mgr->mode (re-queried by
__amdgpu_xcp_switch_partition_mode()) out of sync with stale xcp_mgr->xcp[]
state, and leaves KFD torn down.

Validating divisibility for the resolved mode before
amdgpu_xcp_pre_partition_switch() would avoid failing after irreversible
teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223145141.3975=
865-1-siwei.he@amd.com?part=3D1
