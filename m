Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35923606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 04:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKZM/Rpq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAE8F10E0B8;
	Wed,  9 Dec 2026 04:16:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F3D810E0B8;
 Wed,  9 Dec 2026 04:16:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2683041892;
 Wed,  9 Dec 2026 04:16:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07451F00A10;
 Wed,  9 Dec 2026 04:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796789771;
 bh=QgPZcOgOiYi9HY/ThOMkBEyEXQkLbANhvxlviqtubW8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dKZM/Rpqv0EuwRKZhouhY7F0tgEgOJGErPGLrUfWhCr5rVHAI6GdHmBmwYY8Xjs+l
 cSGRXhNNsWPVv36RoYE6KX175rYu7kkgznYw8TGUbk8cuAWRvZ4QfERKwv4xX/WI0m
 0OXZfrP4/naoP/rYUUOVETdK7M+vJv3y2ljzaC5+3suGT0rjUZ/c3QYftXjRgMaA/7
 69qnGny2Y2g9uJTwWFv1vYPgbTxUTLEZAGgyEGK6nSOV3GZFX2kjXDkY8X9TGso/lX
 EWZ4aNdDVobkqXEQcCxO4yezt4g6OKNJMSKv0+C+wJpozW73UBlupWV0+Nb8NUYRiI
 w9TUtilP7O70g==
Message-ID: <sashiko-outbox-258027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu: restore the HD audio function after the
 S3 suspend abort reset
To: "Rosen Penev" <rosenp@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209040158.12894-3-rosenp@gmail.com>
References: <20261209040158.12894-1-rosenp@gmail.com>
 <20261209040158.12894-3-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 04:16:10 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: unvalidated func 1 restore race in
  soc15_restore_audio_state()
- [Medium] drm/amdgpu: soc15_restore_audio_state() restores stale
  pre-probe PCI state
- [Medium] drm/amdgpu: direct_complete race and D0/D3hot mismatch on HDA
  restore
--

commit 822d8ef7f89ab8238cb88058ced659f44f2b1d63
Author: Rosen Penev <rosenp@gmail.com>

drm/amdgpu: restore the HD audio function after the S3 suspend abort reset

