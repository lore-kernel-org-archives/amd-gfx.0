Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30273606A690
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vx/VJgFs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB38D10F078;
	Mon, 28 Dec 2026 17:30:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBB1310F078;
 Mon, 28 Dec 2026 17:30:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 772AC4363B;
 Mon, 28 Dec 2026 17:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228971F000D9;
 Mon, 28 Dec 2026 17:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479017;
 bh=Q/AduhG5xLeayWfH8zN+5VNjVk265HRUkfofNCj8Ycw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Vx/VJgFsjGZ9JVVWNQgDeYmZvIqEvbAg+V8jUd4vKhxz3Um0C+ArfmUeHVdqgtETT
 uIahAwgowaTcYQ2Wrcj7zrYZ9Askk5YULagr/Q/SBa/5ktyHmEBtwcZ4gCu7FR+Nwx
 DjiX5qhXf24rfFhDnC0xWdF6X+kYkmF9YPER9EK2RqUgsTfdH2yuuGb3oMb6Uvi3JR
 Ll4awHhygFcSXYbL1B+/kSAbUqQz0b5TuVru6ZzMImvxiE9rI4PxwX4QXB1U4F6Gb/
 7ZFjdSBbEmRZ/EWg7QwONZpeNn19jzBKbKPfRv5mNF2HFyORMpLZM1mAOC5sS65G8a
 4+p7ZhjL0dVkg==
Message-ID: <sashiko-outbox-290670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 02/13] drm: add backlight class compatibility for
 connector LUMINANCE
To: "Mario Limonciello" <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-2-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-2-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:30:16 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] drm: direct bd->ops_lock use and TOCTOU in
  luminance_bl_notify_work()
- [Medium] drm: unhandled bl_power and fbdev blanking in
  luminance_bl_update_status()
- [Medium] drm: stale pending_val reverts atomic luminance in
  backlight_register()
- [Medium] drm: notify_work and bl_work error path race with sysfs
  brightness writes
- [Medium] drm: blocking atomic commit under modeset locks in
  luminance_bl_work()
- [Medium] drm: unconditional notify_work causes extra wakeups and
  uevents
- [Medium] drm: luminance backlight work runs on non-freezable wq across
  suspend/resume
- [Low] drm: mix of goto unwinding and guard helpers in
  luminance_bl_work()
- [Low] drm/tests: missing KUnit cleanup on assert failures in luminance
  backlight test
--

commit 58b7692a5c9a8c25e94a0dd10f6410787cdb11dd
Author: Mario Limonciello <superm1@kernel.org>

drm: add backlight class compatibility for connector LUMINANCE

This commit adds a generic /sys/class/backlight compatibility layer backed =
by
the DRM connector LUMINANCE property, along with KUnit tests for registrati=
on,
sync, suppression, and unregistration.

> diff --git a/drivers/gpu/drm/drm_luminance_backlight.c b/drivers/gpu/drm/=
drm_luminance_backlight.c
> new file mode 100644
> index 0000000000000..410aad6f61365
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_luminance_backlight.c

[ ... ]

> +retry:
> +	conn_state =3D drm_atomic_get_connector_state(state, connector);
> +	if (IS_ERR(conn_state)) {
> +		ret =3D PTR_ERR(conn_state);
> +		goto out;
> +	}
> +
> +	scoped_guard(spinlock, &bl->lock) {
> +		target =3D bl->pending_val;
> +		have_target =3D true;
> +	}

[Severity: Low]
This isn't a bug, but drm_connector_luminance_bl_work() mixes goto-based
unwinding (out, out_exit, retry) with scoped_guard() here and guard() in the
error path below.  Using plain spin_lock()/spin_unlock() would follow the
cleanup.h convention of not mixing goto and scope-based guards in a new
function.

> +
> +	if (conn_state->luminance =3D=3D target) {
> +		ret =3D 0;
> +		goto out;
> +	}
> +
> +	conn_state->luminance =3D target;
> +	ret =3D drm_atomic_commit(state);
> +out:
> +	if (ret =3D=3D -EDEADLK) {
> +		drm_atomic_commit_clear(state);
> +		drm_modeset_backoff(&ctx);
> +		goto retry;
> +	}
> +
> +	drm_atomic_commit_put(state);
> +	drm_modeset_drop_locks(&ctx);
> +	drm_modeset_acquire_fini(&ctx);

[Severity: Medium]
Will calling blocking drm_atomic_commit() while holding connection_mutex and
crtc->mutex stall concurrent compositor page flips during brightness change=
s?

drm_atomic_get_connector_state() locks connection_mutex and, when the
connector is bound to a CRTC, locks crtc->mutex and adds that CRTC to the
commit.  Because drm_atomic_commit() runs synchronously, commit_tail() waits
on prior flip dependencies, hardware luminance I/O, and the next vblank
before drm_modeset_drop_locks() runs, blocking compositor flips and dropping
frames during slider drags or fades.

