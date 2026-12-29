Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F9D606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cc2Fc1lt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD51010F717;
	Tue, 29 Dec 2026 15:31:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16EE410F716;
 Tue, 29 Dec 2026 15:31:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 56E6361753;
 Tue, 29 Dec 2026 15:31:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5CB01F000D9;
 Tue, 29 Dec 2026 15:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798558287;
 bh=xvqmkItNabz++U0U6hT5xkBF1w78c0DRrlREddgBVHk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Cc2Fc1lt1z0L3U3suKiNloS1LVIJ6ENuhcMoRrLo5+RJQkvLbKWp5Hs6SuvVohPe3
 QJIF7HHAH4/SeRsRhcnw/7voaPnCQrsBa3+4ReorP2hWzUM75bwCSqB8SZNc61UEOp
 Hq+ovi4ryi4sSwdBv8Tr6vHSSLm+JSxr26817eLaD7CNIQsX1LaSdzpvP7c3uw7hGw
 cJqFwhPk5z4I+dD1jeq/KBf9x7+DBSSmysIq6nF8UbbtldgUONIK4Kl9tEASzkH3pz
 1iWGt7SBvDzE4+moDcaluy5lpnFeg7CJ/oAP+rUjrUTDrz94FAv0xSkUxvSHI5q3oU
 PsLU56bOFvARg==
Message-ID: <sashiko-outbox-291738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: cancel VCE encoding sessions on suspend
To: =?utf-8?b?4oCMIEZ1d2FraQ==?= <fuwaki.me@outlook.com>, =?utf-8?b?YW1k?=
 =?utf-8?b?LWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc=?=
 <amd-gfx@lists.freedesktop.org>
Cc: =?utf-8?b?ZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw==?=
 <dri-devel@lists.freedesktop.org>
In-Reply-To: <20261229111317.49518-1-fuwaki.me@outlook.com>
References: <20261229111317.49518-1-fuwaki.me@outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:31:26 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: amdgpu_vce_suspend() races with CS/postclose
  clearing handles
- [High] drm/amdgpu: amdgpu_vce_suspend() img_size race bypasses VCE BO
  bounds check
- [Medium] drm/amdgpu: runtime PM autosuspend cancels live VCE sessions
- [Medium] drm/amdgpu: VCE 4.0 PSP saved_bo conflicts with handle
  clearing on suspend
- [Medium] drm/amdgpu: queued VCE jobs can run after reset despite
  cleared handles
--

commit 631bac92b0d6526c912fa6a45986469c169f7b8a
Author: =E2=80=8C Fuwaki <fuwaki.me@outlook.com>

drm/amdgpu: cancel VCE encoding sessions on suspend

This commit changes amdgpu_vce_suspend() to clear all tracked VCE session
handles, file pointers, and image sizes and return 0 instead of returning
-EINVAL when handles are open.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_vce.c
> index e2cdd5a46aa24..f217c02dc16d5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
> @@ -308,15 +308,18 @@ int amdgpu_vce_suspend(struct amdgpu_device *adev)
>  	if (adev->vce.vcpu_bo =3D=3D NULL)
>  		return 0;
> =20
> -	for (i =3D 0; i < AMDGPU_MAX_VCE_HANDLES; ++i)
> -		if (atomic_read(&adev->vce.handles[i]))
> -			break;
> -
> -	if (i =3D=3D AMDGPU_MAX_VCE_HANDLES)
> -		return 0;
> +	/*
> +	 * Running VCE encoding sessions cannot be preserved across suspend or
> +	 * GPU reset, so cancel all tracked handles instead of failing suspend
> +	 * after the VCE hardware has already been stopped.
> +	 */
> +	for (i =3D 0; i < AMDGPU_MAX_VCE_HANDLES; ++i) {
> +		atomic_set(&adev->vce.handles[i], 0);
> +		adev->vce.filp[i] =3D NULL;

[Severity: High]
Can clearing handles[i] before filp[i] without a lock race with concurrent
CS submission or fd close during a GPU reset?

Userspace is not frozen during GPU reset, and neither amdgpu_cs_ioctl() nor
amdgpu_driver_postclose_kms() takes adev->reset_domain->sem or checks
amdgpu_in_reset().

CPU0 (GPU reset)                  CPU1 (amdgpu_cs_ioctl)
amdgpu_vce_suspend()
  atomic_set(&handles[i], 0)
                                  amdgpu_vce_validate_handle()
                                    atomic_cmpxchg(&handles[i], 0, h)
                                    filp[i] =3D p->filp
  filp[i] =3D NULL                  <-- orphans handles[i]

This leaves a non-zero handles[i] with filp[i] =3D=3D NULL, so later lookups
fail with -EINVAL and amdgpu_vce_free_handles() skips the slot on close,
leaking it until the next suspend or reset.

Even if filp[i] were cleared before handles[i], an in-flight
amdgpu_vce_free_handles() or amdgpu_vce_ring_parse_cs{,_vm}() cleanup can
finish after amdgpu_vce_suspend() and clear a slot that another client has
already reallocated.  Serializing VCE handle table updates with a lock
would close both races.

> +		adev->vce.img_size[i] =3D 0;
> +	}

