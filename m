Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A390C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xN4YDS3J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 218D410F8FA;
	Mon, 14 Dec 2026 17:40:09 +0000 (UTC)
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com
 [209.85.161.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 937E010F8FA
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:40:00 +0000 (UTC)
Received: by mail-oo1-f48.google.com with SMTP id
 006d021491bc7-71c590bdb84so65069eaf.3
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 09:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269999; cv=none;
 d=google.com; s=arc-20260327;
 b=bdXIXx84vBoKeGtce87IXaZb5VaLqxispAVcNs7IXFQhNSe0UEZUFpxZaUjgC+7xfB
 0QdFn9Wzw5Nsx6mxG862SEbpXgLMBw1LaGHYzPPpknFRmhURMjt9nNjqYM+Ne4ILmHsP
 CJqQvryMequbKP9JHE6zW/4dh0vt9QESAe+avt9n7qfv1DSutyQUlfDfAjFxjQIpuS2o
 ynsILV+uXuU95jboGI1JuQn7q69zYOEHhkaah+Yoa7/tdG4u4fMQiu5iorzPuE8tFbU7
 RQLC0tm9znFsGVRN4XiETy2bEqtHe2t1v0o7LTpyPQE93Qc9WLDJVqURe0j3IFWxNrYo
 8yng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=tX5Kn/d9hZI19EVDNH3w4+LeYdoGZ7OIrY/OcwzfTWw=;
 fh=8x176uvxnFqKsnfID0Te/AH5mp76M1a0IvTSerUoOdM=;
 b=Cd9GQvpF/J23q3ZW0XuKpst4Kduc4DgFxz54UwjPgCkUVXmCi9/UIjAqlkOr+3D/fe
 n9BJTs49uXnCx2revpsG41LYohTqouT2h1Xee9MCwbbuOFxZT+5Paio+fOnjiORmlL5t
 rrcK2XAvHnKsHKDmkxKBBe4A4UMdV4Dsd0PNOp0PPL4fpPZPQAIugwLoJ2Wo9YEgaGZ9
 VBx3o0aJfio43sGFZBC2/aZiCUbP7C9z1S8xYYfbMcId+l9Yc2WEsM2dQnbuPcXedwte
 UT2TM2b1N+1G6mykfWj+wpGMcchQQ2+vmOQ+6+TuJacQLcC/G1ybyOndXLPo05NYs9mM
 eRKQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797269999; x=1797874799; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tX5Kn/d9hZI19EVDNH3w4+LeYdoGZ7OIrY/OcwzfTWw=;
 b=xN4YDS3JE4jrN+gIOszHnZcJ96pzvi5TSOuaHm95GRqw3Et48s3VmhXsjt0HPS1ti0
 9xIFA38NdY5TKEnZsNmMibwKl+BrWigJhXe5mQZpNXMXM8vd7PsTwqA41rDvACWlmZ2T
 tbKPs8lD/pn9Ih62Vo9EgPKRT0w10AfEqTmUr5o2FJH7d673eKWbsD/xDFVe5/SoAtkw
 dWHy1jY3bkuVMjQXu8kSVGeGC1Ax09RV7yy2UvlBeYZfJC7yOpTfVr4bewtjCIlz5pdk
 hPtoKo7dueLbd2+CiZKwB+jJn/QlmHNDu7vZF+Evfd7FCONrxg0TksAZmiLVEkR6ZIDy
 Ig9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797269999; x=1797874799;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tX5Kn/d9hZI19EVDNH3w4+LeYdoGZ7OIrY/OcwzfTWw=;
 b=OZSImjEdwPodTSSJNSO6sGF40BWEV3VgWYNqekgKClmbC8qtH+82GplQcztONH/juh
 G8O//ghePciXWZ782iybB2FYWcRASKqQP9QgGVpo+7QsbBbQ0yGodwhAEc/XOCs9+9S8
 TKF/z3FJLp9Q81fwW7uZpwsoq5168B/qIhdX8gy6eN+gQhvQA14t3qH08y3BySAW/GLw
 2gK7oLkKHuPmajR3KlJz66+nTvTQHG6sWarcoVWnNSaw0M+SjtrcOP55t2H0pEov8qSO
 5jFmEepyuiyANQfnXGK+pdkFJstWyc5hGHxMd2KbjRo0onWqwmj20VYy10XIjZdFZyUr
 XvDg==
X-Forwarded-Encrypted: i=1;
 AL+hErH5F8tQIEdxD96aoYR9KSQP3yFaY/AwCINmcTp9Tq2vTyk4B3PhodAY5sMLJmdeFQI6p7cD33yF@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8CNRbJtc/Ao7OkwJql7yz9vv4UYs4eqiyuSI+KM8mfzFY/ByZc
 rzT4XunWzUlSq5MBtdnB7RWz0tJHEBzPKW8L7y3hKO73SR5UEG4c8cHlq1BDbzcR/MBKcMxZsNI
 PTwJvV1+P+T92Mzvcj+wIpDTjTrGnD8w=
X-Gm-Gg: AZFdTZdyEtYbMPMCT750g1BqvOaTf+VV6JPXpR64cItQZMoEA6YVM5FPD0OP4EpAMRR
 9bxmdKZOIthdBEhXhKezE4b1mDLjfq9/tQRW2cLHsAjYLwePkFII/apzrm008arHUwHRt1CdtDI
 sGjT0nf7FuL90Uc0zHJlQ2X4GW+r3jmWHJW20S32k3gN2Ov1QvkwSg04Jb0X7VEIHCeP8oiQ8Z7
 ELuyvA0JHyCFQCv9mDkjFvWNyUfWdLnIrkJqOljYYvfqAlosBRk5HL9fJJdB4NOymqFiP3gqQ8X
 9P/Ef4+LNrBadiPv+Zt9fh1KQJddSn2+Wb3jSK2MWkrEtZjVELZPy8Pt1hVCpbV1YaLbY4AfqXN
 IgweXEfnoz4TyULCgvf8/tWwTdieqkBsbWKBDuuSSb0k/shv8lV4JTxkGsBAwu9GZwk0E/MCxnd
 3r230CGw9Zu8KM4deL5Z63Fw0lAz5z6TsG6dH6+49/m9LXVM42AWS4LCCmBUI=
X-Received: by 2002:a05:6820:c7d3:b0:71a:ed80:f0 with SMTP id
 006d021491bc7-71c5b4ba555mr10323606eaf.2.1797269999502; Mon, 14 Dec 2026
 09:39:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214160949.11959-1-alexander.deucher@amd.com>
 <20261214160949.11959-2-alexander.deucher@amd.com>
 <sashiko-outbox-268982@kernel.org>
In-Reply-To: <sashiko-outbox-268982@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 14 Dec 2026 12:39:45 -0500
X-Gm-Features: Aa3M54pYOqfXd6D3F7_HH6H_FZR2noeqKjYIHzro_kll-r-cfTCCSw0VPKpkfyY
Message-ID: <CADnq5_MD-2UYAtM_REsDxRfnYAk_ZcFwR1hj=hdCuWa8vZYVdw@mail.gmail.com>
Subject: Re: [PATCH 2/7] drm/amdgpu/sdma5: don't access registers in MQD setup
To: sashiko-reviews@lists.linux.dev
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/amdgpu: sdma_v5_0_mqd_init() passes 0 to REG_SET_FIELD(),
>   wiping tmp
> - [Low] drm/amdgpu: sdma_v5_0_mqd_init() drops IB_SWAP_ENABLE on
>   big-endian builds
> --
>
> commit f73d29d91f28dfd786c158f20b59b7b58eb0324a
> Author: Alex Deucher <alexander.deucher@amd.com>
>
> drm/amdgpu/sdma5: don't access registers in MQD setup
>
> This commit replaces hardware register reads in sdma_v5_0_mqd_init() with
> explicit field initialization for sdmax_rlcx_rb_wptr_poll_cntl and
> sdmax_rlcx_ib_cntl.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c b/drivers/gpu/drm/a=
md/amdgpu/sdma_v5_0.c
> > index b5b347b7b17ec..4693e32d6c02c 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
>
> [ ... ]
>
> > @@ -946,8 +947,10 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device=
 *adev, void *mqd,
> >       m->sdmax_rlcx_rb_base =3D lower_32_bits(prop->hqd_base_gpu_addr >=
> 8);
> >       m->sdmax_rlcx_rb_base_hi =3D upper_32_bits(prop->hqd_base_gpu_add=
r >> 8);
> >
> > -     m->sdmax_rlcx_rb_wptr_poll_cntl =3D RREG32(sdma_v5_0_get_reg_offs=
et(adev, 0,
> > -                                               mmSDMA0_GFX_RB_WPTR_POL=
L_CNTL));
> > +     tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY,=
 0x300);
