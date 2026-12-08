Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC43606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 15:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6C8QCie
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 674AF10FB62;
	Tue,  8 Dec 2026 15:29:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 506EB10FB62
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 15:28:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7DE5B61F88;
 Tue,  8 Dec 2026 15:28:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249651F0092B;
 Tue,  8 Dec 2026 15:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796743735;
 bh=e9hBfRZbnfSkX5gdOvK9hev7J4GB2PdbDEPzqzjaQks=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=K6C8QCiecOgvXOEmonchvxDelNGezsrGl3OziN4VrVifQnOh2vgGz6y/Y2VcfVtJJ
 ZnPjhltx0aS75xaeR4nVou3LByxG1HsSEK2/U+fzpelPJzTyHqfAQtlLBGH3yVTr7v
 eeezgSRvU48vk87+mQ+xbQVZqaNyqKkLr5XgVQrlEh18X1kVNgxH30z/uBjYmbCNUd
 vXI6AUMsbhw11TltvblIDiS29azJn8PL0mUwW09rOvhpL46w9BJtUJyplyu82HQD/0
 hzOByxeuKH++3lUawRa1xemlfaYU4S3FIpndKvynlx5+y9wix7maD6uehdPSl6cESm
 DB/z0H8sv94dA==
Message-ID: <sashiko-outbox-256899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/7] drm/amdgpu: Add a new ioctl for listing client
 contexts
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208150920.40443-6-tvrtko.ursulin@igalia.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-6-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:28:54 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amdgpu: missing loop break on -EIO in
  amdgpu_gem_list_contexts_ioctl()
- [Medium] drm/amdgpu: amdgpu_gem_list_contexts_ioctl() clobbers
  num_contexts on error
- [Low] drm/amdgpu: wrong @data struct in
  amdgpu_gem_list_contexts_ioctl() kerneldoc
- [Low] drm/amdgpu: unmarked data race on ctx->override_priority in list
  contexts
- [Low] drm/amdgpu: per-context global lock in
  amdgpu_gem_list_contexts_ioctl()
--

commit dac9ad68a7ffb2c37a13201c2e2ceaadbd269c8c
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Add a new ioctl for listing client contexts