This commit adds soc15_restore_audio_state() to restore the PCI config
space of function 1 in the GPU's slot after soc15_common_resume() resets
the ASIC on an aborted S3 suspend.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amd=
gpu/soc15.c
> index 297cda6fc9986..c64570a29b114 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc15.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
> @@ -1313,6 +1313,25 @@ static int soc15_common_suspend(struct amdgpu_ip_b=
lock *ip_block)
>  	return soc15_common_hw_fini(ip_block);
>  }
> =20
> +/*
> + * The ASIC reset also resets the HD audio function, after the PCI core
> + * restored its config space for this resume. Its driver resumes after
> + * ours because of the device link to the GPU, so put the state back
> + * before it does.
> + */
> +static void soc15_restore_audio_state(struct amdgpu_device *adev)
> +{
> +	struct pci_dev *pdev =3D adev->pdev;
> +	struct pci_dev *audio;
> +
> +	audio =3D pci_get_slot(pdev->bus, PCI_DEVFN(PCI_SLOT(pdev->devfn), 1));
> +	if (!audio)
> +		return;
> +
> +	pci_restore_state(audio);

[Severity: High]
Can soc15_restore_audio_state() corrupt an unrelated PCI device or race
with its resume when function 1 is not a linked HD audio controller?

soc15_common_resume() runs on all GC 9.x ASICs, including compute
accelerators and SR-IOV PFs and VFs, and this lookup does not verify that
pdev is function 0 with PCI_BASE_CLASS_DISPLAY or that function 1 is an
ATI/AMD PCI_CLASS_MULTIMEDIA_HD_AUDIO device. If adev->pdev is itself at
function 1 (for example an SR-IOV VF), pci_get_slot() returns adev->pdev
and overwrites the GPU's own restored state.

When function 1 is a sibling SR-IOV VF or an unrelated function,
quirk_gpu_hda() does not create the GPU-to-audio device link. Because
pci_pm_init() enables async resume for PCI devices, function 1 can resume
concurrently without any lock on audio:

CPU0                                CPU1
soc15_common_resume()               dpm_resume()
  soc15_restore_audio_state()         pci_pm_resume(audio)
    pci_restore_state(audio)            ...
      writes config/MSI regs            writes config/MSI regs
      audio->state_saved =3D false        <-- data race / config corruption

In struct pci_dev, state_saved also shares a bitfield word with
msi_enabled, msix_enabled, is_physfn, and is_virtfn, so the unsynchronized
write creates a non-atomic bitfield data race alongside corrupting live
BARs, capabilities, and MSI state.

[Severity: Medium]
Does calling pci_restore_state(audio) unconditionally also race with
direct_complete runtime resume and leave the audio function's PM state out
of sync?

When the HD audio function is runtime-suspended in PCI_D3hot at suspend
entry (either unbound after quirk_gpu_hda() calls pm_runtime_allow(), or
bound to snd_hda_intel with runtime power_save active), pci_pm_prepare()
enables direct_complete. On resume, device_resume() handles direct_complete
before dpm_wait_for_superior() and re-enables runtime PM without waiting
for soc15_common_resume():

CPU0                                CPU1
soc15_common_resume()               device_resume(&audio->dev)
  soc15_asic_reset()                  pm_runtime_enable(&audio->dev)
                                    pm_runtime_resume(&audio->dev)
  soc15_restore_audio_state()         pci_pm_runtime_resume()
    pci_restore_state(audio)            <-- concurrent config/PM access

Because amdgpu's runtime_status and last_status stay RPM_ACTIVE during
device_resume(), rpm_resume() lets the audio device's supplier check pass
while soc15_common_resume() is still running.

Even without a concurrent runtime resume, pci_pm_resume() is skipped under
direct_complete and pci_pm_complete() only refreshes power state when
pm_resume_via_firmware() is true. On a dGPU reset, hardware is left active
in D0 with restored BARs and MSI while PCI and runtime PM still track it as
RPM_SUSPENDED in PCI_D3hot; on non-resetting Raven or MODE2 APU paths,
pci_restore_state() writes config and MSI registers while the device is
still physically in PCI_D3hot.

[ ... ]

> @@ -1324,6 +1343,7 @@ static int soc15_common_resume(struct amdgpu_ip_blo=
ck *ip_block)
>  		if (r) {
>  			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
>  		} else {
> +			soc15_restore_audio_state(adev);

[Severity: Medium]
Can soc15_restore_audio_state() restore stale pre-probe PCI config space
when S3 suspend aborts before dpm_suspend_noirq()?

On a pre-noirq abort (such as pm_test=3Ddevices or a dpm_suspend_start()
failure), pci_pm_suspend() clears audio->state_saved, azx_suspend() does
not save PCI state, and pci_pm_suspend_noirq() never runs. If the audio
function has not runtime-suspended since boot (the default with
CONFIG_SND_HDA_POWER_SAVE_DEFAULT=3D0), audio->saved_config_space still hol=
ds
the snapshot from pci_bus_add_device(), taken before snd_hda_intel enabled
bus mastering and memory decoding.

Because pci_restore_state() writes saved_config_space unconditionally and
clears state_saved, pci_pm_resume() skips pci_restore_standard_config() and
pci_pm_reenable_device(), and azx_resume() never re-enables
PCI_COMMAND_MASTER or PCI_COMMAND_MEMORY, leaving HDA DMA and CORB broken.
On original Raven (where soc15_asic_reset() returns 0 without resetting)
and MODE2 APU resets that do not clear function 1, this actively overwrites
a working audio controller's live config space with that stale snapshot.

Saving the audio function's live PCI state right before soc15_asic_reset(),
and only when the reset actually wipes function 1, would avoid restoring
pre-probe state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209040158.1289=
4-1-rosenp@gmail.com?part=3D2
