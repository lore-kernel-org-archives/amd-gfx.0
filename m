Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5CF606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 17:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKmG3UWa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7B7910E194;
	Thu, 31 Dec 2026 17:26:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B860710E194
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 17:26:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7556B40811;
 Thu, 31 Dec 2026 17:26:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AEAA1F000CA;
 Thu, 31 Dec 2026 17:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798738002;
 bh=CNJzB3FsZ17s6g//XHQtY0uK8z82ESwi59tv/gsL2/o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OKmG3UWaJYviYgYWuoexmPy5q8mBgXYbRREXce16tTEZDf2Ga8RkXa1QMap/WaxOz
 rkS0ccVWD+g/UFV/OXIZ9I53fswmAAvn558m1z+9smpBTdtmYIpoBtsng3Xgn4fRtq
 /JpUN1VXdrXpqE8R5Sjc9LCjFB7t6j5uWZWTSvRyc9/bjNA4qJopAcgnd2d4lHSLkV
 8fJbtCiNan/QOPm+hJodjwXlHnCDhXoT+AAt0zon1rIhSEjcIH09VBqgNUwaN7+cJs
 5or/L9JFlxy7rzajlqMZp2NHn8RIG5P6kDxvYgVYVX2WL8WUXYPR962aeO3dDDa18T
 qVPXXP61uBJng==
Message-ID: <sashiko-outbox-294124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/amdgpu: use BACO/BOCO/PX for dGPUs in s2idle
To: "Abishek Naathan" <anaathan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261231165924.2082-4-anaathan@amd.com>
References: <20261231165924.2082-1-anaathan@amd.com>
 <20261231165924.2082-4-anaathan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 17:26:41 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/amdgpu: s2idle PX path misses vga_switcheroo ATPX power
  switching
- [High] drm/amdgpu: double-suspend and kfd_locked leak on
  smart-suspended BOCO dGPUs
- [High] drm/amdgpu: BOCO dGPU skips s2idle resume under
  DPM_FLAG_MAY_SKIP_RESUME
- [Medium] drm/amdgpu: unlocked pm_runtime_status_suspended() race with
  runtime_resume
- [Medium] drm/amdgpu: aborted s2idle skips ASIC reset and
  pci_device_is_present()
- [Medium] drm/amdgpu: PX enable_cnt underflow and KFD resume on s2idle
  resume errors
- [Medium] drm/amdgpu: s2idle PX path bypasses vga_switcheroo ATPX power
  callbacks
- [Medium] drm/amdgpu: amdgpu_pmops_resume() skips s2idle resume under
  MAY_SKIP_RESUME
--

commit 6615b7a567171f74e3d3828c53c30863a9c57405
Author: Abishek Naathan <anaathan@amd.com>

drm/amdgpu: use BACO/BOCO/PX for dGPUs in s2idle

This commit routes discrete GPUs with runtime PM enabled through the
runtime PM suspend and resume path during s2idle, entering and exiting
BACO/BOCO/PX in the noirq callbacks so the HDA function can save and
restore its PCI state around the GPU.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 99713c90eb22a..32cb3e1f142f7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -2683,6 +2683,26 @@ static int amdgpu_bxcx_exit(struct device *dev)
>  	return 0;
>  }
> =20
> +static bool amdgpu_s2idle_use_bxcx(struct amdgpu_device *adev)
> +{
> +#if IS_ENABLED(CONFIG_SUSPEND)
> +	return pm_suspend_target_state =3D=3D PM_SUSPEND_TO_IDLE &&
> +	       !(adev->flags & AMD_IS_APU) &&
> +	       adev->pm.rpm_mode !=3D AMDGPU_RUNPM_NONE;
> +#else
> +	return false;
> +#endif
> +}

[Severity: High]
Does including AMDGPU_RUNPM_PX here leave ATPX dGPUs powered on with their
IPs and SMU stopped during s2idle?