Using drm_atomic_nonblocking_commit() would drop the modeset locks right
after state swap.  Also, scheduling this blocking commit via schedule_work()
places long-running work on system_percpu_wq instead of system_long_wq or
system_dfl_long_wq.

> +out_exit:
> +	drm_dev_exit(idx);
> +
> +	if (ret) {
> +		drm_dbg_kms(drm, "[CONNECTOR:%d:%s] failed to commit luminance: %d\n",
> +			    connector->base.id, connector->name, ret);
> +		guard(spinlock)(&bl->lock);
> +		if (have_target && bl->pending_val =3D=3D target)
> +			bl->pending_val =3D READ_ONCE(bl->current_val);
> +		if (bl->dev)
> +			schedule_work(&bl->notify_work);
> +	}
> +}

[Severity: Medium]
Can notify_work clobber a newer sysfs brightness write back to a stale valu=
e?

Neither this error path nor drm_connector_luminance_bl_notify_work() checks
whether bl->pending_val holds a newer uncommitted request:

CPU0                              CPU1
brightness_store(80)
  bd->props.brightness =3D 80
  bl->pending_val =3D 80
  schedule_work(&bl->work)
                                  bl_work(50) fails
                                    pending_val !=3D 50 (kept at 80)
                                    schedule_work(&bl->notify_work)
                                  notify_work()
                                    backlight_force_update()
                                      bd->props.brightness =3D 50  <-- stale

The same overwrite happens on a successful commit of 50 if notify_work runs
after CPU0 writes 80 but before the second bl_work commits 80.  If
update_status() then runs before that second bl_work, it reads the clobbered
bd->props.brightness and permanently loses the 80 request.

> +
> +static void drm_connector_luminance_bl_notify_work(struct work_struct *w=
ork)
> +{
> +	struct drm_connector_luminance_backlight *bl =3D
> +		container_of(work, struct drm_connector_luminance_backlight, notify_wo=
rk);
> +	struct backlight_device *bd;
> +	unsigned int brightness;
> +
> +	scoped_guard(spinlock, &bl->lock)
> +		bd =3D bl->dev;
> +	if (!bd)
> +		return;
> +
> +	/*
> +	 * bd stays registered until drm_connector_luminance_backlight_unregist=
er()
> +	 * completes cancel_work_sync(&bl->notify_work).
> +	 */
> +	scoped_guard(mutex, &bd->ops_lock) {
> +		brightness =3D drm_connector_luminance_bl_get_brightness(bd);
> +		if (bd->props.brightness =3D=3D brightness)
> +			return;
> +	}
> +
> +	backlight_force_update(bd, BACKLIGHT_UPDATE_SYSFS);
> +}

[Severity: Medium]
Should drm_connector_luminance_bl_notify_work() be locking bd->ops_lock
directly?

include/linux/backlight.h documents ops_lock as an internal backlight core
lock that drivers must not use.  Dropping ops_lock before calling
backlight_force_update() also leaves a race where a concurrent
backlight_device_set_brightness() updates bd->props.brightness in between,
and backlight_force_update() then overwrites it with the stale value from
get_brightness() and emits a spurious uevent.

Passing BACKLIGHT_UPDATE_SYSFS also reports atomic KMS luminance changes as
SOURCE=3Dsysfs in the uevent rather than a non-sysfs update.

> +
> +static int drm_connector_luminance_bl_update_status(struct backlight_dev=
ice *bd)
> +{
> +	struct drm_connector *connector =3D bl_get_data(bd);
> +	struct drm_connector_luminance_backlight *bl =3D
> +		&connector->luminance_backlight;
> +	unsigned int target;
> +
> +	target =3D bl->min + min_t(unsigned int, bd->props.brightness,
> +				 bl->max - bl->min);
> +
> +	guard(spinlock)(&bl->lock);
> +	if (target =3D=3D bl->pending_val && target =3D=3D READ_ONCE(bl->curren=
t_val))
> +		return 0;
> +	bl->pending_val =3D target;
> +	if (bl->dev)
> +		schedule_work(&bl->work);
> +
> +	return 0;
> +}

[Severity: Medium]
Can bl->work run while the DRM device is suspended or resuming?

schedule_work() queues bl->work on the non-freezable system_percpu_wq, and
neither backlight_suspend() nor drm_atomic_helper_suspend() flushes it.
drm_dev_enter() inside bl->work only checks drm->unplugged, so a queued
brightness write can commit across suspend/resume:

CPU0                              CPU1
drm_atomic_helper_resume()
  drm_mode_config_reset()
    atomic_destroy_state(conn)
    connector->state =3D NULL
                                  bl_work()
                                    drm_atomic_get_connector_state()
                                      atomic_duplicate_state()
                                        <-- use-after-free / NULL deref

Running bl->work while suspended can also touch powered-off hardware or
trigger runtime PM warnings in drivers whose atomic_commit_tail() acquires
runtime PM unconditionally (such as tidss or nouveau).  Queueing bl->work on
system_freezable_wq (or flushing it before suspend) would prevent commits
during suspend/resume.

