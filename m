Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C42E606A684
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 07:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBX/8p5k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53B0410E34E;
	Wed, 30 Dec 2026 07:03:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0472910E2A7;
 Wed, 30 Dec 2026 07:03:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D16F04191E;
 Wed, 30 Dec 2026 07:03:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973CE1F000DA;
 Wed, 30 Dec 2026 07:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798614208;
 bh=IKM/DtnfLECQWSnLYXaW0ZzlLpeKFzFWqeVlw6fRTbs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jBX/8p5kC6HVS9+palkU8j/I3wMraw6kxKY2JDU30HF9dXZlc67At70DiYbbtaKCy
 B5losSY3l2RwNGyyPdgzuShf4IAdn0scWJJY3FhcD/Q8/U7zeojzUbIQPxhXcWXhMd
 J09sYB1rfrE07GV+fXC0UGnXzbGCyGBXfHrXb6BrYSml/dfgbW7frBty4cRTv9qWow
 lGBPirnAJGll7txRUHqFxoaJxIN5Zk1jJu3Bs1XnB2MQFT17Gco/BHEQ23RH7XyWkb
 t45n3d+rthPKMW84ecv3Na1KOwvxCdlablzznRBbjTd4QJ4EhltRrt7GMNLUT6qVNX
 bj1cq9pxOwQFQ==
Message-ID: <sashiko-outbox-292406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: fix race freeing process_info on VM destroy
To: "Ziheng Wei" <zihengw03@163.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230065329.2567307-1-zihengw03@163.com>
References: <20261230065329.2567307-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 07:03:28 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdkfd: UAF of process_info->lock in
  amdgpu_amdkfd_gpuvm_destroy_cb()
--

commit 5ab35fbee61ea9ef9fe7f1257364ad87d216c54f
Author: Ziheng Wei <zihengw03@163.com>

drm/amdkfd: fix race freeing process_info on VM destroy

This commit captures whether process_info->n_vms reached zero in a local
variable while holding process_info->lock in
amdgpu_amdkfd_gpuvm_destroy_cb(), instead of re-reading n_vms after
unlocking.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index 694ef0722ae67..ac5e8f0263360 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1619,20 +1619,21 @@ void amdgpu_amdkfd_gpuvm_destroy_cb(struct amdgpu=
_device *adev,
>  				    struct amdgpu_vm *vm)
>  {
>  	struct amdkfd_process_info *process_info =3D vm->process_info;
> +	bool last_vm;
> =20
>  	if (!process_info)
>  		return;
> =20
>  	/* Update process info */
>  	mutex_lock(&process_info->lock);
> -	process_info->n_vms--;
> +	last_vm =3D (--process_info->n_vms =3D=3D 0);
>  	list_del(&vm->vm_list_node);
>  	mutex_unlock(&process_info->lock);
> =20
>  	vm->process_info =3D NULL;
> =20
>  	/* Release per-process resources when last compute VM is destroyed */
> -	if (!process_info->n_vms) {
> +	if (last_vm) {
>  		WARN_ON(!list_empty(&process_info->kfd_bo_list));
>  		WARN_ON(!list_empty(&process_info->userptr_valid_list));
>  		WARN_ON(!list_empty(&process_info->userptr_inval_list));

[Severity: High]
Can this still use-after-free process_info->lock while another thread is
inside mutex_unlock()?

Unlike spinlocks and refcounts, mutex_unlock() requires the mutex to stay
alive until it returns.  When two compute VMs sharing an amdkfd_process_info
are destroyed concurrently on separate render fds, CPU1 can free process_in=
fo
while CPU0 is still in __mutex_unlock_slowpath():

CPU0                                CPU1
amdgpu_amdkfd_gpuvm_destroy_cb()
  mutex_lock(&process_info->lock)
  n_vms: 2 -> 1 (last_vm =3D false)
                                    amdgpu_amdkfd_gpuvm_destroy_cb()
                                      mutex_lock(&process_info->lock)
                                        __mutex_add_waiter()
                                        (sets MUTEX_FLAG_WAITERS)
  mutex_unlock(&process_info->lock)
    __mutex_unlock_slowpath()
      clears lock->owner
                                        __mutex_trylock() succeeds
                                      n_vms: 1 -> 0 (last_vm =3D true)
                                      mutex_unlock(&process_info->lock)
                                      mutex_destroy(&process_info->lock)
                                      kfree(process_info)
      raw_spin_lock(&lock->wait_lock)  <-- use-after-free

CPU0 then touches lock->wait_lock and the waiter list in the freed
process_info, which can corrupt slab memory, hang on the spinlock, or panic
the kernel.

Using a refcount_t or kref for process_info that is dropped after
mutex_unlock() returns would keep the mutex alive until every unlocker has
finished.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230065329.2567=
307-1-zihengw03@163.com?part=3D1
