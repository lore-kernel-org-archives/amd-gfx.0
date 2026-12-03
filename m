Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59161606A33E
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 09:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccwQoZ78
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAF1510E519;
	Thu,  3 Dec 2026 09:20:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E66411217D;
 Thu,  3 Dec 2026 09:20:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 586684246D;
 Thu,  3 Dec 2026 09:20:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2651F00893;
 Thu,  3 Dec 2026 09:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796289615;
 bh=M68ySQ/KutVvrC5dQyYrCNbRp6ZfSgEZV2lyErL/QSo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ccwQoZ78solvlai5NGjsHBB6fv2KDPZ68RhMYxz34Zwh1lSsFG1LodfZdTtlfstud
 lWBqLJDJM7pBT6qWfhpNna0mFkNFvO3Wr2FiKTYIShaXHR5SypFXyBqgDhXEgekcXD
 qX34XwH/mul0XOEGyN+xPyWyXQLMKR3D7GAHRbaBePuXyVjlLAE0jJjB3vCElTJWtJ
 dq87JLx7huwj9BNlVcferUY+bzLEne4Tk9pVXhORmug+n97Boyo0pBxJCGXfYgbw50
 A+8BT3f8cc+EPKV2CFz5lLss6U7KXW9RmTv3wAZr38oZ4xBvFCKPtmwQe/mT+AQyRY
 V2W2S39xAGcgQ==
Message-ID: <sashiko-outbox-247449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdkfd: mark destroyed events invalid for RCU
 readers
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261203085236.2391950-1-shunsheng1218@gmail.com>
References: <4311f8c2-0802-4fdb-a3b0-de9925c90b16@amd.com>
 <20261203085236.2391950-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:20:14 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] drm/amdkfd: free_waiters() calls set_event() on invalidated
  events
- [Medium] drm/amdkfd: partial-ID GPU interrupts dropped during
  destroy_event()
--

commit a35b8fa0ca0c58eca5948cf11a511bbe10bfbfe5
Author: Yaohan Li <shunsheng1218@gmail.com>

drm/amdkfd: mark destroyed events invalid for RCU readers