> +
> +static const struct backlight_ops drm_connector_luminance_bl_ops =3D {
> +	.update_status =3D drm_connector_luminance_bl_update_status,
> +	.get_brightness =3D drm_connector_luminance_bl_get_brightness,
> +};

[Severity: Medium]
Can bl_power writes or unrelated fbdev blanking notifications revert a newly
committed atomic LUMINANCE value?

Because drm_connector_luminance_bl_ops omits controls_device,
backlight_notify_blank_all() calls update_status() on any fbdev blank or
unblank, and bl_power_store() also calls update_status().  If either runs
after an atomic commit updates bl->current_val but before notify_work updat=
es
bd->props.brightness, update_status() queues bl->work with the stale
bd->props.brightness and reverts the compositor's LUMINANCE value.

In addition, update_status() ignores bd->props.power and returns 0, so
writing BACKLIGHT_POWER_OFF to sysfs bl_power succeeds and stores 4 in
bd->props.power without affecting panel luminance.

[ ... ]

> +	guard(spinlock)(&bl->lock);
> +	bl->dev =3D bd;
> +	if (bl->pending_val !=3D READ_ONCE(bl->current_val))
> +		schedule_work(&bl->work);
> +	else if (READ_ONCE(bl->current_val) !=3D current_val)
> +		schedule_work(&bl->notify_work);
> +}

[Severity: Medium]
Will this revert any atomic LUMINANCE commit that ran before bl->dev was
assigned?

drm_connector_luminance_backlight_set_range() initializes both pending_val
and current_val to the default value, while
drm_connector_luminance_backlight_notify() only updates current_val.  If an
atomic commit changes LUMINANCE before registration reaches this point,
pending_val still holds the initial value, so pending_val !=3D current_val
triggers bl->work and commits the old default back over the atomic update.

For the same reason, the else-if notify_work branch is unreachable for pure
atomic commits racing with backlight_device_register().  Tracking pending s=
ysfs
writes with a separate flag would distinguish them from atomic updates.

[ ... ]

> +void drm_connector_luminance_backlight_notify(struct drm_connector *conn=
ector,
> +					      unsigned int luminance)
> +{
> +	struct drm_connector_luminance_backlight *bl =3D
> +		&connector->luminance_backlight;
> +
> +	WRITE_ONCE(bl->current_val, luminance);
> +
> +	guard(spinlock)(&bl->lock);
> +	if (bl->dev)
> +		schedule_work(&bl->notify_work);
> +}
> +EXPORT_SYMBOL(drm_connector_luminance_backlight_notify);

[Severity: Medium]
Does scheduling notify_work unconditionally here defeat the goal of avoiding
duplicate uevents and add unnecessary wakeups?

drm_atomic_helper_swap_state() calls this function even for commits started
by bl->work.  Because luminance is not compared against bl->pending_val,
every sysfs brightness write wakes a second kworker that takes bl->lock and
bd->ops_lock only to exit early.

When a second sysfs write B arrives while commit A is still waiting on
vblank, notify_work sees bd->props.brightness (B) !=3D current_val (A), cal=
ls
backlight_force_update() to revert to A with a spurious uevent, and then
calls backlight_force_update() again after commit B, producing 3 uevents per
overlapping write.

> diff --git a/drivers/gpu/drm/tests/drm_connector_test.c b/drivers/gpu/drm=
/tests/drm_connector_test.c
> index 21a37ad1dbd3d..f1f13f476a787 100644
> --- a/drivers/gpu/drm/tests/drm_connector_test.c
> +++ b/drivers/gpu/drm/tests/drm_connector_test.c

[ ... ]

> +	ret =3D drm_dev_register(&priv->drm, 0);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	bd =3D connector->luminance_backlight.dev;
> +	KUNIT_ASSERT_NOT_NULL(test, bd);

[ ... ]

> +	state =3D drm_atomic_commit_alloc(&priv->drm);
> +	KUNIT_ASSERT_NOT_NULL(test, state);
> +	drm_modeset_acquire_init(&ctx, 0);
> +	state->acquire_ctx =3D &ctx;
> +
> +	conn_state =3D drm_atomic_get_connector_state(state, connector);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, conn_state);
> +	conn_state->luminance =3D 35;
> +
> +	ret =3D drm_atomic_commit(state);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +	drm_atomic_commit_put(state);
> +	drm_modeset_drop_locks(&ctx);
> +	drm_modeset_acquire_fini(&ctx);

[Severity: Low]
Will a KUNIT_ASSERT failure here skip drm_dev_unregister() and leave
connection_mutex held?

drm_dev_register() has no kunit_add_action_or_reset() cleanup, so an early
abort tears down priv->drm while the DRM device and connector are still
registered.  Likewise, if the assertions after
drm_atomic_get_connector_state() or drm_atomic_commit() fail, the test exits
without dropping connection_mutex, finalizing the stack-allocated ctx, or
putting state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D2
