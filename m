Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88FF606A330
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 15:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDcqpzgu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FFF510E4C9;
	Tue,  8 Dec 2026 15:21:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5933B10E750
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 15:21:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 19E3243580;
 Tue,  8 Dec 2026 15:21:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF67F1F00A07;
 Tue,  8 Dec 2026 15:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796743307;
 bh=hmRvv+x5imJ5fAZT2f27Kw/6uwO+dvhIXTxFrn3vgUg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DDcqpzgueBH5o+7cLjpOHnzaokvqV3xjmYQJuP6Azf4V9iyGqDWERk+VbT1ppGhT0
 lK6s+RWNI7tVozbHrin8xs8qmACbf/QxMwIgLkEa9wsLMa7L7H3kBXaNvF/DUuo/lZ
 dMBSHSWrP7i+GfFRKlgfdUye7l57hQyvCBubQa3pkVNEJldD3sjt/wlrwpDWHYJhz1
 Cs26W0VYr3Dj5p/4UmtEAMGXouqTKVflKJ7GQnQXyw5aJZkdMrf99ErsGpcVsTC89h
 C8SULsKHbKWAiVhC8zYtpS35df0YhPEGWq9e3Z8CCa6DEzBrvTkNvHviNX/uK2bp9Y
 wWyu0c+eJPEDg==
Message-ID: <sashiko-outbox-256879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] drm/amdgpu: Add context handle renaming operation
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208150920.40443-7-tvrtko.ursulin@igalia.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-7-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:21:46 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] drm/amdgpu: missing XA_FREE_MARK clear in
  amdgpu_ctx_change_handle()
- [Low] drm/amdgpu: unchecked priority field for
  AMDGPU_CTX_OP_CHANGE_HANDLE
--

commit 2c7a6f7cf3e76bbb6a2923094db13d501e6b42de
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Add context handle renaming operation

This commit adds the AMDGPU_CTX_OP_CHANGE_HANDLE operation to
DRM_IOCTL_AMDGPU_CTX so userspace can rename context handles,
repurposing the input flags field as new_ctx_id.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 3e184afcad516..5be80281208c7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -518,6 +518,44 @@ static int amdgpu_ctx_free(struct amdgpu_fpriv *fpri=
v, uint32_t id)
>  	return ctx ? 0 : -EINVAL;
>  }
> =20
> +static int amdgpu_ctx_change_handle(struct amdgpu_fpriv *fpriv,
> +				    uint32_t old, uint32_t id)
> +{
> +	struct amdgpu_ctx_mgr *mgr =3D &fpriv->ctx_mgr;
> +	XA_STATE(xas, &mgr->ctx_handles, id);

[ ... ]

> +		xas_store(&xas, ctx);
> +		r =3D xas_error(&xas);
> +		if (r)
> +			goto unlock;
> +
> +		__xa_erase(&mgr->ctx_handles, old);

[Severity: Critical]
Does xas_store() leave XA_FREE_MARK set on the destination slot id?

mgr->ctx_handles uses XA_FLAGS_ALLOC1, and unlike __xa_alloc(), low-level
xas_store() does not clear XA_FREE_MARK.  A later AMDGPU_CTX_OP_ALLOC_CTX
call via xa_alloc() can pick the occupied slot id and silently overwrite
the renamed ctx pointer without dropping its reference.

If that overwritten context still has a queued job when the DRM fd closes,
amdgpu_ctx_mgr_fini() misses it before amdgpu_vm_fini() and kfree(fpriv)
run, causing a use-after-free of fpriv->vm.  Calling
xas_clear_mark(&xas, XA_FREE_MARK) once xas_store() succeeds fixes this.

[ ... ]

> @@ -716,6 +754,9 @@ int amdgpu_ctx_ioctl(struct drm_device *dev, void *da=
ta,
>  			return -EINVAL;
>  		r =3D amdgpu_ctx_stable_pstate(adev, fpriv, id, true, &stable_pstate);
>  		break;
> +	case AMDGPU_CTX_OP_CHANGE_HANDLE:
> +		r =3D amdgpu_ctx_change_handle(fpriv, id, args->in.new_ctx_id);
> +		break;

[Severity: Low]
Should AMDGPU_CTX_OP_CHANGE_HANDLE reject a non-zero args->in.priority
with -EINVAL?

With flags repurposed as new_ctx_id, priority is the only remaining
unused field in struct drm_amdgpu_ctx_in for this new operation.
Accepting arbitrary values now prevents reusing it in future UAPI
extensions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150920.4044=
3-1-tvrtko.ursulin@igalia.com?part=3D6
