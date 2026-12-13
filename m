Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5B4606A693
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzKTy6D1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C54A10E741;
	Sun, 13 Dec 2026 17:51:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DA9A10E741
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 17:51:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2953443B97;
 Sun, 13 Dec 2026 17:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6E21F00936;
 Sun, 13 Dec 2026 17:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797184310;
 bh=ZZ8dKQnHw4WxNw5+isfkFHdD2pEz6pX2t6j3E4/jrLU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KzKTy6D1/rwcsZ0eKNJUHZCRHC7wwFTfHCY4FqzZEutIynO1Od9SBqMTuCeTNH8Og
 wUNmEu1HoETdgrTocdmLLxGXKiiDkqlofT3LDGXGCBQuPhI0i9cFC/hEPGer8zEUi7
 Li9IqCz+pzHb5aiSNuFAQ0/bs0RZmhXV2PilTYNrhbGGkhMOmV0jg8y9l0+1BdqO7u
 /vYobbMfyeiZLLi+tl8V6yD7zCa951yR9hu0JifCN3ONDVmKtlWDfYIb3wW3JLjY0+
 dpXXl9qT6y1k1wmOaBSoa0zlRvrXRIbTWQhn11STPDokW7FWQbEVftptS2od2eJPWX
 zModRYPK4g2tA==
Message-ID: <sashiko-outbox-267126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] drm/amdkfd: check every device ID in the map and
 unmap ioctls
To: =?utf-8?b?VmFsbGVtLCBQcmFuZWV0aA==?= <Praneeth.Vallem@amd.com>,
 =?utf-8?b?YW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc=?=
 <amd-gfx@lists.freedesktop.org>
In-Reply-To: <3e91744e1f50683bd8ad0ea152ee33d4d24a1921.1797143530.git.praneeth.vallem@amd.com>
References: <cover.1797143530.git.praneeth.vallem@amd.com>
 <3e91744e1f50683bd8ad0ea152ee33d4d24a1921.1797143530.git.praneeth.vallem@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:51:49 +0000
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
- [Low] drm/amdkfd: unreachable peer_pdd NULL checks in map and unmap
  ioctls
--

commit c72aa53ef07c6690f971e311f7996dd8b2e51402
Author: Vallem, Praneeth <Praneeth.Vallem@amd.com>

drm/amdkfd: check every device ID in the map and unmap ioctls

This commit adds kfd_check_devices() to validate every device ID in
devices_arr before the map and unmap loops in
kfd_ioctl_map_memory_to_gpu() and kfd_ioctl_unmap_memory_from_gpu(),
failing early with -EINVAL if any ID does not resolve.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_chardev.c
> index 0548834cebab5..d71b717b14c3c 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c

[ ... ]

> @@ -1379,6 +1402,10 @@ static int kfd_ioctl_map_memory_to_gpu(struct file=
 *filep,
>  		goto get_mem_obj_from_handle_failed;
>  	}
> =20
> +	err =3D kfd_check_devices(p, devices_arr, args->n_devices);
> +	if (err)
> +		goto get_mem_obj_from_handle_failed;
> +
>  	for (i =3D args->n_success; i < args->n_devices; i++) {
>  		peer_pdd =3D kfd_process_device_data_by_id(p, devices_arr[i]);
>  		if (!peer_pdd) {
> @@ -1481,6 +1508,10 @@ static int kfd_ioctl_unmap_memory_from_gpu(struct =
file *filep,
>  		goto get_mem_obj_from_handle_failed;
>  	}
> =20
> +	err =3D kfd_check_devices(p, devices_arr, args->n_devices);
> +	if (err)
> +		goto get_mem_obj_from_handle_failed;
> +
>  	for (i =3D args->n_success; i < args->n_devices; i++) {
>  		peer_pdd =3D kfd_process_device_data_by_id(p, devices_arr[i]);
>  		if (!peer_pdd) {

[Severity: Low]
Can the if (!peer_pdd) checks inside both loops be removed?

p->mutex is held continuously from kfd_check_devices() through each loop,
and nothing in either loop modifies p->pdds or pdd->user_gpu_id.  Those
branches are now dead code, and the one in kfd_ioctl_map_memory_to_gpu()
duplicates the pr_debug() message added in kfd_check_devices().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797143530.gi=
t.praneeth.vallem@amd.com?part=3D1
