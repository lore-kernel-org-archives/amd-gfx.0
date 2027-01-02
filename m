Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6229C606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 00:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zyfw5CcZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA91910EAA9;
	Sat,  2 Jan 2027 00:06:40 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3E3C10EAA9
 for <amd-gfx@lists.freedesktop.org>; Sat,  2 Jan 2027 00:06:34 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so63159895e9.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 01 Jan 2027 16:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798848393; x=1799453193; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dTyEXqoHtAb9X2wSnNmnq0DEps/c7xAy7jouJCAzITU=;
 b=Zyfw5CcZK+JLov+b7Y59fzwgrZiiqe39OQJa+5Znp4X0mSU5ZMSa7hx+nHVwgdBcNH
 wttbolXueJjZX15DZuQDC+5iQZkO5WA3IEmCVLMTUkURE08hjLhMK9C6KemqoeeNvExM
 +gxr5BXjeENFsC6ZdiSETzTjhRUNxcMVI0H5jjlFhl/nfmjbKnnrYmzFa+iPUvRxXss2
 us/onoUDW0A4neTiDqxGhl4TYUbc75AfnlcFj18fZG/c/QHRxdfdBa1GooPYVgICVioA
 dsQKO3H2AKTQCSFyVyi+rq6ADdwIIkLyQsYcLk1+Qs4HZJS7ZtO20B2fzTvRJXoxLmvB
 nnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798848393; x=1799453193;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dTyEXqoHtAb9X2wSnNmnq0DEps/c7xAy7jouJCAzITU=;
 b=U30196Vfqpyg6FGIfQqA/GwLSAXeDuAX0L/Q6wDkV7Kt7iyTkUmxES8IYBaupk7xrY
 J/NM5yJaK8nq77yV++eUvtYPt23A+K55mcrtr+yC4TZFrUEr+aq6okFJi9x6RLAKeyzo
 n4Umdm6CHUunQJ+htMFjZdwhZPJEkjqTCBpx0UW/GAC+oGmaFeeiLq9FnPP7Jv5HVBnZ
 vsx/+ufU2h3TdZdFBVBWzzP09CdVVrABqK0dq+RtnVTBx/SKeXMPMjNE/P/v5XyDNe+V
 M9CT1wEAehtq3xvHvsyzp63aTQeh/0umGK/O97HohInmaJAv8n/gxL5SuRXRMlZnh03o
 FUcg==
X-Forwarded-Encrypted: i=1;
 AL+hErFZgco5CrPoIvyWnRTXDon0uWl+zgReugbiT94dP1YWrE9nl8fn/dJpR417Z4O/XXYNbToflmxz@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEmSgt7pe2F9A8jgfNg0HdnoJJ5+AtmI1IpbAOJ6T63sl2+nOXp
 ALD++CNr9EpuvT+AdUaT5k+gaWVZ8AI8w1CKSgBlH/5DT0cNillTpvds
X-Gm-Gg: AZFdTZeTW9L6rFUDtK+mIMxCgoQfLre80Ytx1SyWbYX3s4t/39plR0lTadthem9ipd6
 iKroEjciDsdC0Vi7cbitZeYLLbHsvo7giIqhXls2AYvRFrKjbd4J4pPSJ4XptHYWRVMys6hCigg
 rDZ6jHDEoaaE7ASNiOPmWXKg6UTyTsbGxm+dOZGgZBxQn4xG2Jnm/PofsMA4faIeHdpaGrLsOPl
 jxHiMhiDPmWF4xrVLFMy7eS0ObWQ1PMGcqzn7p8bvljaLZnmG6E1nP2aC8UC6cCESExCbDE0s1G
 ThXGPRkLg3EL8ypX8Sete3finCbZHMIP+dNg8xy0asVxk9cbLBgqy80Inv/sMOwQkh9AZaOLWX2
 JoAKGQsdhLQOY95Y/XRACCnJt22tPkF/a9hlSTJ4GPS0VR4EaSP345oZKpk5MYSfomVEvKN7YSJ
 1IZiNQ5FQYo5CI2+b1788w2ippyxT6gJhzdUfykDgwYamdEEPauqOZvS1QqayIGBMZ/4Y5RhBVM
 NG6PxvkLoMdwblE49fuLRf1wr3T7gqCkmptC9IWP7LKUOClKeZF1zSTmHjoXUmzYERcjWK9cMUp
 uvosAhkm2+OR2vSaePd5uq8j2dL+6QBYOw42oxFbpBv8TVl7+HRpZW4rLR3Y43HWJ263/IDv0Ao
 fBzg4L8PjvxplpJxTZNvbAlqaZTvdJE+zip7JDGtWVOmJPk7wAPRS
