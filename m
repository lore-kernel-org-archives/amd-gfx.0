Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A09606A683
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YalawJLZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52B7810E913;
	Fri,  1 Jan 2027 00:19:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CAB810E913;
 Fri,  1 Jan 2027 00:19:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3697343269;
 Fri,  1 Jan 2027 00:19:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00631F000C4;
 Fri,  1 Jan 2027 00:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798762786;
 bh=c/KP+Jdi4Rr+u1Az50YnnSIQsh3O0gbAbjdRTQHcDLo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YalawJLZpiMFu4sM/ILC0OPH4v8mtKb1BxWAgvYsXb8uHyMJpAws6LN3j3uX1tiuE
 AgutKYwUH7xSh7lei9UkeEpeVwc9dPDRlSA0HOsTbYigzViEJTvUheKqrma/J7VTA+
 yQ0bkwzQGgE9qM/s+UndfTlTYULu1eNgeRj2BK8ld59VjeM40EiSXiWuBVfy0TzT3v
 juCugBAc0ixVHUukBSPs1oqCXBsioU92zAEMiPC0xkmSXT+QG7j2UaHWJMOn8KZQUN
 jDI8iEcMxK7MlFIhdTLMJKbQE6ewsIeIDER8LYb7v6m8gUCe+N1vlmMLAiTfkkyire
 FlXRUpa+zY4/Q==
Message-ID: <sashiko-outbox-294359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 1/5] drm/amdgpu: clear asic_reset_res when a GPU
 reset fails
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101000016.2000279-2-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
 <20270101000016.2000279-2-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:19:45 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: data race clearing asic_reset_res against
  unflushed XGMI workers
- [Medium] drm/amdgpu: VF reset error queued without
  amdgpu_vf_error_trans_all()
--

commit 53cbc4c820eee7bae5af1f0a2bfebe3b2c625e4a
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: clear asic_reset_res when a GPU reset fails

This commit reports and clears adev->asic_reset_res on the failure paths of
amdgpu_device_gpu_recover() and amdgpu_pci_slot_reset() and before reset
retries, so a failed reset error is not carried into a later recovery.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 7777b69d7764a..7e5068d1bb8c7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -5765,6 +5766,23 @@ static int amdgpu_device_asic_reset(struct amdgpu_=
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
Does amdgpu_vf_error_put() actually pass AMDGIM_ERROR_VF_GPU_RESET_FAIL to
the SR-IOV host on the reset failure path?

amdgpu_vf_error_put() only appends the entry to the guest-local
adev->virt.vf_errors ring buffer; transmitting queued errors to the host via
IDH_LOG_VF_ERROR happens in amdgpu_vf_error_trans_all(), which is only call=
ed
from amdgpu_device_init() and amdgpu_device_unset_mp1_state().

When amdgpu_device_asic_reset() fails in amdgpu_device_gpu_recover(),
execution jumps to reset_unlock and skips amdgpu_device_gpu_resume(), so
amdgpu_vf_error_trans_all() never runs.  Likewise, on a non-hive SR-IOV VF
failure in amdgpu_pci_slot_reset(), amdgpu_device_unset_mp1_state() is
skipped, leaving the reset failure buffered in the guest instead of reported
to the host as the commit message claims.

[ ... ]

> @@ -5819,6 +5823,25 @@ static int amdgpu_device_sched_resume(struct list_=
head *device_list,
>  	return r;
>  }
> =20
> +/*
> + * amdgpu_device_sched_resume() reports and clears asic_reset_res, but i=
t does
> + * not run when the ASIC reset fails. Report the error of each device he=
re and
> + * clear the field, so that the next recovery does not report this failu=
re.
> + */
> +static void amdgpu_device_clear_asic_reset_res(struct list_head *device_=
list,
> +					       struct amdgpu_reset_context *reset_context)
> +{
> +	struct amdgpu_device *tmp_adev =3D NULL;
> +
> +	list_for_each_entry(tmp_adev, device_list, reset_list) {
> +		if (!tmp_adev->asic_reset_res)
> +			continue;
> +
> +		amdgpu_device_report_reset_failure(tmp_adev, reset_context);
> +		tmp_adev->asic_reset_res =3D 0;
> +	}
> +}

[Severity: Medium]
Can this race with unflushed XGMI reset workers writing
tmp_adev->asic_reset_res?

CPU0                                   CPU1 (kworker)
amdgpu_do_asic_reset()
  queue_work(&dev0->xgmi_reset_work)
  queue_work(&dev1->xgmi_reset_work)
                                       amdgpu_device_xgmi_reset_func(dev1)
  flush_work(&dev0->xgmi_reset_work)
  r =3D dev0->asic_reset_res  /* !=3D 0 */
  break  /* dev1 not flushed */
amdgpu_device_clear_asic_reset_res()
  read/clear dev1->asic_reset_res
                                         dev1->asic_reset_res =3D r
                                           <-- data race

Both amdgpu_do_asic_reset() and aldebaran_mode2_perform_reset() break out of
their flush loop on the first failing hive node, leaving later nodes' reset
workers still running.  If dev1's worker stores a non-zero error after
amdgpu_device_clear_asic_reset_res() runs, dev1->asic_reset_res is left sta=
le
after recovery exits and defeats the fix.  The same race applies on the
-EAGAIN retry loop in amdgpu_device_asic_reset().

Flushing all queued reset work items before leaving the flush loops would
prevent workers from racing with the clearing paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101000016.2000=
279-1-aaron.p.dyck@gmail.com?part=3D1
