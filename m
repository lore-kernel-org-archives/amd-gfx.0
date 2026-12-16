Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABF5606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=quentingiusiano.com header.i=@quentingiusiano.com header.a=rsa-sha256 header.s=sig1 header.b=ayb3gC/u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72F2B112DBD;
	Thu, 17 Dec 2026 08:06:21 +0000 (UTC)
X-Greylist: delayed 2350 seconds by postgrey-1.36 at gabe;
 Wed, 16 Dec 2026 20:25:51 UTC
Received: from outbound.pv.icloud.com (pv-2003g-snip4-2.eps.apple.com
 [57.103.66.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 237A310EA43
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:25:51 +0000 (UTC)
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-100-percent-5 (Postfix) with ESMTPS id
 E14441800116; Wed, 16 Dec 2026 19:46:39 +0000 (UTC)
X-ICL-RepId: 01a28064-8051-70c2-a834-aed6b8aad73c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=quentingiusiano.com;
 s=sig1; t=1797450401; x=1828986401;
 bh=mJjvI/9w9T+agdtAn1n/ANwFFGVoEFgmZdSq4s6J49Y=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=ayb3gC/uPTHov+nbOqAY8s9yaLi6YCY5afDSXo47HG9OWjkLSQO0y77TIG9cq4ispFJeS8awYRRXoHZtnzoP9yGiRqwrC6YvnMbnLO8PhwQpbteyVSPXYFoSrRfoL55+dsFO6XDazeIyldMQbIfFCJ+pJzFJRmJYClpURZLP+X8Rncz69ZPLXcHCvZeiQ5PBG5FXjhBzySUDiUs9hp0WLvt4X/jZ5OSlaNRMGdsfd8jRbPIM4MRhEFbfe83hCpmaX21hsXxonb5F2X10K6VLd37RrnQFPSEbjENa76jdDWpXaDN4GsR+DdZNhSs4+piKcd+m8rSfzZ/zlbl61QARTQ==
mail-alias-created-date: 1712964826375
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-100-percent-5 (Postfix) with ESMTPSA id
 103D718001B4; Wed, 16 Dec 2026 19:46:36 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.11\))
Subject: Re: [PATCH v2 09/10] drm/amdgpu: Add new AMDGPU_GEM_VA2 ioctl
From: Quentin Giusiano <hello@quentingiusiano.com>
In-Reply-To: <20261117-prt-explicit-sync-v2-9-bb3851cb6a0c@pixelcluster.dev>
Date: Wed, 16 Dec 2026 20:46:24 +0100
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 =?utf-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <52BC228F-AA73-4662-B6FD-C0FD2786D981@quentingiusiano.com>
References: <20261117-prt-explicit-sync-v2-0-bb3851cb6a0c@pixelcluster.dev>
 <20261117-prt-explicit-sync-v2-9-bb3851cb6a0c@pixelcluster.dev>
To: Natalie Vock <nat@pixelcluster.dev>
X-Mailer: Apple Mail (2.3826.700.81.1.11)
X-Proofpoint-GUID: rTlRUEXGqp4asoD_ocAfpsmlqR2CtkaL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3OCBTYWx0ZWRfX5Vr4LJ3TWJQf
 a6wAUqV2QJwfl5NOBgvvRiuE3kx9WULB3eD69Zinnj0kjGbghdT88zB5Q/1dGnN4xvif+js01pL
 nLXJ/FdcHL+opfvPKA7ISNhRUV+Rb/4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3OCBTYWx0ZWRfX1eS2N4AB54ZW
 80CZRyDpr4tlyfhpCHEj9tof0Z/ufu0WPP24MQY8bhqCGwztC6uA53wdNov36l04e7K8X6sXHU/
 2BbU86FKrSiHGml4Y/V8cSgpHLjTULKnrmCRBNlwIQ7B3QkcQIihcamvcMGCULaWagoP5qUcO9a
 T8Va4QU06fk/f0uS0ZKJsz4qbGcOne+nI2HOuVY2Fw3/kNKrGj1l4r05PzeGtw+/DZMmekAchVf
 zw6jqU4M/zeffNaLjYIXylSrukd3+q3GDJFDXezG4+sLWJF7LhBfdGk0L74mqUjl7rwYhn6ActM
 FLDIxX0wn7HWEZXK/FXKHkBPQ+T0KIGL7k7WGJ+N0RZWlPzf7Di/qdA0IQENZQ=
X-Authority-Info-Out: v=2.4 cv=LqYHWXdc c=1 sm=1 tr=0 ts=6b22eaa1
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=swJqQDZ2nBgzo9bayqaB:22
 a=rsbPnDPc5GgA_K_RzyQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: rTlRUEXGqp4asoD_ocAfpsmlqR2CtkaL
