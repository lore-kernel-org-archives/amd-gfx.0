Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB404606A323
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 22:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgcYQMF6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89DB510F0CC;
	Thu, 17 Dec 2026 22:04:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24BCE10F0CC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:04:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4ACFB60D9B;
 Thu, 17 Dec 2026 22:04:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28191F000DA;
 Thu, 17 Dec 2026 22:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797545051;
 bh=8LYCb3akQGZZHywITbpmhvWiMKGT0rzcM1DkFRyAxt4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CgcYQMF6Oydrs4ae+nFB/lL8Y7bpWa60JWuheCHNf1m0kltrx6Ce3mmovu9K6+Xip
 oBMDmdBNELn3BADYBspO43ZLC8bPDli/NZhmXXHOPWn4SFGB/6BotIqYyhoODQ7MZs
 WUvRmJRipj9Y46Xi0jjA2Ja3xnEyFsk07F+IMEKK5Pa/W+R8HAqcXtNLUEZ1bulzHM
 MjFsie8Rg1f4ZQKluafT+ExRcFPsTw6RnLEcIqr7wVa/65g8lh85Z9u5QQRIGcESTq
 EddOJIfEfvZix1Izl+ILMoCXM5woaTQ9ha6kBgepYnVz1LreUF9h49ZFD1XLRVGube
 qwrv7+rtS7QxA==
Message-ID: <sashiko-outbox-276306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Check UALink firmware status on remote
 command timeout
To: "Philip Yang" <Philip.Yang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217214533.3328659-1-Philip.Yang@amd.com>
References: <20261217214533.3328659-1-Philip.Yang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 22:04:10 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: missing HDP flush after clearing wb_cpu->status
  in send_command()
- [Low] drm/amdgpu: missing Fixes trailer for commit c5d7b2c76682
--

commit 3935e453436b24546fec0970f372668de3f63c34
Author: Philip Yang <Philip.Yang@amd.com>

> drm/amdgpu: Check UALink firmware status on remote command timeout
>
> When the PMI command/interrupt FIFO overflows, nHT firmware writes the
> error code to the writeback status field. It cannot update the writeback
> data field because it cannot retrieve the command sequence number.
> The driver therefore times out waiting for the sequence number without
> checking the status field or reporting the overflow.
>
> Check and report the firmware error status even when the remote
> command times out. Clear the writeback status before submitting each
> command to avoid reporting stale errors.
>
> Preserve the -ETIME return value on timeout so that the driver does
> not advance the ring write pointer.
>
> Signed-off-by: Philip Yang <Philip.Yang@amd.com>

[Severity: Low]
This fixes a bug where firmware error status is not checked on timeout.
Should this include:

  Fixes: c5d7b2c76682 ("drm/amdgpu: Add UALink remote command packets and S=
DMA dispatch")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_ualink.c
> index 35e256e9e0d9f..5fd9144a1d781 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c

[ ... ]

> @@ -5696,6 +5700,9 @@ static int amdgpu_ualink_send_command(struct amdgpu=
_device *adev,
>  	/* remote command packet */
>  	emit_func(&src_cpu, seq, dw0, dw1, dw2, dw3);
> =20
> +	/* Clear any stale error status from the previous command. */
> +	WRITE_ONCE(wb_cpu->status, 0);
> +
>  	/* wptr value */
>  	*src_cpu++ =3D lower_32_bits(ring->wptr + 1);
>  	*src_cpu++ =3D upper_32_bits(ring->wptr + 1);

[Severity: Medium]
Can this zero store to wb_cpu->status stay buffered in CPU
write-combining or GPU HDP and overwrite a firmware error status?

wb_cpu lives in VRAM mapped through PCIe BAR behind HDP.  On the default
LSDMA path (remote->use_lsdma), amdgpu_lsdma_copy_mem() dispatches the
command and rings the doorbell via PIO MMIO without flushing HDP:

CPU0                              Remote nHT FW
amdgpu_ualink_send_command()
  WRITE_ONCE(wb_cpu->status, 0)
    (buffered in WC / HDP)
  amdgpu_lsdma_copy_mem(...)
    (rings doorbell via MMIO)
                                  receives command, hits error
                                  writes status !=3D 0 to VRAM over UALink
  HDP drains buffered store       <-- overwrites status with 0

If the buffered zero drains after remote firmware writes a non-zero error
code directly to VRAM over UALink, the error is silently lost and
amdgpu_ualink_remote_wait_timeout() can return 0 instead of -ECOMM.

On the SDMA path on weakly-ordered CPUs, a missing write barrier before
amdgpu_job_submit() similarly leaves the store unordered against the
scheduler worker's HDP flush.

Issuing wmb() and amdgpu_device_flush_hdp(adev, NULL) after clearing
wb_cpu->status would ensure the zero reaches VRAM before the command is
dispatched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217214533.3328=
659-1-Philip.Yang@amd.com?part=3D1
