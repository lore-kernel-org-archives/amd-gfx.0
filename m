Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9564A606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr87FBWs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37BB4112017;
	Tue, 15 Dec 2026 15:44:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08744112017
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:44:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B7A4A44890;
 Tue, 15 Dec 2026 15:44:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867691F00936;
 Tue, 15 Dec 2026 15:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797349447;
 bh=zKuzre7h5FWTzMWP8qyN/9zvZ53MQcKY261HmqDKqTM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Jr87FBWsszBS7MXdUg7+yYMRcwVNIGKJRZsRkoOiVplMLDjusde60N+b/vOvvj/m9
 EfIvBsFv6y4L4i0M0EnX00BpNjuEyxtVOORH3t4OyStfNoe8mpofxDaWLqEHSzCloZ
 BPu/yqmnUPQ6oGU8ABOwikfcvdxM0ws3rCKbu9tPGPOrB2cxVmmbuqS+MV8KDODrz3
 BTKfGGINdwBwupGxr/DLys8l+p+WYMUtzQxPK0Tb705by5q8DSgUHn3ZzFGrBxeSOx
 NpDqytvchGZhsMOw+kO0YX84LJK6eBaf7RQ3LSUm+BvFBBfjsS5ERDNBKHX2Pv8tWD
 Jkdlb6C6k/ymA==
Message-ID: <sashiko-outbox-270995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] drm/amdgpu: exit s2idle BACO in resume_noirq
To: "Abishek Naathan" <anaathan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215152749.1342-4-anaathan@amd.com>
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
 <20261215152749.1342-4-anaathan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:44:07 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: suspend aborts skip resume_noirq and leave GPU in
  s2idle BACO
- [High] drm/amdgpu: s2idle BACO entered before HDA saves PCI state in
  suspend_noirq
- [Medium] drm/amdgpu: DPM_FLAG_MAY_SKIP_RESUME can skip s2idle BACO
  exit
- [Medium] drm/amdgpu: resume runs amdgpu_device_resume() after BACO
  exit fails
- [Medium] drm/amdgpu: missing pci_device_is_present() guard in s2idle
  BACO resume
--

commit 88305e416dd875e65896fa91bf875cae5bce7063
Author: Abishek Naathan <anaathan@amd.com>

drm/amdgpu: exit s2idle BACO in resume_noirq

This commit moves the amdgpu_device_baco_exit() call during s2idle resume
from amdgpu_pmops_resume() into a new amdgpu_pmops_resume_noirq() callback
so the GPU exits BACO before the HDA function restores its PCI state.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 814e762f0d1dd..8bd3b190ecfcb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -2742,6 +2742,18 @@ static int amdgpu_pmops_suspend_noirq(struct devic=
e *dev)
>  	return 0;
>  }
> =20
> +static int amdgpu_pmops_resume_noirq(struct device *dev)
> +{
> +	struct drm_device *drm_dev =3D dev_get_drvdata(dev);
> +	struct amdgpu_device *adev =3D drm_to_adev(drm_dev);
> +
> +	/* Leave BACO before the HDA function restores its state in resume_noir=
q */

[Severity: High]
Does amdgpu_pmops_suspend() have the symmetric ordering problem on the
suspend side?

amdgpu_device_baco_enter() still runs in amdgpu_pmops_suspend(), before
pci_pm_suspend_noirq() saves the HDA function's PCI state and puts it
into D3hot.  On direct-BACO dGPUs such as Polaris or Vega10, that enters
BACO immediately instead of deferring via ArmD3, losing HDA PCI state.

Moving amdgpu_device_baco_enter() into amdgpu_pmops_suspend_noirq()
would let HDA finish pci_pm_suspend_noirq() first via the device link.

> +	if (!adev->in_s2idle_baco)
> +		return 0;
> +
> +	return amdgpu_device_baco_exit(adev);
> +}

[Severity: Medium]
Can DPM_FLAG_MAY_SKIP_RESUME cause pci_pm_resume_noirq() to skip
amdgpu_pmops_resume_noirq()?

amdgpu_pci_probe() sets DPM_FLAG_MAY_SKIP_RESUME whenever
amdgpu_device_supports_boco(adev) is true, even if BACO or BAMACO is
forced via amdgpu.runpm=3D1 or 2.  If the GPU is runtime-active at prepare
time and no subordinate forces must_resume, dev_pm_skip_resume() is true.

pci_pm_resume_noirq() then returns early without exiting BACO, while
pci_pm_resume() does not check dev_pm_skip_resume() and still runs
amdgpu_pmops_resume() -> amdgpu_device_resume() with the chip in BACO.

[Severity: Medium]
Should amdgpu_pmops_resume_noirq() and the in_s2idle_baco path in
amdgpu_pmops_resume() check pci_device_is_present(adev->pdev)?

Both amdgpu_pmops_runtime_resume() and the S0ix/S3 path in
amdgpu_pmops_resume() set adev->no_hw_access =3D true if the device is
gone.  Without that guard, a surprise hot-unplug or PCIe link loss in
s2idle causes SMU mailbox and MMIO polling timeouts during resume.

> =20
>  static int amdgpu_pmops_resume(struct device *dev)
>  {
>  	struct drm_device *drm_dev =3D dev_get_drvdata(dev);
> @@ -2749,9 +2761,7 @@ static int amdgpu_pmops_resume(struct device *dev)
>  	int r;
> =20
>  	if (adev->in_s2idle_baco) {
> -		r =3D amdgpu_device_baco_exit(adev);
> -		if (!r)
> -			r =3D amdgpu_device_resume(drm_dev, true);
> +		r =3D amdgpu_device_resume(drm_dev, true);
>  		adev->in_runpm =3D false;
>  		adev->in_s2idle_baco =3D false;
>  		return r;

[Severity: High]
Can amdgpu_pmops_resume() call amdgpu_device_resume() here without
amdgpu_pmops_resume_noirq() ever having run?

Because BACO is entered in amdgpu_pmops_suspend(), a suspend abort
before amdgpu completes suspend_noirq (such as an early wakeup event or
another device failing dpm_suspend_start()) jumps to dpm_resume()
without invoking amdgpu_pmops_resume_noirq().

amdgpu_pmops_resume() then runs amdgpu_device_resume() while the GPU is
still in BACO or armed for it, causing resume failures or stuck BACO
state, and clears in_s2idle_baco.  Entering BACO in suspend_noirq or
tracking whether BACO exit ran in resume_noirq would avoid this.

[Severity: Medium]
What happens here if amdgpu_device_baco_exit() fails in
amdgpu_pmops_resume_noirq()?

device_resume_noirq() logs the error without clearing is_suspended, so
dpm_resume() still calls amdgpu_pmops_resume().  Without the old if (!r)
guard, amdgpu_device_resume() runs on hardware still in BACO, causing
cascading resume failures and masking the BACO exit error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215152749.1342=
-1-anaathan@amd.com?part=3D3
