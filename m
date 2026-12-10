Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4314606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1dIqK0W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6038910E579;
	Thu, 10 Dec 2026 04:52:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79DA010E579;
 Thu, 10 Dec 2026 04:52:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E445F600BA;
 Thu, 10 Dec 2026 04:52:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80B5A1F0092B;
 Thu, 10 Dec 2026 04:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796878370;
 bh=Hmf1mSicwstLWfCO4ClgEf4S+ImEKVIYW76VVQDAgso=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b1dIqK0WJgMOBDFh/sF+POLR1sFpeE8XRG+6G+Opxt0akjTWNkaf06oqSDx1ckoGw
 eZzvQzpH7/UQIzKXdxVt0qXcO9gXKGe8ABtvHgbhK48cmZU/K+m/qsxYuvI0gwPjyX
 decsj6lwwORA9g/DkW3WE0dZBReB56qy/XYW5AGSAwFrxbOMfDaIK7SmRuRRrU/ZDM
 SfvYCKiUpokLddUlayGobvPhcushUKGBIxutnTK7DuDJCypeb6SzgY+65LOVi06Lxc
 Bg0M7wnxdkyXLEC1HG8Y3CiIafFPO2pqQSkOqtaHLJ+9EeVXrB3vqop2d4L2HTgs6X
 3Gx1tOrHkZ5Ug==
Message-ID: <sashiko-outbox-260209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amdgpu: restore the HD audio function after
 the S3 suspend abort reset
To: "Rosen Penev" <rosenp@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210042709.270006-3-rosenp@gmail.com>
References: <20261210042709.270006-1-rosenp@gmail.com>
 <20261210042709.270006-3-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:52:50 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu: soc15_save_audio_state() desyncs RPM_SUSPENDED
  audio function
- [Medium] drm/amdgpu: race with HDA runtime PM resume in
  soc15_save_audio_state()
- [Medium] drm/amdgpu: unlocked audio PCI state access in
  soc15_common_resume()
- [Low] drm/amdgpu: soc15_reset_needs_post() ignores original Raven
  reset skip
--

commit b374b799e088ea69abd68e1a1cd524e7997f8990
Author: Rosen Penev <rosenp@gmail.com>

drm/amdgpu: restore the HD audio function after the S3 suspend abort reset

This commit saves the PCI config space of a GPU's HD audio function before
the S3 suspend abort ASIC reset in soc15_common_resume() and restores it
afterward, skipping functions that are runtime-suspended.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amd=
gpu/soc15.c
> index f1916a15a3c94..0cdfa1846e6fb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc15.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc15.c

[ ... ]

> @@ -1332,16 +1333,61 @@ static bool soc15_reset_needs_post(struct amdgpu_=
device *adev)

[ ... ]

> +static struct pci_dev *soc15_save_audio_state(struct amdgpu_device *adev)
> +{

[ ... ]

> +	if ((audio->class >> 8) !=3D PCI_CLASS_MULTIMEDIA_HD_AUDIO ||
> +	    pm_runtime_status_suspended(&audio->dev)) {
> +		pci_dev_put(audio);
> +		return NULL;
> +	}

[Severity: Medium]
Can skipping runtime-suspended HD audio functions leave hardware and PCI PM
power state out of sync after soc15_asic_reset()?

When snd_hda_intel is idle and runtime-suspended in PCI_D3hot,
pci_pm_prepare() takes direct_complete and skips system suspend and resume.
On an S3 suspend abort, soc15_asic_reset() resets function 1 to
D0uninitialized (PMCSR=3DD0, BAR0=3D0, Command=3D0), while pci_pm_complete(=
) only
refreshes power state when pm_resume_via_firmware() is true.  Hardware then
stays in D0uninitialized while the PCI core caches PCI_D3hot and
RPM_SUSPENDED, causing __pci_set_power_state() to short-circuit and letting
later S3 or upstream bridge D3 transitions treat function 1 as already in
D3hot.

For an unbound function 1 (which quirk_gpu_hda() allows to runtime-suspend
while remaining in PCI_D0), an S3 abort past noirq has already cleared
audio->state_saved in pci_pm_resume_noirq().  Skipping save/restore leaves
BAR0 and Command zeroed after the reset, and the next S3 suspend overwrites
saved_config_space with zeros, breaking later driver binding.

> +
> +	pci_save_state(audio);
> +	return audio;
> +}

