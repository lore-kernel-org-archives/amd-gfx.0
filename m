Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CC6606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=SMcfIJvX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79F2410EC4F;
	Sat,  2 Jan 2027 10:51:44 +0000 (UTC)
X-Greylist: delayed 361 seconds by postgrey-1.36 at gabe;
 Fri, 01 Jan 2027 18:50:52 UTC
Received: from mout.web.de (mout.web.de [217.72.192.78])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A7CC10E1E0
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 18:50:52 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798829450; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==; d=web.de;
 s=s29768273:rsa-sha256:Y2C4DRTBnZSHDEKcziMux8mJsGbo
 imda9E+TPRPAedSS24h5ROYiIOkBd4IsafsA41ApZvSxB6N9buWxciFrY76mi2WWxg4XO09bJuY
 GoYL80RrBPy/22Ce2matdxm1SiYNB7nCpkF21ak/59IgzfgEyVrx47k1AI3fUvH1C1lKxReV+04
 k4vMRGoEPCceMqSaAAaYH3ZEIG3+w6RpwPFwPAMqhnJ1MP/l5DodP5jZYPkgNE3Z3x2Sc6X1TxA
 nS41MaKRJ8lXVKzcgqKufJWuRzwNRpmVpWAA7UsCg/l23xfcDZi1pQwracb5AQr+hxetrOaZMBQ
 VGwYxZ2fMf/W/w==;
Message-Instance: m=1; h=sha256: VAfowcPD1TbS5y9j0o17vaxdy2ZFVqdh7rnqJncp5kg=:
 q2wYLv6Rhpu0xpLi9ymPIGlz95GrD8qwtk9RBaN/YMA=, sha512:
 d4SLt4ZQnrloGlMdvM9HvRTDz6qKGE/dhOVYAMmR9wegAftgOAgq8IE/5QsJ3CF+3VHc2zFtcGF9VlhmI4JTJQ==:
 t65JWw9m97PLcv8gDy+dFwYPRb4+ISqbD8UFEw2+zielekI9JAOO567aEeglVyZOqjqbu9DIWbPEl9JSshW6eQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1798829450; x=1799434250; i=markus.elfring@web.de;
 bh=5cHlLtIqEuAOfBcIRh9dYIPgifIyuVQo3ZYLGC2Z/ak=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=SMcfIJvXJJrNIq2f43fXSmRG3xH3docH5d/96avAO6t08D9xfEcbUN54tzPrUyve
 unlgBD9vBlYT0xKg0xJs6h0m10gT2aM8+R+OXDEt+L+MIAn9aEmDhU9lnjXf40UpT
 XqBGr022TEwmgXUenSFi+b/6B6KToO08OrJsTMItS+c2NLPWO/9FYs7PBRuX+FZX5
 8dtnH7veT6ugc73AeC0IcsWfPwaVU7vEKSKjvUlVYDz8pP/p2HlFdsOb6dHYZksdv
 X2jITX8I91bf0exkrsReIwmuk/QSN2pZ2uhnw/IqlFZ5HamsEp3zlBVTv10bNRNWS
 RjPVh4az6vhnVhXUYw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MzTLO-1yVsPy3dU8-00tA1l; Fri, 01
 Jan 2027 19:44:42 +0100
Message-ID: <67a8d67e-a739-4e86-b05c-d5db380451dd@web.de>
Date: Fri, 1 Jan 2027 19:44:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Aaron Dyck <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Matthew Brost <matthew.brost@intel.com>, Philipp Stanner
 <phasta@kernel.org>, Rodrigo Siqueira <siqueira@igalia.com>
References: <20270101000016.2000279-6-aaron.p.dyck@gmail.com>
Subject: Re: [RFC PATCH v3 5/5] drm/amdgpu: clear VRAM with the CPU when a
 clear does not run
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20270101000016.2000279-6-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:dd52o60JqeUbSpSNwArYXJTZ+T3Q+7gE4o6VERrxksD2IYJEaY7
 R7VHq4pVhR70OHz4qZV+xb7jnwfKwVZHwH99Q+kE8FJ8mV2X852WMi9/dBct+FKojKrH1xP
 LxHq3I9DmqqEKQI0TC46Ew9FagNgpQ0DyJNCTZ/Zpp32PROl+rImIjcsFMc1gpG6ogQdlCu
 FsNwtWRmbJq/SB59NPE2w==
UI-OutboundReport: notjunk:1;M01:P0:6bZeLQz9iSg=;RsnegSPe6dgJnhPW5Kmho3H4rKs
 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
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
=E2=80=A6
> +void amdgpu_fence_driver_cpu_clear(struct amdgpu_ring *ring)
> +{
=E2=80=A6
> +		spin_lock_irqsave(&drv->lock, flags);
> +		fence =3D rcu_dereference_protected(drv->fences[i],
> +						  lockdep_is_held(&drv->lock));
> +		if (fence && !dma_fence_is_signaled_locked(fence) &&
> +		    to_amdgpu_fence(fence)->cpu_clear_size)
> +			af =3D to_amdgpu_fence(dma_fence_get(fence));
> +		spin_unlock_irqrestore(&drv->lock, flags);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(spinlock_irqsave, &drv->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus
