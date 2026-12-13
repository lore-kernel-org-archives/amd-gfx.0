Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E4E606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 06:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzPP7uKw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62FA410E170;
	Sun, 13 Dec 2026 06:26:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A67410E054;
 Sun, 13 Dec 2026 06:26:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E6F4B43D13;
 Sun, 13 Dec 2026 06:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADBB91F01562;
 Sun, 13 Dec 2026 06:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797143210;
 bh=GXtiYaH4O1MzRUxoGCXAy4bqau778rnK57smO1HUlwE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kzPP7uKw9iOieY+ZoHTx0cp728eLAN7pLB5dyYwSNfEMuZ/BlznDqXTaNPDX3yxSN
 TLEwrGYl2HMoKNV+7+vV2UbMaWhp7YHo2tWniM6pwZm3ZThtUFa3wkOOKI1kf3G0qs
 Tr7LTs/x9NfhWd4g/wgkIwhziQPserqsXsXuFyXDGhPMskka1Gkec2QbtJkZlsX1XT
 vNJCCaTbq/6khIdMvdjH8bp4e4e12pDYSsfLdQ8439IUpwLw8IS/FtHpALSw2s991+
 73iwZda9Zka5du6G0QaKeOeyQmp3zLKSNKPQpKQN65SX5jeYhrJ/W77VNBBb3vYDW0
 Z5ODC8gNkL+tg==
Message-ID: <sashiko-outbox-266353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/amdgpu: restore the HD audio function after
 the S3 suspend abort reset
To: "Rosen Penev" <rosenp@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261213060944.3251741-3-rosenp@gmail.com>
References: <20261213060944.3251741-1-rosenp@gmail.com>
 <20261213060944.3251741-3-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 06:26:50 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/amdgpu: soc15_restore_audio_state() resumes audio before
  POST and complete
- [Medium] drm/amdgpu: pm_request_resume() fails with -EACCES on
  direct_complete audio
- [Medium] drm/amdgpu: soc15_save_audio_state() clobbers valid saved PCI
  config space
- [Medium] drm/amdgpu: soc15_restore_audio_state() runs restore/resave
  after reset failure
- [Medium] drm/amdgpu: pm_request_resume() races pci_pm_resume() on
  suspended audio
- [Medium] drm/amdgpu: race window before soc15_save_audio_state()
  breaks HDA resume
- [Medium] drm/amdgpu: unlocked audio PCI state access and missing
  vendor check in soc15
- [Medium] drm/amdgpu: unlocked pci_restore_state() races with pciehp
  MSI teardown
--

commit ec8ff2f02834aaa2596ca063b7cc2654f0166255
Author: Rosen Penev <rosenp@gmail.com>

drm/amdgpu: restore the HD audio function after the S3 suspend abort reset

This commit saves the PCI configuration space of the GPU's HD audio
function before an S3 suspend-abort ASIC reset on soc15, restores it
afterwards, and requests a runtime resume if the function was runtime
suspended.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amd=
gpu/soc15.c
> index ddd0e9b424f1f..d5688121cdc03 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc15.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc15.c

[ ... ]

> @@ -1332,16 +1333,78 @@ static bool soc15_reset_needs_post(struct amdgpu_=
device *adev)

[ ... ]

