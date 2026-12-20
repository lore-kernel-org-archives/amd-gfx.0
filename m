Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9FD606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PncFHLXJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EED510E27A;
	Sun, 20 Dec 2026 11:18:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B47110E27A;
 Sun, 20 Dec 2026 11:18:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E262C40BDA;
 Sun, 20 Dec 2026 11:18:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8BE71F000D9;
 Sun, 20 Dec 2026 11:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797765529;
 bh=nG85BNwBqJc8Xr/PCg9izMDKG08tVSFugyVqcdZrgdE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PncFHLXJu5qIpnQ1R7qx2ctx+OX479oUZQPSLTjWu5f9UqUkoeY3O/G+2TK6Oatg2
 bSFTSz+Z19rq9Kqc+cp+SGg9aHhdJfN4wzzPZx4bTcUpG1I5PoITT7rGVuFzvpF0bG
 bJFnmwxbsb1/kLS5xbZCyQbOCgkzPQK5h7kkUBnDv0H4eVG6A+7CEpL0b2t4RtZUWg
 6fso+ZTY8HpUhOdEGPxV4V0DpPxbXqEB2fHAvDepGDZ1NqML4mtlDzttbSa637qyec
 pjeY+rhtSSLEmFOrzZqOA2j6Wz+pSBN/nkWeDv9K905hk3v97PlIRcLJo0W3rvSOTa
 Uv5VvdrTK+4Bw==
Message-ID: <sashiko-outbox-280300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/5] drm/amdgpu: clear asic_reset_res when a GPU
 reset fails
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218202232.1584120-2-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
 <20261218202232.1584120-2-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:18:49 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: VF reset error queued without
  amdgpu_vf_error_trans_all()
--

commit acaa24ea3a17278086571dd390f8c37d21645a06
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: clear asic_reset_res when a GPU reset fails

This commit moves the failed GPU reset reporting into a helper and calls it
on the reset_unlock error path in amdgpu_device_gpu_recover() so that
adev->asic_reset_res is reported and cleared even when
amdgpu_device_asic_reset() fails.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 7777b69d7764a..bd755f7d27b58 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -5765,6 +5765,23 @@ static int amdgpu_device_asic_reset(struct amdgpu_=
device *adev,
>  	return r;
>  }
> =20
> +/*
> + * Report the error of a failed reset of @adev. For a RAS error, the bad=
 page
> + * threshold message replaces it: report the GPU as bad instead of the r=
eset
> + * failure. reset_context is NULL in the PCI error recovery.
> + */
> +static void amdgpu_device_report_reset_failure(struct amdgpu_device *ade=
v,
> +					       struct amdgpu_reset_context *reset_context)
> +{
> +	if (!reset_context || reset_context->src !=3D AMDGPU_RESET_SRC_RAS ||
> +	    !amdgpu_ras_eeprom_check_err_threshold(adev))
> +		dev_err(adev->dev, "GPU reset(%d) failed with error %d\n",
> +			atomic_read(&adev->gpu_reset_counter),
> +			adev->asic_reset_res);
> +	amdgpu_vf_error_put(adev, AMDGIM_ERROR_VF_GPU_RESET_FAIL, 0,
> +			    adev->asic_reset_res);
> +}

[Severity: Medium]
Does amdgpu_vf_error_put() actually pass the reset failure to the SR-IOV
host?

amdgpu_vf_error_put() only queues AMDGIM_ERROR_VF_GPU_RESET_FAIL into the
guest-local adev->virt.vf_errors buffer; host transmission happens only in
amdgpu_vf_error_trans_all().  On the reset path, that is only called from
amdgpu_device_unset_mp1_state() via amdgpu_device_gpu_resume().

When amdgpu_device_asic_reset() fails in amdgpu_device_gpu_recover(),
control jumps to reset_unlock and skips amdgpu_device_gpu_resume(), so the
error is never transmitted to the host.  Even on the post_resume path,
amdgpu_device_gpu_resume() runs before amdgpu_device_sched_resume().

Should amdgpu_vf_error_trans_all() be called after queueing the error?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202232.1584=
120-1-aaron.p.dyck@gmail.com?part=3D1
