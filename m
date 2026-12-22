Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D29606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 23:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjDCablO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DD4710E62F;
	Tue, 22 Dec 2026 23:39:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4476410E62F
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 23:39:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78D29609E8;
 Tue, 22 Dec 2026 23:39:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D3E1F000D9;
 Tue, 22 Dec 2026 23:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797982757;
 bh=TSEP638sdCpHFHwL//9OZGQG6cRQH5tVR2uhdNKHv8Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SjDCablOu9qTq2jyzCzE9g9uN3gNpkRPqu0peJkzVhWQ6Zd3AkMI9KYlTE4OV0kX2
 jVJSnXQ8fSmuERUfr5VcULNUxTvNkFWgvGEfRSXDmUvLElq2odK/voVXtebLpk4HbY
 6n1BEyk0JOmXBHqR4KZzV4diZ/WPTO8EbPLkEorV8L+zk9bCjJZOCKjsK9zqJ5CtEm
 PeXZkmf6W2l8JZCiATo8Hka/d7CRJkSyCsCZHYGPbzVhP+b4DPkVV9mJfDzkqaZ8bi
 khR3+arwm8aCFx73P5/KF/hs3fgpL31N3DFjZ0EUm5l+qsmFG5NDgAyF0sRmeiVQy8
 Y0LmfQvgXMY8A==
Message-ID: <sashiko-outbox-285144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu/nv: reset dGPU on resume if it is still running
To: "Malachi Capela" <dev@malachi.au>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222231708.11941-1-dev@malachi.au>
References: <20261222231708.11941-1-dev@malachi.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 23:39:16 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: nv_common_resume() resets ASIC without locking
  reset_domain
- [Medium] drm/amdgpu: nv_common_resume() bypasses VBIOS guards and
  returns positive 1
- [Medium] drm/amdgpu: nv_common_resume() honors reset_method overrides
  causing deadlock
- [Medium] drm/amdgpu: MODE1 reset in nv_common_resume() ignores sibling
  PCI functions
- [Low] drm/amdgpu: nv_need_reset_on_resume() treats 0xffffffff or
  static SOL as live
--

commit 87d16f4f56e2f18fca148c9d89e4179206413de8
Author: Malachi Capela <dev@malachi.au>

drm/amdgpu/nv: reset dGPU on resume if it is still running

This commit adds a check in nv_common_resume() to reset and re-post Navi
dGPUs on resume when the PSP sign-of-life register indicates firmware is
still running after an aborted S3 or s2idle suspend.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6309
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6148
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/5620

> diff --git a/drivers/gpu/drm/amd/amdgpu/nv.c b/drivers/gpu/drm/amd/amdgpu=
/nv.c
> index e9a1bd3f0d6d5..ea9ab13db550f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/nv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/nv.c

[ ... ]

> @@ -987,8 +988,41 @@ static int nv_common_suspend(struct amdgpu_ip_block =
*ip_block)
>  	return nv_common_hw_fini(ip_block);
>  }
> =20
> +/*
> + * A normal S3 entry resets the ASIC in the noirq phase. That reset is s=
kipped
> + * if suspend is aborted earlier, and on suspend-to-idle. If the ASIC al=
so kept
> + * power, the old firmware is still running and the SMU stops responding=
 while
> + * it is set up again.
> + */
> +static bool nv_need_reset_on_resume(struct amdgpu_device *adev)
> +{
> +	if (amdgpu_sriov_vf(adev))
> +		return false;
> +
> +	/* in_s3 is also set for dGPUs on suspend-to-idle */
> +	if (!adev->in_s3 || pm_resume_via_firmware())
> +		return false;
> +
> +	return nv_need_reset_on_init(adev);
> +}

[Severity: Low]
Can nv_need_reset_on_init() falsely trigger a reset on a 0xffffffff MMIO
read or a static non-zero SOL register?

nv_need_reset_on_init() performs a single read of mmMP0_SMN_C2PMSG_81 and
returns true for any non-zero value.  If the PCIe link is down or an eGPU
is unplugged after pci_device_is_present() in amdgpu_pmops_resume(),
readl() returns 0xffffffff and triggers a spurious nv_asic_reset().  A
static non-zero value left after psp_v11_wait_for_tos_unload() would also
cause a redundant second reset.

Comparing two reads across a short delay (sol_reg1 !=3D sol_reg2), as
soc21_need_reset_on_resume() does, avoids both cases.

