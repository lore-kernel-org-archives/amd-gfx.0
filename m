Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FF8606A32F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkK44E39
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3386B112BF9;
	Wed, 16 Dec 2026 20:43:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7F27112C0A;
 Wed, 16 Dec 2026 20:43:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 99121453A4;
 Wed, 16 Dec 2026 20:43:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 541181F01562;
 Wed, 16 Dec 2026 20:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797453818;
 bh=581ofTu3FI38DnSzzuuOwskiUy8IeD3jqAVu0wwUHlw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TkK44E39s7VC8b2H9/Uz0vvKiTzh798ladnaGSFCmzX4S/TBeSXSgRc/YMudkfgxH
 XPdYLdO7qWZsE+iKGf57NxNlZZhioBrio57Pu7A4qogQ1SUzC50h0/BPRSzLXkDeU8
 Kh3BpJiXhLbh82wVxL1CGFj/HUpM+flbQwi0bcJJznSKuxc88vfokZF6LzhjFtntjQ
 NJcRsS84IAgskWgT+QlD/0YOOeuUlmTS0sZvlsK4yl7QnDtiFMQ5nckA2oX41tjKRj
 Xh71iFdaAd2/ijAVnOIfWEIHwk1+prloFNvvZj08jfPiqBK0XPgrY3cP/QQ7+9Bu/Z
 Sw0Dal9X1pPRQ==
Message-ID: <sashiko-outbox-273849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/8] drm/amdgpu: queue the devcoredump worker once
 the recovery is done
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-5-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
 <20261216-amdgpu-devcoredump-fixes-v7-5-e74b556769ce@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:43:37 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: VRAM reads on disconnected PCIe device in
  devcoredump
- [Medium] drm/amdgpu: per-device RAS check misses XGMI hive RAS
  recovery
--

commit 97bac8452e801562ce05554415d5fecf27a8a8bb
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: queue the devcoredump worker once the recovery is done

This commit defers queueing the devcoredump formatting worker until
after GPU recovery finishes, records reset failures under the reset
domain lock, and skips VRAM reads if the last reset failed or a RAS
error is pending.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 5dbc20985a006..caa327d048912 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -242,6 +245,13 @@ static void amdgpu_devcoredump_read_vram(struct amdg=
pu_device *adev,
>  		le32_to_cpus(&buf[i]);
>  }
> =20
> +/* Not if the last reset failed, or RAS recovery has yet to reset the GP=
U. */
> +static bool amdgpu_devcoredump_can_read_vram(struct amdgpu_device *adev)
> +{
> +	return !atomic_read(&adev->reset_domain->reset_res) &&
> +	       !amdgpu_ras_is_err_state(adev, AMDGPU_RAS_BLOCK__ANY);
> +}
> +
>  static void
>  amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  			     struct amdgpu_coredump_info *coredump,

[Severity: Medium]
Should amdgpu_devcoredump_can_read_vram() also check
pci_channel_offline(adev->pdev)?

On pci_channel_io_perm_failure, amdgpu_pci_error_detected() returns
PCI_ERS_RESULT_DISCONNECT without reaching amdgpu_pci_slot_reset() or
setting reset_domain->reset_res, and report_perm_failure_detected() does
not unplug the DRM device.

A queued coredump worker then passes this check and issues VRAM aperture
and MMIO reads against the disconnected PCIe device, risking PCIe
completion timeouts or secondary AER errors.

[ ... ]

> @@ -345,6 +355,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  			bool aborted =3D false;
>  			int idx, pm;
> =20
> +			if (!amdgpu_devcoredump_can_read_vram(bo_adev))
> +				break;
> +
>  			/* The aperture path doesn't check for unplug itself. */
>  			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
>  				break;

[Severity: Medium]
Can this still read VRAM on a peer XGMI GPU while the hive is awaiting
RAS recovery?

In an XGMI hive, an IB for a job on GPU0 can live in peer GPU1's VRAM,
so bo_adev is GPU1.  When a RAS error hits GPU0, ras_err_state is set
only on GPU0, amdgpu_device_gpu_recover() yields to RAS recovery, and
amdgpu_job_timedout() queues the coredump worker.

Before amdgpu_ras_do_recovery() finishes its 500 ms wait and starts the
hive reset, the worker checks only bo_adev (GPU1), where ras_err_state
is still 0.  It then issues VRAM aperture and MMIO reads against the
hive before reset, risking bus hangs or MCA faults.

Checking coredump->adev or hive-wide RAS state as well would cover
cross-GPU IBs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-amdgpu-dev=
coredump-fixes-v7-0-e74b556769ce@gmail.com?part=3D5