This commit adds the DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS ioctl and its
uapi structures to let a client enumerate its allocated contexts along
with their priorities and stable pstate flags.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 2f03492336956..3e184afcad516 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -723,6 +723,109 @@ int amdgpu_ctx_ioctl(struct drm_device *dev, void *=
data,
>  	return r;
>  }
> =20
> +/**
> + * amdgpu_gem_list_contexts_ioctl - get information about clients contex=
ts
> + *
> + * @dev: drm device pointer
> + * @data: drm_amdgpu_gem_list_handles
> + * @filp: drm file pointer

[Severity: Low]
This isn't a bug, but @data documents drm_amdgpu_gem_list_handles
instead of drm_amdgpu_gem_list_contexts.

[ ... ]

> +	xa_for_each(&mgr->ctx_handles, id, ctx)
> +		num++;
> +
> +	if (num =3D=3D 0 || args->num_contexts < num) {
> +		args->num_contexts =3D num;
> +		return 0;
> +	}
> +
> +	contexts =3D kvzalloc_objs(*contexts, num);
> +	if (!contexts)
> +		return -ENOMEM;
> +
> +	xa_lock(&mgr->ctx_handles);
> +	xa_for_each(&mgr->ctx_handles, id, ctx) {
> +		struct drm_amdgpu_gem_list_contexts_entry *context;
> +		enum amd_dpm_forced_level level;
> +
> +		if (idx >=3D num) {
> +			ret =3D -EAGAIN;
> +			break;
> +		}
> +
> +		kref_get(&ctx->refcount);
> +		xa_unlock(&mgr->ctx_handles);
> +
> +		context =3D &contexts[idx];
> +
> +		context->handle =3D id;
> +		context->flags =3D 0;
> +		context->init_priority =3D ctx->init_priority;
> +		context->override_priority =3D ctx->override_priority;

[Severity: Low]
Can reading ctx->override_priority here race with
amdgpu_ctx_priority_override()?

amdgpu_sched_context_priority_override() calls
amdgpu_ctx_priority_override() with no lock held, performing a plain
write to ctx->override_priority while this path reads it after dropping
xa_lock(&mgr->ctx_handles).  Annotating the accesses with READ_ONCE()
and WRITE_ONCE() would avoid an unmarked data race.

> +		mutex_lock(&adev->pm.stable_pstate_ctx_lock);
> +		if (ctx =3D=3D adev->pm.stable_pstate_ctx) {
> +			level =3D amdgpu_dpm_get_performance_level(adev);
> +
> +			switch (level) {
> +			case AMD_DPM_FORCED_LEVEL_AUTO:
> +				context->pstate_flags =3D AMDGPU_CTX_STABLE_PSTATE_NONE;
> +				break;
> +			case AMD_DPM_FORCED_LEVEL_PROFILE_STANDARD:
> +				context->pstate_flags =3D AMDGPU_CTX_STABLE_PSTATE_STANDARD;
> +				break;
> +			case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_SCLK:
> +				context->pstate_flags =3D AMDGPU_CTX_STABLE_PSTATE_MIN_SCLK;
> +				break;
> +			case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_MCLK:
> +				context->pstate_flags =3D AMDGPU_CTX_STABLE_PSTATE_MIN_MCLK;
> +				break;
> +			case AMD_DPM_FORCED_LEVEL_PROFILE_PEAK:
> +				context->pstate_flags =3D AMDGPU_CTX_STABLE_PSTATE_PEAK;
> +				break;
> +			default:
> +				ret =3D -EIO;
> +				break;
> +			};
> +
> +		}
> +		mutex_unlock(&adev->pm.stable_pstate_ctx_lock);

[Severity: Medium]
Should hitting the default case break out of the xa_for_each() loop?

The break only exits the switch, so when
amdgpu_dpm_get_performance_level() returns an error (such as -EOPNOTSUPP
from smu_get_performance_level() when DPM is disabled), iteration
continues through the remaining contexts.

If a concurrent context allocation hits idx >=3D num on a later iteration,
ret is overwritten with -EAGAIN, causing callers like drmIoctl() to
retry a persistent -EIO failure.

Also, this switch duplicates amdgpu_get_stable_pstate() in the same
file, and there is a stray semicolon after the closing brace.

> +		idx++;
> +		amdgpu_ctx_put(ctx);
> +		xa_lock(&mgr->ctx_handles);
> +	}
> +	xa_unlock(&mgr->ctx_handles);

[Severity: Low]
Does stable_pstate_ctx_lock need to be taken on every iteration?

At most one context can match adev->pm.stable_pstate_ctx, yet a client
with many contexts cycles the device-global stable_pstate_ctx_lock,
xa_lock, and ctx->refcount per entry, on top of two O(N log N)
xa_for_each() walks.

Since no other caller nests mgr->ctx_handles xa_lock inside
stable_pstate_ctx_lock, taking stable_pstate_ctx_lock once around
xa_lock allows O(N) xas_for_each() without per-context lock churn, and
one amdgpu_dpm_get_performance_level() call after xa_unlock().

> +	args->num_contexts =3D idx;
> +
> +	if (!ret)
> +		if (copy_to_user(u64_to_user_ptr(args->contexts), contexts,
> +				 idx * sizeof(*contexts)))
> +			ret =3D -EFAULT;

[Severity: Medium]
Can overwriting args->num_contexts before checking ret break -EAGAIN
retries?

Because DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS uses DRM_IOWR, drm_ioctl()
copies args back to userspace even on error.  If a caller passes
capacity 16 while 2 contexts exist and a 3rd is created concurrently,
ret is -EAGAIN and args->num_contexts is shrunk to 2.

On libdrm drmIoctl()'s automatic -EAGAIN retry, args->num_contexts < num
(2 < 3) triggers an early return of 0 without copying any entries, so
userspace reads uninitialized memory.  Only updating args->num_contexts
after copy_to_user() succeeds avoids clobbering the caller's capacity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150920.4044=
3-1-tvrtko.ursulin@igalia.com?part=3D5