> > +     tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POL=
L_COUNT, 0x40);
> > +     tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, F32_POLL_E=
NABLE, 1);
> > +     m->sdmax_rlcx_rb_wptr_poll_cntl =3D tmp;
>
> [Severity: Medium]
> Should the third REG_SET_FIELD() call pass tmp instead of 0?  Passing 0
> wipes out the FREQUENCY and IDLE_POLL_COUNT fields just set in tmp,
> leaving both cleared to 0 in m->sdmax_rlcx_rb_wptr_poll_cntl and
> misconfiguring SDMA WPTR polling cadence and idle poll thresholds.
>

This and sdma 5.2 are fixed locally.

Alex


> [ ... ]
>
> > @@ -957,8 +960,9 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device =
*adev, void *mqd,
> >       m->sdmax_rlcx_rb_rptr_addr_lo =3D lower_32_bits(wb_gpu_addr);
> >       m->sdmax_rlcx_rb_rptr_addr_hi =3D upper_32_bits(wb_gpu_addr);
> >
> > -     m->sdmax_rlcx_ib_cntl =3D RREG32(sdma_v5_0_get_reg_offset(adev, 0=
,
> > -                                                     mmSDMA0_GFX_IB_CN=
TL));
> > +     tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_IB_CNTL, IB_ENABLE, 1);
> > +     tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_IB_CNTL, SWITCH_INSIDE_IB, =
1);
> > +     m->sdmax_rlcx_ib_cntl =3D tmp;
>
> [Severity: Low]
> Does this drop IB_SWAP_ENABLE on big-endian builds?  Previously
> sdma_v5_0_mqd_init() read mmSDMA0_GFX_IB_CNTL, which
> sdma_v5_0_gfx_resume_instance() configures with IB_SWAP_ENABLE under
> #ifdef __BIG_ENDIAN.
>
> Without setting IB_SWAP_ENABLE here, indirect buffer dwords fetched for
> SDMA v5.0 MQD queues will not be byte-swapped on big-endian kernels.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160949.11=
959-1-alexander.deucher@amd.com?part=3D2
