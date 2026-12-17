Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AF0606A32C
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qkm3/PMI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25C7E11305C;
	Thu, 17 Dec 2026 13:19:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDCA411305C;
 Thu, 17 Dec 2026 13:19:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B5C264226D;
 Thu, 17 Dec 2026 13:19:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7967B1F00936;
 Thu, 17 Dec 2026 13:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797513565;
 bh=vamCVy9gqEuTwTMNVL/MP6p7CgkmQojDhKtxZS/ycJE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Qkm3/PMI4iniMAFUP5Y1Kl9OO1s4HEKgUnhxG1LLqzt1X33keUc7bpvYmFqwRabv5
 hG+fAZw3qTfLFBdE0OGZkblBHwxoA0iEEebyjIcKC+3isrE610bgP5P7119jOFHOKv
 8xGgYbfyd0YP6QkmklFtm68b5j3r02vv9ap0x3W6kPPrld+ozTjYPAlK8pLgrmHBL7
 2aNtRq7q35yaDAAL9JbnT/72OcopPkQyhLyg8IkgE4jzt0IYzXfO6DkkELSCvU4+HE
 QOIMd1uWCAntTgagtdomzjzj0oOlEU1P1PcyCft0EnyNvefXVMxkt+c4F/6Wu10ywO
 am3V7YT+Mh1+w==
Message-ID: <sashiko-outbox-275327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Initialize the reset control mutex
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217130410.2741215-1-sashal@kernel.org>
References: <20261217130410.2741215-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:19:24 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: amdgpu_pci_slot_reset() violates reset_lock
  nest_lock contract
- [Low] drm/amdgpu: missing mutex_destroy() for reset_lock in
  *_reset_fini()
--

commit 0cec736b6da4c3720fff493f7134d5321403aa83
Author: Sasha Levin <sashal@kernel.org>

drm/amdgpu: Initialize the reset control mutex

This commit initializes the reset_lock mutex in the four reset control
init functions and switches the perform_reset handlers to
mutex_lock_nest_lock() using adev->reset_domain->sem.

> diff --git a/drivers/gpu/drm/amd/amdgpu/aldebaran.c b/drivers/gpu/drm/amd=
/amdgpu/aldebaran.c
> index 8686c6dc2c08f..008a6d749ffc0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/aldebaran.c
> +++ b/drivers/gpu/drm/amd/amdgpu/aldebaran.c
> @@ -169,7 +169,8 @@ aldebaran_mode2_perform_reset(struct amdgpu_reset_con=
trol *reset_ctl,
>  	}
> =20
>  	list_for_each_entry(tmp_adev, reset_device_list, reset_list) {
> -		mutex_lock(&tmp_adev->reset_cntl->reset_lock);
> +		mutex_lock_nest_lock(&tmp_adev->reset_cntl->reset_lock,
> +				     &adev->reset_domain->sem);
>  		tmp_adev->reset_cntl->active_reset =3D AMD_RESET_METHOD_MODE2;
>  	}
>  	/*

[Severity: Medium]
Does every caller of perform_reset really hold adev->reset_domain->sem?

During PCIe AER recovery on a shared bridge, amdgpu_pci_error_detected()
returns PCI_ERS_RESULT_CAN_RECOVER for pci_channel_io_normal without
taking reset_domain->sem.  If a sibling under the bridge votes
PCI_ERS_RESULT_NEED_RESET, pcie_do_recovery() still calls slot_reset().

amdgpu_pci_slot_reset() then runs amdgpu_device_asic_reset() ->
amdgpu_do_asic_reset() -> amdgpu_reset_perform_reset() without checking
whether reset_domain->sem is held.  Under CONFIG_LOCKDEP,
mutex_lock_nest_lock() warns and disables lock debugging for the boot.

The same applies to soc_v1_0_mode2_perform_reset().

> @@ -456,6 +457,7 @@ int aldebaran_reset_init(struct amdgpu_device *adev)
>  	reset_ctl->active_reset =3D AMD_RESET_METHOD_NONE;
>  	reset_ctl->get_reset_handler =3D aldebaran_get_reset_handler;
> =20
> +	mutex_init(&reset_ctl->reset_lock);
>  	INIT_WORK(&reset_ctl->reset_work, reset_ctl->async_reset);
>  	/* Only mode2 is handled through reset control now */
>  	reset_ctl->reset_handlers =3D &aldebaran_rst_handlers;

[Severity: Low]
Should aldebaran_reset_fini() now call mutex_destroy() on reset_lock
before freeing adev->reset_cntl?

Without mutex_destroy(), CONFIG_DEBUG_MUTEXES skips the locked-mutex
check and magic poisoning on teardown.  Since amdgpu_reset_fini() can
run with a NULL adev->reset_cntl, guard mutex_destroy() with a NULL
check before kfree().

The same applies to sienna_cichlid_reset_fini(),
smu_v13_0_10_reset_fini(), and soc_v1_0_reset_fini().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130410.2741=
215-1-sashal@kernel.org?part=3D1