[Severity: Medium]
Does checking pm_runtime_status_suspended(&audio->dev) without disabling
runtime PM or holding audio->dev.power.lock race with a concurrent runtime
resume of the audio function?

Under direct_complete, the async resume worker for audio->dev re-enables
runtime PM before dpm_wait_for_superior().  A non-freezable wakeup event
such as pci_acpi_wake_dev() can then run rpm_resume() on pm_wq while
soc15_common_resume() is still executing, because rpm_get_suppliers()
succeeds immediately against adev->pdev (already RPM_ACTIVE):

CPU0 (gpu resume)                   CPU1 (audio resume / pm_wq)
soc15_common_resume()               device_resume(audio) [direct_complete]
  soc15_save_audio_state()            pm_runtime_enable(audio)
    pm_runtime_status_suspended()     ...
    -> true, returns NULL             pm_request_resume(audio)
                                      pci_pm_runtime_resume(audio)
                                        pci_restore_state(audio)
                                        azx_runtime_resume()
  soc15_asic_reset(adev)              <-- resets HDA under live resume

Depending on timing, this either resets the HDA controller out from under
azx_runtime_resume() without restoring BAR0 and Command, or races on
audio->saved_config_space[] and audio->state_saved.  Calling
pm_runtime_disable(&audio->dev) before checking its status and re-enabling
it after soc15_restore_audio_state() would prevent concurrent runtime PM
transitions across the reset window.

> +
> +static void soc15_restore_audio_state(struct pci_dev *audio)
> +{
> +	if (!audio)
> +		return;
> +
> +	pci_restore_state(audio);
> +	pci_dev_put(audio);
> +}

[Severity: Medium]
Should pci_save_state(audio) and pci_restore_state(audio) be serialized
with pci_dev_lock(audio) rather than relying solely on the device link from
quirk_gpu_hda()?

The stateless device link is not guaranteed to exist: if GPU function 0 is
removed via sysfs (device_links_purge()) and the bus is rescanned,
pci_bus_add_devices() skips already-added function 1 so quirk_gpu_hda()
does not re-run.  Without the link, async resume runs GPU and audio resume
concurrently:

CPU0 (gpu resume)                   CPU1 (audio resume)
soc15_common_resume()               device_resume(audio)
  soc15_save_audio_state()            device_lock(&audio->dev)
    pci_save_state(audio)             pci_pm_resume(audio)
      audio->state_saved =3D true         if (audio->state_saved)
  soc15_asic_reset(adev)                  pci_restore_standard_config()
  soc15_restore_audio_state()           azx_resume() <-- races with reset

This can corrupt saved or restored PCI config state or leave the HD audio
controller misconfigured.  Holding pci_dev_lock(audio) across the save,
reset, and restore sequence would serialize against concurrent audio resume.

> +
>  static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
>  {
>  	struct amdgpu_device *adev =3D ip_block->adev;
> +	struct pci_dev *audio =3D NULL;
>  	bool need_post;
>  	int r;
> =20
>  	if (soc15_need_reset_on_resume(adev)) {
>  		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
>  		need_post =3D soc15_reset_needs_post(adev);
> +		if (need_post)
> +			audio =3D soc15_save_audio_state(adev);
>  		r =3D soc15_asic_reset(adev);
> +		soc15_restore_audio_state(audio);

[Severity: Low]
Can need_post be true on original Raven when soc15_asic_reset() actually
skips the reset?

On original Raven (AMD_APU_IS_RAVEN set and AMD_APU_IS_PICASSO clear),
soc15_asic_reset() returns 0 without resetting the ASIC regardless of
amdgpu_reset_method.  If amdgpu.reset_method is overridden to MODE1, BACO,
or PCI, soc15_reset_needs_post() still returns true, causing
soc15_common_resume() to unnecessarily save/restore the audio function and
re-POST an APU that was never reset.  Adding the original Raven exclusion
to soc15_reset_needs_post() would keep it consistent with
soc15_asic_reset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042709.2700=
06-1-rosenp@gmail.com?part=3D2