For PX devices, amdgpu_device_init() attaches adev->vga_pm_domain via
vga_switcheroo_init_domain_pm_ops(), which only overrides runtime_suspend
and runtime_resume.  In s2idle, suspend_noirq and resume_noirq use the
default PCI bus callbacks instead, so vga_switcheroo_power_switch() is
never called to cut ATPX rail power or switch the mux to IGD, and on wake
pci_pm_resume_noirq() restores PCI state before amdgpu_bxcx_exit() runs
without ATPX power-on or pci_resume_bus().  With adev->in_s3 also left
false, S3 suspend-abort reset handling is disabled as well.

> +
> +/* A runtime suspended BOCO device skips system suspend but keeps in_run=
pm */
> +static bool amdgpu_in_s2idle_bxcx(struct device *dev)
> +{
> +	struct amdgpu_device *adev =3D drm_to_adev(dev_get_drvdata(dev));
> +
> +	return adev->in_runpm && !pm_runtime_status_suspended(dev) &&
> +	       amdgpu_s2idle_use_bxcx(adev);
> +}

[Severity: High]
Will checking !pm_runtime_status_suspended(dev) cause a BOCO dGPU to skip
s2idle resume when DPM_FLAG_MAY_SKIP_RESUME takes effect?

amdgpu_pci_probe() sets DPM_FLAG_MAY_SKIP_RESUME on BOCO dGPUs.  When an
active idle BOCO dGPU enters s2idle and device_suspend_noirq() leaves
dev->power.must_resume false, device_resume_noirq() calls
pm_runtime_set_suspended(dev) and skips amdgpu_pmops_resume_noirq().
device_resume() still runs pci_pm_resume(), which calls
pci_restore_standard_config() (putting the GPU back into PCI_D0) and then
invokes amdgpu_pmops_resume().

At that point pm_runtime_status_suspended(dev) is true, so
amdgpu_in_s2idle_bxcx() returns false and amdgpu_pmops_resume() returns 0
without resuming the GPU, clearing adev->in_runpm, resuming DRM clients,
or calling amdgpu_amdkfd_resume_process(), leaving the hardware un-POSTed
in D0 and permanently leaking kfd_locked.

[Severity: Medium]
Can amdgpu_in_s2idle_bxcx() race with a concurrent runtime resume?

pm_runtime_status_suspended() requires dev->power.lock or runtime PM to be
disabled, but device_resume_early() calls pm_runtime_enable(dev) before
amdgpu_pmops_resume() runs, and device_suspend() runs before
pm_runtime_disable().  A non-freezable kernel caller such as
amdgpu_ras_counte_dw() on system_dfl_wq can call pm_runtime_get_sync() in
that window:

CPU0 (dpm_resume)                  CPU1 (amdgpu_ras_counte_dw)
                                   pm_runtime_get_sync()
                                     rpm_resume()
                                       runtime_status =3D RPM_RESUMING
                                       amdgpu_pmops_runtime_resume()
amdgpu_pmops_resume()                    amdgpu_device_resume(..., false)
  amdgpu_in_s2idle_bxcx()
    in_runpm && !RPM_SUSPENDED
  amdgpu_device_resume(..., true)  <-- concurrent resume

The same lack of serialization allows amdgpu_pmops_suspend() on a
smart-suspended BOCO device to run concurrently with
amdgpu_pmops_runtime_resume().  Tracking the s2idle bxcx transition with a
dedicated flag instead of inspecting runtime_status without the lock would
avoid both races.

[ ... ]

> @@ -2734,6 +2755,31 @@ static int amdgpu_pmops_suspend(struct device *dev)
>  	}
>  #endif
> =20
> +	/* dGPU in s2idle: suspend like runtime PM so the SMU keeps managing it=
 */