> +
>  static int nv_common_resume(struct amdgpu_ip_block *ip_block)
>  {
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int r;
> +
> +	if (nv_need_reset_on_resume(adev)) {
> +		dev_info(adev->dev, "ASIC still running after suspend, resetting\n");
> +		r =3D nv_asic_reset(adev);
> +		if (r)
> +			return r;

[Severity: High]
Should nv_asic_reset() be wrapped in amdgpu_device_lock_reset_domain() and
amdgpu_device_unlock_reset_domain()?

Without it, amdgpu_in_reset(adev) remains false during the reset:

drivers/gpu/drm/amd/amdgpu/psp_v11_0.c:psp_v11_0_wait_for_bootloader() {
	...
	if ((adev->in_s4 || adev->in_s3) && !(adev->flags & AMD_IS_APU) &&
	    amdgpu_in_reset(adev))
		return psp_v11_wait_for_tos_unload(psp);
	...
}

Because amdgpu_in_reset(adev) is false, psp_v11_0_wait_for_bootloader()
skips psp_v11_wait_for_tos_unload() and polls mmMP0_SMN_C2PMSG_35 before
VBIOS POST, which can time out with -ETIME and fail resume on PSPv11
dGPUs.  Leaving adev->reset_domain->sem unlocked also fails to serialize
the reset against concurrent readers or recovery work on
adev->reset_domain->wq, unlike amdgpu_pmops_suspend_noirq().

[Severity: Medium]
Can calling nv_asic_reset() here deadlock or break resume when
amdgpu.reset_method is overridden?

nv_asic_reset_method() returns amdgpu_reset_method directly when set to
PCI, MODE2, or BACO.  During resume, device_resume() already holds
device_lock(&adev->pdev->dev) across amdgpu_pmops_resume() ->
nv_common_resume(), so AMD_RESET_METHOD_PCI calls pci_reset_function(),
locks the upstream bridge, and self-deadlocks re-acquiring
device_lock(&adev->pdev->dev).

With AMD_RESET_METHOD_MODE2, Navi 1x aborts resume with -ENOENT while
Navi 2x leaves PCI bus mastering cleared in nv_asic_mode2_reset().  With
AMD_RESET_METHOD_BACO, the adev->in_s3 guard in
amdgpu_dpm_is_baco_supported() is bypassed.  Forcing MODE1 directly via
amdgpu_device_mode1_reset(), as amdgpu_device_init() ignores
amdgpu_reset_method, would avoid all three.

[Severity: Medium]
Does running a MODE1 reset during dpm_resume() perturb sibling PCI
functions such as HD Audio (00.1) or USB-C without restoring their PCI
state?

During s2idle resume, dpm_resume_noirq() has already returned function
00.1 to D0 and cleared pci_dev->state_saved; on an S3 aborted before
suspend_noirq, 00.1 never left D0 and state_saved is likewise false.
amdgpu_device_mode1_reset() only saves and restores PCI config space for
function 00.0 (adev->pdev), even though MODE1 resets the shared audio
domain (as noted in amdgpu_device_suspend_display_audio()).

When pci_pm_resume() subsequently runs for 00.1, it skips
pci_restore_standard_config() because state_saved is false, and
azx_resume() immediately accesses HDA MMIO registers, which can break
HDMI/DP audio or integrated USB-C after resume.

> +
> +		/* The reset clears the posted state, so post the ASIC again */
> +		r =3D amdgpu_atom_asic_init(adev->mode_info.atom_context);
> +		if (r)
> +			return r;
> +	}

[Severity: Medium]
Can calling amdgpu_atom_asic_init() directly here cause a NULL pointer
dereference or return positive 1 to the PM core?

On a non-SR-IOV passthrough dGPU with BAR0 length 0
(AMDGPU_VIRT_VRAM_IS_SPM), VBIOS is optional and probe succeeds with
adev->mode_info.atom_context left NULL.  Unlike amdgpu_device_asic_init(),
which returns 0 when VBIOS is optional and absent, amdgpu_atom_asic_init()
unconditionally dereferences ctx->data_table.

In addition, amdgpu_atom_asic_init() returns positive 1 if default clock
entries or ATOM_CMD_INIT are missing, which would skip
nv_common_hw_init() and propagate a positive return value through
amdgpu_pmops_resume() into the PM core instead of a negative errno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222231708.1194=
1-1-dev@malachi.au?part=3D1
