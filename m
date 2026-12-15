Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BED606A322
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 23:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuDNDOUv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71DFA10E203;
	Tue, 15 Dec 2026 23:49:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABADF10E203;
 Tue, 15 Dec 2026 23:48:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 739DC404E1;
 Tue, 15 Dec 2026 23:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C5E1F00936;
 Tue, 15 Dec 2026 23:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797378535;
 bh=qDaRsVLQmJtHm2n/MU17tD4XwXKCUFMFRaxENBesNT4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QuDNDOUv+dEBh5K0o7z3QV5HjNPlWkpW4aQA+z1lt11cnqmbcyy+X6UlI0yJkHCG/
 5yU5LIbQnDrB4jO4aRB1gOpEYHhnct2F6gALZZ/CUvtbeL82VBaM9gGBnUQEefz7JO
 UvWiV2wvi5z8r4wiRZHspZHU5Mw+xwJPaqovMjtlaHZR1mHolIFc5G83wsWebnFcw9
 gdbdTmnZyEdF5+CfOw9kza0QFYd7K+aRephenzMHMLhHbKN4EcQK+HvecBKkVcxvrr
 jcpgkEHs+zUe/a24NNdvWnAoMMqikF45bXIa81NVrkByakqdZL5SfLF0WHoNCt8zBa
 fflvibgwoEa+Q==
Message-ID: <sashiko-outbox-271636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
To: =?utf-8?b?VHJ1bmcgTMOq?= <8@tle.id.au>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215233933.51378-1-8@tle.id.au>
References: <20261215233933.51378-1-8@tle.id.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:48:54 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: MP1 < 13.0.0 cutoff excludes Aldebaran (13.0.2)
  on OPAL shutdown
--

commit 1e40aa0a451c27f69b20c7885fe8ca7a35f9b03f
Author: Trung L=C3=AA <8@tle.id.au>

drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13

This commit skips setting PP_MP1_STATE_UNLOAD in amdgpu_pci_shutdown() on
PowerNV/OPAL systems for GPUs with MP1 IP version below 13.0.0 so the SMU
does not refuse a MODE1 reset after a warm reboot without a PCIe reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 9c14008720063..197fa65f8b0c2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c

[ ... ]

> @@ -2595,6 +2599,25 @@ amdgpu_pci_remove(struct pci_dev *pdev)
>  	pci_wait_for_pending_transaction(pdev);
>  }
> =20
> +/*
> + * PrepareMp1ForUnload leaves the SMU waiting for the platform to reset =
the
> + * GPU. Where the firmware does not reset PCI devices when the machine is
> + * restarted, the SMU is still in that state when the next kernel probes=
 the
> + * GPU, and before SMU 13 it then refuses the reset that the driver need=
s.
> + *
> + * SMU 13 and later are left alone: they rely on the unload to disable t=
heir
> + * DPM features, and they request the reset through the debug mailbox.
> + */
> +static bool amdgpu_skip_mp1_unload_on_shutdown(struct amdgpu_device *ade=
v)
> +{
> +#ifdef CONFIG_PPC_POWERNV
> +	return firmware_has_feature(FW_FEATURE_OPAL) &&
> +	       amdgpu_ip_version(adev, MP1_HWIP, 0) < IP_VERSION(13, 0, 0);
> +#else
> +	return false;
> +#endif
> +}

[Severity: Medium]
Does the < IP_VERSION(13, 0, 0) cutoff miss Aldebaran (MP1 13.0.2)?

smu_disable_dpms() returns early only for MP1 13.0.0, 13.0.7, 13.0.10,
14.0.2, and 14.0.3, and only those five use the debug mailbox for MODE1
reset.

Aldebaran (MP1 13.0.2) does not return early in smu_disable_dpms(), sends
MODE1 reset over the normal SMC mailbox in aldebaran_mode1_reset(), and
still sends PrepareMp1ForUnload in aldebaran_set_mp1_state().

On a PowerNV/OPAL warm reboot without a PCIe reset, Aldebaran will still
unload MP1 at shutdown without a debug-mailbox reset path on the next boot.
Should this check exclude only those five MP1 versions and update the
comment and commit message accordingly?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215233933.5137=
8-1-8@tle.id.au?part=3D1
