Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDBA606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Imbz8QTR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1ADD10E057;
	Tue, 15 Dec 2026 18:22:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D751E10E057;
 Tue, 15 Dec 2026 18:22:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9037643AC8;
 Tue, 15 Dec 2026 18:22:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DAD11F00936;
 Tue, 15 Dec 2026 18:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797358936;
 bh=Wy95e0ZfAXAKVXpqImXP84en0IUx26bedDU51EpS3Dg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Imbz8QTRqVeHyoRivI+S05RAOWbeOIrXQ5veJwpv3ENKK/kGhYk7c/ksafjvNj2sL
 9Oz+H5JTvyVkgdpyg5TEJFBJ44lxrvc+Xyi7P2zFwfLCFLidOyOjItGs8cheQ5TfQw
 QQ8Uo1O0Yltg9LH4gJTdXbSlAjiftONayvOaYmPdDvIECCEiLb15J6X/iNZroSIBsh
 D+4++QWSaFbZD5qxzvcAOAW355lv7o/a/rkXM5GgC1jFKhaouQwlM5KsCgUaI/cBBZ
 dQmMdDWSgpb1VjqS0btNh0YOab9MiIKeyvLEIDZYDYfNCp1MFeRnFNcJzK6T6W5PS0
 tRpQTxkX+K9GA==
Message-ID: <sashiko-outbox-271226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/5] drm/amdgpu: don't wait for reservations in the
 devcoredump worker
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-3-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
 <20261215-amdgpu-devcoredump-fixes-v6-3-c26b64697cb3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:22:15 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdgpu: UAF on root PD dma_resv unlock in
  amdgpu_devcoredump_print_ibs()
--

commit ff297bf2e13a21841de96198629bf102b0131690
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: don't wait for reservations in the devcoredump worker

This commit switches the devcoredump worker from blocking drm_exec
reservations to non-blocking trylocks via a new amdgpu_vm_trylock_by_pasid()
helper, avoiding a deadlock with amdgpu_pci_remove().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_vm.c
> index a627a30929903..41cdbaeb1943d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -3106,6 +3106,42 @@ struct amdgpu_vm *amdgpu_vm_lock_by_pasid(struct a=
mdgpu_device *adev,
>  	return vm;
>  }
> =20
> +/**
> + * amdgpu_vm_trylock_by_pasid - look up a VM by PASID and trylock its ro=
ot PD
> + * @adev: amdgpu device pointer
> + * @pasid: PASID of the VM
> + *
> + * Like amdgpu_vm_lock_by_pasid(), but never sleeps, for callers that mu=
st not
> + * wait for a reservation, such as the devcoredump worker, which is flus=
hed
> + * with the device lock held at teardown. The root PD is trylocked under=
 the
> + * PASID lock, and holding its reservation keeps the VM alive without a
> + * reference: amdgpu_driver_postclose_kms() clears the PASID's owner bef=
ore
> + * amdgpu_vm_fini() reserves the root PD to free it. On success the call=
er
> + * must unlock vm->root.bo with dma_resv_unlock().
> + *
> + * Return: the VM on success, ERR_PTR(-ESRCH) if the PASID has no VM, or
> + * ERR_PTR(-EBUSY) if the root PD is contended.
> + */
> +struct amdgpu_vm *amdgpu_vm_trylock_by_pasid(struct amdgpu_device *adev,
> +					     u32 pasid)
> +{
> +	struct amdgpu_vm *vm =3D ERR_PTR(-ESRCH);
> +	struct amdgpu_fpriv *fpriv;
> +	unsigned long irqflags;
> +
> +	amdgpu_pasid_lock(&irqflags);
> +	fpriv =3D amdgpu_pasid_get_fpriv_locked(pasid);
> +	if (fpriv && fpriv->vm.root.bo) {
> +		if (dma_resv_trylock(fpriv->vm.root.bo->tbo.base.resv))
> +			vm =3D &fpriv->vm;
> +		else
> +			vm =3D ERR_PTR(-EBUSY);
> +	}
> +	amdgpu_pasid_unlock(irqflags);
> +
> +	return vm;
> +}

[Severity: High]
Can unlocking root_resv without a reference on vm->root.bo cause a
use-after-free on the root PD BO?

mutex_unlock() clears lock->owner before taking lock->wait_lock in
__mutex_unlock_slowpath(), so holding a dma_resv lock alone cannot keep the
object containing it alive across unlock:

CPU0 (devcoredump worker)         CPU1 (process close)
amdgpu_devcoredump_print_ibs()
  amdgpu_vm_trylock_by_pasid()
                                  amdgpu_driver_postclose_kms()
                                    amdgpu_vm_fini()
                                      amdgpu_bo_reserve(root, true)
                                        [blocks on root_resv]
  dma_resv_unlock(root_resv)
    __mutex_unlock_slowpath()
      clear lock->owner
                                      [acquires root_resv]
                                      amdgpu_vm_pt_free_root()
                                      amdgpu_bo_unreserve(root)
                                      amdgpu_bo_unref(&root)
                                    amdgpu_bo_unref(&pd)
                                      ttm_bo_release()
                                        kvfree(bo)
      raw_spin_lock(&lock->wait_lock)
        <-- use-after-free

Because amdgpu_vm_trylock_by_pasid() does not take an amdgpu_bo_ref() on
vm->root.bo, a concurrent close of the DRM fd can acquire root_resv, drop
the final reference, and synchronously free the BO via ttm_bo_release()
while __mutex_unlock_slowpath() is still accessing lock->wait_lock.

Taking an amdgpu_bo_ref() on vm->root.bo under amdgpu_pasid_lock() and
dropping it only after dma_resv_unlock() returns would keep the root PD
alive through unlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-amdgpu-dev=
coredump-fixes-v6-0-c26b64697cb3@gmail.com?part=3D3
