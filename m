Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DF1606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIcxxYqY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC66A1120AA;
	Tue, 15 Dec 2026 16:05:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E79010ECDF
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:53:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 19425415EC;
 Tue, 15 Dec 2026 15:53:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5B11F00936;
 Tue, 15 Dec 2026 15:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797349999;
 bh=V5TfrNRIyn3H7r3mLaF5DYGsYg+rCbpCMmr4t0MBdD8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gIcxxYqYiML83JQvVsuPqZ16nnc4kCDR6QqSF3CKinebF6Xk28G47IUNc1KJb7tLH
 w+WtHYndBV/+ng4Py3m2YbfXZTY2z4L19YAYCeN59DoqBvBMtk935V8HeI/cI0P8fq
 GrIcJRf6eeHb6bHUQSN3pojek/eodCQXTUUSogeG+8R2JqCkHslRbn7C6lNo+2ab+F
 w2YTSM4ZwiSTm6XU2C6V1nHoYjvuG1WpzhoKsmdxNKGBo0aEfHTqLlBNNR4z2mF1qH
 fOphFcsQ6yFm0TKm+8dACXzPvaKr37K7YcM+lYcY7DiGjxb4bNBdZq/3vc4qEqKL4l
 UrCJ66Saa2C7w==
Message-ID: <sashiko-outbox-271018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] drm/amdgpu: use BACO for dGPUs in s2idle
To: "Abishek Naathan" <anaathan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215152749.1342-3-anaathan@amd.com>
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
 <20261215152749.1342-3-anaathan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:53:18 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amdgpu: setting in_runpm in s2idle skips KFD suspend and
  breaks PM guards
- [High] drm/amdgpu: s2idle direct BACO in suspend powers off active
  sibling functions
- [Medium] drm/amdgpu: s2idle BACO breaks resume when PCIe slot loses
  power (D3cold)
- [Medium] drm/amdgpu: s2idle BACO resume skips pci_device_is_present()
  no_hw_access check
- [Medium] drm/amdgpu: amdgpu_pmops_suspend() enters BACO on
  DRM_SWITCH_POWER_OFF GPU
- [Medium] drm/amdgpu: broken baco_enter() failure unwind in
  amdgpu_pmops_suspend()
- [Medium] drm/amdgpu: s2idle BACO bypasses SOC suspend-abort ASIC reset
  on resume
--

commit c43a20e9b6bf3db51b2df4db1d4b5098f33160a4
Author: Abishek Naathan <anaathan@amd.com>

drm/amdgpu: use BACO for dGPUs in s2idle

This commit adds an s2idle BACO suspend/resume path for BACO/BAMACO-capable
dGPUs so the SMU stays active during suspend-to-idle instead of taking the
S3 path.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 9c14008720063..814e762f0d1dd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -2650,10 +2650,23 @@ static void amdgpu_pmops_complete(struct device *=
dev)
>  	amdgpu_device_complete(dev_get_drvdata(dev));
>  }
> =20
> +static bool amdgpu_s2idle_use_baco(struct amdgpu_device *adev)
> +{
> +#if IS_ENABLED(CONFIG_SUSPEND)
> +	return pm_suspend_target_state =3D=3D PM_SUSPEND_TO_IDLE &&
> +	       !(adev->flags & AMD_IS_APU) &&
> +	       (adev->pm.rpm_mode =3D=3D AMDGPU_RUNPM_BACO ||
> +		adev->pm.rpm_mode =3D=3D AMDGPU_RUNPM_BAMACO);
> +#else
> +	return false;
> +#endif
> +}

[Severity: Medium]
Can this pick BACO when the PCIe slot still loses power (D3cold) during
s2idle?

amdgpu_s2idle_use_baco() only checks adev->pm.rpm_mode, which can still be
AMDGPU_RUNPM_BACO or AMDGPU_RUNPM_BAMACO on a _PR3-capable slot (for example
when amdgpu.runpm=3D1 is set or CONFIG_HOTPLUG_PCI_PCIE is disabled).  If t=
he
slot loses power in s2idle, the GPU wakes cold with no SMU firmware running:
amdgpu_device_baco_exit() fails against the unloaded SMU, and because
adev->in_runpm is true, psp_load_smu_fw() skips reloading SMU firmware,
breaking resume.

[ ... ]

