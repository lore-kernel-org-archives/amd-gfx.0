Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2822B606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 16:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kc9Cxohj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFC21112355;
	Wed,  2 Dec 2026 16:09:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02FEE112355
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 16:09:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9BDBB419F1;
 Wed,  2 Dec 2026 16:09:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6D21F000C1;
 Wed,  2 Dec 2026 16:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796227757;
 bh=efFBA1qf1Ke+hfefuDey3mAEJ15fAsfqrqPsczOpVtA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kc9CxohjMwWpiOLrcyVqw/UFUbIuleWcGRExGnESDOHWBIUOarQX95oicIbKEm85u
 mHuFVXvw+45uXpA79DKgKBHlN1PhRzs40RjKkeu33zkTtLTNyXefh6Y/4VfMI0Vs4m
 ThswSOyRwPZ0uCAA/OUrocHMqIq/m/28chMyS99S+85WoGxOc7fjzJk5SUN1wb1P16
 Wdo6TEzhXTOyNVH3o7/8qU701MqU6dfsw+S9SYd5ZyrKwUMfPgDA1UREEPcE2j2PB9
 7KeG2FV0LU7FRcDGhSO4/IsLdlLoQXAJmneXmSRIS/S7z3f4NMNnQ2OTFDXGXHLdm6
 zebLtuicZMxkQ==
Message-ID: <sashiko-outbox-246196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/11] drm/amdgpu/userq: enable support for creating gangs
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261202155137.1102730-10-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
 <20261202155137.1102730-10-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:09:15 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amdgpu/userq: lock inversion in amdgpu_userq_create_gang()
- [High] drm/amdgpu/userq: race with GPU reset in amdgpu_userq_destroy()
  gang cleanup
--

commit 486a3969869006b255cd94bce57543c91555d429
Author: Alex Deucher <alexander.deucher@amd.com>

drm/amdgpu/userq: enable support for creating gangs

This commit adds the AMDGPU_USERQ_OP_CREATE_GANG ioctl operation to pair a
leader and follower usermode queue into a gang, and cleans up the gang
links when a queue is destroyed.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 0785759967144..6135a5c110ef4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -566,6 +566,7 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr,=
 struct amdgpu_usermode_que
