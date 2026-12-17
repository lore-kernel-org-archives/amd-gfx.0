Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536A9606A33A
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 17:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZN7FzhOn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E201010EF3B;
	Thu, 17 Dec 2026 17:17:27 +0000 (UTC)
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com
 [209.85.210.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 956A510EF3B
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 17:17:22 +0000 (UTC)
Received: by mail-ot1-f51.google.com with SMTP id
 46e09a7af769-85d6d6d855bso104021a34.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 09:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527842; cv=none;
 d=google.com; s=arc-20260327;
 b=WrLijbzLeP6/qgNTyM/XeZGRGrlzHQIiODheJHGaa+1dGFwYdTYCK6VZH4icqdGscZ
 uvkhQAkUom4ICJGUv2G2nCpcgakFl5AWk9VvDTqxnQnjFuNZPY4kLyD7sBlXhy2yTkeP
 xYVcz7tZgECVHcUbivvE/59JECBhfh6jx2iKw3FxbB27Hi6PyPyej57X30BvzLPKdOFY
 CRBR1ng2WOaNda4calvwyD0s5i/9Y48tBJa6iIviHO06oc7vtu1dqQ+7w2+WE34fnhS4
 lwwdaZniYDfuTbiR2cjukuQqkgZPBIL3KBftGQG4dTnsPks9TGDpsPCQtcdHahSIcodw
 pEgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=nq7EaSAYt7tCHv6e66y3CWFwSyPVvfauthMWJgtqXVw=;
 fh=TszudZzejpvP1Vpd+Oa3H/0k1IJ9jVqaPJuJj72UMwQ=;
 b=fClDIMNHDkdRAWORyuMQ3JaGuYkLOJ1qx3UG49VsoaJ0dTzGHVrn2UTZz3pzglGuzn
 dQjAnFWLWSAQ5YC+baaY3HEv4OPztSsNRDo86gUajRaoRp8yY7KX4H/+zryADG/UAbCL
 QvOntvizcP6BPBJ6EdM3eBdVmzt7LCGts5NqGMmoz9vj95dEpkZ/59y7+KxLLBXa5VwA
 RWsqXdM+IGIXv90FBG9gu8jE0GfjgDA/cfggGfur6Bexamkckl8J76uq2Le1ew4fzOgP
 NbBdMvhoGhFVP+X1+aFHI4wUDO0NJ5RCWYOi5yRx7EOQsbHcf5i4Mkvf+LLlyOfAMaOF
 QXdg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797527842; x=1798132642; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nq7EaSAYt7tCHv6e66y3CWFwSyPVvfauthMWJgtqXVw=;
 b=ZN7FzhOnoSM8bDW4FeYXTg0wlxv+QPlyGaR2Gb/bykxansyo3IjSQP2oXUcRNIIgs5
 djxjMX+iEDNc/JXm84JX6a1AVQ1M4aj823B8u5269fp7kFviypu8DoJ0Gsb5WwuWZnOU
 cgXA2sQIWTUVFjx9rYnVMB8aitwcslbAls4tlYkVP9M34sWqYAB1TH5tux2hgU5DjV+S
 I3Ppd04OoURHCpCinTBsTMHUnRo050iTDc6vlEMeK7ADO9ifjSVZsqlZ61wAdoJoN+0g
 kRcCw7cwRq+xc3rdosl76BseWoW8Rbpit5PWTCuQwRFQoqXhqAny0QkDX3e8BnfheIXv
 FPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797527842; x=1798132642;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nq7EaSAYt7tCHv6e66y3CWFwSyPVvfauthMWJgtqXVw=;
 b=PT9MrNWg+REketUd0kt2oWDti6LGEtlzY7CwPogqMQpEwMAgyKJBsVA/wY6Wsvu3zu
 ZrdfTzWEv2XxxBb1fx4okCYaE5f2txkXayaNgjdq8SJu2ZVfzP0MLM/IVQu8l/AxfHnL
 kvrCHB/INE7pZyzypQF0MwsG/Mxy35LQjSIFbKcZSdVdh5Ten25RZkgqZa9KEBhniG3n
 uPlQ8bf6QhGD9z1mG/CWCgrQu6VnD4k8S0McHHAyRPKLXEMxEBkOpb53gZSbkqdaE8pM
 +18sD0AwH2h20395KmJz/CwElTf1VqqUq/3fDMQ9RvXSZ0YN2AO/gPFeBqQx38jKSaTv
 ZHig==
X-Forwarded-Encrypted: i=1;
 AL+hErH7j0NdG9DkLSm2p6rSyeZ6YNAxZFdHhE4fPDaAd9eK788PsivxjBsCJ6VrQrji1P6jPrvK3yap@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEC6nx1uMbCMssfZeCTB4C90WHS+V5OU7AOZ0UEiuzmlQx+kC3Q
 H1wNN/OFWycuwBUifigwxhoHqlevAG7Bo2uFMQy8xpfMDW+xfd0IhtwT3v9XUKBnajixG1+/5Hm
 Q6GqQHWXzIOkoDNjZy+YYHp+TUEGVa1I=
X-Gm-Gg: AZFdTZcExR4SdRjWY1UZE8Rn2ONMdkkwRItQS90GvtVpY+y8I330zAxTi8IbND+L2eP
 9LZUGM5T+X7//lU1BeJMCLSdQh4nXTY2IT7LQ/1w46x6+Jv7f3kFhaFRwQZ8BfafSkGtqyKG93R
 0pLudoWRL3SMDovsyB3IHCyd+vgmRe/VvL3NuIJd3kBpmYnb2PyDcPxae+919ofCkUdsUiZ+DO5
 Csi6mkXG8vSit4npCJRv0CGm1El2u4G3iyUMd0HlmAK39q0TXkVgCatTZsq7+0frrmtUijFtwbf
 kw28doadUC4F/GNurV0ngauN4GHgjd9FXSRFIVflnXCSoEQ4/QPWCTVabj3HwzMzO5D2jyK00Mx
 tmrth8nPHszxdHq947L9FlajDmakKbFuJTBKWfCNaaWjSzqgCgweWQUUWqoePBrB4E85knUsdKW
 t1ZkcuCruZiPO5MUOb7Qe/meARtH2HmWlJkQ2zmugs/6528M4qrFJyifxlePaseSNC/NwTr/8QL
 U5covWd
X-Received: by 2002:a9d:6656:0:b0:805:98ae:2160 with SMTP id
 46e09a7af769-86630526a15mr2385546a34.2.1797527841592; Thu, 17 Dec 2026
 09:17:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141613.806602-1-wirsbf@gmail.com>
 <455c3afa-9cb3-45d4-8760-9af5c33aa2d1@amd.com>
In-Reply-To: <455c3afa-9cb3-45d4-8760-9af5c33aa2d1@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 12:17:10 -0500
X-Gm-Features: Aa3M54oX7jyR75WntO7fGOAXaiY2rSatUVSw5BUwiBRxXyyH_4-ImuVyJZPZA1A
Message-ID: <CADnq5_Mh5dwOk62KP46Uj3rOxkXGK2LvbK+5fhh6NMqrYMf5dA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: fix RCU update in amdgpu_evf_mgr_rearm()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied.  Thanks!

On Thu, Dec 17, 2026 at 10:11=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/17/26 15:15, Li Sheng wrote:
> > evf_mgr->ev_fence is an __rcu pointer read concurrently via
> > dma_fence_get_rcu_safe() in amdgpu_evf_mgr_get_fence().
> >
> > In amdgpu_evf_mgr_rearm(), dma_fence_put() is called on the old fence
> > before evf_mgr->ev_fence is updated, and the pointer is assigned direct=
ly
> > without rcu_assign_pointer(). Concurrent readers can therefore observe =
a
> > zero-refcount fence still published in evf_mgr->ev_fence or observe the
> > new fence pointer before its initialization is visible.
> >
> > Use rcu_replace_pointer() to publish the new eviction fence before
> > dropping the reference to the old one.
> >
> > Fixes: 2cd7284ba54b ("drm/amdgpu: completely rework eviction fence hand=
ling v2")
> > Signed-off-by: Li Sheng <wirsbf@gmail.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> > ---
> > Notes:
> > - Split out from the earlier userq v2 series as requested by Christian =
K=C3=B6nig.
> > - Compile-tested drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.o (x8=
6_64, W=3D1) with 0 warnings.
> >
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drive=
rs/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> > index f8652fd05..fd298fc22 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> > @@ -123,6 +123,7 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fen=
ce_mgr *evf_mgr,
> >                        struct drm_exec *exec)
> >  {
> >       struct amdgpu_eviction_fence *ev_fence;
> > +     struct dma_fence *old;
> >       struct drm_gem_object *obj;
> >
> >       /* Create and initialize a new eviction fence */
> > @@ -138,8 +139,8 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fen=
ce_mgr *evf_mgr,
> >                        atomic_inc_return(&evf_mgr->ev_fence_seq));
> >
> >       /* Remember it for newly added BOs */
> > -     dma_fence_put(evf_mgr->ev_fence);
> > -     evf_mgr->ev_fence =3D &ev_fence->base;
> > +     old =3D rcu_replace_pointer(evf_mgr->ev_fence, &ev_fence->base, t=
rue);
> > +     dma_fence_put(old);
> >
> >       /* And add it to all existing BOs */
> >       drm_exec_for_each_locked_object(exec, obj) {
>