> @@ -2669,6 +2682,27 @@ static int amdgpu_pmops_suspend(struct device *dev)
>  	}
>  #endif
> =20
> +	/* dGPU in s2idle: use BACO so the SMU keeps managing the powered GPU */
> +	if (amdgpu_s2idle_use_baco(adev)) {
> +		adev->in_runpm =3D true;
> +		adev->in_s2idle_baco =3D true;
> +		r =3D amdgpu_device_suspend(drm_dev, true);

[Severity: High]
Does setting adev->in_runpm =3D true during system s2idle skip KFD process
suspension and break in_suspend guards?

amdgpu_device_suspend() and amdgpu_device_resume() pass !adev->in_runpm to
amdgpu_amdkfd_suspend() and amdgpu_amdkfd_resume(), assuming runtime PM whe=
re
KFD processes hold a runtime PM ref.  During s2idle, KFD processes do not
block amdgpu_pmops_suspend(), so kgd2kfd_suspend_process() is skipped.

On MES GPUs, stop_cpsch() removes active queues via
remove_all_kfd_queues_mes() without marking them evicted, and start_cpsch()
does not re-add them, leaving active KFD queues permanently unmapped after
resume.

Setting adev->in_runpm also bypasses adev->in_suspend && !adev->in_runpm
guards in amdgpu_pm_dev_state_check() and amdgpu_gfx_set_run_cleaner_shader=
(),
since runtime PM stays RPM_ACTIVE during s2idle and
pm_runtime_resume_and_get() is a no-op.

> +		if (!r) {
> +			r =3D amdgpu_device_baco_enter(adev);

[Severity: High]
Will calling amdgpu_device_baco_enter() in .suspend power off active sibling
PCI functions before they suspend?

On PowerPlay dGPUs (such as Polaris and Vega10) and SWSMU dGPUs with audio
disabled, amdgpu_device_baco_enter() enters hardware BACO immediately inste=
ad
of arming D3hot.

Because system sleep runs .suspend on all devices before any device runs
pci_pm_suspend_noirq(), Function 0 cuts die power while sibling audio or USB
functions are still in D0 with unsaved config space.  This bypasses the
adev->in_s3 guard in amdgpu_dpm_is_baco_supported() and risks hangs/reboots.

[Severity: Medium]
Can amdgpu_device_baco_enter() run on a GPU already switched off via
vga_switcheroo?

On vga_switcheroo systems using BACO/BAMACO (such as Apple gmux systems), a
parked GPU is already in D3cold with DRM_SWITCH_POWER_OFF.
amdgpu_device_suspend() returns 0 early in that state, so this code calls
amdgpu_device_baco_enter() on the powered-off GPU and aborts suspend.

> +			if (r)
> +				amdgpu_device_resume(drm_dev, true);
> +		}

[Severity: Medium]
Does this baco_enter() error unwind leave doorbell interrupts disabled or
adev->in_suspend stuck true?

On RAS-enabled GPUs with nbio.funcs->enable_doorbell_interrupt,
amdgpu_device_baco_enter() disables doorbell interrupts before calling
amdgpu_dpm_baco_enter() and does not re-enable them on error; resuming
directly without amdgpu_device_baco_exit() leaves them permanently disabled.

In addition, ignoring the return value of amdgpu_device_resume() means a
recovery failure returns early before clearing adev->in_suspend =3D false,
leaving adev->in_suspend stuck true since the PM core skips
amdgpu_pmops_resume() after a failed suspend.

> +		if (r) {
> +			adev->in_runpm =3D false;
> +			adev->in_s2idle_baco =3D false;
> +			return r;
> +		}
> +#if IS_ENABLED(CONFIG_SUSPEND)
> +		adev->last_suspend_state =3D pm_suspend_target_state;
> +#endif
> +		return 0;
> +	}
> +
>  	if (amdgpu_acpi_is_s0ix_active(adev))
>  		adev->in_s0ix =3D true;
>  	else if (amdgpu_acpi_is_s3_active(adev))
>  		adev->in_s3 =3D true;

[Severity: Medium]
If s2idle aborts before pci_pm_suspend_noirq(), does leaving adev->in_s3
false bypass the required suspend-abort ASIC reset?

On ARMD3 dGPUs (including SMU 14.0.2 / RX 9070), amdgpu_device_baco_enter()
only arms D3hot and defers actual BACO entry until pci_pm_suspend_noirq().
If suspend aborts before then (or baco_enter() fails and unwinds), the GPU
resumes from suspended IPs without a BACO cycle or hardware reset.

Because adev->in_s3 is false, soc24_need_reset_on_resume() (and its soc21 a=
nd
soc15 counterparts) skips the suspend-abort ASIC reset, causing SMU/IP resu=
me
to fail and leaving the GPU wedged.

[ ... ]

> @@ -2714,6 +2748,15 @@ static int amdgpu_pmops_resume(struct device *dev)
>  	struct amdgpu_device *adev =3D drm_to_adev(drm_dev);
>  	int r;
> =20
> +	if (adev->in_s2idle_baco) {
> +		r =3D amdgpu_device_baco_exit(adev);
> +		if (!r)
> +			r =3D amdgpu_device_resume(drm_dev, true);
> +		adev->in_runpm =3D false;
> +		adev->in_s2idle_baco =3D false;
> +		return r;
> +	}
> +
>  	if (!adev->in_s0ix && !adev->in_s3)
>  		return 0;

[Severity: Medium]
Should the pci_device_is_present() check run before this early return?

If the dGPU is surprise-unplugged or loses the PCIe link during s2idle,
returning early skips setting adev->no_hw_access =3D true.
amdgpu_device_baco_exit() and amdgpu_device_resume() then poll dead MMIO/SMU
registers until timeout and break subsequent PCI removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215152749.1342=
-1-anaathan@amd.com?part=3D2
