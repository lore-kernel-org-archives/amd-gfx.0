Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5A2606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 21:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSLVSEtD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F15E10EEF6;
	Mon, 21 Dec 2026 21:00:52 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5529E10FA08
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 21:00:45 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so1220835e9.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 13:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797886844; x=1798491644; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=sqhIdvBslo0Y22b8rF+CwMCBJJwnT4w2birAAyCSLq4=;
 b=iSLVSEtDr23Q25V1MGFbgLAsXph3VvUE1ayE7NRexn63XdcO0hoM3SjyHXsKyWrbLk
 3dSxnD+JXY8LURZIY4GXNqjXeeky/ETTyzZlX306ibRX7MWdTa53jojKnyLmdhJb5TMI
 FknZX8+Jm6L6Pg8Q6KYDfhelZICN8DDWpuhcnWCug+pIKUzvHVhbgbvqGYrFgTOw3mD5
 DPGH+8DUDmE5x1SBgyQYHmN/XoswOhRu+a8a+VIYT3ZcXlbkaLMjhlh8mBm3Ux+s/jAS
 wnLaUIjrMLlDgRQi1xUuwknUj9fifCVp+5LDZ8CRFE1d10qcGhytFTTgAxZPkaUFFAB0
 lTMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797886844; x=1798491644;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sqhIdvBslo0Y22b8rF+CwMCBJJwnT4w2birAAyCSLq4=;
 b=11fERsujN/+jMVqGRQSdAmR38oLFuf5hbWvqSNfpn6lzOBjVOakx01sMogTlhPFUQo
 K/BRz0+b/Hj6NKC/gnirEqHWljVT74aL7iiBEiD3mZY654CrlVrM7RHN5Lw0zumLNUxY
 5+B6Mi7NChCG8SJL5zQNDspFjDGUk9/4ga+WWZHKrTpAbz8wZt0pGU0GA8Y33c5Qi6XG
 ZZaTYHBm1NKIzSJzp+3oDe89YwklftgX4GdkLgXuNT1AXPDcPL38FvYB72/SKoM51sYl
 Anah7MdceNKBZr0hBc/BI1+1ztuXbT04M9+XplUgIUL5xc3tGOBMIzGeopaaIPuqRnHi
 AJsg==
X-Forwarded-Encrypted: i=1;
 AL+hErF3gIZX+Kmahj566DR5oPtEa7MXpQSQ5cqkaKsKtBmJGSG2e49KS03BscSd99KnVp9gjobQBfSL@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkJdMmF1vfFvF9/6olOx2MGNX6qcV++CLE/MpVuQrp0ZeO7y/s
 /Ku0zq6X4yDltSCUd8ou8nwQdSuyXPCEWOkD8ZiH7UUTVQXTA65+goHv
X-Gm-Gg: AZFdTZeLE4uPLR61LfmG/KJYMbMdhm0ypDh/1sPYj+ZhurjLV+WaV0Jtlt1t3xqwxLU
 MlT7DgA280HD/CLlB/oxYCY7bjKSn24ljkNn6FMxblbs54s6mXj3faLv86gXaAEgoC2oUh3lt/5
 7TDpectymBkEwyZpmdtuKeHFJ1vjigHqVX/Y/Hf9SNB15mzqErnObYxkpABbuWLCw6LTyHyIIbP
 iaCU/jFFkg2KEsxZz3NLFLJ5qfW823vDKtV+gJGBIc7pNejs3gfe6gTQdM7Ls208Z1GQznaTiiV
 +HZE9gtB8vyH8m0eFcihjLzSTd13N1ozoGPhFORQHxGH37gxTv9apgoBJEWw+0Um8ROuFRZMZMb
 HCEoitoNVoXU2S0LIKZKqIXRGg23e2jj+3B9tzVDSNC2XJckEUOVPAZcPdMWQE2Whj3hKuqnlun
 pims0ZL2VbnFpa8xuZ3pXB09ArHt7cu3sM91xvG2TrCVTeJAJPU79JBsB9xPnWXb7O2HdIXZH3/
 JcKA+3LwEJ+pUCRCgDF4x2Ij7+MgEt/D0OmKA61hmjdrLG+bwpA5YocLJIoqQy2n7gdqpAeAqez
 tAHcRsyIt/7WWtaLA0trnYpNnK+bNWlreOnH7nfO1LjYsAkw1Dx1H2CLohGK/ZLT8JYdZXQHiGk
 Iqll3gnyQx21ZKFzYBBh4GbTZoaIlGC+l4YuZ
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bdcf8bd559mr459185e9.6.1797886843660; 
 Mon, 21 Dec 2026 13:00:43 -0800 (PST)
