Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EDA606A334
	for <amd-gfx@archiver.kernel.org>; Sun,  6 Dec 2026 17:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yku0Q6vU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A50C10E190;
	Sun,  6 Dec 2026 17:38:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C34610E190;
 Sun,  6 Dec 2026 17:38:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C4B2660F06;
 Sun,  6 Dec 2026 17:38:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620EF1F0092B;
 Sun,  6 Dec 2026 17:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796578691;
 bh=9PB9cC7MEKUfTgypSqlXWebC549AVRufsLyraie9VLQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Yku0Q6vUDpySkb+CLJd/kbsJM5+Gw2RDfHuHXQQX+ibphnxkgJesbLh7XptIlQQoA
 f7wMxIgaFSe4G6PiEgtCPXewxFrnMw6NsH3CaPcdRffShw5Q3NNt+RSlSiJFg9ytuk
 MXM9nunRBE5boNSK1+3iUmNLcW0UZ+0LNMtdHnzI5TWbn1uIoZTWqrF2tsCtk/lgVt
 yMw7sahdqdvl0xa8Gij2nc/Hoi4ePqsRvJJprXe9lMFlH/ipZTsU9ENU/8qxZMI5eV
 X31oylNDE9x92V14hGLsbVu1TG1GSrN/VJ6jn3NwGaFjMpEMYhsEOhlyLgkTm16pfq
 QSJmG55U+fTvQ==
Message-ID: <sashiko-outbox-252671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on fini
To: "Ian Rogers" <irogers@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261206172242.3911853-2-irogers@google.com>
References: <20261206172242.3911853-1-irogers@google.com>
 <20261206172242.3911853-2-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:38:11 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: serial wait_for_completion() in xcp sysfs teardown
  loops
--

commit 8995f1e0ca9a80e26eff213292c7e68112427bb5
Author: Ian Rogers <irogers@google.com>

drm/amdgpu: Wait for xcp sysfs kobject release on fini

This commit adds completion-based release callbacks to
xcp_cfg_res_sysfs_ktype and xcp_sysfs_ktype so teardown and error unwind
paths wait for final kobject cleanup before freeing the enclosing
structures.  It also updates amdgpu_xcp_sysfs_entries_fini() and
amdgpu_xcp_sysfs_entries_update() to key off xcp->kobj.state_in_sysfs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_xcp.c
> index 8e21bf57596cd..3da4f9ab5d70c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c

[ ... ]

> @@ -1017,7 +1019,9 @@ static void amdgpu_xcp_cfg_sysfs_fini(struct amdgpu=
_device *adev)
>  	xcp_cfg =3D adev->xcp_mgr->xcp_cfg;
>  	for (i =3D 0; i < xcp_cfg->num_res; i++) {
>  		xcp_res =3D &xcp_cfg->xcp_res[i];
> +		kobject_del(&xcp_res->kobj);
>  		kobject_put(&xcp_res->kobj);
> +		wait_for_completion(&xcp_res->kobj_unregister);
>  	}

[ ... ]

> @@ -1092,10 +1097,12 @@ static void amdgpu_xcp_sysfs_entries_fini(struct =
amdgpu_xcp_mgr *xcp_mgr, int n)
> =20
>  	for (n--; n >=3D 0; n--) {
>  		xcp =3D &xcp_mgr->xcp[n];
> -		if (!xcp->ddev || !xcp->valid)
> +		if (!xcp->ddev || !xcp->kobj.state_in_sysfs)
>  			continue;
>  		sysfs_remove_group(&xcp->kobj, &amdgpu_xcp_attrs_group);
> +		kobject_del(&xcp->kobj);
>  		kobject_put(&xcp->kobj);
> +		wait_for_completion(&xcp->kobj_unregister);
>  	}

[Severity: Low]
Can calling wait_for_completion() inside these teardown loops (and the
err: unwind loop in amdgpu_xcp_cfg_sysfs_init()) serialize delayed
kobject releases during unload?

Under CONFIG_DEBUG_KOBJECT_RELEASE=3Dy, kobject_release() delays each
release by 1 to 4 seconds.  On unload, amdgpu_xcp_sysfs_fini() tears
down up to 8 xcp and 4 xcp_res kobjects per GPU, blocking serially for
12 to 48 seconds per GPU (and several minutes on an 8-GPU host).

Splitting delete/put and wait_for_completion() into two passes (tracking
which slots were put in amdgpu_xcp_sysfs_entries_fini() since
kobject_del() clears state_in_sysfs) would let the delayed releases run
in parallel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206172242.3911=
853-1-irogers@google.com?part=3D1
