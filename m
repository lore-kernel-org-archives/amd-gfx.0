Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70436606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 14:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxJM1doj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 079DA10E126;
	Fri, 11 Dec 2026 14:42:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C3D610E126
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 14:41:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8142061D9F;
 Fri, 11 Dec 2026 14:41:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21FDE1F01562;
 Fri, 11 Dec 2026 14:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797000118;
 bh=84SEGSxj6kcOQYDwc2DVseNzoOtQxL13D4TDjjHugMg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XxJM1dojQ0SBXadhxOI2bZu3hGCfVoVP9KqNLC7OFlEM50iha3+7g2gXvLDwnMQSe
 zGGLY3CALcTcK9lvlMozwVlSdaPs3BGlcd+pbbj3PzQ0Bmbq8imJEVqhY2Fw5xuxT4
 zHH+rNtc1aDczpWgmNWiwU4JX9GH9JemRapk7xs+gWkYYNQKL1SFwcCDnRWXoM9nFm
 7IHbp7fXOT7dP9wV0UjH2BlXtR0Xo1tz6RqrilqiTekFJXu9R2obESwRH1xsg14846
 9Rv3UpLpdSnN/Xzx1+GZ+UhIMsdYc6v4wfMgK76Yt4HJWVUZFIdW51cTfJ+dZA08f+
 PQAJIq05oYbog==
Message-ID: <sashiko-outbox-263719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: "Dusica Milinkovic" <Dusica.Milinkovic@amd.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:41:57 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amdgpu: premature HW fence completion on bare-metal Mode2
  reset
- [Medium] drm/amdgpu: force-completing fences after failed IP suspend
  in reset
--

commit a2cdb41e0158f2bf3459babeaf3fd2d394c63af3
Author: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

drm/amdgpu: force complete HW fences only after the engines are stopped

This commit moves HW fence force-completion into a helper and delays it
until the end of amdgpu_device_pre_asic_reset() on bare metal, or until
after the host FLR in amdgpu_device_reset_sriov() on SR-IOV VFs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index b12da3d50be9d..5d67cf1765b8a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -5145,68 +5186,20 @@ int amdgpu_device_link_reset(struct amdgpu_device=
 *adev)
>  int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>  				 struct amdgpu_reset_context *reset_context)
>  {

[ ... ]

>  	r =3D amdgpu_reset_prepare_hwcontext(adev, reset_context);
>  	/* If reset handler not implemented, continue; otherwise return */
>  	if (r =3D=3D -EOPNOTSUPP)
>  		r =3D 0;
>  	else
> -		return r;
> +		goto out;

[Severity: High]
Can jumping to out here force-complete HW fences while Mode2 reset engines
are still running?

On bare-metal Mode2 resets, amdgpu_reset_prepare_hwcontext() returns 0 befo=
re
amdgpu_do_asic_reset() invokes amdgpu_reset_perform_reset().  The Mode2
prepare_hwcontext handlers do not suspend all engines: for example,
aldebaran_mode2_suspend_ip() skips SDMA on multi-AID ASICs and omits VCN and
JPEG, and soc_v1_0, sienna_cichlid, and smu_v13_0_10 similarly leave SDMA or
VCN/JPEG running.

Force-completing all initialized rings at out: lets job memory be freed whi=
le
those engines are still issuing DMA, and lets them overwrite the
force-completed sync_seq in writeback memory so post-reset
amdgpu_ib_ring_tests() times out.  Deferring fence force-completion until
after the Mode2 reset stops the engines would avoid both.

> @@ -5231,6 +5224,11 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_dev=
ice *adev,
>  				  &reset_context->flags);
>  	}
> =20
> +out:
> +	/* a VF only stops executing with the FLR, see amdgpu_device_reset_srio=
v() */
> +	if (!amdgpu_sriov_vf(adev))
> +		amdgpu_device_force_complete_fences(adev, reset_context);
> +
>  	return r;
>  }

[Severity: Medium]
Should amdgpu_device_force_complete_fences() be skipped here when r is
non-zero?

If amdgpu_device_ip_suspend() fails in phase 1, phase 2 never runs so no
execution engines are stopped.  If it fails in phase 2 (for instance,
amdgpu_vce_suspend() returning -EINVAL with an active VCE encode session),
the unwind path resumes already-suspended IPs before returning the error.

Because amdgpu_device_asic_reset() logs the error and continues to
amdgpu_do_asic_reset(), calling amdgpu_device_force_complete_fences() here
signals fences before amdgpu_asic_reset() halts the hardware, allowing DMA
use-after-free on freed job buffers and stale writeback sequence overwrites.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141241.2397=
5-1-Dusica.Milinkovic@amd.com?part=3D1