> +	if (amdgpu_s2idle_use_bxcx(adev)) {
> +		adev->in_runpm =3D true;
> +		/* runtime PM never runs with KFD processes, so in_runpm skips them */
> +		amdgpu_amdkfd_suspend_process(adev);
> +		if (adev->pm.rpm_mode =3D=3D AMDGPU_RUNPM_PX)
> +			drm_dev->switch_power_state =3D DRM_SWITCH_POWER_CHANGING;
> +		if (adev->pm.rpm_mode =3D=3D AMDGPU_RUNPM_BOCO)
> +			adev->mp1_state =3D PP_MP1_STATE_UNLOAD;
> +		r =3D amdgpu_device_suspend(drm_dev, true);
> +		if (adev->pm.rpm_mode =3D=3D AMDGPU_RUNPM_BOCO)
> +			adev->mp1_state =3D PP_MP1_STATE_NONE;
> +		if (r) {
> +			if (adev->pm.rpm_mode =3D=3D AMDGPU_RUNPM_PX)
> +				drm_dev->switch_power_state =3D DRM_SWITCH_POWER_ON;
> +			amdgpu_amdkfd_resume_process(adev);
> +			adev->in_runpm =3D false;
> +			return r;
> +		}
> +#if IS_ENABLED(CONFIG_SUSPEND)
> +		adev->last_suspend_state =3D pm_suspend_target_state;
> +#endif
> +		return 0;
> +	}

[Severity: High]
Can a runtime-suspended BOCO dGPU enter this branch and get
double-suspended?

When a BOCO dGPU is already RPM_SUSPENDED in D3cold and its HDA audio
consumer (linked via DL_FLAG_PM_RUNTIME in quirk_gpu_hda()) does not
direct-complete, dpm_clear_superiors_direct_complete() clears
direct_complete on the GPU.  Because BOCO sets DPM_FLAG_SMART_SUSPEND,
pci_pm_suspend() skips pm_runtime_resume() and still calls
amdgpu_pmops_suspend() while the device is RPM_SUSPENDED.

Without a pm_runtime_status_suspended(dev) or dev_pm_skip_suspend(dev)
guard here, amdgpu_pmops_suspend() increments global kfd_locked and calls
amdgpu_device_suspend(drm_dev, true) a second time on the D3cold device.
On failure, the unwind attempts IP phase 3 resume on a powered-off GPU and
clears adev->in_runpm; on success, if dev_pm_skip_resume() keeps the GPU
RPM_SUSPENDED on wake, amdgpu_pmops_resume() skips
amdgpu_amdkfd_resume_process() and drm_client_dev_resume(), permanently
leaking kfd_locked and leaving DRM clients suspended.

[ ... ]

> @@ -2763,6 +2809,10 @@ static int amdgpu_pmops_suspend_noirq(struct devic=
e *dev)
>  	if (drm_dev->switch_power_state =3D=3D DRM_SWITCH_POWER_OFF)
>  		return 0;
> =20
> +	/* After the HDA function has saved its state in its own suspend_noirq =
*/
> +	if (amdgpu_in_s2idle_bxcx(dev))
> +		return amdgpu_bxcx_enter(dev);

[Severity: Medium]
Does calling amdgpu_bxcx_enter() here for AMDGPU_RUNPM_PX put ATPX power
control out of sync with the PCI device state?

In amdgpu_bxcx_enter(), the PX branch saves PCI state (causing
pci_pm_suspend_noirq_common() to skip pci_prepare_to_sleep()), disables
the PCI device, and sets PCI_D3cold and DRM_SWITCH_POWER_DYNAMIC_OFF, but
vga_switcheroo never runs its ATPX power-off callback during
suspend_noirq.  Restricting amdgpu_s2idle_use_bxcx() to modes that do not
depend on vga_switcheroo runtime PM hooks would prevent this mismatch.

[ ... ]

> +static int amdgpu_pmops_resume_noirq(struct device *dev)
> +{
> +	struct drm_device *drm_dev =3D dev_get_drvdata(dev);
> +	struct amdgpu_device *adev =3D drm_to_adev(drm_dev);
> +
> +	if (!amdgpu_in_s2idle_bxcx(dev) ||
> +	    drm_dev->switch_power_state =3D=3D DRM_SWITCH_POWER_OFF)
> +		return 0;
> +
> +	/* Avoids registers access if device is physically gone */
> +	if (!pci_device_is_present(adev->pdev))
> +		adev->no_hw_access =3D true;
> +
> +	if (adev->pm.rpm_mode =3D=3D AMDGPU_RUNPM_PX)
> +		drm_dev->switch_power_state =3D DRM_SWITCH_POWER_CHANGING;
> +
> +	/* Before the HDA function restores its state in its own resume_noirq */
> +	return amdgpu_bxcx_exit(dev);
> +}

