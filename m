Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DE7606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 10:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYBrY2Ne
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A677910E227;
	Tue, 15 Dec 2026 10:37:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A029A10E282
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:37:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6DCBF40E25;
 Tue, 15 Dec 2026 10:37:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4071F01564;
 Tue, 15 Dec 2026 10:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797331065;
 bh=IFJwXXKFFzi+GjjnbxeIVh8zLXs6b9+6VmfOIA7WZdY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QYBrY2NeQaDmVUgmrj5JfJzNSflH/CYYn5xnMxSm/EbOm2qyzKGELId5ScHMEnTQz
 4yHQ43pPShyzdHa1R/ME7TYDlAfGx6qZFhCAbgr3FPLI1FJqaxdcg+anIQaqEu/v4W
 gjdUurHb7cxDj0BMkAG9aHyyAYuP+G+qgXh940QdAUvhvO5cmGCAIqTmTa7KsamzMt
 pbjH8cHtQnSb6amv5PGcq+eWq2X3xWrQsW8IQorVAtum35kANDGVZQ8c93ACHHJNQN
 Uhl+oCmhY+KztnPtwBgO8SieMkNOND/WeNGVRC07Hxoyt8Dqg//ZfRWBa458yO0jNH
 2e0jwGlEoipgw==
Message-ID: <sashiko-outbox-270391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: fix userptr checks
To: =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <ckoenig.leichtzumerken@gmail.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215102414.1615620-1-christian.koenig@amd.com>
References: <20261215102414.1615620-1-christian.koenig@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:37:44 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amdgpu: amdgpu_gem_object_open() breaks userptr after
  pthread_exit()
- [Low] drm/amdgpu: missing Fixes trailer for commit 0919195f2b0d
--

commit 016f763f934adb92bf56e74485bc8aa5bb5b9848
Author: Christian K=C3=B6nig <ckoenig.leichtzumerken@gmail.com>

> drm/amdgpu: fix userptr checks
>
> In most cases we need to check if the BO is an userptr and not if the
> mm_struct is available.
>
> Signed-off-by: Christian K=C3=B6nig <christian.koenig@amd.com>

[Severity: Low]
This fixes the userptr checks after commit 0919195f2b0d ("drm/amdgpu:
Enable amdgpu_ttm_tt_get_user_pages in worker threads") changed
amdgpu_ttm_tt_get_usermm() to return gtt->usertask->mm, which can become
NULL when the group leader exits.  Should this include:

  Fixes: 0919195f2b0d ("drm/amdgpu: Enable amdgpu_ttm_tt_get_user_pages in =
worker threads")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index 65e7dd4aa14f6..58184820dbe68 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -239,12 +239,11 @@ static int amdgpu_gem_object_open(struct drm_gem_ob=
ject *obj,
>  	struct amdgpu_fpriv *fpriv =3D file_priv->driver_priv;
>  	struct amdgpu_vm *vm =3D &fpriv->vm;
>  	struct amdgpu_bo_va *bo_va;
> -	struct mm_struct *mm;
>  	struct drm_exec exec;
>  	int r =3D 0;
> =20
> -	mm =3D amdgpu_ttm_tt_get_usermm(abo->tbo.ttm);
> -	if (mm && mm !=3D current->mm)
> +	if (amdgpu_ttm_tt_is_userptr(abo->tbo.ttm) &&
> +	    current->mm !=3D amdgpu_ttm_tt_get_usermm(abo->tbo.ttm))
>  		return -EPERM;

[Severity: High]
Does this break userptr BO creation when the thread-group leader has
exited via pthread_exit()?

amdgpu_ttm_tt_set_userptr() binds gtt->usertask to current->group_leader,
and amdgpu_ttm_tt_get_usermm() returns gtt->usertask->mm.  When the main
thread exits via pthread_exit(), exit_mm() sets group_leader->mm to NULL
while surviving worker threads keep running with a live current->mm.

When a worker thread later calls amdgpu_gem_userptr_ioctl() ->
drm_gem_handle_create() -> amdgpu_gem_object_open(),
amdgpu_ttm_tt_is_userptr() is true while amdgpu_ttm_tt_get_usermm()
returns NULL, so the check now fails with -EPERM.  Previously, checking
mm && mm !=3D current->mm allowed this to succeed.

Comparing against the owning mm_struct (such as abo->notifier.mm) instead
of group_leader->mm would still reject cross-process opens without
breaking surviving sibling threads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215102414.1615=
620-1-christian.koenig@amd.com?part=3D1
