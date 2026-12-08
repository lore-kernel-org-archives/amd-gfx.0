Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A26606A334
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPSMvFY9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DEA510FD07;
	Tue,  8 Dec 2026 16:46:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34D7910FD07
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:46:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E1BF9445C6;
 Tue,  8 Dec 2026 16:46:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED2A1F00A10;
 Tue,  8 Dec 2026 16:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796748362;
 bh=QACWypr0P9y2Pt0cXYjJLcP1bDeHhfViVqskGajFb4Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PPSMvFY9tXaGwYO0X1GH6dqaMTYugv0tftjpWX57iwG2ZXOlppMlaRQWXSAOf+dLn
 1ykpJgLsIL02OBFuXU6d+3DLlsFSaQeLfm79QSKFAT5SWzVCx1gSAGT4zUTaRnW0ah
 oF2T+Y+KybHWYECz//yiG/SceWRhjRXs6e2aqrnU1cRwmGHY5oSrr6qBeR2jBR6/Pv
 FAUODiSPhmj5MSuYFsav7WBwioVye6c5eYYm0ze7/hkdCahkQUqzDPPQMnnWiLEvg1
 1CAVQPemEbP4h2qEgSyIVSgmW+CJoeaDa/e0gc/Gwi9ONsX2vO8LUwqJNuUi/EwDft
 +YWTbq1tKVKqQ==
Message-ID: <sashiko-outbox-257069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC
 CU masks
To: "Siwei He" <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208162358.617181-1-siwei.he@amd.com>
References: <20261208162358.617181-1-siwei.he@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:46:00 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: missing reset_domain->sem lock in
  AMDGPU_INFO_CU_BITMAP
--

commit 5f0f9411c39a34f8ef9386c2eab98f8c6cb8a748
Author: Siwei He <siwei.he@amd.com>

drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC CU masks

This commit adds the AMDGPU_INFO_CU_BITMAP ioctl query to return the
un-folded active CU bitmap per XCC, scoped to the file descriptor's
partition when applicable.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_kms.c
> index d442a2d963945..347616f5a1b95 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> @@ -1452,6 +1452,95 @@ int amdgpu_info_ioctl(struct drm_device *dev, void=
 *data, struct drm_file *filp)
>  			return -EINVAL;
>  		}
>  	}
> +	case AMDGPU_INFO_CU_BITMAP: {
> +		struct drm_amdgpu_info_cu_bitmap *cu_bitmap;
> +		u32 num_xcc, num_se, num_sa, nent;
> +		bool partitioned =3D false;
> +		size_t sz;
> +
> +		PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev->dev, pm);
> +
> +		ret =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +		if (ret)
> +			return ret;
> +
> +		fpriv =3D (struct amdgpu_fpriv *)filp->driver_priv;
> +
> +		/*
> +		 * Scope the reply to the partition this fd was opened
> +		 * against. xcp_lock serializes the fpriv->xcp_id and num_xcps
> +		 * reads against a partition mode switch rebuilding xcp[], and
> +		 * against amdgpu_xcp_select_scheds() assigning fpriv->xcp_id
> +		 * on a primary node fd.
> +		 */
> +		if (adev->xcp_mgr) {
> +			mutex_lock(&adev->xcp_mgr->xcp_lock);
> +			if (adev->xcp_mgr->num_xcps > 0 &&
> +			    fpriv->xcp_id !=3D AMDGPU_XCP_NO_PARTITION) {
> +				partitioned =3D true;
> +
> +				/*
> +				 * A mode switch is not blocked on open file
> +				 * descriptors, so an fd outlives the partition
> +				 * it was opened against. Widening the reply to
> +				 * the whole device would break the scoping
> +				 * this query promises, so report the partition
> +				 * as gone instead.
> +				 */
> +				if (fpriv->xcp_id >=3D adev->xcp_mgr->num_xcps) {
> +					ret =3D -ENODEV;
> +				} else {
> +					xcp =3D &adev->xcp_mgr->xcp[fpriv->xcp_id];
> +					ret =3D amdgpu_xcp_get_inst_details(xcp,
> +									  AMDGPU_XCP_GFX,
> +									  &inst_mask);
> +				}
> +			}
> +			mutex_unlock(&adev->xcp_mgr->xcp_lock);
> +
> +			if (partitioned && ret)
> +				return ret;
> +		}

[ ... ]

> +		ret =3D amdgpu_gfx_get_cu_bitmap(adev, inst_mask,
> +					       cu_bitmap->bitmap, nent);

[Severity: Medium]
Can AMDGPU_INFO_CU_BITMAP race with a concurrent GPU reset because it does
not hold adev->reset_domain->sem?

Holding a runtime PM reference prevents runtime suspend, not GPU recovery,
which runs while runtime-active under down_write(&adev->reset_domain->sem).

CPU0 (ioctl)                       CPU1 (GPU reset)
amdgpu_info_ioctl()                amdgpu_device_gpu_recover()
                                     down_write(&adev->reset_domain->sem)
                                     ...
                                     gfx_v8_0_get_cu_info()
                                       memset(cu_info, 0, ...)
  amdgpu_gfx_get_cu_bitmap()
    read cu_info.bitmap[...]
      <-- zeroed/partial bitmap
                                       /* repopulate bitmap via MMIO */

On GFX6, GFX7, and GFX8, GPU reset re-initializes the IP via
amdgpu_device_ip_resume_phase2() -> gfx_v{6,7,8}_0_get_cu_info(), which
zeroes adev->gfx.cu_info before repopulating it over MMIO.  A concurrent
AMDGPU_INFO_CU_BITMAP call can return 0 to userspace with an all-zero or
partially populated CU bitmap.

Similarly, on SR-IOV VF GFX 9.4.3 and GFX 12.1, VF reset calls
amdgpu_xcp_init() from gfx_v9_4_3_cp_resume() / gfx_v12_1_cp_resume()
under reset_domain->sem without xcp_lock, clearing xcp[i].valid and
rebuilding xcp[], so amdgpu_xcp_get_inst_details() can fail spuriously
with -EINVAL or observe a torn inst_mask.

Taking down_read(&adev->reset_domain->sem) before
mutex_lock(&adev->xcp_mgr->xcp_lock) (matching the lock order in
amdgpu_device_reinit_after_reset()) closes both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208162358.6171=
81-1-siwei.he@amd.com?part=3D1
