Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41D2606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 17:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grKNajzA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E12E112518;
	Wed,  9 Dec 2026 17:36:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F39D112514
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 17:36:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D02646271D;
 Wed,  9 Dec 2026 17:36:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77B641F0092B;
 Wed,  9 Dec 2026 17:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796837761;
 bh=nygLIFj7QbyncrEWIP1kjCXsSPpxyKTtNylsxDi1QSc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=grKNajzA1pcE6Ngdo5nC1hzBqRXgXpCSCxJG3pazsVA3JcWosiIX2hDG7L7s5T4uq
 vo/gDDVWqWQH+vMzf/j3FBeL53FeZqLUY1cyPprrTa5bXu9ZD68d+FPwJpP/3FsOOz
 yVoDopJSpImO/N0rLwjn9u+pvS/c17s5S4SVL6KRJbrennw/b4iBW9tfxQQkwNBOSc
 dRiVuT5wpLwaHIaKp4SFvdU3Ggp54o84fh+0UN7QDgLTI6j3/1sqPLb1DDjc/sWrM5
 9xJWFDgTj1xWiVM+vSK6vzbPgyswTDSvjyYyis92MRjl820jkQmjK7G/viC/UI2A+x
 Y3BO9MXUdXknQ==
Message-ID: <sashiko-outbox-259294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/7] drm/amdgpu: Add a new ioctl for listing client
 contexts
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209171337.57970-6-tvrtko.ursulin@igalia.com>
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
 <20261209171337.57970-6-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:36:01 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] drm/amdgpu: self-deadlock in
  amdgpu_gem_list_contexts_ioctl()
- [Low] drm/amdgpu: unmarked data race on override_priority in list
  contexts
- [Low] drm/amdgpu: global lock and O(N log N) xa_for_each() in list
  contexts ioctl
--

commit 7257bb45934a618e57e7edd00f10dd27f8851f71
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Add a new ioctl for listing client contexts

This commit adds the DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS ioctl and its UAPI
structures to enumerate contexts belonging to a client.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 2f03492336956..da83c916a94bb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -723,6 +723,89 @@ int amdgpu_ctx_ioctl(struct drm_device *dev, void *d=
ata,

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
> +	mutex_lock(&adev->pm.stable_pstate_ctx_lock);
> +
> +	xa_lock(&mgr->ctx_handles);
> +	xa_for_each(&mgr->ctx_handles, id, ctx) {

[Severity: Low]
Can holding adev->pm.stable_pstate_ctx_lock and xa_lock(&mgr->ctx_handles)
across an O(N log N) xa_for_each() walk cause cross-client contention?

amdgpu_ctx_alloc() imposes no per-client cap on mgr->ctx_handles, and
xa_for_each() restarts from the XArray root on every entry.  Because every
client's amdgpu_ctx_fini() takes adev->pm.stable_pstate_ctx_lock, a client
with many contexts can stall teardowns GPU-wide.

Using xas_for_each() for O(N) traversal and not holding
adev->pm.stable_pstate_ctx_lock across the entire loop would avoid both the
extra walk work and the cross-client contention.

[ ... ]

> +		context->init_priority =3D ctx->init_priority;
> +		context->override_priority =3D ctx->override_priority;

[Severity: Low]
Is this read of ctx->override_priority a data race with
amdgpu_ctx_priority_override()?

amdgpu_sched_context_priority_override() drops mgr->ctx_handles.xa_lock
before calling amdgpu_ctx_priority_override(), which performs a plain store
to ctx->override_priority with no lock held.  This triggers KCSAN warnings
and allows load/store tearing on the value copied to userspace.

Using READ_ONCE() here and WRITE_ONCE() in amdgpu_ctx_priority_override()
would avoid the race.

> +		if (ctx =3D=3D adev->pm.stable_pstate_ctx) {
> +			kref_get(&ctx->refcount);
> +			stable_ctx =3D ctx;
> +			stable_context =3D context;
> +		}
> +	}
> +	xa_unlock(&mgr->ctx_handles);
> +
> +	if (stable_ctx) {
> +		stable_context->pstate_flags =3D amdgpu_get_stable_pstate(adev);
> +		amdgpu_ctx_put(stable_ctx);
> +	}
> +
> +	mutex_unlock(&adev->pm.stable_pstate_ctx_lock);

[Severity: Critical]
Can amdgpu_ctx_put(stable_ctx) self-deadlock on
adev->pm.stable_pstate_ctx_lock?

After xa_unlock(&mgr->ctx_handles), a concurrent AMDGPU_CTX_OP_FREE_CTX on
the same drm_file can drop the XArray reference, leaving this ioctl with
the last reference while it still holds adev->pm.stable_pstate_ctx_lock:

CPU0                                CPU1
amdgpu_gem_list_contexts_ioctl()
  mutex_lock(&stable_pstate_ctx_lock)
  xa_lock(&mgr->ctx_handles)
  kref_get(&ctx->refcount) // 1 -> 2
  xa_unlock(&mgr->ctx_handles)
                                    amdgpu_ctx_free()
                                      xa_erase(&ctx_handles, id)
                                      amdgpu_ctx_put(ctx) // 2 -> 1
  amdgpu_get_stable_pstate(adev)
  amdgpu_ctx_put(stable_ctx) // 1 -> 0
    amdgpu_ctx_fini()
      mutex_lock(&stable_pstate_ctx_lock)  <-- self-deadlock

An unprivileged render-node user can trigger this, permanently hanging the
task and blocking every other GPU client in amdgpu_ctx_fini() on context
teardown or process exit.

Since adev->pm.stable_pstate_ctx_lock is already held and
amdgpu_get_stable_pstate() only reads adev, stable_ctx and the
kref_get()/amdgpu_ctx_put() pair can be removed (gating the lookup on
!ret && stable_context).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209171337.5797=
0-1-tvrtko.ursulin@igalia.com?part=3D5
