Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCC0606A337
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYGpPIq+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 632C8113905;
	Fri, 18 Dec 2026 17:04:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A3161138F0;
 Fri, 18 Dec 2026 17:04:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 32C1A410C6;
 Fri, 18 Dec 2026 17:04:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB30B1F000DD;
 Fri, 18 Dec 2026 17:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797613460;
 bh=+HCdud6Plj6MLVNbPtIArUBYcvXSOghOSI5Ch83ll8I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KYGpPIq+Xudh60/AfmErqamHJ3uUjAzO+2S0n+AFx4ZhyXC+9eBc9+711py5IKxce
 pLW1004n+Zh+GBD+T81NbsoPSFTpbgcaZwRTIZAVA92oYjlLzBN1x8NtrJTRti8vCn
 ycsnuJFsJF5X7izdH9jv0z8J0xbcgNbhTE/+6dz14m5+fA5lBlwW+ki2aIL1h+pm4H
 nR1DEQl3SZyZBB3I1Qt5pANzV/DSd2bQpQy5Bd6Ji/tk372JNPNCXe2Cje6SFRHlmL
 n+Uus8oLMRF8BCBWCfqdgwbY07p52VTmTimM4eXtQSAp0jJS//04WEsN0ZTnHU5KLZ
 Z1tp9A04kZrkw==
Message-ID: <sashiko-outbox-278258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: release the reset lock when PCI error
 recovery fails
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261218164728.3543810-1-sashal@kernel.org>
References: <20261218164728.3543810-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:04:19 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: perm_failure unlock leaves stale occurs_dpc and
  halted hive state
- [Medium] drm/amdgpu: amdgpu_device_gpu_recover() clears no_hw_access
  after perm_failure
--

commit 0950b74f4bbd65c45f382fb50c1e2d0302952a6b
Author: Sasha Levin <sashal@kernel.org>

drm/amdgpu: release the reset lock when PCI error recovery fails

This commit sets adev->no_hw_access and unlocks adev->reset_domain in
amdgpu_pci_error_detected() under pci_channel_io_perm_failure when
reset_prepared is still set from an earlier pci_channel_io_frozen pass.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index b12da3d50be9d..4c164b0d325fe 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -6356,6 +6356,15 @@ pci_ers_result_t amdgpu_pci_error_detected(struct =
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
> +			adev->no_hw_access =3D true;
> +			amdgpu_device_unlock_reset_domain(adev->reset_domain);
> +			adev->pcie_reset_ctx.reset_prepared =3D false;
> +		}

[Severity: Medium]
Can unlocking adev->reset_domain here expose XGMI hive peers with stale
mp1_state and halted activities?

Non-VF GPUs in an XGMI hive share hive->reset_domain, and the frozen
path's amdgpu_device_halt_activities() stops schedulers and sets
tmp_adev->mp1_state on every peer.  Unlike amdgpu_pci_slot_reset(),
this path unlocks without clearing mp1_state across the hive.

Healthy peers remain halted with no_hw_access false, so a later suspend
in amdgpu_device_ip_suspend_phase2() sends that stale mp1_state to peer
MP1 firmware.

This also leaves adev->pcie_reset_ctx.occurs_dpc set, causing a later
recovery on the unlocked reset domain to skip amdgpu_dpm_link_reset() in
amdgpu_device_link_reset() and VCN VCPU BO saving in amdgpu_vcn_suspend().

[Severity: Medium]
Can a subsequent amdgpu_device_gpu_recover() clear adev->no_hw_access
and issue MMIO to the unconfigured device?

When pcie_do_recovery() resets subordinates and fails (as with an HDMI
audio function lacking an AER driver), the device answers config reads
with PCI_COMMAND 0x0000 and zeroed BARs.  amdgpu_device_bus_status_check()
only rejects PCI_POSSIBLE_ERROR(status), so recovery proceeds.

In amdgpu_device_mode1_reset(), amdgpu_device_cache_pci_state() then
overwrites the cached PCI state with the wiped registers, the SMU/PSP
mode1 reset calls return 0 early while no_hw_access is true, and
adev->no_hw_access is cleared back to false before MMIO resumes.

On non-mode1 paths, amdgpu_device_reinit_after_reset() also clears
no_hw_access via amdgpu_reset_set_dpc_status(tmp_adev, false) before
amdgpu_device_asic_init().  Checking pci_channel_io_perm_failure in
amdgpu_device_gpu_recover() would prevent re-enabling hardware access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164728.3543=
810-1-sashal@kernel.org?part=3D1
