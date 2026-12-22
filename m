Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039C8606A337
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mweEKuuo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78CDD10F069;
	Tue, 22 Dec 2026 20:30:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7EBC10F058;
 Tue, 22 Dec 2026 20:30:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B73374372F;
 Tue, 22 Dec 2026 20:30:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E43A1F000D9;
 Tue, 22 Dec 2026 20:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971445;
 bh=E/nK4TJVY6ekMeR4/dUq2DhDqhyzNpwRiSIckAiXZow=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mweEKuuoeZOgXHWHRXZlIKXbVegW6rQajKzrzoU5BFhRwzLrjaKYwKgoNvcC+dOD4
 e3SJvJlJG/sdMNReMXnHuoN03n/Di9Nr3f8/hLFwY4m/GrEcMe6m8Mwaym6JtCZyBx
 KO1VRRRvclsMEtfgxzL2e4y55j5v3zeSUIerxrYl6hTk1FW7bEaXR8JC3VDr37ja4r
 ls3SIRcECO6QQT/a1WEmnH/kUO2rFQJs9SWOX6NEdEFu0szpOnYsGtX7gxorUnSShT
 Ei+05E6MNtkTkffQFeG7Kuk2+LDltu1fd5DdhLXRGi23LUEv1c0Tsy7tzw1RbC/dd3
 B1XAi7nrvW60Q==
Message-ID: <sashiko-outbox-284933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] drm/suballoc: add drm_suballoc_insert_timeout()
To: "Matt Turner" <mattst88@gmail.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222-b4-radeon-reset-v1-1-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
 <20261222-b4-radeon-reset-v1-1-7ad648958880@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:30:45 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/suballoc: drm_suballoc_insert_timeout() promotes zero
  timeout to 1 jiffy
--

commit d900c10c64398bda5740e45c99c6c661eb92c673
Author: Matt Turner <mattst88@gmail.com>

drm/suballoc: add drm_suballoc_insert_timeout()

This commit adds drm_suballoc_insert_timeout() to bound the total time
spent waiting on earlier suballocation fences, and converts
drm_suballoc_insert() to call it with MAX_SCHEDULE_TIMEOUT.

> diff --git a/drivers/gpu/drm/drm_suballoc.c b/drivers/gpu/drm/drm_suballo=
c.c
> index b74277bbc14bf..0e222f4c013d9 100644
> --- a/drivers/gpu/drm/drm_suballoc.c
> +++ b/drivers/gpu/drm/drm_suballoc.c

[ ... ]

> @@ -384,12 +387,16 @@ int drm_suballoc_insert(struct drm_suballoc_manager=
 *sa_manager,
> =20
>  			spin_unlock(&sa_manager->wq.lock);
>  			t =3D dma_fence_wait_any_timeout(fences, count, intr,
> -						       MAX_SCHEDULE_TIMEOUT,
> -						       NULL);
> +						       timeout, NULL);
>  			for (i =3D 0; i < count; ++i)
>  				dma_fence_put(fences[i]);
> =20
> -			r =3D (t > 0) ? 0 : t;
> +			if (t > 0) {
> +				timeout =3D t;
> +				r =3D 0;
> +			} else {
> +				r =3D t ?: -ETIMEDOUT;
> +			}

[Severity: Low]
Can this promote a zero timeout to 1 jiffy?

When timeout is 0 and a collected fence signals before
dma_fence_wait_any_timeout() runs, it returns 1 to distinguish a signaled
fence from a timeout.  Assigning timeout =3D t unconditionally then raises
timeout to 1 jiffy.

If the next loop iteration still cannot find a large enough hole and hits
another unsignaled fence, dma_fence_wait_any_timeout() enters the blocking
slow path and sleeps in schedule_timeout(1) instead of returning
-ETIMEDOUT.

Guarding the update with "if (timeout) timeout =3D t;", as
dma_resv_wait_timeout() does, preserves a zero timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-radeon-=
reset-v1-0-7ad648958880@gmail.com?part=3D1
