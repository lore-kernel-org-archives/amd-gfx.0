Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6881606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 01:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0PsKdaS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 831EB10E48C;
	Thu, 17 Dec 2026 01:22:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F6D610E48C
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 01:22:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A55EB40D8E;
 Thu, 17 Dec 2026 01:22:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 744261F00936;
 Thu, 17 Dec 2026 01:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797470533;
 bh=TDCdrZX2fX1sk58rzuW5u8saiwctGdTEcQu1f1OJqXo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=j0PsKdaSVmivq5lmlqM4Ap13tGYPm9JT+26HZWT1Ksq1SD3DzaZqh4pZW7bK/dLUn
 2gsunEJFPMjJdIzCnewIjFxU5WgOW4hUY76ZJo32HEpgfpOy09pwZ/kHx6d8Jv7rzr
 8sRlktRr2Pibg+5DRkOq/0eJhFIF0v+YNMJT6c/z/cZmaQkfajJHpC09WCf0Wzg8+z
 TqQvTGbuSFvpdNzMhsEyOJrTgYM5LcXRS2Toczw8F3ork2sbaC26Bii3WTsk2OC2Vl
 jC93FMRlcjGcctodRWoVX/ys97I8xJDYplTD4MIR/703jfzTkFLVRDZ/ty1uL4oKJd
 XSb7CTYsGMmAA==
Message-ID: <sashiko-outbox-274304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: give JPEG decode rings their own VM
 invalidation engine
To: "Thong Thai" <thong.thai@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217010458.50-1-thong.thai@amd.com>
References: <20261217010458.50-1-thong.thai@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:22:12 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] drm/amdgpu: Fixes trailer cites non-ancestor commit 07a70107fdcb
- [Low] drm/amdgpu: greedy scan in amdgpu_gmc_alloc_jpeg_inv_eng()
  starves JPEG inst 1
- [Low] drm/amdgpu: outdated kernel-doc on shared JPEG VM inv eng
  helpers
- [Low] drm/amdgpu: blank line without asterisk in
  amdgpu_gmc_alloc_jpeg_inv_eng() doc
--

commit e858a65eb02d2a185950b24081f6586987612828
Author: Thong Thai <thong.thai@amd.com>

> drm/amdgpu: give JPEG decode rings their own VM invalidation engine
>
> JPEG decode rings in an instance share the VM invalidation engine
> assigned to the first ring. On hardware that does not serialize
> invalidation requests with the MMHUB semaphore, concurrent requests can
> overlap on the same REQ/ACK registers. A decoder may proceed after an
> ACK before its own invalidation has completed, then use stale VM
> translations. This can leave the decoder waiting indefinitely and the
> job unfinished.
>
> After allocating engines to other rings, assign available engines to
> the remaining JPEG decode rings. If no engine is available, keep the
> existing sharing behavior.
>
> Fixes: 07a70107fdcb ("drm/amdgpu: Jpeg uses shard VM invalidation engine")
> Assisted-by: Cursor
> Signed-off-by: Thong Thai <thong.thai@amd.com>

[Severity: Low]
Should this Fixes tag point to 5bdae605d039 ("drm/amdgpu: Jpeg uses shard
VM invalidation engine") instead?  Commit 07a70107fdcb ("drm/amdgpu: Jpeg
uses shard VM invalidation engine") is not an ancestor in this tree, which
breaks automated Fixes lookups and stable backport tooling.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gmc.c
> index c3732a61f1c90..e40b1ba25a1f7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> @@ -640,6 +640,43 @@ int amdgpu_gmc_ras_sw_init(struct amdgpu_device *ade=
v)
>  	 */
>  #define AMDGPU_VMHUB_INV_ENG_BITMAP		0x1FFF3
> =20
> +/**
> + * amdgpu_gmc_alloc_jpeg_inv_eng - give JPEG decode rings an engine of t=
heir own
> + * @adev: amdgpu device
> + * @vm_inv_engs: per hub bitmap of the VM invalidation engines still free
> +
> + * Hand out the engines that are left once every other ring has one. A r=
ing that
> + * finds none keeps sharing the engine of the first ring of its instance.
> + */

[Severity: Low]
The blank line after @vm_inv_engs is missing a leading " *".  Without it,
scripts/kernel-doc emits a bad line warning under W=3D1 and htmldocs builds
and attaches the description paragraph to @vm_inv_engs instead of the
function body.

> +static void amdgpu_gmc_alloc_jpeg_inv_eng(struct amdgpu_device *adev,
> +					  unsigned int *vm_inv_engs)
> +{
> +	struct amdgpu_ring *ring;
> +	unsigned int i, vmhub, inv_eng;
> +
> +	for (i =3D 0; i < adev->num_rings; ++i) {
> +		ring =3D adev->rings[i];
> +		vmhub =3D ring->vm_hub;
> +
> +		if (!amdgpu_jpeg_is_shared_inv_eng(adev, ring))
> +			continue;
> +
> +		inv_eng =3D ffs(vm_inv_engs[vmhub]);
> +		if (!inv_eng) {
> +			dev_info(adev->dev,
> +				"ring %s has no separate VM inv eng; sharing eng %u on hub %u\n",
> +				 ring->name, ring->vm_inv_eng, vmhub);
> +			continue;
> +		}
> +
> +		ring->vm_inv_eng =3D inv_eng - 1;
> +		vm_inv_engs[vmhub] &=3D ~(1 << ring->vm_inv_eng);
> +
> +		dev_info(adev->dev, "ring %s uses VM inv eng %u on hub %u\n",
> +			 ring->name, ring->vm_inv_eng, ring->vm_hub);
> +	}
> +}

[Severity: Low]
Can this linear scan over adev->rings[] starve the second JPEG instance on
the same MMHUB?

On soc_v1_0 with two JPEG instances per AID, jpeg_v5_0_2_sw_init()
registers all 10 rings of instance 0 before instance 1.  All 9 spare
engines per MMHUB go to instance 0, leaving all 10 decode rings of
instance 1 serialized on a single shared engine via vm_inv_eng0_sem.

Distributing spare engines in pipe-major or round-robin order across JPEG
instances would split them between both instances (6 and 5 engines instead
of 10 and 1).

[ ... ]

> @@ -705,13 +742,16 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_de=
vice *adev)
>  			continue;
>  		}
> =20
> -		/* All decode rings within one JPEG instance share one VM
> -		 * invalidation engine (no-op unless ring is a JPEG instance's
> -		 * first ring).
> +		/* Each JPEG instance's decode rings initially share the first
> +		 * ring's VM invalidation engine. amdgpu_gmc_alloc_jpeg_inv_eng()
> +		 * assigns separate engines when available.
>  		 */
>  		amdgpu_jpeg_set_shared_inv_eng(adev, ring);
>  	}

[Severity: Low]
Should the kernel-doc comments on amdgpu_jpeg_is_shared_inv_eng() and
amdgpu_jpeg_set_shared_inv_eng() in amdgpu_jpeg.c also be updated?  They
still say all decode rings in a JPEG instance share a single VM
invalidation engine, which is now only a fallback when no engines remain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217010458.50-1=
-thong.thai@amd.com?part=3D1
