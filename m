Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C041760787D5
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0XOx/3o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DE4B112C56;
	Wed, 16 Dec 2026 21:04:11 +0000 (UTC)
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com
 [209.85.208.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92EDC112C56
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:04:05 +0000 (UTC)
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-3b471f641e1so1067641fa.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 13:04:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455044; cv=none;
 d=google.com; s=arc-20260327;
 b=q7497VIT4W0rUU380VkgI9Yxz8MOQHvCf5IWlYE6OzDIKuA52d/QChAWylc0Ru3aq9
 la5P7Y0rhxDz5n9OivbhGxBhRuKuptvI6Xkj53Gs8NoZiGuGC348G+eDUEcOJRQADDva
 hT3MbTCWZvF1Wmc/Rm1s5JO4MgIRc/vOQ5mXuJQJ0pEEIxh5C8KhYvvk6rPXIxBaHHwo
 m1Vic36S0pPHv9cuxr4H73p0OGsipA8md6L5bTB4BEYyACERzKnTFb4FPzRN7DJbaysC
 YF0NAvdzpmOM9gIhyByUNaCV72lyZbmmmSywP+ygkegSE4PCV6+10/Vj57M9K4e58yuF
 AqxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
 fh=PwPwkdFOK5diSB2LuacwnyIzINty3UZOnchJnNvu/aI=;
 b=f7FcOl7DplKfMFSFH/q2fjZPdGINpJgkAypcVnmAm8Zb7uJdxnkQ22Q+xgia28D/AT
 iMBszD42z9xSrWcbIrp6UVnBih7wgRt4ElYYOAx5kY/hFGjdLm9Xl82bmh+anbenbm07
 U0b8e6kQ1kgvpQehZ1scd4fBEmgdbm3mJxpiPACFxm/CLV8bomGbxPzcunZEjihRRp23
 On6Zi4MYPQjGfM9JTd2o09eYuHlUFiEVd9t/5Dgn71td9ogpRJOU0SBatYwDTIoR/52S
 RKt2oJ9e2a2PXqYQsWTCD2Uj5yregFevu273CfF4aJqhvOyma+RybQ6JbD3kIX3GjQnp
 s5fg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797455044; x=1798059844; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
 b=W0XOx/3o0zf756y58aXj+HplG3uIPGINx3r0i7n8XIrixGTupYC7oI+QF81Kg/Ucpj
 Q2FAXoOZ/XOVG/8nSzqwuzd3wRsSo0+NiMCpD7F0eoFe+lLj7Pg+hQPmc8H81KEYT+EL
 rXGNz6RxvmTft+/Djls4MnVa/fWJYma+k/8DOt4JHLZ/UW0y/e9nnxKRSygBIMluU0dg
 Zrf4ORGOkme0dp8Jqppd7lhLz1Nb6hwKdGe0X+EkvlOW4H2ECfJe5oSiJHoMY0Ye34X5
 TE4Cdcc8DX7IpbQ3xZ7y+9/AaWvzx6QUS3094ahm0hRG+IGzRIyK48ExNeEL6vWsPbc1
 QQ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797455044; x=1798059844;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
 b=szWT0mdwvtWGoyNMRXJ9z3+LWMQs/8vBczrmHMmqiL0+5IHAO4Wfe58QNIpeMe/Aix
 RzZHixO0ZK/U2FDPIeWTTwukvVWlkJNbeSHRITstbTQiEtZaqSvTpZOCR51D25JxtcRd
 1P0HZ3Ea8t0kWjHxwSDACipDGX3pWMT/FEPeyRU9TFgaQyvcXWTh7YtrFeUmq8YmV/5e
 LsHvbC+yGPoWZVjaP9yBhoH7uDZMhernmFRruM+Vv1H3FwND2/PeR/NMAL0KTXsMfEQ0
 3InLYOMVwjkwP8/1r7nh+ZZxGIMj2BA1PMmLBWAajAvnRp+Z/7r6UPfO0u28H6+jE3j5
 DTAA==
X-Forwarded-Encrypted: i=1;
 AL+hErEOulZfsEIA/fyDsw4vIMGleH/v2KC1lW96aB04YeNllMGyEGBEccZeHNMSAdHVe3WtFty+yUBd@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFoLbMAGARFpmoU0yohiU/VpJv5ovF/mbNWU0brNFU9LJxKNHDD
 J2syoS5gY4NPT98t2k5SR2RNVMthkCtL1johALsPv12m83dNvfR9j6I6SGJZ1LXPVJQ3Uhbp2XE
 kYHSa6noHvIvP7+pQPSPwM4RPzzWIESA=
X-Gm-Gg: AZFdTZehhRbLp38vvSPEjZ2NqbLzHQpznRg3L8eT6fjoyHRWk9JPDuoRmy/s8zgI9sC
 PrGC7ubEq85JlCBXoOwYITMZsVXzlbFE8f0j4Nqb2+pOxi8+xT462XC2Sfzr+beqZY4FcDGQJOR
 uVQtx/HnK/AUqDD7wYlE1VSFZ6i7NtD5QDEqTardPY0dl9XJ2mThBiLh9wGh2ZkU2Gu/aVUTxED
 7nfPcqvY111CfxV27zMtb9CGMIMC+qSgVzqqgOUM45V23GIGSxxzxvDQxuRaSTHbK7vuOGuNTgE
 g0BYxQJzj89o6WKyIM1n+l0FI4U6R+bzrbLOAUMZxtiE2UZuRQTBr1UP3YRIbMlyEscY5RAakK8
 vqlGRzoYU7t+Zke67sC6TYrhtbBfT4FgBwmSRdKxBoqpO7i7WixqRTQHRBEj4xHaltwXlKpRlUX
 HiHg3HReB+zeBvefWL7HjH5oYOHtZ/EU+HsataY8ldkIa72Wxid4Qf05IlJwe+B4h1tlg69trCy
 Q2Gi3i60F9ey7C5E8ZCP505JRE/oONveA==
X-Received: by 2002:a05:6512:3087:b0:5c3:a142:baa2 with SMTP id
 2adb3069b0e04-5c54dd2262fmr995813e87.14.1797455043453; Wed, 16 Dec 2026
 13:04:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
 <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
 <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
 <CAEdQ38FwrHdLCi27JVqgi=owg0uu6Ldg2bY613xyaCTRf_sHjA@mail.gmail.com>
 <8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com>
In-Reply-To: <8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 16:03:41 -0500
X-Gm-Features: Aa3M54qhxHwYdbopSp9zdaeSCEegbuU_a79KKKncnvSNpiiwz4_KraZ81tO9aiI
Message-ID: <CAEdQ38GjvX0wK4nMRyG6Lz6N2smYZAvoAqzDghJu9kSaXiAW2g@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:13=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> Instead I think we need to stop waiting for the devcoredump in
> amdgpu_pci_remove() and make sure that the core dump is wrapped in
> drm_dev_enter() and drm_dev_exit() so that the underlying device
> structure can't be freed up before it is finished.

Thanks, v7 does this:
https://lore.kernel.org/r/20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769=
ce@gmail.com

amdgpu_coredump_fini() no longer flushes the worker, and the worker
takes the reservations with drm_exec again.

drm_dev_enter() doesn't keep the drm_device from being freed, and
holding it across the whole worker would make drm_dev_unplug() wait
for the worker in synchronize_srcu(), the same wait as the flush. So
amdgpu_coredump_queue() takes a drm_dev_get() reference that the
worker drops when it's done, and the worker only uses drm_dev_enter()
around the VRAM reads. Since nothing waits for the worker anymore, it
runs on its own workqueue, which is destroyed at module unload.

Patch 6 has the details.

Now if Sashiko will just stop finding new issues :)

Matt
