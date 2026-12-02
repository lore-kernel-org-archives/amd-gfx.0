Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8083606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 16:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrOqqgpf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44D3B11235C;
	Wed,  2 Dec 2026 16:10:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97CE011235C
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 16:10:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80AF440B13;
 Wed,  2 Dec 2026 16:10:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513291F000C1;
 Wed,  2 Dec 2026 16:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796227809;
 bh=KsIq5XctZ3OFUd3BKwb6eTLNo1hajxPBP5g4NB/cRro=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OrOqqgpfQxfBdLMYHxkY7s4oieNFactak6wt7j3Usep+pN1r+J14nropfG0CEIQXe
 dsZMnFELBG+Y40kNzdEvbdqSji4HZ3ytpjJ5cuVX631GWvWeE/JePVCv5YaAxAWAHf
 Kl3snGEFzpiL988lKK+4DTOUsyYGMpv7e50j39EleUoaBBRLZ+Pzko5S5puEAKe72m
 pmlCRacDSdBTs2oFpSvFwfMphcSnCJhAkSWSNmpCHujxp2+pMyNkp1NFvRkjfU/01P
 dvMDyjfPhTMXEIIwjDp8IyMXaAJvov5rowYPUGxoDLa/haWG9sDRrtBHURsyqBhbNW
 CnRAm+nFMlg5g==
Message-ID: <sashiko-outbox-246197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/11] drm/amdgpu/userq: add handling for set_gang
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261202155137.1102730-8-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
 <20261202155137.1102730-8-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:10:08 +0000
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
- [High] drm/amdgpu/userq: missing reset_domain->sem in
  amdgpu_userq_set_gang_helper()
- [Medium] drm/amdgpu/userq: amdgpu_userq_post_reset() gangs unmapped
  queues after reset
--

commit 7c423c2420e3f6275959be31d1678b0bcfe86314
Author: Alex Deucher <alexander.deucher@amd.com>

drm/amdgpu/userq: add handling for set_gang

This commit adds gang leader/follower pointers to struct
amdgpu_usermode_queue and introduces amdgpu_userq_set_gang_helper() to
configure ganged queues during restore, resume, and post-reset paths.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index ed6f3b67e8720..0785759967144 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -303,6 +303,27 @@ static bool amdgpu_userq_buffer_vas_mapped(struct am=
dgpu_usermode_queue *queue)
>  	return true;
>  }
> =20
> +static int amdgpu_userq_set_gang_helper(struct amdgpu_usermode_queue *qu=
eue)
> +{
> +	struct amdgpu_usermode_queue *follower_queue =3D queue->gang_follower;
> +	struct amdgpu_userq_mgr *uq_mgr =3D queue->userq_mgr;
> +	struct amdgpu_device *adev =3D uq_mgr->adev;
> +	const struct amdgpu_userq_funcs *userq_funcs =3D
> +		adev->userq_funcs[queue->queue_type];
> +	int r;
> +
> +	if (follower_queue &&
> +	    (queue->state =3D=3D AMDGPU_USERQ_STATE_MAPPED ||
> +	     queue->state =3D=3D AMDGPU_USERQ_STATE_PREEMPTED) &&
> +	    (follower_queue->state =3D=3D AMDGPU_USERQ_STATE_MAPPED ||
> +	     follower_queue->state =3D=3D AMDGPU_USERQ_STATE_PREEMPTED)) {
> +		r =3D userq_funcs->set_gang(queue, follower_queue);
> +		if (r)
> +			return r;
> +	}
> +	return 0;
> +}
> +
>  static int amdgpu_userq_preempt_helper(struct amdgpu_usermode_queue *que=
ue)
>  {
>  	struct amdgpu_userq_mgr *uq_mgr =3D queue->userq_mgr;
> @@ -968,6 +989,11 @@ amdgpu_userq_restore_all(struct amdgpu_userq_mgr *uq=
_mgr)
>  		if (r)
>  			ret =3D r;
>  	}
> +	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
> +		r =3D amdgpu_userq_set_gang_helper(queue);
> +		if (r)
> +			ret =3D r;
> +	}
>  	mutex_unlock(&uq_mgr->userq_mutex);

[Severity: High]
Can amdgpu_userq_restore_all() and amdgpu_userq_resume() call
amdgpu_userq_set_gang_helper() without holding adev->reset_domain->sem?

Unlike amdgpu_userq_map_helper(), which takes a read lock on
adev->reset_domain->sem per commit e6a8b8588f43 ("drm/amdgpu/userq: wait
for GPU reset before mapping or unmapping queues"), the second loop runs
after that lock has been released:

kworker (restore_work)            kworker (reset_work)
amdgpu_userq_restore_all()
  amdgpu_userq_map_helper()
    down_read(&reset_domain->sem)
    ...
    up_read(&reset_domain->sem)
                                  down_write(&reset_domain->sem)
                                  amdgpu_userq_pre_reset()
                                    queue->state =3D ..._HUNG
                                  ... (ASIC / MES reset)
  amdgpu_userq_set_gang_helper()
    reads queue->state
    userq_funcs->set_gang()       <-- submits to MES during reset

Besides racing on queue->state and submitting SET_GANG_SUBMIT packets while
MES is being reset, writing the MES doorbell triggers the
lockdep_assert_held(&adev->reset_domain->sem) warning in
amdgpu_device_skip_hw_access().

Because amdgpu_userq_post_reset() already holds adev->reset_domain->sem for
write, taking the read lock inside amdgpu_userq_restore_all() and
amdgpu_userq_resume() (or having amdgpu_userq_post_reset() call
userq_funcs->set_gang() directly like it does for userq_funcs->map()) would
avoid a recursive lock on the reset path.

[ ... ]

> @@ -1591,6 +1624,13 @@ int amdgpu_userq_post_reset(struct amdgpu_device *=
adev, bool vram_lost)
>  			queue->state =3D AMDGPU_USERQ_STATE_MAPPED;
>  		}
>  	}
> +	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
> +		r =3D amdgpu_userq_set_gang_helper(queue);
> +		if (r) {
> +			dev_err(adev->dev, "Failed to gang queue %ld\n", queue_id);
> +			ret =3D r;
> +		}
> +	}
> =20
>  	return ret;
>  }

[Severity: Medium]
Does amdgpu_userq_post_reset() attempt to gang queues in MES that were not
remapped after the reset?

In amdgpu_userq_pre_reset(), only queues in AMDGPU_USERQ_STATE_MAPPED are
moved to AMDGPU_USERQ_STATE_HUNG; queues in AMDGPU_USERQ_STATE_PREEMPTED
keep their state even though the ASIC reset wipes MES hardware state.  In
amdgpu_userq_post_reset(), the first loop only remaps queues when
queue->state =3D=3D AMDGPU_USERQ_STATE_HUNG && !vram_lost.

Because the second loop is not gated on !vram_lost and
amdgpu_userq_set_gang_helper() accepts AMDGPU_USERQ_STATE_PREEMPTED,
userq_funcs->set_gang() will be called for gang contexts that were never
re-added to MES after reset (either because vram_lost is true or because
one or both queues were preempted before the reset), causing the MES
command and amdgpu_userq_post_reset() to fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202155137.1102=
730-1-alexander.deucher@amd.com?part=3D8
