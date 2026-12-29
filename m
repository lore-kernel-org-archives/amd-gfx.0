Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D360606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 17:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBQTk57e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B97410EBF1;
	Tue, 29 Dec 2026 17:35:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B749910E117
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 17:35:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8EB41609E6;
 Tue, 29 Dec 2026 17:35:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355801F000D9;
 Tue, 29 Dec 2026 17:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798565742;
 bh=Dd9ylppQck6SpLLA1ocsvN5S/O/zPkKKeUEuFlKSB70=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nBQTk57eTEI6OabcZk1JwV+P+0rdD4leMh6hi08PFxFmiYlBecTicW+TAg8JG5Ixj
 ObA27wDC+RXguxUt9GmJuIu8yxjPtWo00yEOWM9jYZCdqZZjBpsHClwK1wY9KT8Etx
 a8CFuuhvrACHg1xyUNrqeIqP0JK3nhtxQA8TgHjfn4LF1hFBJM8i+vwhF+ZUx/e5h4
 UOyZ6mzoEza7s8+vAqCxWhtvKNPHBbjwP26BhcOcluONqLYGopJ5zCrFt5ByqAtdrp
 TDBhWAyVdCuFiugUKsE7rLcXN01h7Vg6KLgxsfiINqUBVNKmhQxpu+QSTmmz1x95GU
 jHKZkaCiKhGcw==
Message-ID: <sashiko-outbox-291913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Reapply "drm/amd: fix gfx hang on renoir in IGT reload
 test"
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261229172343.1484873-1-alexander.deucher@amd.com>
References: <20261229172343.1484873-1-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 17:35:41 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdgpu: CHIP_RENOIR init reset forces legacy VBIOS POST via
  has_hw_reset
- [Medium] drm/amdgpu: unconditional Renoir init reset duplicates unload
  reset
- [Medium] drm/amdgpu: CHIP_RENOIR reset-on-init fails probe when DPM or
  SMC disabled
- [Medium] drm/amdgpu: Renoir init MODE2 reset leaves KIQ/CP HQDs active
  after shutdown
--

commit 61a7fb3fcda36fc0550643ad3984cb18f202327c
Author: Alex Deucher <alexander.deucher@amd.com>

Reapply "drm/amd: fix gfx hang on renoir in IGT reload test"

This commit reverts commit 66a50fa49db5 ("Revert "drm/amd: fix gfx hang on
renoir in IGT reload test"") so that soc15_need_reset_on_init() returns true
unconditionally for CHIP_RENOIR.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amd=
gpu/soc15.c
> index b2024d05aa5fd..6b8a16c9db885 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc15.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
> @@ -822,6 +822,10 @@ static bool soc15_need_reset_on_init(struct amdgpu_d=
evice *adev)
>  {
>  	u32 sol_reg;
> =20
> +	/* CP hangs in IGT reloading test on RN, reset to WA */
> +	if (adev->asic_type =3D=3D CHIP_RENOIR)
> +		return true;
> +

[Severity: High]
Does re-enabling init-time reset on CHIP_RENOIR now force a legacy VBIOS
POST on every boot?

Since commit 277773a29c7f ("drm/amdgpu: post the ASIC after the reset done
at init time"), a successful init-time reset in amdgpu_device_init() sets
adev->has_hw_reset =3D true, making amdgpu_device_need_post() return true
unconditionally.  Because Renoir and Green Sardine (GC 9.3.0) take the
else branch in amdgpu_device_asic_init(), they now run legacy
amdgpu_atom_asic_init() over an already-POSTed APU and live DCN state.

On any AtomFirmware VBIOS where the legacy bootup SCLK/MCLK fields are zero
or ATOM_CMD_INIT is absent, amdgpu_atom_asic_init() returns positive 1.
That aborts amdgpu_device_init(), tears down adev, and disables the PCI
device in amdgpu_pci_probe(), but local_pci_probe() treats positive return
values as probe success and leaves amdgpu bound to a disabled, torn-down
device.

[Severity: Medium]
Should this reset be gated on amdgpu_passthrough(adev), or handled in
amdgpu_pci_shutdown() instead?

Returning true before the amdgpu_passthrough(adev) check reintroduces
boot-time Mode 2 reset latency on bare-metal Renoir/Green Sardine cold
boots, which commit 66a50fa49db5 ("Revert "drm/amd: fix gfx hang on renoir
in IGT reload test"") removed.  It also triggers two back-to-back Mode 2
resets on every driver unload/reload because amdgpu_device_ip_fini_early()
still resets all pre-GFX11 APUs on unload, while leaving other pre-GFX11
APUs without a reset in amdgpu_pci_shutdown() on passthrough VM reboot.

[Severity: Medium]
Can this break driver probe on CHIP_RENOIR when DPM or the SMC IP block is
disabled?

During amdgpu_device_init(), any non-zero error from amdgpu_asic_reset()
is fatal and aborts probe.  With amdgpu.dpm=3D0, smu_mode2_reset() returns
-EOPNOTSUPP, and with the SMC IP block masked via amdgpu.ip_block_mask,
amdgpu_dpm_mode2_reset() returns -ENOENT because pp_funcs is NULL.  Both
configurations previously loaded because init-time reset was skipped.

[Severity: Medium]
Does an init-time Mode 2 reset after amdgpu_pci_shutdown() leave the KIQ
HQD active across the reset?

On passthrough VM reboot, amdgpu_pci_shutdown() calls
amdgpu_device_suspend(), which sets adev->in_suspend =3D true.  In
gfx_v9_0_hw_fini(), that causes both gfx_v9_0_deactivate_all_hqd() and
gfx_v9_0_kiq_fini_register() to be skipped, and Mode 2 reset does not clear
CP HQD registers on gfx9 APUs (see commit 6aa8bc0cd6f3 ("drm/amdgpu/gfx9:
deactivate the KIQ before MODE2 on APUs")).

On the next boot, gfx_v9_0_cp_resume() halts the MEC and calls
gfx_v9_0_kiq_init_register(), which sees the KIQ HQD still active and
writes CP_HQD_DEQUEUE_REQUEST while the MEC is halted.  That wedges CPF
busy and pins sclk at max DPM and gpu_busy_percent at 99% until a host
reboot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229172343.1484=
873-1-alexander.deucher@amd.com?part=3D1
