Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9C1606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeJMd8WH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8789E10F1B1;
	Fri, 18 Dec 2026 01:23:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8704110F1B1;
 Fri, 18 Dec 2026 01:23:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F3353400A7;
 Fri, 18 Dec 2026 01:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3031C1F000D9;
 Fri, 18 Dec 2026 01:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797557024;
 bh=E5gc68hf6pbeTbOi4q3F3bdSh/iwcIGXG98PfRZlz1M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OeJMd8WHceNWP5UE9wY9FDpDs/+SsZE0cf46B3RSIV015uQ32RmIa9b2goh7NtR82
 AMQ+c44Q9Ti7Z9DG4iPLmzzscmT0jO55EFLK6zI4FPxjZAdyrqjvP9FeB52bLXewuU
 a4RaTR//LDt2gtwzAj1TmsEWk1mr3w321/fcIjSmDd91X20HLvVmCFo4xl4Rr49tlC
 i+ruIeBtNjjpqm6CeAckmvm6oKDMpUfl4T1VTnijptAlSLTC8uRm1N0jP8RSclB1xK
 AgRLtEIBJDt21nUY37mVuOY6/NOkkeRfaqGWNMhJ0H3t7acevTJnB3nDdfnxpL+bdL
 lj3ALR7n6bQ/Q==
Message-ID: <sashiko-outbox-276512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: release the reset lock when PCI error
 recovery fails
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261218011022.1678642-1-sashal@kernel.org>
References: <20261218011022.1678642-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:23:43 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: undefined reset_prepared field breaks build and
  lock tracking
- [Medium] drm/amdgpu: perm_failure unlocks reset_domain without setting
  no_hw_access
- [Medium] drm/amdgpu: perm_failure leaves stale mp1_state and
  occurs_dpc set
--

commit 9292cbc8f3742767e0219753db7a228c9e862333
Author: Sasha Levin <sashal@kernel.org>

drm/amdgpu: release the reset lock when PCI error recovery fails

This commit updates amdgpu_pci_error_detected() to unlock the reset domain
and clear pcie_reset_ctx.reset_prepared when handling
pci_channel_io_perm_failure.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index b12da3d50be9d..f38e6c44936e2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -6356,6 +6356,14 @@ pci_ers_result_t amdgpu_pci_error_detected(struct =
pci_dev *pdev, pci_channel_sta
>  	case pci_channel_io_perm_failure:
>  		/* Permanent error, prepare for device removal */
>  		dev_info(adev->dev, "pci_channel_io_perm_failure: state(%d)!!\n", stat=
e);
> +		/*
> +		 * Still set if the recovery failed and neither slot_reset() nor
> +		 * resume() released the reset lock taken in the frozen case.
> +		 */
> +		if (adev->pcie_reset_ctx.reset_prepared) {
> +			amdgpu_device_unlock_reset_domain(adev->reset_domain);
> +			adev->pcie_reset_ctx.reset_prepared =3D false;
> +		}
>  		return PCI_ERS_RESULT_DISCONNECT;
>  	}

[Severity: High]
Does this compile?  struct amdgpu_pcie_reset_ctx in
drivers/gpu/drm/amd/amdgpu/amdgpu.h has no reset_prepared member, and
these two lines are the only references to it in the tree.

Even with the field added, the pci_channel_io_frozen branch never sets
reset_prepared, and neither the failure path in amdgpu_pci_slot_reset()
nor amdgpu_pci_resume() clears it.  If reset_prepared is set on frozen
without being cleared when slot_reset() fails and unlocks,
pcie_do_recovery() subsequently calls error_detected() with
pci_channel_io_perm_failure and would double-unlock
adev->reset_domain->sem.

[Severity: Medium]
Should this set adev->no_hw_access =3D true before unlocking
adev->reset_domain?

On a non-hive GPU with an HDMI audio sibling lacking error_detected(),
pcie_do_recovery() resets the bridge with PCI_RESET_NO_RESTORE, skips
slot_reset(), and calls error_detected(pci_channel_io_perm_failure).  If
the link was still up during frozen, no_hw_access is still false.

Since amdgpu_device_skip_hw_access() ignores adev->pci_channel_state,
releasing reset_domain->sem wakes waiters like AMDGPU_INFO_READ_MMR_REG
in amdgpu_info_ioctl() to issue MMIO and SMU accesses against the
unconfigured device, causing PCIe timeouts or stalls on 0xffffffff reads.

[Severity: Medium]
Can releasing the reset lock here leave stale mp1_state and
pcie_reset_ctx.occurs_dpc behind?

The frozen path sets occurs_dpc and calls amdgpu_device_halt_activities(),
which sets mp1_state on adev and its XGMI hive peers.  Unlike the failure
path in amdgpu_pci_slot_reset(), this branch does not call
amdgpu_device_unset_mp1_state() or clear occurs_dpc before unlocking.

A later suspend of a healthy hive peer passes that stale mp1_state to
MP1 firmware in amdgpu_device_ip_suspend_phase2().  A later recovery on
the unlocked reset domain sees amdgpu_reset_in_dpc(adev) as true and
skips amdgpu_dpm_link_reset() and VCN VCPU BO saving.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218011022.1678=
642-1-sashal@kernel.org?part=3D1