> +static struct pci_dev *soc15_save_audio_state(struct amdgpu_device *adev,
> +					      bool *suspended)
> +{
> +	struct pci_dev *pdev =3D adev->pdev;
> +	struct pci_dev *audio;
> +
> +	if (PCI_FUNC(pdev->devfn) !=3D 0 ||
> +	    (pdev->class >> 16) !=3D PCI_BASE_CLASS_DISPLAY)
> +		return NULL;
> +
> +	audio =3D pci_get_slot(pdev->bus, PCI_DEVFN(PCI_SLOT(pdev->devfn), 1));
> +	if (!audio)
> +		return NULL;
> +
> +	if ((audio->class >> 8) !=3D PCI_CLASS_MULTIMEDIA_HD_AUDIO) {
> +		pci_dev_put(audio);
> +		return NULL;
> +	}

[Severity: Medium]
Can soc15_save_audio_state() and soc15_restore_audio_state() race with
pci_pm_resume() on audio because they call pci_save_state() and
pci_restore_state() without holding device_lock(&audio->dev) or
pci_cfg_access_lock(audio)?

The stateless device link from quirk_gpu_hda() is not guaranteed to exist.
For example, removing GPU function 0 via PCI sysfs calls
device_links_purge() to delete the link, and a later pci_rescan_bus() skips
already-added function 1 without re-running quirk_gpu_hda().  Async
device_resume(&audio->dev) -> pci_pm_resume() can then run concurrently
with soc15_common_resume(), racing on audio->state_saved, saved config
space, and live PCI config registers.

Also, matching function 1 by class without checking audio->vendor =3D=3D
pdev->vendor will touch an unrelated non-AMD HD audio device placed at
function 1 in a mixed-vendor VM multifunction slot.

> +	__pm_runtime_disable(&audio->dev, false);
> +	*suspended =3D pm_runtime_status_suspended(&audio->dev);

[Severity: Medium]
Is there a race window before __pm_runtime_disable() where a
direct_complete audio function can runtime-resume and then have its live
HDA controller state wiped by soc15_asic_reset()?

During async dpm_resume(), device_resume(&audio->dev) calls
pm_runtime_enable() for direct_complete and jumps to Complete before
dpm_wait_for_superior().  Because pm_wq is not freezable and the GPU
supplier is already RPM_ACTIVE, a runtime-resume trigger such as
pcie_pme_work_fn() can resume audio before soc15_save_audio_state() runs:

CPU0 (gpu resume)                  CPU1 (audio resume / pm_wq)
                                   device_resume(&audio->dev)
                                     direct_complete:
                                       pm_runtime_enable(&audio->dev)
                                       goto Complete
                                   ...
                                   azx_runtime_resume() -> RPM_ACTIVE
soc15_save_audio_state()
  __pm_runtime_disable(&audio->dev, false)
  *suspended =3D false
soc15_asic_reset()                 <-- wipes active HDA controller
soc15_restore_audio_state(audio, false)
                                   <-- no pm_request_resume()

Because *suspended is false, soc15_restore_audio_state() restores only PCI
config space and never requests a runtime resume, leaving HDMI/DP audio
wedged with CORB reset timeouts while snd_hda_intel considers it active.

> +	pci_save_state(audio);
> +	return audio;
> +}

[Severity: Medium]
Can this unconditional pci_save_state(audio) clobber valid saved D0 config
space with zeros when audio is already runtime-suspended?

pci_pm_runtime_suspend() already saved the valid D0 config space and set
audio->state_saved =3D true.  If S3 aborts after dpm_suspend_noirq() and the
upstream PCIe bridge cycles D3cold -> D0, device_resume_noirq(&audio->dev)
skips pci_pm_resume_noirq() because direct_complete is set, leaving
function 1 in D0uninitialized with BAR0 and PCI_COMMAND at zero.

Overwriting audio->saved_config_space with those zeros causes
soc15_restore_audio_state() to restore and re-save them, leaving HDMI/DP
audio dead until reboot.  Checking audio->state_saved before saving would
preserve the valid D0 state.

> +static void soc15_restore_audio_state(struct pci_dev *audio, bool suspen=
ded)
> +{
> +	if (!audio)
> +		return;
> +
> +	pci_restore_state(audio);

[Severity: Medium]
Can this unlocked pci_restore_state(audio) race with pciehp hotplug removal
and cause a NULL pointer dereference or use-after-free in
__pci_restore_msi_state()?

If a hotpluggable GPU is unplugged during an aborted S3 suspend, parent
pciehp_resume() wakes pciehp_ist, which runs pciehp_unconfigure_device() in
reverse bus order and removes function 1 before function 0.  Because
device_lock(&audio->dev) is not held here, pci_stop_and_remove_bus_device()
unbinds snd_hda_intel and tears down MSI concurrently:

CPU0 (gpu resume)                  CPU1 (pciehp_ist)
                                   pciehp_unconfigure_device()
                                     pci_stop_and_remove_bus_device(audio)
                                       pci_disable_msi(audio)
soc15_restore_audio_state()
  pci_restore_state(audio)
    __pci_restore_msi_state()
      if (!dev->msi_enabled)
                                         pci_msi_shutdown(audio)
                                         pci_free_msi_irqs(audio)
      entry =3D irq_get_msi_desc()   <-- NULL deref or use-after-free

__pci_restore_msi_state() dereferences entry without msi_descs_lock,
relying on callers to hold device_lock(&audio->dev).  Acquiring
pci_dev_lock(audio) and checking adev->no_hw_access would serialize this
against hotplug removal.

> +	if (suspended) {
> +		/*
> +		 * The reset left the function in D0, while the PCI core still
> +		 * has the power state it was runtime suspended in. Keep a
> +		 * saved state for its runtime resume, and resume it so that
> +		 * its driver sets it up again, as pci_pm_complete() does for
> +		 * a suspended device that the firmware reset.
> +		 */
> +		pci_save_state(audio);
> +	}
> +	pm_runtime_enable(&audio->dev);
> +	if (suspended)
> +		pm_request_resume(&audio->dev);
> +	pci_dev_put(audio);
> +}