>  {
>  	struct amdgpu_device *adev =3D uq_mgr->adev;
>  	const struct amdgpu_userq_funcs *uq_funcs =3D adev->userq_funcs[queue->=
queue_type];
> +	struct amdgpu_usermode_queue *other_gang_queue;
>  	int r =3D 0;
> =20
>  	trace_amdgpu_userq_destroy_start(queue);
> @@ -585,6 +586,17 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr=
, struct amdgpu_usermode_que
>  	debugfs_remove_recursive(queue->debugfs_queue);
>  #endif
>  	r =3D amdgpu_userq_unmap_helper(queue);
> +	/* clean up gangs */
> +	if (queue->gang_leader) {
> +		other_gang_queue =3D queue->gang_leader;
> +		other_gang_queue->gang_follower =3D NULL;
> +		queue->gang_leader =3D NULL;
> +	}
> +	if (queue->gang_follower) {
> +		other_gang_queue =3D queue->gang_follower;
> +		other_gang_queue->gang_leader =3D NULL;
> +		queue->gang_follower =3D NULL;
> +	}
>  	atomic_dec(&uq_mgr->userq_count[queue->queue_type]);
>  	amdgpu_userq_fence_driver_free(queue);
>  	queue->fence_drv =3D NULL;

[Severity: High]
Can amdgpu_userq_post_reset() access a follower queue while or after
amdgpu_userq_destroy() frees it?

amdgpu_userq_pre_reset() and amdgpu_userq_post_reset() walk
adev->userq_doorbell_xa under down_write(&adev->reset_domain->sem) without
taking uq_mgr->userq_mutex.  In amdgpu_userq_destroy(),
amdgpu_userq_detach_doorbell() and amdgpu_userq_unmap_helper() each take
and release down_read(&adev->reset_domain->sem) before gang_follower is
cleared here, and kfree(queue) runs without reset_domain->sem:

CPU0                                  CPU1
amdgpu_userq_destroy(follower)
  amdgpu_userq_detach_doorbell()
  amdgpu_userq_unmap_helper()
    /* releases reset_domain->sem */
                                      amdgpu_userq_post_reset()
                                        /* holds reset_domain->sem */
                                        amdgpu_userq_set_gang_helper(leader)
                                          follower =3D leader->gang_follower
  leader->gang_follower =3D NULL
  mutex_unlock(&uq_mgr->userq_mutex)
  uq_funcs->mqd_destroy(follower)
  kfree(follower)
                                          follower->state
                                          userq_funcs->set_gang(leader,
                                            follower)  <-- use-after-free

Even if the reset runs earlier, between amdgpu_userq_detach_doorbell() and
amdgpu_userq_unmap_helper(), follower has already been erased from
userq_doorbell_xa while follower->state is still AMDGPU_USERQ_STATE_MAPPED,
so amdgpu_userq_post_reset() skips remapping follower after the reset but
still calls set_gang(leader, follower) on it.

> @@ -838,6 +850,106 @@ amdgpu_userq_create(struct drm_file *filp, union dr=
m_amdgpu_userq *args)
>  	return r;
>  }
> =20
> +static int
> +amdgpu_userq_create_gang(struct drm_file *filp, union drm_amdgpu_userq *=
args)
> +{
> +	struct amdgpu_usermode_queue *leader_queue, *follower_queue;
> +	struct amdgpu_fpriv *fpriv =3D filp->driver_priv;
> +	struct amdgpu_userq_mgr *uq_mgr =3D &fpriv->userq_mgr;
> +	const struct amdgpu_userq_funcs *userq_funcs;
> +	struct amdgpu_device *adev =3D uq_mgr->adev;
> +	int leader_queue_id =3D args->in_cg.leader_queue_id;
> +	int follower_queue_id =3D args->in_cg.follower_queue_id;
> +	int r;
> +
> +	/* The reset changes the queue state and the MES is unusable meanwhile =
*/
> +	guard(rwsem_read)(&adev->reset_domain->sem);
> +
> +	mutex_lock(&uq_mgr->userq_mutex);
> +	leader_queue =3D amdgpu_userq_get(uq_mgr, leader_queue_id);
> +	follower_queue =3D amdgpu_userq_get(uq_mgr, follower_queue_id);

[ ... ]

> +out:
> +	mutex_unlock(&uq_mgr->userq_mutex);
> +	amdgpu_userq_put(leader_queue);
> +	amdgpu_userq_put(follower_queue);
> +
> +	return r;
> +}

[Severity: High]
Does taking adev->reset_domain->sem before uq_mgr->userq_mutex invert the
lock hierarchy?

All other userq paths and amdgpu_lockdep_init() take uq_mgr->userq_mutex
outer to adev->reset_domain->sem (which is acquired inside
amdgpu_userq_map_helper(), amdgpu_userq_unmap_helper(), and
amdgpu_userq_detach_doorbell()):

CPU0                              CPU1
----                              ----
lock(&uq_mgr->userq_mutex)
                                  down_read(&adev->reset_domain->sem)
down_read(&adev->reset_domain->sem)
                                  lock(&uq_mgr->userq_mutex)

 *** DEADLOCK ***

CPU0: amdgpu_userq_destroy() -> amdgpu_userq_unmap_helper()
CPU1: amdgpu_userq_create_gang()

When a GPU reset writer is queued on adev->reset_domain->sem, CPU0's
down_read() blocks behind it while CPU1 blocks on uq_mgr->userq_mutex.

In addition, because guard(rwsem_read)(&adev->reset_domain->sem) is scoped
to the whole function, amdgpu_userq_put() at out: runs with
reset_domain->sem still read-locked.  If a concurrent AMDGPU_USERQ_OP_FREE
drops its reference first, amdgpu_userq_put() here enters
amdgpu_userq_destroy() under reset_domain->sem, where
cancel_delayed_work_sync(&queue->hang_detect_work) and the inner
down_read(&adev->reset_domain->sem) calls can also deadlock against a reset.

Acquiring reset_domain->sem only around userq_funcs->set_gang() (or inside
amdgpu_userq_set_gang_helper() while holding uq_mgr->userq_mutex) would
preserve the lock order and release the semaphore before amdgpu_userq_put().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202155137.1102=
730-1-alexander.deucher@amd.com?part=3D10
