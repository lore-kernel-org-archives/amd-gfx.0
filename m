Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32382606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 22:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/mVJ2FS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB4CE10EDD4;
	Tue, 15 Dec 2026 22:30:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1F2310EDD4;
 Tue, 15 Dec 2026 22:30:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8EE69436B9;
 Tue, 15 Dec 2026 22:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551CD1F00936;
 Tue, 15 Dec 2026 22:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797373817;
 bh=vYE3rjMG26SFoyOHPldrrI5tuHSM8Gm+rQmFp/nYgUs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=K/mVJ2FSddegbtOULd5NmPbHCUGM13qS3G8ZqWRmA8lh3b6+BSrTYfg3ZLZWZLAA+
 LXlDc+kFmqMRVmr3i/8VZQsculg9rJGsWG7TZU41+YwqHbck00Tb+lVHCV1sTsCxtJ
 vXFA56aI9E87oslO+r/Ph1xi9swOrx8jntbfYKA+cf5NeWnTSZ91kD6Meb5LPLN/Uc
 Svm0mimLQ0QgFDlktNHY/GPQTSKeDNHFExfajy5kgyHMU8/1/d+O8hrUuRSOIypcv1
 r9wD/eTM67nnnoVDFRiMiKQcyRm/33H9D82RIMbLRpahXVfMYW50q93v/T9TftpQa8
 aWEGkxVrDrV1Q==
Message-ID: <sashiko-outbox-271521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: don't unload MP1 at shutdown on PowerNV (OPAL)
To: =?utf-8?b?VHJ1bmcgTMOq?= <8@tle.id.au>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215221300.49296-1-8@tle.id.au>
References: <20261215221300.49296-1-8@tle.id.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:30:16 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: amdgpu_pci_shutdown() skips MP1 unload for SMU
  13/14 on PowerNV
- [Low] drm/amdgpu: missing Fixes tag for commit a3a09142f43c
--

commit b6cd9a5881c053695d88897b9aae43d10ff9e9d7
Author: Trung L=C3=AA <8@tle.id.au>

> drm/amdgpu: don't unload MP1 at shutdown on PowerNV (OPAL)
>
> Background, for those who have not met these machines: OpenPOWER systems
> (IBM POWER8 and POWER9 servers, and the Raptor Talos II and Blackbird
> desktop boards) run Linux on bare metal as the "powernv" platform. Their
> firmware is OPAL, not a BIOS or UEFI. Two things about it matter here:
>
>  - It does not run a video option ROM. The GPU is posted by amdgpu.
>  - When the machine is restarted, a card in a PCIe slot is neither power
>    cycled nor reset. It reaches the next kernel in the state the previous
>    one left it in.
>
> The result is that on these machines a Radeon card works after a cold
> boot, but gives no picture after any restart ("reboot"), until power has
> been removed. The machine itself boots normally. amdgpu fails to probe:
> on a Navi 23 (RX 6600 XT), the MODE1 reset it does on init is refused by
> the SMU.
>
>   amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
>   amdgpu 0000:03:00.0: MODE1 reset
>   amdgpu 0000:03:00.0: GPU mode1 reset
>   amdgpu 0000:03:00.0: SMU: valid command, bad prerequisites msg_reg: 2 r=
esp_reg: fd
>   amdgpu 0000:03:00.0: GPU psp mode1 reset
>   amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, =
read: 70000 exp: 80000000
>   amdgpu 0000:03:00.0: PSP firmware loading failed
>   amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22
>   amdgpu 0000:03:00.0: Fatal error during GPU init
>
> The first line shows that the card was not reset: its PCI command
> register still has bus mastering enabled (0544). After a cold boot it
> reads 0140.
>
> The cause is in the shutdown path. amdgpu_pci_shutdown() sets mp1_state
> to PP_MP1_STATE_UNLOAD, so the SMU is sent PrepareMp1ForUnload on every
> shutdown and restart. That leaves the SMU waiting for the platform to
> reset the GPU. PC firmware does that on a restart, so the next kernel
> finds a fresh card. OPAL does not, so the next kernel finds the SMU still
> unloaded, and the SMU refuses the reset.
>
> If the driver is unbound before the restart instead, which does not send
> PrepareMp1ForUnload, the same reset on the next boot succeeds:
>
>   amdgpu 0000:03:00.0: enabling device (0140 -> 0142)
>   amdgpu 0000:03:00.0: MODE1 reset
>   amdgpu 0000:03:00.0: GPU mode1 reset
>   amdgpu 0000:03:00.0: GPU smu mode1 reset
>   amdgpu 0000:03:00.0: GPU posting now...
>   amdgpu 0000:03:00.0: SMU is initialized successfully!
>
> The unload is already skipped for a GPU that is passed through to a
> virtual machine, where restarting the guest does not reset the GPU
> either. A restart under OPAL is the same situation on bare metal, so skip
> the unload there as well.
>
> Resetting the slot afterwards is not an alternative. With the GPU in the
> failed state, an EEH recovery of its slot completes, but the reset on
> init then fails with the SMU not responding at all.
>
> Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 XT,
> on 7.3.8: with this change, the GPU probes after a plain reboot, with the
> command register still reading 0544.
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5056
> Signed-off-by: Trung L=C3=AA <8@tle.id.au>

[Severity: Low]
This fixes a warm-reboot probe failure introduced when PP_MP1_STATE_UNLOAD
was added to amdgpu_pci_shutdown().  Should this include:

  Fixes: a3a09142f43c ("drm/amdgpu: put the SMC into the proper state on re=
set/unload")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 9c14008720063..154bca583ca61 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c

[ ... ]

> @@ -2613,7 +2632,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
>  	 * unfortunately we can't detect certain
>  	 * hypervisors so just do this all the time.
>  	 */
> -	if (!amdgpu_passthrough(adev))
> +	if (!amdgpu_passthrough(adev) && !amdgpu_no_platform_reset_on_restart())
>  		adev->mp1_state =3D PP_MP1_STATE_UNLOAD;
>  	amdgpu_device_prepare(dev);
>  	amdgpu_device_suspend(dev, true);

[Severity: Medium]
Should this skip PP_MP1_STATE_UNLOAD on discrete SMU 13/14 GPUs?

On MP1 13.0.0, 13.0.7, 13.0.10, 14.0.2, and 14.0.3, smu_disable_dpms()
returns early without disabling DPM features, relying on PrepareMp1ForUnloa=
d.
Skipping it leaves those cards in a high-voltage, high-temperature state on
warm reboot (for example, in Petitboot or a kernel without amdgpu).

Unlike SMU 11, those ASICs can recover from PrepareMp1ForUnload without a
platform reset because their init-time MODE1 reset uses the debug mailbox
(DEBUGSMC_MSG_Mode1Reset), added in 29b1b0b06def ("drm/amd/pm: use debug
port for mode1 reset request on smu 13&14").

For the same reason, smu_reset_mp1_state() already sends PP_MP1_STATE_UNLOAD
on driver unload for discrete MP1 >=3D 13.0.0 since d76c66c6ad83 ("drm/amd/=
pm:
send unload command to smu during modprobe -r amdgpu").  Restricting this
bypass to MP1 < 13.0.0 would avoid regressing SMU 13/14 on warm reboot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215221300.4929=
6-1-8@tle.id.au?part=3D1