[Severity: High]
Can the unlocked write to adev->vce.img_size[i] race with
amdgpu_vce_ring_parse_cs() and bypass the VCE BO bounds check on
physical-mode GPUs?

CPU0 (GPU reset)                  CPU1 (amdgpu_cs_ioctl)
amdgpu_vce_suspend()
  atomic_set(&handles[i], 0)
  filp[i] =3D NULL
                                  amdgpu_vce_ring_parse_cs()
                                    amdgpu_vce_validate_handle() -> slot i
                                    vce.img_size[i] =3D img_size[i]
  vce.img_size[i] =3D 0             <-- leaves handle live with img_size 0

After the reset, a subsequent submission on the same filp matches slot i
with allocated =3D=3D 0, loads *size =3D 0, and passes size =3D=3D 0 to
amdgpu_vce_cs_reloc() for context (0x05000001) and MV (0x0500000d) buffers.

On physical-mode VCE (VCE 1.0, VCE 2.0, and VCE 3.0 before Stoney, where
job->vm is NULL), amdgpu_vce_cs_reloc() is the sole bounds check for those
buffers, so a 4KB BO passes validation and VCE can DMA out of bounds into
adjacent VRAM or GTT.

[Severity: Medium]
Does clearing handles[] here desynchronize kernel handle tracking from VCE
4.0 PSP saved_bo?

On VCE 4.0 with AMDGPU_FW_LOAD_PSP, vce_v4_0_suspend() copies vcpu_bo
(stack and per-session VCE_V4_0_DATA_SIZE area) into adev->vce.saved_bo
before vce_v4_0_hw_fini() stops the ECPU and before handles[] is wiped.
vce_v4_0_resume() then restores saved_bo instead of zeroing vcpu_bo.

Snapshotting vcpu_bo while the ECPU is active during a GPU reset can save
and restore corrupted state.  Restoring pre-suspend session memory after
handles[] is wiped also desynchronizes firmware state from the driver,
since amdgpu_vce_free_handles() will never send destroy messages for them.

[Severity: Medium]
Will already-parsed VCE jobs queued in drm_sched entities still execute
after handles[] has been cleared?

During a GPU reset with AMD_RESET_METHOD_MODE2 or AMD_RESET_METHOD_PCI when
amdgpu_device_check_vram_lost() returns false, or during S3 suspend,
vram_lost_counter is not incremented and amdgpu_device_halt_activities()
leaves queued jobs in their entities.

When the scheduler resumes, amdgpu_job_run() sees matching VM generations
on non-guilty entities and dispatches those VCE IBs.  A queued create IB
leaks an untracked firmware session, while a queued encode IB runs against
a wiped session and can hang VCE.

> =20
> -	/* TODO: suspending running encoding sessions isn't supported */
> -	return -EINVAL;
> +	return 0;
>  }

[Severity: Medium]
Does unconditionally clearing handles[] and returning 0 here let runtime PM
autosuspend cancel live VCE sessions between frames?

On displayless or render-offload dGPUs with runtime PM enabled, nothing
holds a runtime PM reference between frames, and
amdgpu_pmops_runtime_checks() checks only displays and user queues.

After a 5-second idle gap, amdgpu_pmops_runtime_suspend() invokes
amdgpu_vce_suspend() and wipes the active handles, causing the next frame
after runtime resume to fail with -ENOENT.

Should amdgpu_pmops_runtime_checks() return -EBUSY while any VCE handle is
active, or should active handles hold a runtime PM reference?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229111317.4951=
8-1-fuwaki.me@outlook.com?part=3D1