Received: from ?IPv6:2a0a:f640:1900:d5a8:4d06:2c3b:e4e7:56ff?
 ([2a0a:f640:1900:d5a8:4d06:2c3b:e4e7:56ff])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32b42sm128968325e9.1.2026.12.21.13.00.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 13:00:43 -0800 (PST)
Message-ID: <194d7551f73fc4138d30c8a91462eff0b0a7e32b.camel@gmail.com>
Subject: Re: [PATCH 1/3] drm/amdgpu: skip the reset when the timed out job
 has signaled
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Craig Andrews <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>, Christian
 =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>
Date: Mon, 21 Dec 2026 22:00:40 +0100
In-Reply-To: <20261221060209.195066-2-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
 <20261221060209.195066-2-candrews@integralblue.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-21 at 01:02 -0500, Craig Andrews wrote:
> A reset that affects several rings, such as the IP block soft reset,
> completes the unfinished jobs of every ring of the IP block: they are
> re-emitted, or skipped when their context is guilty. The timeout of
> such
> a job on another ring can already be pending. When it runs, the job
> has
> signaled, but amdgpu_job_timedout() resets the IP block again, which
> cancels the work of the other rings a second time.
>=20
> Seen on Polaris (gfx8): comp_1.0.1 timed out and its process was
> blamed,
> then 100 ms later
>=20
> =C2=A0 ring comp_1.3.0 timeout, signaled seq=3D26394, emitted seq=3D26394
> =C2=A0 Starting gfx_v8_0 IP block soft reset
>=20
> for a job that the first reset had completed.
>=20
> Process the fences of the ring first, and report a false timeout when
> the job's hardware fence has signaled. The scheduler puts the job
> back on
> the pending list and frees it as usual.
>=20
> Signed-off-by: Craig Andrews <candrews@integralblue.com>
> ---
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_job.c | 16 ++++++++++++++++
> =C2=A01 file changed, 16 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> index 8689a3c933b2..9fde07a20cf5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -102,6 +102,22 @@ static enum drm_gpu_sched_stat
> amdgpu_job_timedout(struct drm_sched_job *s_job)
> =C2=A0		return DRM_GPU_SCHED_STAT_ENODEV;
> =C2=A0	}
> =C2=A0
> +	/*
> +	 * A reset started for another ring of the same IP block can
> complete
> +	 * this job (re-emitted, or skipped because its context was
> guilty)
> +	 * while this timeout is already pending. The job is not
> hung then, and
> +	 * another reset would only cancel the work of other rings
> again.
> +	 */
> +	amdgpu_fence_process(ring);

Why does this need to call amdgpu_fence_process() here?
A completed fence should raise an interrupt so this call shouldn't be
necessary IMO.

> +	if (s_job->s_fence->parent &&
> +	=C2=A0=C2=A0=C2=A0 dma_fence_is_signaled(s_job->s_fence->parent)) {
> +		dev_info(adev->dev,
> +			 "ring %s timeout, but the job has signaled,
> skipping reset\n",
> +			 s_job->sched->name);
> +		drm_dev_exit(idx);
> +		return DRM_GPU_SCHED_STAT_NO_HANG;
> +	}
> +
> =C2=A0	/*
> =C2=A0	 * Do the coredump immediately after a job timeout to get a
> very
> =C2=A0	 * close dump/snapshot/representation of GPU's current error
> status
