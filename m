Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAE8606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 17:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OG9+WZL4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EC7110F525;
	Mon,  7 Dec 2026 17:56:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E00310F525
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 17:56:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 19DF7409AF;
 Mon,  7 Dec 2026 17:56:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE2F1F00936;
 Mon,  7 Dec 2026 17:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796666167;
 bh=TCRpuv+jhC7IYapwasNE3HVj0QzVqLN6lgL9LHWvYXU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OG9+WZL4VeZAd282FxZMZ354OBIMrsRKYgB/xrJOEXeIm75wxY+Jytoca/t9mJZ7y
 xtjos4dNjarmLy+iEMpgy5Pi6hvMfCzCmlNl6LNcGFG4hToJ3Qf+5dGWPP+zWOcZdV
 4hy1CTlFa3eXuY3ZWvNgMpZtXYDEi8nBvPkbP2zVO3PuKRk+eewZm9kPeNtCBa8qX6
 3BufkLayeiSXP+FMFNRAf6J555pQbM/82yD4XpD6nqftjCCM9+7eA3VdoNB5zFBJxR
 A00IGHK5zegDB9rcBcI3CLTucITx05h2EUZTNie3T7Vi1tQfcU3nppDaCp9BPFTdQV
 gZsi90QbqYfyg==
Message-ID: <sashiko-outbox-254671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC
 CU masks
To: "Siwei He" <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207164616.342131-1-siwei.he@amd.com>
References: <20261207164616.342131-1-siwei.he@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:56:06 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: unlocked xcp_mgr and fpriv->xcp_id read in
  AMDGPU_INFO_CU_BITMAP
- [Medium] drm/amdgpu: unsynchronized cu_info.bitmap read in
  AMDGPU_INFO_CU_BITMAP
--

commit 9136819ee01b46141572e7646bc11c38e4e16309
Author: Siwei He <siwei.he@amd.com>

drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC CU masks

This commit adds the AMDGPU_INFO_CU_BITMAP query to amdgpu_info_ioctl()
along with amdgpu_gfx_get_cu_bitmap() to return un-folded per-XCC active CU
masks scoped to the file descriptor's partition.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_kms.c
> index d442a2d963945..b00b25abb74b8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> @@ -1452,6 +1452,70 @@ int amdgpu_info_ioctl(struct drm_device *dev, void=
 *data, struct drm_file *filp)
>  			return -EINVAL;
>  		}
>  	}
> +	case AMDGPU_INFO_CU_BITMAP: {
> +		struct drm_amdgpu_info_cu_bitmap *cu_bitmap;
> +		u32 num_xcc, num_se, num_sa, nent;
> +		size_t sz;
> +
> +		fpriv =3D (struct amdgpu_fpriv *)filp->driver_priv;
> +
> +		/* scope the reply to the partition this fd was opened against */
> +		if (adev->xcp_mgr && adev->xcp_mgr->num_xcps > 0 &&
> +		    fpriv->xcp_id !=3D AMDGPU_XCP_NO_PARTITION) {
> +			/*
> +			 * A mode switch is not blocked on open file
> +			 * descriptors, so an fd outlives the partition it was
> +			 * opened against. Widening the reply to the whole
> +			 * device would break the scoping this query promises,
> +			 * so report the partition as gone instead.
> +			 */
> +			if (fpriv->xcp_id >=3D adev->xcp_mgr->num_xcps)
> +				return -ENODEV;
> +
> +			xcp =3D &adev->xcp_mgr->xcp[fpriv->xcp_id];
> +			ret =3D amdgpu_xcp_get_inst_details(xcp, AMDGPU_XCP_GFX,
> +							  &inst_mask);
> +			if (ret)
> +				return ret;
> +		} else {

[Severity: Medium]
Can this lookup race with partition switches or lazy partition assignment
because adev->xcp_mgr->xcp_lock is not held?

During a compute partition switch, __amdgpu_xcp_switch_partition_mode()
holds xcp_lock and calls amdgpu_xcp_init(), which clears xcp[].valid and
rebuilds xcp[].ip[] before updating num_xcps:

CPU0                                 CPU1
__amdgpu_xcp_switch_partition_mode()
  mutex_lock(&xcp_mgr->xcp_lock)
  amdgpu_xcp_init()
    xcp[i].valid =3D false
                                     amdgpu_info_ioctl()
                                       if (fpriv->xcp_id >=3D num_xcps)
                                       amdgpu_xcp_get_inst_details()
                                         !xcp->valid  <-- spurious -EINVAL
    __amdgpu_xcp_add_block(...)
      xcp->valid =3D true
    xcp_mgr->num_xcps =3D num_xcps

Running between the AMDGPU_XCP_GFXHUB and AMDGPU_XCP_GFX block updates can
also read a stale or torn inst_mask, and on a primary-node fd
amdgpu_xcp_select_scheds() mutates fpriv->xcp_id in place across loop
iterations under xcp_lock.

Holding adev->xcp_mgr->xcp_lock around reading fpriv->xcp_id, checking
num_xcps, and calling amdgpu_xcp_get_inst_details() would serialize this
with both paths.

[ ... ]

> +		ret =3D amdgpu_gfx_get_cu_bitmap(adev, inst_mask,
> +					       cu_bitmap->bitmap, nent);

[Severity: Medium]
Should this acquire runtime PM or adev->reset_domain->sem before reading
adev->gfx.cu_info.bitmap?

amdgpu_driver_open_kms() drops its runtime PM reference via
pm_runtime_put_autosuspend(), so runtime resume can run concurrently with
AMDGPU_INFO_CU_BITMAP.  On GFX6, GFX7, and GFX8, gfx_v{6,7,8}_0_resume()
reaches gfx_v{6,7,8}_0_get_cu_info(), which zeroes cu_info in place before
repopulating bitmap[] over MMIO:

CPU0                                  CPU1
amdgpu_pmops_runtime_resume()
  ...
  gfx_v8_0_get_cu_info()
    memset(cu_info, 0, ...)
                                      amdgpu_info_ioctl()
                                        amdgpu_gfx_get_cu_bitmap()
                                          reads cu_info.bitmap[]  <-- zeros
    /* repopulates bitmap via MMIO */

The same race occurs during a full GPU reset under adev->reset_domain->sem,
allowing AMDGPU_INFO_CU_BITMAP to return 0 with an all-zero or partially
zeroed CU bitmap to userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207164616.3421=
31-1-siwei.he@amd.com?part=3D1
