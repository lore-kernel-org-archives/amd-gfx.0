Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A829606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 22:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6fCNp5t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6771112F84;
	Thu, 10 Dec 2026 22:22:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5490112F88
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 22:22:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 240FD60230;
 Thu, 10 Dec 2026 22:22:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE831F0092B;
 Thu, 10 Dec 2026 22:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796941351;
 bh=R670wyUPQgaf/dS5WtUbULkHVCggkOYuZQU4Sjlu89s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=F6fCNp5tiRPJQaJRlX7oGb1ZHSIt3D2fgina8QomOF4h8/+Lt5HjWKewpvXAKTjO2
 PumLRbPBqfJNLfCEPwLDHNfwIcZ7BC+1xSz4Du+pfzSFIL2dVrOs02Rnt2+e1BpGvt
 pSNfJqZjSOD7nx0WtYuX84Hk5D22i5jWOWbnwsh3bgo34mYwDIKtkLwyBgKbVWgQQF
 TfdPpEnBylNARdt/0m+ll1njQyBNFQB3kmNfLK7i6mgDL4ObClDop0O9/7rLCEQnls
 i8o6vagQGuFttxIPIu/5kHy9e2JV3qxxEgwhcnNmr6UHkK9bYxYszRZQP6lXjsknfk
 5712oBP3TRYEA==
Message-ID: <sashiko-outbox-262146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdkfd: don't create a secondary process from a
 stale primary one
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210220525.2799542-2-James.Zhu@amd.com>
References: <20261210220525.2799542-1-James.Zhu@amd.com>
 <20261210220525.2799542-2-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 22:22:31 +0000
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
- [Low] drm/amdkfd: unpaired READ_ONCE(p->mm) with plain p->mm =3D NULL
  write
--

commit efd627491bada589c522e701a50d1c4c56618570
Author: James Zhu <James.Zhu@amd.com>

drm/amdkfd: don't create a secondary process from a stale primary one

This commit rejects AMDKFD_IOC_CREATE_PROCESS with -EBADF when the
primary kfd_process's mm does not match current->mm, preventing a
secondary kfd_process from being created from a /dev/kfd descriptor that
outlived its original address space.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_chardev.c
> index 88012f888014e..05b8db6f67fc4 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -3392,6 +3392,17 @@ static int kfd_ioctl_create_process(struct file *f=
ilep, struct kfd_process *p, v
>  		return -EINVAL;
>  	}
> =20
> +	/*
> +	 * The file outlived the address space it was opened in, for example
> +	 * over an execve(): p->mm is NULL or another mm then. The secondary
> +	 * kfd_process would belong to the current address space, not to the
> +	 * one of the primary kfd_process it replaces.
> +	 */
> +	if (READ_ONCE(p->mm) !=3D current->mm) {
> +		mutex_unlock(&kfd_processes_mutex);
> +		return -EBADF;
> +	}

[Severity: Low]
Should kfd_process_notifier_release_internal() use WRITE_ONCE(p->mm, NULL)
to pair with this READ_ONCE(p->mm)?

kfd_process_table_remove() drops kfd_processes_mutex before
kfd_process_notifier_release_internal() clears p->mm with a plain store, so
the two accesses share no lock.

If a thread group leader keeps /dev/kfd open across execve() while a
clone(CLONE_VM) child still holds a reference to the old mm_struct, the
leader can race with the old mm teardown:

CPU0                            CPU1
                                mmput(old_mm)
                                  ...
                                  kfd_process_notifier_release_internal()
                                    kfd_process_table_remove(p)
                                      mutex_unlock(&kfd_processes_mutex)
kfd_ioctl_create_process()
  mutex_lock(&kfd_processes_mutex)
  READ_ONCE(p->mm)                  p->mm =3D NULL;  <-- data race

This causes a data race on p->mm that KCSAN will flag and allows compiler
store tearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210220525.2799=
542-1-James.Zhu@amd.com?part=3D2
