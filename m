Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D045606A689
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 17:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjTJ3Rpa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A29B10E326;
	Wed,  9 Dec 2026 17:33:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3900F10E326
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 17:33:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3502C62712;
 Wed,  9 Dec 2026 17:33:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB651F00A04;
 Wed,  9 Dec 2026 17:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796837622;
 bh=FGtgJ5cgiNRLGxT7ZfniYF45//Z0o9hiVCfTZyFnKtM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mjTJ3Rpa0bqoiaui4FcBVwZiHprzoU+p2oKIUV++Ck2P4XoFSqLgSUeEThDl2+/k4
 Xg1cbFZAJBrqqOOrZu/1RR59oO/dIkHSS5GCwZY8FbR4wc2sOoPNF1SyS0VzPzgqdj
 NUoYzb+Avs0nRddd/loR57wKBqBDNPUM101a+tWagMIDlu69zS8UstIdr3Yak2PRLB
 Ph/NkLIIdCqCNB7J9thwDaDCeyupDaCEYvTJO5rpsshTgfCMENpVIzzdkgXofgn5Ay
 yNVPkqajFlnY6E4aefRe/iyxMZuDnLXs753sLT8GZ2mZo0Ss6RBtQyH9JHx3D3fUSG
 vaGoTeGzRIWpQ==
Message-ID: <sashiko-outbox-259289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/7] drm/amdgpu: Add context handle renaming operation
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209171337.57970-7-tvrtko.ursulin@igalia.com>
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
 <20261209171337.57970-7-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:33:40 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdgpu: self-deadlock in amdgpu_gem_list_contexts_ioctl()
--

commit d1d878c970a80989e91d43c25f0cad9f48f0e1cc
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Add context handle renaming operation

This patch adds the AMDGPU_CTX_OP_CHANGE_HANDLE operation to the
DRM_IOCTL_AMDGPU_CTX ioctl so userspace can rename an existing context
handle to a new handle ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index da83c916a94bb..3b75eab417431 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c

[ ... ]

> @@ -716,6 +755,11 @@ int amdgpu_ctx_ioctl(struct drm_device *dev, void *d=
ata,
>  			return -EINVAL;
>  		r =3D amdgpu_ctx_stable_pstate(adev, fpriv, id, true, &stable_pstate);
>  		break;
> +	case AMDGPU_CTX_OP_CHANGE_HANDLE:
> +		if (args->in.priority)
> +			return -EINVAL;
> +		r =3D amdgpu_ctx_change_handle(fpriv, id, args->in.new_ctx_id);
> +		break;
>  	default:
>  		return -EINVAL;
>  	}

[Severity: High]
Can amdgpu_gem_list_contexts_ioctl(), introduced earlier in this series by
commit "drm/amdgpu: Add a new ioctl for listing client contexts",
self-deadlock on adev->pm.stable_pstate_ctx_lock?

drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c:amdgpu_gem_list_contexts_ioctl() {
	...
	if (stable_ctx) {
		stable_context->pstate_flags =3D amdgpu_get_stable_pstate(adev);
		amdgpu_ctx_put(stable_ctx);
	}

	mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
	...
}

amdgpu_gem_list_contexts_ioctl() calls amdgpu_ctx_put(stable_ctx) while
holding adev->pm.stable_pstate_ctx_lock.  If another thread on the same DRM
file frees the context after xa_unlock(&mgr->ctx_handles), this put runs
amdgpu_ctx_fini(), which re-acquires adev->pm.stable_pstate_ctx_lock:

CPU0                                 CPU1
amdgpu_gem_list_contexts_ioctl()
  mutex_lock(&...stable_pstate_ctx_lock)
  xa_lock(&mgr->ctx_handles)
  kref_get(&ctx->refcount)  /* 1 -> 2 */
  xa_unlock(&mgr->ctx_handles)
                                     amdgpu_ctx_free()
                                       xa_erase(&mgr->ctx_handles, id)
                                       amdgpu_ctx_put(ctx)  /* 2 -> 1 */
  amdgpu_ctx_put(stable_ctx) /* 1 -> 0 */
    amdgpu_ctx_fini()
      mutex_lock(&...stable_pstate_ctx_lock)  <-- self-deadlock

This hangs the calling task in uninterruptible sleep while holding
adev->pm.stable_pstate_ctx_lock and the drm_dev_enter() SRCU read lock,
allowing any unprivileged user with render node access to wedge all
subsequent context teardowns, stable pstate operations, and device teardown.

Moving amdgpu_ctx_put(stable_ctx) after
mutex_unlock(&adev->pm.stable_pstate_ctx_lock) avoids the deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209171337.5797=
0-1-tvrtko.ursulin@igalia.com?part=3D6
