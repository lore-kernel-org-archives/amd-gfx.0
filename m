Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D63E606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 26 Dec 2026 17:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOw1eccP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9D7C10E533;
	Sat, 26 Dec 2026 17:19:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E26810E533;
 Sat, 26 Dec 2026 17:19:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E8B6741AB3;
 Sat, 26 Dec 2026 17:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE2F81F000D9;
 Sat, 26 Dec 2026 17:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798305583;
 bh=uWOhKYqFBlEZSfDfSVvkbeOjqHqWpDwNia+C1qbjr4w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SOw1eccP6AXaB5ELJWjq/XRUfLrJp0kuUpVBooz8QDVbDBcAwtMzKBEHZ7pggd4Ih
 oJuIpEeKtCXhF8D56KA6+J0RfI3FUJ6lFL5WOZ0Y2lFjpdLE/gFuk6TTnjdvGH0ZQB
 kmtrOpVvrx3UNomd66MkBmzXOAPexYUNOIrnllXN6vkihg1YZDgb+IYArOyNTvlUsr
 pZE+urjQBxLBvHPi7it2UpMltjYoi91+pdAHa0YzMMBEnPI3ZlhcT5h+ZGEmd/3qoG
 JgLfJ0EtxbpcED2RiXKtFyUcziPYA6BTkzt+jFHo4uA+AVKTM4nOduV6lKtEU/UZiR
 8DgdMWCdyQfew==
Message-ID: <sashiko-outbox-289116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amd/display: Restore flip throttling with VRR
 on DCN
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-amdgpu-vrr-flips-v1-1-7e801f9b0810@gmail.com>
References: <20261226-amdgpu-vrr-flips-v1-0-7e801f9b0810@gmail.com>
 <20261226-amdgpu-vrr-flips-v1-1-7e801f9b0810@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 17:19:43 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amd/display: amdgpu_dm_commit_planes() misses
  last_flip_vblank update
- [Medium] drm/amd/display: dm_crtc_high_irq_handler() updates
  last_flip_vblank too late
- [Medium] drm/amd/display: KUnit test fails
  amdgpu_get_vblank_counter_kms() with -EINVAL
- [Medium] drm/amd/display: undefined amdgpu_get_vblank_counter_kms() in
  modular KUnit
- [Medium] drm/amd/display: unconditional vblank MMIO in
  dm_crtc_high_irq_handler()
--

commit cefb1d096fd5f41f027860821a2de0d3a0b40fc6
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Restore flip throttling with VRR on DCN

