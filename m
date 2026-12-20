Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4FB606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkYX9KlY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17B6510E248;
	Sun, 20 Dec 2026 11:18:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 751C310E248;
 Sun, 20 Dec 2026 11:18:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 52C4E40677;
 Sun, 20 Dec 2026 11:18:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18BB21F000D9;
 Sun, 20 Dec 2026 11:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797765529;
 bh=ZRRIYtZvTcaZ5LkBcKhde12g8xqHbJlMwz1J4l3oP0Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WkYX9KlYDNrbbY5v743nSmHdZh4A+wPZNNf5oNm1YJwYqp7ItdBJmEkgyMBAyWDfF
 SPAb/mBD7qK3kQ9h1oFWC+sreFdZFS7NdEZya/UY3xozVcHREHFD/SpRsGiWsLV8XW
 SFp2pumG5byvSB3K085iQV6JtsoK0K2woXmdeSUKv14ZYNz1hX/I+K34V3b7mF8DtN
 +tGrlnG+VKuxm5M12xSn4cDBZ0i2CL0M7R/vat5CbR3rgyfbpTyqHbDMCengeKGgAi
 vDEPB4Lgd5JdnL+xgcVyg3HbNm0dbWkpSxdaPIoNaU99ucQCrgZayZ3KhVu4295wXL
 MvIIlIP+Df6qA==
Message-ID: <sashiko-outbox-280299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/5] drm/amdgpu: do not fail a GPU recovery for
 an error before the ASIC reset
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218202232.1584120-4-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
 <20261218202232.1584120-4-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:18:48 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: ignoring pre-ASIC reset error masks unresumed IPs
  as success
- [Low] drm/amdgpu: missing Fixes trailer for commit 26bc534094ed
- [Low] drm/amdgpu: commit message misstates reset handler
  asic_reset_res behavior
--

commit c1f40b7189306312bbcde21748888f57e0fa9844
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

> drm/amdgpu: do not fail a GPU recovery for an error before the ASIC reset
>
> amdgpu_device_asic_reset() stores an error of
> amdgpu_device_pre_asic_reset(), for example of an IP block that failed to
> suspend, in asic_reset_res and then resets the ASIC anyway. On the
> default reset path nothing clears the field when the reset and the
> reinitialization succeed. amdgpu_device_sched_resume() then reports the
> recovery as failed with the error of the suspend, although the device
> works.
>
> Today this is a wrong error message and a wrong return value. The next
> patch rejects user work after a failed recovery, and would reject it on
> a device that was reset successfully.
>
> Keep logging the error, but do not store it. The result of the recovery
> is then the result of the reset and the reinitialization. The reset
> handlers and the XGMI reset work store their own result in the field
> and are not affected.

[Severity: Low]
Is this accurate for all reset handlers?  sienna_cichlid_mode2_handler
and smu_v13_0_10_mode2_handler never write adev->asic_reset_res in any
callback, so removing the assignment changes their behavior when
prepare_hwcontext() fails and the subsequent reset and restore succeed.

> Testing: on a Ryzen 5 7600X (Raphael iGPU) with the series as a backport
> to RHEL 9 (5.14.0-741.29.1.el9_9), a test-only patch made
> amdgpu_device_pre_asic_reset() report -EIO for one recovery started
> through debugfs; the MODE2 reset itself succeeded. With the next patch
> and without this one, the recovery returned -5 and every new encode was
> rejected with -ENODEV until another recovery ran. Without either patch,
> encodes kept working. With both, the recovery returned 0 and encodes
> kept working.
>
> Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
> Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>

[Severity: Low]
This looks like a bug fix for the asic_reset_res handling introduced in
the XGMI reset refactor.  Should this include:

  Fixes: 26bc534094ed ("drm/amdgpu: Refactor GPU reset for XGMI hive case")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index ca9be154f074c..0a157998618fd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -5717,12 +5717,14 @@ static int amdgpu_device_asic_reset(struct amdgpu=
_device *adev,
>  retry:	/* Rest of adevs pre asic reset from XGMI hive. */
>  	list_for_each_entry(tmp_adev, device_list, reset_list) {
>  		r =3D amdgpu_device_pre_asic_reset(tmp_adev, reset_context);
> -		/*TODO Should we stop ?*/
> -		if (r) {
> +		/*
> +		 * The reset below runs also after an error here. The result of
> +		 * the recovery is that of the reset and the reinitialization,
> +		 * so the error is not stored in asic_reset_res.
> +		 */
> +		if (r)
>  			dev_err(tmp_adev->dev, "GPU pre asic reset failed with err, %d for dr=
m dev, %s ",
>  				  r, adev_to_drm(tmp_adev)->unique);
> -			tmp_adev->asic_reset_res =3D r;
> -		}
>  	}

[Severity: High]
Can dropping the tmp_adev->asic_reset_res assignment cause GPU recovery to
report success on a device with unresumed IP blocks?

On the bare-metal default reset path, amdgpu_device_pre_asic_reset() calls
amdgpu_device_ip_suspend().  When an IP block fails to suspend,
amdgpu_ip_block_suspend() returns without clearing status.hw, and the
suspend unwind path leaves IP blocks with status.hw =3D=3D true.

After the hardware reset, amdgpu_device_reinit_after_reset() skips
resuming and reloading firmware for blocks with status.hw =3D=3D true.
amdgpu_device_ip_late_init() still runs late_init() on them, leaking IRQ
enable refcounts such as amdgpu_irq_get() in gmc_v11_0_late_init().

amdgpu_ib_ring_tests() does not reliably catch this: ringless IPs are not
tested, and -EAGAIN retries clear ring->sched.ready until all rings are
skipped and it returns 0 with accel_working =3D=3D false.  With asic_reset_=
res
left at 0, amdgpu_device_sched_resume() logs success and returns 0.

On sienna_cichlid_mode2_handler and smu_v13_0_10_mode2_handler, a partial
mode2_suspend_ip() failure similarly leaves GFX unsuspended while
mode2_restore_ip() unconditionally resumes it and double-enables its IRQs
without setting asic_reset_res.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202232.1584=
120-1-aaron.p.dyck@gmail.com?part=3D3