This commit adds KFD_EVENT_TYPE_INVALID, sets ev->type to it under
ev->lock in destroy_event(), and re-checks ev->type under ev->lock across
the RCU event signaling paths so torn-down events are ignored during the
RCU grace period.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/am=
d/amdkfd/kfd_events.c
> index 6e32a892d56f0..a0a24db5c526b 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> @@ -220,16 +220,19 @@ int kfd_event_init_process(struct kfd_process *p)
>  static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
>  {
>  	struct kfd_event_waiter *waiter;
> +	int type;
> =20
>  	/* Wake up pending waiters. They will return failure */
>  	spin_lock(&ev->lock);
> +	type =3D ev->type;
> +	WRITE_ONCE(ev->type, KFD_EVENT_TYPE_INVALID);
>  	list_for_each_entry(waiter, &ev->wq.head, wait.entry)
>  		WRITE_ONCE(waiter->event, NULL);
>  	wake_up_all(&ev->wq);
>  	spin_unlock(&ev->lock);
> =20
> -	if (ev->type =3D=3D KFD_EVENT_TYPE_SIGNAL ||
> -	    ev->type =3D=3D KFD_EVENT_TYPE_DEBUG)
> +	if (type =3D=3D KFD_EVENT_TYPE_SIGNAL ||
> +	    type =3D=3D KFD_EVENT_TYPE_DEBUG)
>  		p->signal_event_count--;
> =20
>  	idr_remove(&p->event_idr, ev->event_id);

[Severity: Critical]
Can free_waiters() still call set_event() on a KFD_EVENT_TYPE_INVALID
event and hit the same freed-waiter use-after-free?

destroy_event() relies on ev->type =3D=3D KFD_EVENT_TYPE_INVALID to keep
callers out of set_event() because already-runnable waiters stay linked on
ev->wq.head after wake_up_all(), skip remove_wait_queue() when they see
waiter->event =3D=3D NULL, and are freed.  free_waiters() is the one remain=
ing
set_event() caller that does not check ev->type:

drivers/gpu/drm/amd/amdkfd/kfd_events.c:free_waiters() {
    ...
		if (undo_auto_reset && waiters[i].activated &&
		    waiters[i].event && waiters[i].event->auto_reset)
			set_event(waiters[i].event);
    ...
}

Suppose thread A calls AMDKFD_IOC_WAIT_EVENTS with wait_for_all on an
already-signaled auto-reset event ev1 and an unsignaled ev2.
init_event_waiter() sets waiterA[0].event =3D ev1 and activated =3D true,
auto-resets ev1->signaled, skips adding waiterA[0] to ev1->wq, and thread
A sleeps on ev2.  Thread B then queues waiterB on ev1->wq and drops
p->event_mutex while still runnable:

Thread A                Thread B            Thread C
                                            destroy_event(ev1)
                                              ev1->type =3D KFD_EVENT_TYPE_=
INVALID
                                              waiterB.event =3D NULL
                                              wake_up_all(&ev1->wq)
                                              kfree_rcu(ev1, rcu)
                        free_waiters()
                          kfree(waiterB)
signal -> -ERESTARTSYS
free_waiters(..., true)
  set_event(ev1)  <-- use-after-free on waiterB

Because waiterA[0] was never on ev1->wq.head, destroy_event() leaves
waiterA[0].event pointing to ev1.  If thread A receives a non-fatal signal
before RCU frees ev1, free_waiters() calls set_event(ev1), which writes
waiterB->activated =3D true and invokes wake_up_all(&ev1->wq) on the freed
slab memory of waiterB.

Unlinking remaining entries from ev->wq.head under ev->lock after
wake_up_all() in destroy_event(), and checking ev->type !=3D
KFD_EVENT_TYPE_INVALID in free_waiters() before calling set_event(), would
close this path.

[ ... ]

> @@ -671,12 +678,15 @@ static void acknowledge_signal(struct kfd_process *=
p, struct kfd_event *ev)
>  static void set_event_from_interrupt(struct kfd_process *p,
>  					struct kfd_event *ev)
>  {
> -	if (ev && event_can_be_gpu_signaled(ev)) {
> +	if (!ev)
> +		return;
> +
> +	spin_lock(&ev->lock);
> +	if (event_can_be_gpu_signaled(ev)) {
>  		acknowledge_signal(p, ev);
> -		spin_lock(&ev->lock);
>  		set_event(ev);
> -		spin_unlock(&ev->lock);
>  	}
> +	spin_unlock(&ev->lock);
>  }

[Severity: Medium]
Can skipping acknowledge_signal() on a KFD_EVENT_TYPE_INVALID event cause
partial-ID GPU interrupts for aliased live events to be dropped?

On CIK, cik_event_interrupt_wq() passes an 8-bit partial ID to
kfd_signal_event_interrupt(), so up to 16 signal event IDs (step 256)
alias.  In destroy_event(), ev->type is set to KFD_EVENT_TYPE_INVALID and
ev->lock is released before idr_remove(&p->event_idr, ev->event_id),
without clearing p->signal_page[ev->event_id].

If aliased events 5 and 261 are both signaled by the GPU while
destroy_event(ev5) is between spin_unlock(&ev5->lock) and idr_remove():

CPU0 (process)                    CPU1 (interrupt_wq)
destroy_event(ev5)
  ev5->type =3D KFD_EVENT_TYPE_INVALID
  spin_unlock(&ev5->lock)
                                  kfd_signal_event_interrupt(..., 5, 8)
                                    lookup_signaled_event_by_partial_id()
                                      -> ev5 (slot 5 still signaled)
                                    set_event_from_interrupt(p, ev5)
                                      -> ignores invalid, leaves slot 5
                                  kfd_signal_event_interrupt(..., 5, 8)
                                    lookup_signaled_event_by_partial_id()
                                      -> ev5 again  <-- ev261 dropped
idr_remove(&p->event_idr, 5)

Previously, set_event_from_interrupt() still called acknowledge_signal()
and cleared slot 5, so the second interrupt advanced to event 261.  Now
both interrupts match ev5, kfd_signal_event_interrupt() skips the
exhaustive scan, and waiters on event 261 are never woken.

Removing the event from p->event_idr before invalidating ev->type (or
skipping KFD_EVENT_TYPE_INVALID in lookup_signaled_event_by_partial_id())
and falling back to the exhaustive scan when set_event_from_interrupt()
ignores an invalid event would avoid dropping aliased interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203085236.2391=
950-1-shunsheng1218@gmail.com?part=3D1