[Severity: Medium]
Does pm_request_resume(&audio->dev) fail silently with -EACCES whenever
device_resume(&audio->dev) has not yet run for a direct_complete audio
function?

device_suspend(&audio->dev) raised disable_depth to 1 for direct_complete,
and device_resume_early() skips pm_runtime_enable() when direct_complete is
set.  Because function 0 precedes function 1 on dpm_suspended_list,
soc15_save_audio_state() raises disable_depth from 1 to 2 (always with
pm_async=3D0, and possible with pm_async=3D1), so pm_runtime_enable() here =
only
drops it back to 1.

rpm_resume() returns -EACCES without queuing work when disable_depth > 0 on
an RPM_SUSPENDED device, and pci_pm_complete() skips recovery when
pm_resume_via_firmware() is false.  Function 1 is then left physically in
D0 with uninitialized HDA state while the PCI core and runtime PM still
record D3hot and RPM_SUSPENDED.

[Severity: Medium]
Can pm_request_resume(&audio->dev) race with pci_pm_resume() when audio is
RPM_SUSPENDED without direct_complete?

quirk_gpu_hda() allows runtime PM even when no driver is bound to function
1, so pci_pm_runtime_suspend() leaves it RPM_SUSPENDED with current_state
still PCI_D0.  pci_dev_need_resume() then disables direct_complete,
pci_pm_suspend() keeps it RPM_SUSPENDED, and entering dpm_resume() its
disable_depth is 0 while device_resume(&audio->dev) waits in
dpm_wait_for_superior().

Once soc15_restore_audio_state() sets state_saved and queues
pm_request_resume(), pci_pm_runtime_resume() runs on pm_wq without
device_lock(&audio->dev) while device_resume(&audio->dev) invokes
pci_pm_resume() without disabling runtime PM:

CPU0 (audio resume)               CPU1 (pm_wq)
device_resume(&audio->dev)
  device_lock(&audio->dev)
  pci_pm_resume()                 pci_pm_runtime_resume()
    pci_restore_standard_config()   pci_pm_default_resume_early()
      pci_restore_state()             pci_restore_state()  <-- data race
    pci_resume_ptm()                pci_resume_ptm()

Both threads race on audio->current_state, the non-atomic bitfield word
containing audio->state_saved, and live PCI config registers.

>  static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
>  {
>  	struct amdgpu_device *adev =3D ip_block->adev;
> +	struct pci_dev *audio =3D NULL;
> +	bool audio_suspended =3D false;
>  	bool need_post;
>  	int r;
> =20
>  	if (soc15_need_reset_on_resume(adev)) {
>  		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
>  		need_post =3D soc15_reset_needs_post(adev);
> +		if (need_post)
> +			audio =3D soc15_save_audio_state(adev, &audio_suspended);
>  		r =3D soc15_asic_reset(adev);
> +		soc15_restore_audio_state(audio, audio_suspended);
>  		if (r) {
>  			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);

[Severity: Medium]
Should soc15_restore_audio_state() skip pci_restore_state(),
pci_save_state(), and pm_request_resume() when soc15_asic_reset() fails?

If amdgpu_device_mode1_reset() times out (-ETIMEDOUT) with the ASIC still
unresponsive, pci_save_state(audio) reads 0xffffffff from the wedged
function and clobbers saved_config_space with all ones before queuing
pm_request_resume() against an unposted, failed ASIC.  On reset failure,
only pm_runtime_enable(&audio->dev) and pci_dev_put(audio) should run.

>  		} else if (need_post) {

[Severity: Medium]
Does restoring and resuming audio before amdgpu_device_asic_init() and
dpm_complete() let snd_hda_intel initialize concurrently with VBIOS POST
and skip codec resume?

Under async resume, a direct_complete audio function can already have
dropped disable_depth to 0 in device_resume(&audio->dev).  Because pm_wq is
not freezable and the GPU supplier is already RPM_ACTIVE,
pm_request_resume(&audio->dev) immediately runs azx_runtime_resume() ->
hda_intel_init_chip() concurrently with VBIOS POST and GPU IP resume,
violating quirk_gpu_hda() supplier-before-consumer ordering.

In addition, unlike pci_pm_complete() which calls pm_generic_complete()
(azx_complete()) before pm_request_resume(), azx_complete() has not run yet
during dpm_resume(), so chip->pm_prepared is still 1 and
__azx_runtime_resume() skips resuming attached HDA codecs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213060944.3251=
741-1-rosenp@gmail.com?part=3D2