X-JNJ: AAAAAAAB7qkBCV+0QqUmCG0D6/v511WSO1sntTwCdCKtSN/r2qBPnQx3n5mj4e61wOyaLi
 P591DPMhpcsUJEn+42O331b7Qe9cBB86i2u1graujjrVPq8lhxNCveQTA9K+3aQYdCgpzv
 bUEk5k1m2Jv1chG1wrF06QzQCtBdgkM6RLetfJFH4sz3fhKv2K/GjZ1/jrGVJdwK1baTmn
 snxII948IyduN8TYZvpGF7isNnxVPe8qZxIjcQSHN8gz12uFhKrFQ2w9MAJYbiS4Bsh1vl
 x6gfejG89y0ZS9kkiptHdyVaVxFKGgqyVsju/EiOVRCZI8eUEC8z4ej3pdmbHiyvpy2+GG
 Sw5bIgLvjhG/R2Iv7sQxLaxK2yzM35x+Q3AUgnZz4q6W61uGqeTsV1geBlSe9MTyYzVP+Q
 W6H69Hnj+WEa56mX4awV609nkFbsbq6OWFcQKOSPbaUDt6K591Tx/ijlLgVe8k2lvFx+Bk
 p1mb7xigr1ZXhzxz+nwtvwL4rpF8DBc1Fgu6wqsnVkXhUkeFIRwRySxP9EET7sXOVVDJVF
 mmtPIr7sGfiWh413B/MO/cIK+PySNmCgBnmKE6BDZv4l9lXu/i+KzO7iur7mqBVW54QzyK
 g38DjFUoY2wdva6r8+rZfCVAACDvVZueee6DG1rxJjyt4+5IaQpiseiHWIdqNLKc9zKTNn
 bl7yV1g/I0X+pLT3Ed91xoXuPEZWq7uVJjQGSO6CeXYD9KXZu36JIQg8zzWgOEr7L61yYF
 jsF98OglWqntF6qzGUFSbPgzX5xrPQE5gZao697O+9WPhcLtk15Uem1+NkWcMfAzO1tZJy
 fHo2T6rwutqCkE0v4cNxWmDUYFcDeRNkJ390H8zlQkU7gNIhr/wfH+lVcBukrDJcqmgkVt
 cU5Ks05jXP50xFklY5q+28BstxK8GMnRzrjId8hK2xCSd0f/6W9z1B+X7s9s9HVyBDfEYe
 6mv2syXQNEheu0kVJbyekWbzpfi4BlIMbRdp1NsgY2mi++yus/rBI+Nhpoij35Zz9xc5nU
 04VGIt07dHVK2BCOAbhRxJIBt0ACV08VPeP7iu6ESW2zD93AkY6Fbwp/ILLWq9PyWC05fj
 4nnuz/NnWK+yAXvFZnD9Clc/KKz401+JpU9eb8NJcNDZ2JZ/VoaFkxQilLQrqPyXRADB4O
 iKh9yb2GwdjXQaBTyH6WLLQ5lbkysQHEhGCYxP/8lexQnFZL3rSPf76WPB9bUQJ47wh1sK
 RTJCFpc+JS1cJ/YG9TTo53lUuEKmlGKes6eBgsWEjpZOQsW4tw0UaWoHhoOzA/Wbp0nQaG
 RBP29apcISaD/ERUcLokiRHMqQnf/hRyCUJbfSv8U/E1JL7ckSyXSjBp92GcSPAuIHFQyO
 7yd56E7hbQEvUP6paMYLDeIXGcDDfrXq5YDAvWhE/DzxZI6o1FrruM3xKc7dVxKD9H9K4O
 vYMDl4ZaUI6V+g2k5LLhCWhIgXaayjzNK1AqbQW95wYyiZlgpxtpEXqmlgL764ndjE3xK8
 650Kpdyn3ZzGZpQkgp0TlmP1xIUzhZZc
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:58 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Natalie,

We use GEM_VA2 from a userspace translation layer (batched REPLACE
groups of 10-64 ops on imported dma-bufs and userptr BOs) on SteamOS
7.3.1-valve3 (GC 11.0.1, Radeon 780M), and we hit sporadic -EINVAL on
groups whose arguments are valid. It is consistent with the issue the
sashiko review raised ("in-place VA masking ... breaks retry"): in all
three failures the first op of the group was a high-half address
(0xffff8006b2c00000, 0xffffc001dea20000, 0xffffc001d4e00000). We have
not yet captured the kernel's own hole message, so the link between our
failures and this path is inferred from the code, not observed.