X-Received: by 2002:a05:600c:e41a:b0:4bd:c354:3892 with SMTP id
 5b1f17b1804b1-4bdcf85bb6fmr428580325e9.2.1798848393219; 
 Fri, 01 Jan 2027 16:06:33 -0800 (PST)
Received: from ?IPv6:2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5?
 ([2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdadf61d5esm1068566705e9.0.2027.01.01.16.06.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 16:06:31 -0800 (PST)
Message-ID: <959d7eb467bb2c8d6ae7dbf53480f1f0b6a70219.camel@gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: skip the reset when the timed out job
 has signaled
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Craig Andrews <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com
Date: Sat, 02 Jan 2027 01:06:29 +0100
In-Reply-To: <20261222022546.24794-1-candrews@integralblue.com>
References: <20261222022546.24794-1-candrews@integralblue.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-21 at 21:25 -0500, Craig Andrews wrote:
> A reset that affects several rings, such as the IP block soft reset,
> completes the unfinished jobs of every ring of the IP block: they are
> re-emitted, or skipped when their context is guilty. The timeout of
> such
> a job on another ring can already be pending. When it runs, the job
> has
> completed, but amdgpu_job_timedout() resets the IP block again, which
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
> Report a false timeout when the job's hardware fence has signaled.
> The
> scheduler puts the job back on the pending list and frees it as
> usual.
>=20
> Process the fences of the ring first, because the pending timeout can
> run
> before the fence interrupt is handled. Traced on the same GPU without
> that call, with times relative to
> amdgpu_multi_ring_reset_helper_end():
>=20
> =C2=A0 102 us=C2=A0 amdgpu_job_timedout()=C2=A0=C2=A0 comp_1.1.0 fence in=
 memory 17960,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 last_seq 17959, sync_se=
q 17960
> =C2=A0 116 us=C2=A0 amdgpu_device_ip_soft_reset()
> =C2=A0 298 us=C2=A0 amdgpu_fence_process()=C2=A0 from the interrupt
>=20

Hi Craig,

The patch looks OK to me, but it seems that the sashiko bot has a few
points which are worth considering, could you please check that out?

Thanks,
Timur


> Signed-off-by: Craig Andrews <candrews@integralblue.com>
> ---
> v2:
> - Keep the amdgpu_fence_process() call that Timur asked about, and
> explain
> =C2=A0 it in the comment and the commit message. Without it, the interrup=
t
> was
> =C2=A0 handled too late in 2 of 10 pending timeouts in a traced test.
> - Sent alone; patches 2 and 3 of v1 are dropped.
>=20
> Tested on an RX 580 (7.4.0, soft recovery disabled to force IP block
> resets, plus a local fix for the SPM VMID hang): in 123 resets, all
> 12
> pending timeouts were skipped.
>=20
> v1:
> https://lore.kernel.org/amd-gfx/20261221060209.195066-2-candrews@integral=
blue.com/
>=20
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_job.c | 20 ++++++++++++++++++++
> =C2=A01 file changed, 20 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> index 8689a3c933b2..6d39c3c4f2a3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -102,6 +102,26 @@ static enum drm_gpu_sched_stat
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
> +	 *
> +	 * This can run about 100 us after that reset, when the GPU
> has written
> +	 * the fence but its interrupt was not handled yet, so
> process the
> +	 * fences here.
> +	 */
> +	amdgpu_fence_process(ring);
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