[Severity: Medium]
What happens if s2idle aborts after amdgpu_pmops_suspend() and before
dpm_suspend_noirq()?

If another device fails in dpm_suspend() or dpm_suspend_late(), or an
early wakeup aborts s2idle, neither amdgpu_pmops_suspend_noirq() nor
amdgpu_pmops_resume_noirq() runs.  amdgpu_pmops_resume() then runs with
adev->in_s3 false and adev->in_runpm true, even though the GPU never
entered BACO or D3cold.

Because adev->in_s3 is false, soc15/soc21/soc24_need_reset_on_resume()
all return false and skip the suspend-abort ASIC reset, while
psp_load_smu_fw() and psp_load_p2s_table() skip firmware reload on
BACO/BAMACO because adev->in_runpm is true.  In addition, placing the
pci_device_is_present() check only in amdgpu_pmops_resume_noirq() leaves
the s2idle branch of amdgpu_pmops_resume() unguarded against hot-unplug on
that abort path.

> =20
>  static int amdgpu_pmops_resume(struct device *dev)
>  {
>  	struct drm_device *drm_dev =3D dev_get_drvdata(dev);
>  	struct amdgpu_device *adev =3D drm_to_adev(drm_dev);
> -	int r;
> +	int r, rk;
> +
> +	if (amdgpu_in_s2idle_bxcx(dev)) {
> +		r =3D amdgpu_device_resume(drm_dev, true);
> +		if (adev->pm.rpm_mode =3D=3D AMDGPU_RUNPM_PX) {
> +			if (r)
> +				pci_disable_device(to_pci_dev(dev));
> +			else
> +				drm_dev->switch_power_state =3D DRM_SWITCH_POWER_ON;
> +		}
> +		rk =3D amdgpu_amdkfd_resume_process(adev);
> +		adev->in_runpm =3D false;
> +		return r ? r : rk;
> +	}
> =20
>  	if (!adev->in_s0ix && !adev->in_s3)
>  		return 0;

[Severity: Medium]
If device_resume_noirq() marks a BOCO dGPU RPM_SUSPENDED under
DPM_FLAG_MAY_SKIP_RESUME, does hitting the early return here permanently
lock out KFD and leave DRM clients suspended?

When an RPM_ACTIVE BOCO dGPU with usage_count =3D=3D 0 suspends to idle,
amdgpu_pmops_suspend() increments kfd_locked and calls
drm_client_dev_suspend().  On wake, if dev_pm_skip_resume(dev) is true,
device_resume_noirq() sets runtime_status to RPM_SUSPENDED, so
amdgpu_pmops_resume() bails out at !adev->in_s0ix && !adev->in_s3.  Even
if a later runtime resume runs amdgpu_pmops_runtime_resume(), it never
calls amdgpu_amdkfd_resume_process() (leaving new KFD opens failing with
-EAGAIN until reboot) and passes notify_clients =3D false to
amdgpu_device_resume().

[Severity: Medium]
Can the error path in this s2idle resume branch underflow
pdev->enable_cnt on PX and resume KFD on a failed GPU?

If pci_enable_device() fails in amdgpu_bxcx_exit() during resume_noirq
(leaving enable_cnt at 0), dpm_resume() still calls amdgpu_pmops_resume().
When amdgpu_device_resume() then fails, pci_disable_device() is called a
second time, triggering dev_WARN_ONCE("disabling already-disabled device")
and underflowing enable_cnt.  The same mismatch occurs on an early suspend
abort where suspend_noirq and resume_noirq never ran, dropping the
probe-time enable_cnt to 0.

On PX resume failure, drm_dev->switch_power_state is also left at
DRM_SWITCH_POWER_CHANGING, causing drm_open_helper() to fail all later
opens with -EINVAL.  Finally, amdgpu_amdkfd_resume_process() is called
unconditionally even when r !=3D 0 (and after pci_disable_device() on PX),
attempting to restore KFD processes onto a GPU whose resume failed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231165924.2082=
-1-anaathan@amd.com?part=3D3
