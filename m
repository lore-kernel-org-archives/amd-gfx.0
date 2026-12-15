Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427C8606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMhvhOQE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9D641121BB;
	Tue, 15 Dec 2026 18:26:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2D6010E199;
 Tue, 15 Dec 2026 18:26:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AC9FA434B9;
 Tue, 15 Dec 2026 18:26:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB9F1F00936;
 Tue, 15 Dec 2026 18:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797359195;
 bh=WsoI/M7lMRmLJ8JacOwRcWkQIC4u77gPfdFj0l8hyQc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JMhvhOQEpfP40o4UeIS8c5+YwOtIxhimPYAXRA4Z5uimaK4l76tufCpC3d6BIK+5v
 2G0A0TuLKNaJc5PEycuEl51l1w544hjuWeCiEje+1M8cTWFOHOziUlMnSnARnUvYFY
 5Ztsd2LdZg5Bq3bTxh27FcFuCf6QwGzYfvgVjlKyIzNLmhCmYfy6Pzne5js5AKnguD
 cty3+qJpPNBg4GlKukxCFuzV8UDSQKLRng7ef7nd+T7cIxJuE6VGZQq3wCStMmWaZX
 NJPNAyWa0OWMjJOuzrjO1neFcj+TZOWx34O9g32gWrPx/sWbdiYISpixcRaMCzGnW2
 q95/Q2A9HKQ3Q==
Message-ID: <sashiko-outbox-271234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] drm/amdgpu: queue the devcoredump worker once
 the recovery is done
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-2-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
 <20261215-amdgpu-devcoredump-fixes-v6-2-c26b64697cb3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:26:35 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: PCIe AER recovery never updates
  reset_domain->reset_res
- [Low] drm/amdgpu: pm <=3D 0 check skips all VRAM IB dumps when
  CONFIG_PM=3Dn
--

commit 2e199435dd41d9f44c4b52955108276c80417c8f
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: queue the devcoredump worker once the recovery is done

This commit defers queueing the devcoredump formatting worker until hang
recovery completes and skips VRAM IB reads when the last reset failed or
a RAS error is pending.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 3ebda0ccbe98c..d768513f9bc93 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -239,6 +242,18 @@ static void amdgpu_devcoredump_read_vram(struct amdg=
pu_device *adev,
>  		le32_to_cpus(&buf[i]);
>  }
> =20
> +/*
> + * The worker is queued once the recovery from the hang is done, but that
> + * recovery may have failed, leaving the GPU in an unknown state or off =
the
> + * bus, or the job timeout handler may have left it to RAS recovery, whi=
ch
> + * resets the GPU later.
> + */
> +static bool amdgpu_devcoredump_can_read_vram(struct amdgpu_device *adev)
> +{
> +	return !atomic_read(&adev->reset_domain->reset_res) &&
> +	       !amdgpu_ras_is_err_state(adev, AMDGPU_RAS_BLOCK__ANY);
> +}
> +
>  static void
>  amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  			     struct amdgpu_coredump_info *coredump,

[Severity: Medium]
Can PCIe AER recovery leave adev->reset_domain->reset_res out of sync
with the actual GPU state?

amdgpu_pci_slot_reset() and amdgpu_pci_resume() never update
adev->reset_domain->reset_res.  If amdgpu_pci_slot_reset() fails and
releases reset_domain->sem, reset_res remains 0, allowing a queued
coredump worker to read VRAM on an unrecovered or disconnected GPU.

Conversely, if amdgpu_device_gpu_recover() failed earlier and PCIe AER
later recovers the GPU, reset_res stays non-zero until a full GPU
recovery succeeds, silently skipping VRAM IB dumps on subsequent soft
recoveries or per-queue resets.

[ ... ]

> @@ -341,6 +356,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  			struct amdgpu_res_cursor cursor;
>  			int idx, pm;
> =20
> +			if (!amdgpu_devcoredump_can_read_vram(bo_adev))
> +				break;
> +
>  			/* The aperture path doesn't check for unplug itself. */
>  			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
>  				break;

[Severity: Low]
Just below this check, does pm_runtime_get_if_active() skip all VRAM IB
dumps when CONFIG_PM is disabled?

drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c:amdgpu_devcoredump_print_i=
bs() {
	...
	pm =3D pm_runtime_get_if_active(bo_adev->dev);
	if (pm <=3D 0) {
		drm_dev_exit(idx);
		break;
	}
	...
}

DRM_AMDGPU does not depend on CONFIG_PM, and when CONFIG_PM=3Dn the stub
pm_runtime_get_if_active() returns -EINVAL.  Because commit "drm/amdgpu:
fix IB content read in the devcoredump" bails out on pm <=3D 0, VRAM IB
contents are silently omitted from devcoredumps on CONFIG_PM=3Dn kernels.

Checking !pm instead (and only calling pm_runtime_put_autosuspend() when
pm > 0) would avoid skipping the dump when runtime PM is compiled out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-amdgpu-dev=
coredump-fixes-v6-0-c26b64697cb3@gmail.com?part=3D2