Mechanism: the loop validates mappings[i].va and masks it with
AMDGPU_GMC_HOLE_MASK in the vmemdup'd array, inside
drm_exec_until_all_locked(). When drm_exec_lock_obj() on a later op's
BO is contended (that BO has its own resv, so a concurrent GEM_VA or
GEM_CLOSE on another thread, which locks BO then PD, can win the
wait-die), the loop restarts at i =3D 0 and re-validates the already
masked addresses: 0xffff8006b2c00000 becomes 0x00008006b2c00000, which
is inside [HOLE_START, HOLE_END), so the ioctl returns -EINVAL.
AMDGPU_GEM_VA is not affected because it validates and masks before
drm_exec_init().

A reproducer that should trigger it (we hit it from our layer and have
not run this standalone; two threads, one render-node fd, i.e. one VM):
 - BOs X and Y created without AMDGPU_GEM_CREATE_VM_ALWAYS_VALID (or
   userptr / imported dma-buf), so each has its own reservation object;
 - thread A loops GEM_VA2 with two REPLACE ops: [0] BO X at a high-half
   VA such as 0xffff800100000000, [1] BO Y at a low-half VA;
 - thread B loops GEM_VA MAP/UNMAP of BO Y at another low-half VA.
Thread A should eventually get -EINVAL. With dyndbg enabled for
amdgpu_gem.c, the hole message would print the masked address
(0x0000800100000000), which userspace never passed.

The same retry path also leaks the drm_gem_object_lookup() reference
on contention or lock error (drm_exec takes its own reference on the
contended object), and rollback/fini leave ctx->cleared linked, so
after any VA2 error that follows a REPLACE/CLEAR, a live mapping's
pending_list points into the dead stack frame.

Suggested changes for v3 below, completely untested (not even
compiled), written against the posted v2 hunks: the first two against
09/10, the third against 06/10.