This commit records the current vblank counter in last_flip_vblank on
every DCN VUPDATE interrupt in dm_crtc_high_irq_handler(), and adds a
KUnit test covering the recording.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 58470dd5a074b..00d77f3603c8e 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -2056,6 +2056,17 @@ static void dm_crtc_high_irq_handler(struct amdgpu=
_device *adev,
> =20
>  	spin_lock_irqsave(&adev_to_drm(adev)->event_lock, flags);
> =20
> +	/*
> +	 * With VRR, a flip that is programmed after VUPDATE but in the same
> +	 * vblank does not end the front porch of the next frame early, and is
> +	 * shown only after the longest frame of the display. Let
> +	 * amdgpu_dm_commit_planes() wait for the end of this vblank, also when
> +	 * it belongs to a repeated frame.
> +	 */
> +	if (is_dcn)
> +		acrtc->dm_irq_params.last_flip_vblank =3D
> +			amdgpu_get_vblank_counter_kms(&acrtc->base);
> +
>  	if (acrtc->dm_irq_params.stream &&
>  		acrtc->dm_irq_params.vrr_params.supported) {
>  		bool replay_en =3D acrtc->dm_irq_params.stream->link->replay_settings.=
replay_feature_enabled;

[Severity: Medium]
Does amdgpu_dm_commit_planes() also need to update last_flip_vblank when it
delivers a flip completion event directly?

In VRR mode, programming a flip in the extended front porch triggers VUPDATE
right away, so the flip often latches during programming.  Then
amdgpu_dm_commit_planes() delivers the completion event on the
flip_latched_during_prog path before dm_crtc_high_irq_handler() locks:

CPU0 (amdgpu_dm_commit_planes)    CPU1 (dm_crtc_high_irq_handler)
------------------------------    -------------------------------
lock(&event_lock)
flip_latched_during_prog =3D=3D true
drm_crtc_send_vblank_event()
unlock(&event_lock)
                                  (VUPDATE IRQ pending or in handler)
(userspace queues next VRR flip)
amdgpu_dm_commit_planes()
  lock(&event_lock)
  read stale last_flip_vblank     <-- skips vblank wait
  unlock(&event_lock)
                                  lock(&event_lock)
                                  update last_flip_vblank
                                  unlock(&event_lock)

Because last_flip_vblank still holds the previous vblank, the follow-up VRR
flip skips the wait loop and is programmed after VUPDATE in the same vblank,
stalling it for a full maximum VRR frame.  Updating last_flip_vblank under
event_lock for non-immediate flip_latched_during_prog completions fixes thi=
s.

[Severity: Medium]
Is last_flip_vblank recorded too late in dm_crtc_high_irq_handler(), after
amdgpu_dm_crtc_handle_vblank() has already woken waiters?

amdgpu_dm_crtc_handle_vblank() wakes vblank waiters, sends cursor-only comm=
it
events, and drops event_lock, after which amdgpu_dm_crtc_handle_crc_irq()
also runs before last_flip_vblank is updated:

CPU0 (dm_crtc_high_irq_handler)   CPU1 (amdgpu_dm_commit_planes)
-------------------------------   ------------------------------
amdgpu_dm_crtc_handle_vblank()
  drm_crtc_handle_vblank()
    (wakes vblank waiters)
  send cursor completion event
amdgpu_dm_crtc_handle_crc_irq()
                                  (woken client queues VRR flip)
                                  lock(&event_lock)
                                  read stale last_flip_vblank <-- skips wait
                                  unlock(&event_lock)
lock(&event_lock)
update last_flip_vblank
unlock(&event_lock)

A VRR flip queued right after a vblank wait or cursor-only commit can read
the pre-VUPDATE last_flip_vblank, skip the vblank wait, and stall for a full
maximum VRR frame.  Recording last_flip_vblank under event_lock before
calling amdgpu_dm_crtc_handle_vblank() orders it ahead of the wakeup.

[Severity: Medium]
Can this avoid calling amdgpu_get_vblank_counter_kms() unconditionally on
every DCN VUPDATE hardirq?

dm_crtc_high_irq_handler() runs under both irq_handler_list_table_lock and
event_lock with IRQs disabled.  Each amdgpu_get_vblank_counter_kms() call
acquires sw_counter_lock at least three times and performs at least five
synchronous OTG PCIe MMIO reads.

amdgpu_dm_commit_planes() only reads last_flip_vblank when vrr_active is
true, so non-VRR displays and idle DCN 3.0/3.0.2/3.0.3/3.2.0 CRTCs (where
manage_dm_interrupts() keeps vupdate_irq enabled while vblank->enabled is
false) pay this hardirq latency and lock-hold cost unnecessarily.

Gating the update on vrr_active, or reusing the counter that
amdgpu_dm_crtc_handle_vblank() already sampled into vblank->last when VRR is
active, would avoid the extra MMIO and lock contention.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_te=
st.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
> index 3123c6d7b3928..f9f7cb1f74c2d 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
> @@ -4040,6 +4040,39 @@ static void dm_test_vupdate_high_irq_dcn_no_active=
_planes(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, acrtc->pflip_status, AMDGPU_FLIP_NONE);
>  }
> =20
> +/**
> + * dm_test_vupdate_high_irq_dcn_records_vblank - Test DCN vupdate record=
s its vblank
> + * @test: The KUnit test context
> + *
> + * amdgpu_dm_commit_planes() holds a VRR flip back until the vblank in
> + * last_flip_vblank is over, so the handler must record every vblank, al=
so one
> + * without a flip.
> + */
> +static void dm_test_vupdate_high_irq_dcn_records_vblank(struct kunit *te=
st)
> +{
> +	struct common_irq_params params =3D { 0 };
> +	struct amdgpu_device *adev;
> +	struct amdgpu_crtc *acrtc;
> +
> +	adev =3D dm_kunit_alloc_adev(test);
> +	KUNIT_ASSERT_EQ(test, drm_vblank_init(&adev->ddev, 1), 0);
> +
> +	adev->ip_versions[DCE_HWIP][0] =3D IP_VERSION(3, 0, 0);
> +	/* AI+ family so the handler does not return before the vblank is recor=
ded. */
> +	adev->family =3D AMDGPU_FAMILY_AI;
> +
> +	acrtc =3D dm_test_add_crtc(test, adev);
> +	acrtc->dm_irq_params.last_flip_vblank =3D U32_MAX;
> +
> +	params.adev =3D adev;
> +	params.irq_src =3D (enum dc_irq_source)IRQ_TYPE_VUPDATE;
> +
> +	dm_vupdate_high_irq(&params);
> +
> +	KUNIT_EXPECT_EQ(test, acrtc->dm_irq_params.last_flip_vblank,
> +			amdgpu_get_vblank_counter_kms(&acrtc->base));
> +}

[Severity: Medium]
Does dm_test_vupdate_high_irq_dcn_records_vblank() pass only because both
calls to amdgpu_get_vblank_counter_kms() fail with -EINVAL?

dm_kunit_alloc_adev() leaves adev->mode_info.num_crtc at 0, and neither
drm_vblank_init() nor dm_test_add_crtc() sets it.  With pipe 0,
amdgpu_get_vblank_counter_kms() logs DRM_ERROR("Invalid crtc 0\n") and
returns (u32)-EINVAL both in the handler and in KUNIT_EXPECT_EQ().

The existing dm_test_vupdate_high_irq_dcn_completes_flip() and
dm_test_vupdate_high_irq_dcn_no_active_planes() tests now also log DRM_ERROR
for the same reason.  Initializing mode_info.num_crtc, reset_domain, and a
stub vblank_get_counter callback would exercise a real counter readout.

[Severity: Medium]
Will calling amdgpu_get_vblank_counter_kms() directly break modular KUnit
builds (CONFIG_DRM_AMD_DC_KUNIT_TEST=3Dm)?

amdgpu_get_vblank_counter_kms() is not exported from amdgpu, while
CONFIG_DRM_AMD_DC_KUNIT_TEST=3Dm builds amdgpu_dm_irq_test.ko as a separate
module, causing a modpost undefined symbol error.  Comparing against a
stubbed counter value or adding EXPORT_IF_KUNIT() would fix the build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-amdgpu-vrr=
-flips-v1-0-7e801f9b0810@gmail.com?part=3D1
