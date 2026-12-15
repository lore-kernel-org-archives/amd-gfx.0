Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA781606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 03:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWlS4vop
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACC7010E6BF;
	Tue, 15 Dec 2026 03:18:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B94B810E68F;
 Tue, 15 Dec 2026 03:18:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EF8A560546;
 Tue, 15 Dec 2026 03:18:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1231F01564;
 Tue, 15 Dec 2026 03:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797304727;
 bh=jcz1rUK01BovTCbRN2jnOjR4WXlJtNbVWuoumvTDRXA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AWlS4vopL5KfhsfJr/fNTt2K195/hTkL/nouieoLc9YqekjhNPQeVDaW288ErYoNV
 5P+OOPIC/kTL2HpNLEFmGMpz+fNSa0k+7zt8hCBIcGl/lUWXGVfm2xJ2sz25QzvH64
 km4hO4wjHz3Q4POxDrdPwEXOQ0+ilHsWOBenP3sthP8zgYmrWkqHajIB5LXr8ByRcx
 K6EyJoyge1UOORM3t047JLiOT/LrwHuW9jQdYraQsFVyfUN7NCpSIj0FdMKINgkfnA
 HVLbrWoIErCaFNUcMKCwEFH7OIY54cpcNrmcdILGQxyVgdJP6e7Z5sjlv4WQ9pAmD4
 MIN2AcZYnjIxw==
Message-ID: <sashiko-outbox-269910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/amdgpu: bound SR-IOV mailbox ACK clear poll
 on disconnect
To: "Ziheng Wei" <zihengw03@163.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261215030755.276310-1-zihengw03@163.com>
References: <20261215030755.276310-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:18:47 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: -ETIMEDOUT from mailbox_trans_msg() triggers
  SR-IOV reset retry
--

commit 50bcf5b978bc80bd27fc21954f10b91ae38cfd61
Author: Ziheng Wei <zihengw03@163.com>

drm/amdgpu: bound SR-IOV mailbox ACK clear poll on disconnect

This commit adds a PCI disconnect check and a timeout to the TRN_MSG_ACK
clear polling loop in xgpu_ai_mailbox_trans_msg() and
xgpu_nv_mailbox_trans_msg(), and aborts xgpu_{ai,nv}_send_access_requests*()
early on -ENODEV or -ETIMEDOUT.

> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/=
amdgpu/mxgpu_ai.c
> index e9e3bf7925692..77c9119651b5a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> @@ -129,6 +129,7 @@ static int xgpu_ai_poll_msg(struct amdgpu_device *ade=
v, enum idh_event event)
>  static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
>  	      enum idh_request req, u32 data1, u32 data2, u32 data3)
>  {
> +	unsigned long end =3D jiffies + msecs_to_jiffies(AI_MAILBOX_POLL_ACK_TI=
MEDOUT);
>  	u32 reg;
>  	int r;
>  	uint8_t trn;
> @@ -140,13 +141,22 @@ static int xgpu_ai_mailbox_trans_msg (struct amdgpu=
_device *adev,
>  	 * will return immediatly
>  	 */
>  	do {
> +		if (pci_dev_is_disconnected(adev->pdev))
> +			return -ENODEV;
> +
>  		xgpu_ai_mailbox_set_valid(adev, false);
>  		trn =3D xgpu_ai_peek_ack(adev);
>  		if (trn) {
> +			if (time_after(jiffies, end)) {
> +				dev_err(adev->dev,
> +					"TRN_MSG_ACK did not clear in %d msec\n",
> +					AI_MAILBOX_POLL_ACK_TIMEDOUT);
> +				return -ETIMEDOUT;
> +			}
>  			dev_err_ratelimited(adev->dev, "trn=3D%x ACK should not assert! wait =
again !\n", trn);
>  			msleep(1);
>  		}
> -	} while(trn);
> +	} while (trn);

[Severity: Medium]
Should this return -ETIME instead of -ETIMEDOUT (here and in
xgpu_nv_mailbox_trans_msg())?

All other mailbox timeouts in mxgpu_ai.c and mxgpu_nv.c return -ETIME.
Unlike -ETIME, -ETIMEDOUT matches AMDGPU_RETRY_SRIOV_RESET() in
amdgpu_device_asic_reset():

drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:amdgpu_device_asic_reset() {
	...
		r =3D amdgpu_device_reset_sriov(adev, reset_context);
		if (AMDGPU_RETRY_SRIOV_RESET(r) && (retry_limit--) > 0) {
			amdgpu_virt_release_full_gpu(adev, true);
			goto retry;
		}
	...
}

On the AMDGPU_HOST_FLR path in amdgpu_device_reset_sriov(),
amdgpu_virt_request_full_gpu() sets adev->no_hw_access =3D true on
-ETIMEDOUT.  amdgpu_device_asic_reset() then calls
amdgpu_virt_release_full_gpu() without holding access and retries.

With adev->no_hw_access set, register reads return 0, so the retried
mailbox calls bypass the ACK-clear loop and hit full poll_ack() and
poll_msg() timeouts, stalling reset recovery for ~82.5s on AI or over 14
minutes on Navi while holding adev->reset_domain->sem.

On AI, the spurious amdgpu_virt_release_full_gpu() also ignores the
poll_ack() timeout and restores AMDGPU_SRIOV_CAPS_RUNTIME while
adev->no_hw_access is true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215030755.2763=
10-1-zihengw03@163.com?part=3D1