1) Validate and mask once, before the drm_exec loop:

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -1240,6 +1240,20 @@ int amdgpu_gem_va2_ioctl(struct drm_device *dev, =
void *data,
 	if (IS_ERR(mappings))
 		return PTR_ERR(mappings);
=20
+	/*
+	 * Validate and mask once: the drm_exec loop below can restart, =
and a
+	 * masked high-half address lies inside the VA hole.
+	 */
+	for (i =3D 0; i < args->num_mappings; ++i) {
+		r =3D amdgpu_gem_va_validate_args(adev, mappings[i].va,
+						mappings[i].map_size,
+						mappings[i].flags);
+		if (r)
+			goto out_free_mappings;
+
+		mappings[i].va &=3D AMDGPU_GMC_HOLE_MASK;
+	}
+
 	r =3D amdgpu_gem_prepare_timeline_nodes(filp, =
args->syncobjs_out,
 					      args->timeline_points_out,
 					      args->num_syncobjs_out, =
&tl_out);
@@ -1266,14 +1280,6 @@ int amdgpu_gem_va2_ioctl(struct drm_device *dev, =
void *data,
 			goto out;
=20
 		for (i =3D 0; i < args->num_mappings; ++i) {
-			r =3D amdgpu_gem_va_validate_args(adev, =
mappings[i].va,
-							=
mappings[i].map_size,
-							=
mappings[i].flags);
-			if (r)
-				goto out;
-
-			mappings[i].va &=3D AMDGPU_GMC_HOLE_MASK;
-
 			if (mappings[i].flags & AMDGPU_VM_DELAY_UPDATE) =
{
 				/* Can't delay if we're supposed to =
signal fences */
 				if (args->num_syncobjs_out) {

2) Drop the lookup reference when locking the BO fails:

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -1322,12 +1322,14 @@ int amdgpu_gem_va2_ioctl(struct drm_device *dev, =
void *data,
=20
 			if (gobj) {
 				r =3D drm_exec_lock_obj(&exec, gobj);
-				if (drm_exec_is_contended(&exec))
-					amdgpu_vm_update_ctx_rollback(
-						&update_ctx);
-				drm_exec_retry_on_contention(&exec);
-				if (unlikely(r))
-					goto out;
+				if (unlikely(r)) {
+					drm_gem_object_put(gobj);
+					if =
(drm_exec_is_contended(&exec))
+						=
amdgpu_vm_update_ctx_rollback(
+							&update_ctx);
+					=
drm_exec_retry_on_contention(&exec);
+					goto out;
+				}
 			}
=20
 			switch (mappings[i].operation) {

3) Unlink ctx->cleared on rollback (06/10):

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1890,6 +1890,8 @@ void amdgpu_vm_update_ctx_rollback(struct =
amdgpu_vm_update_ctx *ctx)
 		list_del_init(&mapping->pending_list);
 	list_for_each_entry_safe(mapping, next, &ctx->deleted, =
pending_list)
 		list_del_init(&mapping->pending_list);
+	list_for_each_entry_safe(mapping, next, &ctx->cleared, =
pending_list)
+		list_del_init(&mapping->pending_list);
=20
 	list_for_each_entry_safe(bo_va, next_bo_va, &ctx->dirty_bo_vas,
 				 update_link)

Thanks,
Quentin Giusiano

> On 17 Nov 2026, at 13:50, Natalie Vock <nat@pixelcluster.dev> wrote:
>=20
> This new ioctl is a modernized version of AMDGPU_GEM_VA, with the
> main changes being support for many operations batched in one ioctl,
> and a better sync model that allows passing multiple syncobjs for
> both wait and signal. Timeline syncobj are now properly supported in
> both wait and signal cases.
>=20
> One breaking change compared to AMDGPU_GEM_VA is that
> synchronization is now explicit (where possible), meaning that
> previous submissions are not necessarily waited on.
>=20
> Using this ioctl allows applications that hammer lots of sparse
> operations, particularly some games running under Proton, to see
> significant reductions in stuttering.
>=20
> Signed-off-by: Natalie Vock <nat@pixelcluster.dev>
> ---
> drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |   3 +-
> drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 348 =
+++++++++++++++++++++++++++++++-
> drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h |   2 +
> include/uapi/drm/amdgpu_drm.h           |  46 +++++
> 4 files changed, 396 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c =
b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> index 72b3710462824..188c8ec234c02 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -3124,7 +3124,8 @@ const struct drm_ioctl_desc amdgpu_ioctls_kms[] =
=3D {
> 	DRM_IOCTL_DEF_DRV(AMDGPU_USERQ_WAIT, amdgpu_userq_wait_ioctl, =
DRM_AUTH|DRM_RENDER_ALLOW),
> 	DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_HANDLES, =
amdgpu_gem_list_handles_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
> 	DRM_IOCTL_DEF_DRV(AMDGPU_PROC_OPTIONS, =
amdgpu_proc_options_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
> -	DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, =
amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW)
> +	DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, =
amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
> +	DRM_IOCTL_DEF_DRV(AMDGPU_GEM_VA2, amdgpu_gem_va2_ioctl, =
DRM_AUTH|DRM_RENDER_ALLOW),
> };
>=20
> static const struct drm_driver amdgpu_kms_driver =3D {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c =
b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> index fb7abb095b8ec..0d77103b0a973 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -53,10 +53,13 @@ static int
> amdgpu_gem_add_input_fence(struct drm_file *filp,
> 			   struct amdgpu_vm_update_ctx *update_ctx,
> 			   uint64_t syncobj_handles_array,
> +			   uint64_t syncobj_points_array,
> 			   uint32_t num_syncobj_handles)
> {
> 	struct dma_fence *fence;
> 	uint32_t *syncobj_handles;
> +	uint64_t *syncobj_points;
> +	uint64_t point;
> 	int ret, i;
>=20
> 	if (!num_syncobj_handles)
> @@ -67,6 +70,17 @@ amdgpu_gem_add_input_fence(struct drm_file *filp,
> 	if (IS_ERR(syncobj_handles))
> 		return PTR_ERR(syncobj_handles);
>=20
> +	if (syncobj_points_array) {
> +		syncobj_points =3D =
memdup_user(u64_to_user_ptr(syncobj_points_array),
> +					      size_mul(sizeof(uint64_t), =
num_syncobj_handles));
> +		if (IS_ERR(syncobj_points)) {
> +			kfree(syncobj_handles);
> +			return PTR_ERR(syncobj_handles);
> +		}
> +	} else {
> +		syncobj_points =3D NULL;
> +	}
> +
> 	for (i =3D 0; i < num_syncobj_handles; i++) {
>=20
> 		if (!syncobj_handles[i]) {
> @@ -74,7 +88,9 @@ amdgpu_gem_add_input_fence(struct drm_file *filp,
> 			goto free_memdup;
> 		}
>=20
> -		ret =3D drm_syncobj_find_fence(filp, syncobj_handles[i], =
0, 0, &fence);
> +		point =3D syncobj_points ? syncobj_points[i] : 0;
> +
> +		ret =3D drm_syncobj_find_fence(filp, syncobj_handles[i], =
point, 0, &fence);
> 		if (ret)
> 			goto free_memdup;
>=20
> @@ -87,9 +103,111 @@ amdgpu_gem_add_input_fence(struct drm_file *filp,
>=20
> free_memdup:
> 	kfree(syncobj_handles);
> +	kfree(syncobj_points);
> 	return ret;
> }
>=20
> +struct amdgpu_gem_timeline_out {
> +	struct drm_syncobj **syncobjs;
> +	struct dma_fence_chain **chains;
> +	uint64_t *timeline_points;
> +};
> +
> +static int amdgpu_gem_prepare_timeline_nodes(
> +	struct drm_file *filp, uint64_t syncobj_handles_array,
> +	uint64_t syncobj_points_array, uint32_t num_syncobjs,
> +	struct amdgpu_gem_timeline_out *out)
> +{
> +	uint32_t *syncobj_handles;
> +	uint32_t i;
> +	int r;
> +
> +	syncobj_handles =3D =
memdup_user(u64_to_user_ptr(syncobj_handles_array),
> +				      size_mul(sizeof(uint32_t), =
num_syncobjs));
> +	if (IS_ERR(syncobj_handles))
> +		return PTR_ERR(syncobj_handles);
> +
> +	out->timeline_points =3D
> +		memdup_user(u64_to_user_ptr(syncobj_points_array),
> +			    size_mul(sizeof(uint64_t), num_syncobjs));
> +	if (IS_ERR(out->timeline_points)) {
> +		r =3D PTR_ERR(out->timeline_points);
> +		goto err_free_handles;
> +	}
> +
> +	out->chains =3D kzalloc_objs(*out->chains, num_syncobjs);
> +	if (!out->chains) {
> +		r =3D -ENOMEM;
> +		goto err_free_points;
> +	}
> +
> +	out->syncobjs =3D kzalloc_objs(*out->syncobjs, num_syncobjs);
> +	if (!out->syncobjs) {
> +		r =3D -ENOMEM;
> +		goto err_free_chains;
> +	}
> +
> +	for (i =3D 0; i < num_syncobjs; i++) {
> +		out->syncobjs[i] =3D drm_syncobj_find(filp, =
syncobj_handles[i]);
> +		if (!out->syncobjs[i]) {
> +			r =3D -ENOENT;
> +			goto err_loop_rollback;
> +		}
> +
> +		if (!out->timeline_points[i])
> +			continue;
> +
> +		out->chains[i] =3D dma_fence_chain_alloc();
> +		if (!out->chains[i]) {
> +			r =3D -ENOMEM;
> +			goto err_loop_rollback;
> +		}
> +
> +		continue;
> +err_loop_rollback:
> +		for (;;) {
> +			if (out->syncobjs[i])
> +				drm_syncobj_put(out->syncobjs[i]);
> +			if (out->chains[i])
> +				dma_fence_chain_free(out->chains[i]);
> +			if (i-- =3D=3D 0)
> +				goto err_free_sync;
> +		}
> +	}
> +
> +	return 0;
> +
> +err_free_sync:
> +	kfree(out->syncobjs);
> +	out->syncobjs =3D NULL;
> +err_free_chains:
> +	kfree(out->chains);
> +	out->chains =3D NULL;
> +err_free_points:
> +	kfree(out->timeline_points);
> +	out->timeline_points =3D NULL;
> +err_free_handles:
> +	kfree(syncobj_handles);
> +	return r;
> +}
> +
> +static void amdgpu_gem_timeline_out_fini(struct =
amdgpu_gem_timeline_out *tl_out,
> +					 uint32_t num_syncobjs)
> +{
> +	uint32_t i;
> +
> +	for (i =3D 0; i < num_syncobjs; i++) {
> +		if (tl_out->syncobjs)
> +			drm_syncobj_put(tl_out->syncobjs[i]);
> +		if (tl_out->chains)
> +			dma_fence_chain_free(tl_out->chains[i]);
> +	}
> +
> +	kfree(tl_out->timeline_points);
> +	kfree(tl_out->syncobjs);
> +	kfree(tl_out->chains);
> +}
> +
> static int
> amdgpu_gem_update_timeline_node(struct drm_file *filp,
> 				uint32_t syncobj_handle,
> @@ -982,7 +1100,7 @@ int amdgpu_gem_va_ioctl(struct drm_device *dev, =
void *data,
>=20
> 	/* Add input syncobj fences (if any) for synchronization. */
> 	r =3D amdgpu_gem_add_input_fence(filp, &update_ctx,
> -				       =
args->input_fence_syncobj_handles,
> +				       =
args->input_fence_syncobj_handles, 0,
> 				       args->num_syncobj_handles);
> 	if (r)
> 		goto error_put_gobj;
> @@ -1100,6 +1218,232 @@ int amdgpu_gem_va_ioctl(struct drm_device =
*dev, void *data,
> 	return r;
> }
>=20
> +int amdgpu_gem_va2_ioctl(struct drm_device *dev, void *data,
> +			 struct drm_file *filp)
> +{
> +	struct drm_amdgpu_gem_va2 *args =3D data;
> +	struct amdgpu_device *adev =3D drm_to_adev(dev);
> +	struct amdgpu_fpriv *fpriv =3D filp->driver_priv;
> +	struct drm_amdgpu_gem_va_mapping *mappings;
> +	struct amdgpu_gem_timeline_out tl_out;
> +	struct amdgpu_vm_update_ctx update_ctx;
> +	struct drm_gem_object *gobj;
> +	struct amdgpu_bo_va *bo_va;
> +	struct drm_exec exec;
> +	bool delay =3D false;
> +	u32 i;
> +	int r;
> +
> +	mappings =3D vmemdup_array_user(u64_to_user_ptr(args->mappings),
> +				      args->num_mappings,
> +				      sizeof(struct =
drm_amdgpu_gem_va_mapping));
> +	if (IS_ERR(mappings))
> +		return PTR_ERR(mappings);
> +
> +	r =3D amdgpu_gem_prepare_timeline_nodes(filp, =
args->syncobjs_out,
> +					      args->timeline_points_out,
> +					      args->num_syncobjs_out, =
&tl_out);
> +	if (r)
> +		goto out_free_mappings;
> +
> +	drm_exec_init(&exec,
> +		      DRM_EXEC_INTERRUPTIBLE_WAIT | =
DRM_EXEC_IGNORE_DUPLICATES,
> +		      0);
> +	amdgpu_vm_update_ctx_init(&update_ctx, adev, &fpriv->vm);
> +	update_ctx.explicit_sync_unmap =3D true;
> +
> +	r =3D amdgpu_gem_add_input_fence(filp, &update_ctx, =
args->syncobjs_in,
> +				       args->timeline_points_in,
> +				       args->num_syncobjs_in);
> +	if (r)
> +		goto out;
> +
> +	drm_exec_until_all_locked(&exec)
> +	{
> +		r =3D amdgpu_vm_lock_pd(&fpriv->vm, &exec, 2);
> +		drm_exec_retry_on_contention(&exec);
> +		if (unlikely(r))
> +			goto out;
> +
> +		for (i =3D 0; i < args->num_mappings; ++i) {
> +			r =3D amdgpu_gem_va_validate_args(adev, =
mappings[i].va,
> +							=
mappings[i].map_size,
> +							=
mappings[i].flags);
> +			if (r)
> +				goto out;
> +
> +			mappings[i].va &=3D AMDGPU_GMC_HOLE_MASK;
> +
> +			if (mappings[i].flags & AMDGPU_VM_DELAY_UPDATE) =
{
> +				/* Can't delay if we're supposed to =
signal fences */
> +				if (args->num_syncobjs_out) {
> +					r =3D -EINVAL;
> +					goto out;
> +				}
> +				/* If one mapping is delayed, all =
mappings must be delayed */
> +				if (i && !delay) {
> +					r =3D -EINVAL;
> +					goto out;
> +				}
> +			} else if (delay) {
> +				/* If one mapping is not delayed, no =
mappings may be delayed */
> +				r =3D -EINVAL;
> +				goto out;
> +			}
> +
> +			if ((mappings[i].operation !=3D =
AMDGPU_VA_OP_CLEAR) &&
> +			    !(mappings[i].flags & AMDGPU_VM_PAGE_PRT)) {
> +				gobj =3D drm_gem_object_lookup(
> +					filp, mappings[i].handle);
> +				if (gobj =3D=3D NULL) {
> +					r =3D -ENOENT;
> +					goto out;
> +				}
> +				bo_va =3D amdgpu_vm_bo_find(
> +					&fpriv->vm, =
gem_to_amdgpu_bo(gobj));
> +				if (!bo_va) {
> +					drm_gem_object_put(gobj);
> +					r =3D -ENOENT;
> +					goto out;
> +				}
> +			} else {
> +				gobj =3D NULL;
> +				bo_va =3D mappings[i].operation !=3D
> +							=
AMDGPU_VA_OP_CLEAR ?
> +						fpriv->prt_va :
> +						NULL;
> +			}
> +
> +			if (gobj) {
> +				r =3D drm_exec_lock_obj(&exec, gobj);
> +				if (drm_exec_is_contended(&exec))
> +					amdgpu_vm_update_ctx_rollback(
> +						&update_ctx);
> +				drm_exec_retry_on_contention(&exec);
> +				if (unlikely(r))
> +					goto out;
> +			}
> +
> +			switch (mappings[i].operation) {
> +			case AMDGPU_VA_OP_MAP:
> +				r =3D amdgpu_vm_bo_map(&update_ctx, =
bo_va,
> +						     mappings[i].va,
> +						     =
mappings[i].offset_in_bo,
> +						     =
mappings[i].map_size,
> +						     mappings[i].flags);
> +				break;
> +			case AMDGPU_VA_OP_UNMAP:
> +				r =3D amdgpu_vm_bo_unmap(&update_ctx, =
bo_va,
> +						       =
mappings[i].flags);
> +				break;
> +
> +			case AMDGPU_VA_OP_CLEAR:
> +				r =3D amdgpu_vm_bo_clear_mappings(
> +					&update_ctx, mappings[i].va,
> +					mappings[i].map_size);
> +				break;
> +			case AMDGPU_VA_OP_REPLACE:
> +				r =3D amdgpu_vm_bo_replace_map(
> +					&update_ctx, bo_va, =
mappings[i].va,
> +					mappings[i].offset_in_bo,
> +					mappings[i].map_size,
> +					mappings[i].flags);
> +				break;
> +			default:
> +				r =3D -EINVAL;
> +				break;
> +			}
> +
> +			/* It's fine to put our reference here, exec =
still holds one */
> +			drm_gem_object_put(gobj);
> +
> +			if (r)
> +				goto out;
> +		}
> +	}
> +
> +	r =3D amdgpu_vm_update_ctx_execute_replace(&update_ctx);
> +	if (r)
> +		goto out;
> +
> +	amdgpu_vm_update_ctx_commit(&update_ctx);
> +
> +	if (!delay && (!adev->debug_vm || args->num_syncobjs_out)) {
> +		struct dma_fence *fence, *merged;
> +
> +		if (!amdgpu_vm_ready(&fpriv->vm)) {
> +			fence =3D dma_fence_get_stub();
> +			goto insert_fence;
> +		}
> +
> +		r =3D amdgpu_vm_clear_freed(&update_ctx, =
&fpriv->vm.last_update);
> +		if (r) {
> +			drm_err(adev_to_drm(adev),
> +				"Could not clear freed PT entries: =
%d\n", r);
> +			goto insert_fence;
> +		}
> +
> +		fence =3D dma_fence_get(fpriv->vm.last_update);
> +
> +		list_for_each_entry(bo_va, &update_ctx.dirty_bo_vas,
> +				    update_link) {
> +			r =3D amdgpu_vm_bo_update(&update_ctx, bo_va, =
false);
> +			if (r) {
> +				drm_err(adev_to_drm(adev),
> +					"Could not update BO PT entries: =
%d\n", r);
> +				goto insert_fence;
> +			}
> +		}
> +
> +		list_for_each_entry(bo_va, &update_ctx.dirty_bo_vas,
> +				    update_link) {
> +			if (!amdgpu_vm_is_bo_always_valid(&fpriv->vm,
> +							  =
bo_va->base.bo)) {
> +				dma_fence_put(bo_va->last_pt_update);
> +				bo_va->last_pt_update =3D =
dma_fence_get(fence);
> +			}
> +		}
> +
> +		/* Always update PDEs after we touched the mappings. */
> +		r =3D amdgpu_vm_update_pdes(adev, &fpriv->vm, false);
> +		if (r)
> +			goto insert_fence;
> +
> +		merged =3D dma_fence_unwrap_merge(fence, =
fpriv->vm.last_update);
> +		if (!merged) {
> +			/* As fallback in OOM situations */
> +			dma_fence_wait(fpriv->vm.last_update, false);
> +			dma_fence_wait(fence, false);
> +			merged =3D dma_fence_get_stub();
> +		}
> +		fence =3D merged;
> +
> +insert_fence:
> +		for (i =3D 0; i < args->num_syncobjs_out; ++i) {
> +			if (!tl_out.timeline_points[i]) {
> +				/* Replace the existing fence when no =
point is given. */
> +				=
drm_syncobj_replace_fence(tl_out.syncobjs[i],
> +							  fence);
> +			} else {
> +				/* Attach the last-update fence at a =
specific point. */
> +				drm_syncobj_add_point(
> +					tl_out.syncobjs[i], =
tl_out.chains[i],
> +					fence, =
tl_out.timeline_points[i]);
> +				tl_out.chains[i] =3D NULL;
> +			}
> +		}
> +		dma_fence_put(fence);
> +	}
> +
> +out:
> +	amdgpu_vm_update_ctx_fini(&update_ctx);
> +	drm_exec_fini(&exec);
> +	amdgpu_gem_timeline_out_fini(&tl_out, args->num_syncobjs_out);
> +out_free_mappings:
> +	kvfree(mappings);
> +	return r;
> +}
> +
> int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
> 			struct drm_file *filp)
> {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h =
b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> index b558336bc4c6c..38fafc978c834 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> @@ -65,6 +65,8 @@ int amdgpu_gem_wait_idle_ioctl(struct drm_device =
*dev, void *data,
> 			      struct drm_file *filp);
> int amdgpu_gem_va_ioctl(struct drm_device *dev, void *data,
> 			  struct drm_file *filp);
> +int amdgpu_gem_va2_ioctl(struct drm_device *dev, void *data,
> +			 struct drm_file *filp);
> int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
> 			struct drm_file *filp);
> int amdgpu_gem_list_handles_ioctl(struct drm_device *dev, void *data,
> diff --git a/include/uapi/drm/amdgpu_drm.h =
b/include/uapi/drm/amdgpu_drm.h
> index 29009f6aabde9..c9e52bfa7d028 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -60,6 +60,7 @@ extern "C" {
> #define DRM_AMDGPU_GEM_LIST_HANDLES	0x19
> #define DRM_AMDGPU_PROC_OPTIONS		0x1A
> #define DRM_AMDGPU_UALINK_HANDLE	0x1B
> +#define DRM_AMDGPU_GEM_VA2		0x1C
>=20
> #define DRM_IOCTL_AMDGPU_GEM_CREATE	DRM_IOWR(DRM_COMMAND_BASE + =
DRM_AMDGPU_GEM_CREATE, union drm_amdgpu_gem_create)
> #define DRM_IOCTL_AMDGPU_GEM_MMAP	DRM_IOWR(DRM_COMMAND_BASE + =
DRM_AMDGPU_GEM_MMAP, union drm_amdgpu_gem_mmap)
> @@ -83,6 +84,7 @@ extern "C" {
> #define DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES DRM_IOWR(DRM_COMMAND_BASE + =
DRM_AMDGPU_GEM_LIST_HANDLES, struct drm_amdgpu_gem_list_handles)
> #define DRM_IOCTL_AMDGPU_PROC_OPTIONS	DRM_IOWR(DRM_COMMAND_BASE + =
DRM_AMDGPU_PROC_OPTIONS, struct drm_amdgpu_proc_options)
> #define DRM_IOCTL_AMDGPU_UALINK_HANDLE DRM_IOWR(DRM_COMMAND_BASE + =
DRM_AMDGPU_UALINK_HANDLE, union drm_amdgpu_ualink_handle)
> +#define DRM_IOCTL_AMDGPU_GEM_VA2	DRM_IOW(DRM_COMMAND_BASE + =
DRM_AMDGPU_GEM_VA2, struct drm_amdgpu_gem_va)
>=20
> /**
>  * DOC: memory domains
> @@ -945,6 +947,50 @@ struct drm_amdgpu_gem_va {
> 	__u64 input_fence_syncobj_handles;
> };
>=20
> +struct drm_amdgpu_gem_va_mapping {
> +	/** GEM object handle */
> +	__u32 handle;
> +	/** AMDGPU_VA_OP_* */
> +	__u32 operation;
> +	/** AMDGPU_VM_PAGE_* */
> +	__u32 flags;
> +	__u32 _pad;
> +
> +	/** virtual address to assign . Must be correctly aligned.*/
> +	__u64 va;
> +	/** Specify offset inside of BO to assign. Must be correctly =
aligned.*/
> +	__u64 offset_in_bo;
> +	/** Specify mapping size. Must be correctly aligned. */
> +	__u64 map_size;
> +};
> +
> +struct drm_amdgpu_gem_va2 {
> +	/** Number of mapping ops in @mappings */
> +	__u32 num_mappings;
> +	__u32 _pad;
> +	/** Pointer to array of struct drm_amdgpu_gem_va_mapping */
> +	__u64 mappings;
> +
> +	/** Number of elements in @syncobjs_in and @timeline_points_in =
*/
> +	__u32 num_syncobjs_in;
> +	/** Number of elements in @syncobjs_out and @timeline_points_out =
*/
> +	__u32 num_syncobjs_out;
> +	/** Array of u32 syncobj handles to wait for before mapping */
> +	__u64 syncobjs_in;
> +	/**
> +	 * Array of timeline points, one for each object in =
@syncobjs_in.
> +	 * If the syncobj is binary, its corrensponding timeline point =
must be 0.
> +	 */
> +	__u64 timeline_points_in;
> +	/** Array of u32 syncobj handles to signal after mapping */
> +	__u64 syncobjs_out;
> +	/**
> +	 * Array of timeline points, one for each object in =
@syncobjs_out.
> +	 * If the syncobj is binary, its corrensponding timeline point =
must be 0.
> +	 */
> +	__u64 timeline_points_out;
> +};
> +
> #define AMDGPU_HW_IP_GFX          0
> #define AMDGPU_HW_IP_COMPUTE      1
> #define AMDGPU_HW_IP_DMA          2
>=20
> --=20
> 2.56.1
>=20
>=20

