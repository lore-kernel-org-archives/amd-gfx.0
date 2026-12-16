Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19949606A33F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 07:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuIOBnRM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0508112475;
	Wed, 16 Dec 2026 07:35:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDF5C11247A;
 Wed, 16 Dec 2026 07:35:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 33BEA61F4F;
 Wed, 16 Dec 2026 07:35:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08E81F00936;
 Wed, 16 Dec 2026 07:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406537;
 bh=SUWSP7mnjP3QOo3T5flfsoglISlb8QtOfficNV0XaxA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KuIOBnRMVFr7h54+cM72OVWet0IaKqWhdDnajx4ch4Baf82Da1nohQNviDhDB5JoQ
 0RE6D+V8CAOUN5oIxuxtyyzlzkKLLHrhfQ/Ff77cPc4ImHgnNlB3uXwl63lTogilcH
 /Y/EfhttHWc2dFyYI+rQvP7wpDzvr7Sez716+D0e+0IpsJa47ET8qSqqym/MMS07y0
 Yzj/j5++T7xOS4jFeRLmMGSeNWJ4iAY9NZnm1MWLevxVvnzjUTdh0+gdUHaL0Q56eO
 D2FREDBCfErymUwg4HGTJ1P7gxB4hKhz21dULR2tS1C1S63nttJUko/W31KoMfUUvh
 N7m64SEZ6NK8A==
Message-ID: <sashiko-outbox-272389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] drm/amd/display: Test connector init with FRL
 status polling pending
To: =?utf-8?b?RXJlbiDDlnplbg==?= <erenozen@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-frl-polling-wq-teardown-v3-3-b874cd1bc668@protonmail.com>
References: <20261216-frl-polling-wq-teardown-v3-0-b874cd1bc668@protonmail.com>
 <20261216-frl-polling-wq-teardown-v3-3-b874cd1bc668@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:35:37 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: KUnit FRL poll test can leave dangling
  timer_list
- [Low] drm/amd/display: KUnit queues FRL work with uninitialized dm
  state
--

commit 04892ad6e654ab124e86a4cb54a358ade44a7abb
Author: Eren =C3=96zen <erenozen@protonmail.com>

drm/amd/display: Test connector init with FRL status polling pending

This commit adds a KUnit test verifying that
amdgpu_dm_connector_init_helper() leaves a pending FRL status polling
delayed work and its polling delay untouched when initializing a
DisplayPort MST connector.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connec=
tor_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connecto=
r_test.c
> index 5b0f41d0d5e3d..ac589186b6530 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_tes=
t.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_tes=
t.c
> @@ -9849,6 +9849,39 @@ static void dm_test_init_helper_hpd_debounce_disab=
led(struct kunit *test)
[ ... ]
> +static void dm_test_init_helper_keeps_pending_frl_poll(struct kunit *tes=
t)
> +{
> +	struct dm_test_init_helper_ctx *ctx =3D
> +		dm_test_init_helper_ctx_alloc(test, DRM_MODE_CONNECTOR_DisplayPort);
> +	struct delayed_work *dwork =3D &ctx->dm->hdmi_frl_status_polling_work;
> +
> +	INIT_DELAYED_WORK(dwork, hdmi_frl_status_polling_work);
> +	ctx->dm->hdmi_frl_status_polling_delay_ms =3D 100000;
> +	ctx->aconnector->mst_root =3D ctx->aconnector;
> +
> +	/* Long delay: the work must stay pending and never run in this test. */
> +	KUNIT_ASSERT_TRUE(test, queue_delayed_work(system_percpu_wq, dwork,
> +						   msecs_to_jiffies(100000)));

[Severity: Low]
Can queuing the real hdmi_frl_status_polling_work callback crash a kworker
if the test is stalled long enough for the timer to fire?

dm_test_init_helper_ctx_alloc() leaves dm->dc_lock uninitialized and
dm->dc NULL.  If a VM pause or scheduling stall delays cancellation past
100 seconds, hdmi_frl_status_polling_work() locks the uninitialized mutex
and hits a NULL pointer dereference on dm->dc.

Using a local no-op callback avoids touching uninitialized dm state.

> +
> +	amdgpu_dm_connector_init_helper(ctx->dm, ctx->aconnector,
> +					DRM_MODE_CONNECTOR_DisplayPort, ctx->link, 0);
> +
> +	KUNIT_EXPECT_TRUE(test, delayed_work_pending(dwork));
> +	KUNIT_EXPECT_TRUE(test, timer_pending(&dwork->timer));
> +	KUNIT_EXPECT_EQ(test, ctx->dm->hdmi_frl_status_polling_delay_ms, 100000=
);
> +
> +	KUNIT_EXPECT_TRUE(test, cancel_delayed_work_sync(dwork));
> +}

[Severity: Medium]
Can this leave a dangling timer_list in the live timer wheel when the
regression under test actually occurs?

dwork lives inside KUnit-managed ctx->adev.  With
CONFIG_DEBUG_OBJECTS_TIMERS disabled, a re-initialization via
INIT_DELAYED_WORK() clears timer->entry.pprev in do_init_timer() without
detaching the timer from timer_base.

cancel_delayed_work_sync() -> try_to_grab_pending() -> timer_delete() then
sees timer_pending() is false and skips detaching it, so KUnit frees
ctx->adev while timer_base still points to dwork->timer, causing
timer-wheel corruption and a softirq use-after-free.

The same leak happens if amdgpu_dm_connector_init_helper() aborts before
the inline cancel_delayed_work_sync(), since cancellation is not
registered with kunit_add_action_or_reset().

Checking that a sentinel callback in dwork->work.func and
hdmi_frl_status_polling_delay_ms remain unchanged without arming a live
timer avoids risking timer-wheel corruption on failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-frl-pollin=
g-wq-teardown-v3-0-b874cd1bc668@protonmail.com?part=3D3
