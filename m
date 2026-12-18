Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03FA606A339
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=el3wIfMt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C03E1139E0;
	Fri, 18 Dec 2026 18:44:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05FB21139E0
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:44:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3A21761F6C;
 Fri, 18 Dec 2026 18:44:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBE821F000DA;
 Fri, 18 Dec 2026 18:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619445;
 bh=O0/iNdIZCMdL8p3yWXmmknbaAPMc5JBMx1mg+lPwK/8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=el3wIfMtos5kXQ//pR0jcoZxTBR1iP24OOdNLG9ZubR7jaa5SedNxNFwno7jz2g3A
 UJQMjyDtAhXvuFLjR1H8lFZJEM/J/PyGcAyRnZBTJRigOXosnK0CfuAT7jqmisK6J8
 T2e7ZY2pKkFM3xC0sjf0uXtfOFJ6vH17aGSJrOCFACl3Ey1R0v4gFkRbIoBUARYqMQ
 4m5myfDlEWUnUIG4uMh5YkDfVGQeFkRcVJvav+bR+oYeqBpuytfFP1NTLGwtFDIhJF
 UuEBZ2jgTO+lXgZH/XrEF6JRug5En2uxQPyhtkyymKsjkrbsH1m4PbOG7NzOlfqhMk
 06/ONJ1WQ7KrA==
Message-ID: <sashiko-outbox-278423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/amdgpu: add aspm support for nbif 7.10
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182849.1352355-2-alexander.deucher@amd.com>
References: <20261218182849.1352355-1-alexander.deucher@amd.com>
 <20261218182849.1352355-2-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:44:05 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: use amdgpu_device_is_removable() in
  nbif_v7_10_program_aspm()
- [Medium] drm/amdgpu: nbif_v7_10_program_aspm() omits
  LC_NBIF_ASPM_INPUT_EN setup
- [Low] drm/amdgpu: nbif_v7_10_program_ltr() runs even when ltr_path is
  false
--

commit 76de5c604cc107c43af7bc48e62d6eaf318bf213
Author: Kevin Wang <kevin.wang@amd.com>

drm/amdgpu: add aspm support for nbif 7.10

This commit adds nbif_v7_10_program_aspm() and nbif_v7_10_program_ltr()
to configure PCIe L1, VLINK timers, and LTR registers on NBIF 7.10, and
wires it into soc_v2_0_common_hw_init() for non-VF devices.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c b/drivers/gpu/drm/am=
d/amdgpu/nbif_v7_10.c
> index 3cdbb79906470..e6c3457a71c57 100644
> --- a/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
> +++ b/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
> @@ -311,6 +311,158 @@ static u32 nbif_v7_10_get_rom_offset(struct amdgpu_=
device *adev)

[ ... ]

> +static void nbif_v7_10_program_aspm(struct amdgpu_device *adev)
> +{
> +#ifdef CONFIG_PCIEASPM
> +	u32 def, data;
> +	u16 ltr;
> +
> +	/* Disable link and VLINK entry while programming ASPM and LTR. */
> +	def =3D data =3D RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL);
> +	data &=3D ~BIFP0_PCIE_LC_CNTL__LC_L1_INACTIVITY_MASK;
> +	data &=3D ~BIFP0_PCIE_LC_CNTL__LC_L0S_INACTIVITY_MASK;
> +	data |=3D BIFP0_PCIE_LC_CNTL__LC_PMI_TO_L1_DIS_MASK;
> +	if (def !=3D data)
> +		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL, data);
> +
> +	def =3D data =3D RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL3);
> +	data |=3D BIFP0_PCIE_LC_CNTL3__LC_DSC_DONT_ENTER_L23_AFTER_PME_ACK_MASK;
> +	if (def !=3D data)
> +		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL3, data);

[Severity: Medium]
Should nbif_v7_10_program_aspm() also set LC_NBIF_ASPM_INPUT_EN in
regBIFP0_PCIE_LC_CNTL7 here?

Every other NBIF/NBIO program_aspm() implementation (for example
nbif_v6_3_1_program_aspm()) enables LC_NBIF_ASPM_INPUT_EN right after
clearing the inactivity timers in PCIE_LC_CNTL, and the PCIe 6.1.3
headers still define regBIFP0_PCIE_LC_CNTL7 and
BIFP0_PCIE_LC_CNTL7__LC_NBIF_ASPM_INPUT_EN_MASK.  If this bit defaults
to 0 and firmware does not preserve it across boot, resume, or reset,
the link controller will ignore NBIF ASPM idle inputs and fail to enter
L1.

[ ... ]

> +	nbif_v7_10_program_ltr(adev);

[Severity: Low]
Is this call missing an adev->pdev->ltr_path guard?

Right now nbif_v7_10_program_ltr() only checks adev->pdev->ltr_path
before setting PCI_EXP_DEVCTL2_LTR_EN, so it still programs the internal
TX/PFC LTR control registers and NBIF LTR straps when an upstream switch
or Root Complex lacks LTR support.  Other NBIF/NBIO drivers such as
nbif_v6_3_1_program_aspm() gate the entire program_ltr() call on
adev->pdev->ltr_path.

[ ... ]

> +	/* Keep L0s disabled; use a longer L1 idle timer behind Thunderbolt. */
> +	def =3D data =3D RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL);
> +	data =3D REG_SET_FIELD(data, BIFP0_PCIE_LC_CNTL, LC_L1_INACTIVITY,
> +			     pci_is_thunderbolt_attached(adev->pdev) ? 0xe : 0x9);

[Severity: Medium]
Can this use amdgpu_device_is_removable(adev) instead of calling
pci_is_thunderbolt_attached() directly?

pci_is_thunderbolt_attached() only matches Intel Thunderbolt and returns
false on non-Intel USB4 hosts that report external attachment through
dev_is_removable(), leaving those eGPUs with the shorter 0x9 L1
inactivity timer and risking ASPM L1 instability.  Commit b11c2bd60f0b
("drm/amdgpu: add helper for determining removable devices (USB4, TB)")
added amdgpu_device_is_removable() to cover both cases, as used in
nbio_v2_3_program_aspm().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182849.1352=
355-1-alexander.deucher@amd.com?part=3D2
