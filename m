Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD05D606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 08:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGoIia71
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09779112D53;
	Fri,  4 Dec 2026 08:09:56 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2F2D10EB64
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 20:15:03 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-3869f03af6aso243691eec.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 03 Dec 2026 12:15:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328903; cv=none;
 d=google.com; s=arc-20260327;
 b=Nps/gBZakyCiwpk2EawlWZO8RYvBEr1zIHCNdAZdvWrwa68a9B8hGA1/9BYYw3srb3
 lxc/D9Q15M92LYAdBekDizjevEnL28ne+c53H9kVcmYF7cGHpYWlh62awCgcW124Dyuv
 pl8WFX8FlHe2vNfoFqhpAo4v9RtBM1hhF5Zjo97L+X92/G6gG01+CkXCSs+t3zsE+qlB
 V5svdKBT1FO648y4ieRLBoebN/oY32ZPhx1rtk2TWhOzQlgEBKvZbIJq90cx47AGSrdl
 c13dt2AirlzdzPosaFLBJzx3xaYmOyr0HthxRkc7TyJ+VXNdhrfdUbOt+9XE7gC4kRHJ
 9hnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=pP9CPXpuxoJ3tK1038Dfd/dXVTJSHbeLvTVwd/+165o=;
 fh=jixgbmPmHrZLlpRSsECEqi0s1BRCVznKcqxEPJhTFC8=;
 b=KI5rfIeUTets7KdLw/Jx6utFfjs3K8gUUr/7qvQaFrGzPykG0a2NW52zopB9z2lftT
 ypNzbIb4CmHqrxwXNP4A72+qS9GvBZTwrCZqFoUbP1105ZcdTyH4hFqIoea44W8Y2VHL
 CPHEFieTAcHQrPEmHf7ASmT+hlsb8SilMONfvmHwsv5nvCxWbL/POWe9/g3Wc+lDb459
 q2tbsF05hUOxTkIBPIfW0fhbExQW3/cO9YnZJVM0g9U1i6Hh6VnSJBsu+hxGhme8+7gf
 e6hAlLTp4Wxz5x26Y9zgyQJeabwVf/zWn/BKKwlsQ7knzQPS6y5TM85fGNeWkdi7NflV
 63pw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796328903; x=1796933703; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pP9CPXpuxoJ3tK1038Dfd/dXVTJSHbeLvTVwd/+165o=;
 b=rGoIia71ead4q7ZrzxUU8P1ZzLVyMpBioK5Sqe5phAEW6UM4jzt6bUuWMvyl0Orl2+
 0EyV/8bepalfCdzDr2M0JNfgKa0KsKeNN6j2twteVYlJmjxxwbUNuA5hEYak/dA/7FAr
 t4WxZaODaWgRrtZHCeF6oPSmgXiYnOv9ATcnluROv1g5vTRCcW45/q4rcHIhS4q+q38B
 QfiHNkuomSHNRJwOZx39OpS+dArvUYX/6Zl/k6GsoOo9kMCKGZZvMGDcpFg/oz2LsnK9
 yeE+W+9s2+Y+0N9XvL5uBdv+mXw6lfzOy6A21NFku7PhuhmrC2A+w/x+vMQLCoBvEchF
 zMJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796328903; x=1796933703;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pP9CPXpuxoJ3tK1038Dfd/dXVTJSHbeLvTVwd/+165o=;
 b=N8/XtnmqyUP4RcQBl4m0daYF4onIhrVgPqPyYZzPDz3+Gra4eEyVkjWaCjeDP0a+4c
 iWSJCdtDNybmIInIYnjsUTIu4OCaxFr3e6PKVSX4tHZ0h3FiSa1FR+W8wxC9UMybD/f2
 nZRkx/b4hGFNnQEbkg08udsI1t8fx8cYdtxmnRuZ7wEHlROEGeXSXhEpmLBWKfwFK76N
 H5TwYV3dvRic/B94aDLPxoxOMmz3Dd7TxefI8IxBYRYY5MVIfGVLJCBi0ezzEyVmwB0g
 qmQ1vTYKcBxTZG3Fb9k2El3sPId1PU+o9ACrTxk/358GoJ/hHIgOugsdaX2No8jlIGN3
 4neg==
X-Gm-Message-State: APuU4Z8wC6vg420utf4DZ0snW64caPcHhOF64m3mCaaP3t71ED+cLoYs
 Ls8pknZQu/dLUreWnBrNcBuw9/trmKhhaJBpyjIsQvG/1MN8s26hpR0VZ7B/dudM605noA2aY0a
 26rwXk4NumUTV2pGe1OIhmIFi1BtC/xNMmlZZZwQ=
X-Gm-Gg: AZFdTZeuOrdelCkIFTtn9J+vcZw3phdkeXfpNa56YOUr0o+gWlvmIjNMBPyK5bcBVc/
 ZrZkIBUtefx1mbPgOBXD/hWMn4BOkX0y5v7K57LTuREe6kd1jCNgoqmmZCt8g3zkdorUmCC1h6O
 6p9Fgdf5fZtN1NqG+15QBooK5pfR8ElZq5DLZtaNi3qYU21TLXWDuJ7gdfmcLuFrdAt/x7+Ed9/
 aOHRc5cjspf1ftu2PhxHyMNaR2Q+VI5ecb8lsSeCUu/1/aLwfTf8LLxTpHQdulyLsL0dqz4m7Dx
 GDNVxTLhlNmDGE6ufssOHMJXgayx/i6ImtYQgnGBN0R0/cNui2SPjJbAC1mVWJCMzLsGDcFz/AG
 Z94v2iNYXg18gsnmeNwRxx1AhrVcDjr5bSv0rLv1CTZMR3ydl4bGOaDlnm+zzw0Rjz3UGImOtaX
 qWaB+v0nnGXV4V/wgleHwFjvMYq5GWsOIxEJEXJDPrTynNckaQnzkOLw==
X-Received: by 2002:a05:7300:dc10:b0:384:a3c5:35b8 with SMTP id
 5a478bee46e88-38742cf7d1amr4062795eec.8.1796328902732; Thu, 03 Dec 2026
 12:15:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261109230147.16302-1-claudioforain@gmail.com>
 <20261116001151.28754-1-claudioforain@gmail.com>
 <CAOKbSHSF6GDdoQze6bN32D8pKASjH6LUHzHJDhOzcbGidO0yeA@mail.gmail.com>
 <5365e2c1-55ce-4681-b493-c2ce3ea50846@amd.com>
In-Reply-To: <5365e2c1-55ce-4681-b493-c2ce3ea50846@amd.com>
From: =?UTF-8?Q?Cl=C3=A1udio_Forain?= <claudioforain@gmail.com>
Date: Thu, 3 Dec 2026 14:14:51 -0600
X-Gm-Features: Aa3M54oq3lkDOGTDbQKX4PW6gb9aJM7--gVzau3zq8S83uQOnyIz9tHJeHYKROc
Message-ID: <CAOKbSHRaXX7-aBX5fLVT=np1wU2nYueLKWyxNek40O2ahKuYvA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amd/display: Disallow idle on cursor update during
 ISM hysteresis
To: Leo Li <sunpeng.li@amd.com>
Cc: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, 
 alexander.deucher@amd.com, ray.wu@amd.com, alex.hung@amd.com, 
 superm1@kernel.org, siqueira@igalia.com, dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="00000000000025b1410661c06abe"
X-Mailman-Approved-At: Fri, 04 Dec 2026 08:09:55 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000025b1410661c06abe
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the reply! So does that mean I should close the issue, and that
this will be fixed in another way? Thanks!

On Thu, Dec 3, 2026 at 1:22=E2=80=AFPM Leo Li <sunpeng.li@amd.com> wrote:

>
>
> On 2026-12-03 07:36, Cl=C3=A1udio Forain wrote:
> > Hello, just bumping this, double-checking if there isn't anything
> missing for this submission. Thanks!
>
> Hi Cl=C3=A1udio, thanks for the change.
>
> There's some internal discussions going on with how amdgpu_dm should
> handle IPS, so this may end up looking different in the future.
> For now, this fix makes sense to me.
>
> Reviewed-by: Leo Li <sunpeng.li@amd.com
> >
> > On Sun, Nov 15, 2026 at 6:14=E2=80=AFPM Claudio Forain <claudioforain@g=
mail.com
> <mailto:claudioforain@gmail.com>> wrote:
> >
> >     [Why]
> >     Idle optimizations are HW-wide, but the Idle State Manager (ISM)
> runs per
> >     CRTC. With two displays, a static CRTC's ISM reaches OPTIMIZED_IDLE
> and
> >     allows idle optimizations while another CRTC is receiving legacy
> cursor
> >     updates, which hold no vblank reference. The cursor CRTC's ISM then
> sits in
> >     HYSTERESIS_WAITING, and BEGIN_CURSOR_UPDATE only moves it to
> >     HYSTERESIS_BUSY without touching idle.
> >
> >     Every cursor update then calls dc_stream_program_cursor_attributes(=
),
> >     which exits and re-enters idle through synchronous DMUB commands. O=
n
> DCNs
> >     that set debug.exit_idle_opt_for_cursor_updates,
> >     dc_stream_program_cursor_position() does the same, for up to four
> DMUB
> >     commands per cursor update under dc_lock. On Xorg with an RX 9070 X=
T
> >     (DCN401) the cursor visibly speeds up and slows down.
> >
> >     ISM tracing on v7.3.3 while moving the cursor: of 12675 cursor
> updates that
> >     started in HYSTERESIS_WAITING, 9172 ran with idle allowed; none of
> the 866
> >     that started in FULL_POWER_RUNNING did, as vblank was enabled there=
.
> >
> >     [How]
> >     When BEGIN_CURSOR_UPDATE moves a CRTC from HYSTERESIS_WAITING to
> >     HYSTERESIS_BUSY, disallow idle. The CRTC's hysteresis timer,
> re-armed on
> >     END_CURSOR_UPDATE, allows idle again once the cursor stops. Only
> idle is
> >     touched; static screen optimizations are left alone. FULL_POWER
> states
> >     are not changed: no timer is pending there that would allow idle
> again.
> >     The change is not DCN specific, as the cursor attributes path exits
> idle
> >     on every DCN.
> >
> >     With this change, the same trace shows none of 22732 cursor updates
> >     running with idle allowed, and idle is allowed again once the curso=
r
> >     stops. Static desktop GPU power is unchanged (25.9 W average over 4=
0
> s,
> >     with and without the change).
> >
> >     Add KUnit tests for the veto and for FULL_POWER_RUNNING leaving idl=
e
> >     untouched.
> >
> >     Fixes: 754003486c3c ("drm/amd/display: Add Idle state manager(ISM)"=
)
> >     Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6115 <
> https://gitlab.freedesktop.org/drm/amd/-/issues/6115>
> >     Link: https://gitlab.freedesktop.org/drm/amd/-/issues/4906 <
> https://gitlab.freedesktop.org/drm/amd/-/issues/4906>
> >     Assisted-by: Claude:claude-opus-5-5
> >     Signed-off-by: Claudio Forain <claudioforain@gmail.com <mailto:
> claudioforain@gmail.com>>
> >     ---
> >
> >     Notes:
> >         v2:
> >         - New approach. v1 allowed idle only when every CRTC was idle,
> which read
> >           other CRTCs' state under only dc_lock, could leave idle
> disallowed for
> >           good after a CRTC was enabled or resumed static, and broke th=
e
> ISM KUnit
> >           commit tests (all found by the sashiko.dev <http://sashiko.de=
v>
> review). v2 keeps the
> >           per-CRTC model: it only disallows idle when a cursor update
> starts on a
> >           CRTC in hysteresis, and that CRTC's own timer allows it again=
.
> No other
> >           CRTC's state is read.
> >         - Call dc_allow_idle_optimizations() directly rather than
> >           dm_ism_commit_idle_optimization_state(), which would also
> toggle the
> >           PSR/Replay static screen events on every cursor update. The
> veto shows
> >           in the amdgpu_dm_ism_event trace as HYSTERESIS_WAITING ->
> >           HYSTERESIS_BUSY on BEGIN_CURSOR_UPDATE, and in the DC IPS log
> with
> >           dm_ism_dispatch_power_state as the caller.
> >         - Add KUnit tests.
> >
> >         v1:
> https://lore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com/
> <https://lore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com=
/
> >
> >
> >         AI assistance: Claude Code (claude-opus-5-5) helped me trace th=
e
> ISM and
> >         idle interaction, wrote the ftrace capture and analysis scripts=
,
> and
> >         drafted the code change, the KUnit tests and this changelog. I
> reviewed
> >         all of it and ran the traces, power measurements and KUnit test=
s
> myself.
> >         Before sending, I ran a local Sashiko review (with Claude) on
> v2. It
> >         found a KUNIT_ASSERT inside a scoped_guard, a redundant
> >         idle_optimizations_allowed check with a test that could not
> fail, and
> >         a changelog that understated which DCNs are affected; all are
> fixed here.
> >
> >         Tested:
> >         - RX 9070 XT (DCN401), Xorg, two DP displays (240 Hz, and 60 Hz
> rotated),
> >           patch applied to v7.3.3: the ISM traces in the changelog, plu=
s
> after
> >           DPMS off/on and after a modeset of the 60 Hz display. In both=
,
> idle was
> >           allowed again after the cursor stopped and no cursor update
> ran with
> >           idle allowed.
> >         - ISM KUnit suite on amd-staging-drm-next (UML): all pass.
> >
> >         Not tested:
> >         - Suspend/resume: CONFIG_SUSPEND is not set on this machine, so
> I could
> >           not test it as I said I would in the v1 thread.
> >         - Other DCNs and APUs. With IPS, idle now stays off for the
> hysteresis
> >           window while the cursor moves instead of being exited and
> re-entered on
> >           every update; I have not measured the power impact there.
> >         - PSR/Replay panels and Wayland compositors.
> >
> >      .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |  17 +++
> >      .../amdgpu_dm/tests/amdgpu_dm_ism_test.c      | 110
> ++++++++++++++++++
> >      2 files changed, 127 insertions(+)
> >
> >     diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> >     index 127eaba4de..21eeae66cb 100644
> >     --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> >     +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> >     @@ -401,6 +401,23 @@ static enum amdgpu_dm_ism_event
> dm_ism_dispatch_power_state(
> >                             mod_delayed_work(system_dfl_wq,
> &ism->delayed_work,
> >                                              nsecs_to_jiffies(delay_ns)=
);
> >                     break;
> >     +       case DM_ISM_STATE_HYSTERESIS_BUSY:
> >     +               /*
> >     +                * Idle optimizations are HW-wide, so another CRTC'=
s
> ISM may have
> >     +                * allowed them while this CRTC was still in
> hysteresis. Every
> >     +                * cursor update would then exit and re-enter idle
> through DMUB.
> >     +                * Disallow idle when a cursor update starts here;
> this CRTC's
> >     +                * hysteresis timer, re-armed on END_CURSOR_UPDATE,
> allows it
> >     +                * again once the cursor stops. Only idle is
> touched, not static
> >     +                * screen optimizations.
> >     +                */
> >     +               if (ism->previous_state =3D=3D
> DM_ISM_STATE_HYSTERESIS_WAITING) {
> >     +                       struct amdgpu_crtc *acrtc =3D
> ism_to_amdgpu_crtc(ism);
> >     +                       struct dc *dc =3D drm_to_adev(acrtc->base.d=
ev
> <http://base.dev>)->dm.dc;
> >     +
> >     +                       dc_allow_idle_optimizations(dc, false);
> >     +               }
> >     +               break;
> >             case DM_ISM_STATE_OPTIMIZED_IDLE:
> >                     sso_delay_ns =3D dm_ism_get_sso_delay(ism,
> acrtc_state->stream);
> >                     if (sso_delay_ns > 0) {
> >     diff --git
> a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
> >     index a9c6485e2a..6c51129826 100644
> >     ---
> a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
> >     +++
> b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
> >     @@ -1375,6 +1375,114 @@ static void
> dm_test_ism_commit_disallows_idle_on_timer_aborted(struct kunit *tes
> >             amdgpu_dm_ism_flush(&acrtc->ism);
> >      }
> >
> >     +/*
> >     + * Config and history shared by the cursor tests below: a non-zero
> idle-allow
> >     + * delay parks the FSM in HYSTERESIS_WAITING, and sso_num_frames =
=3D
> 0 lets the
> >     + * timer cascade straight to OPTIMIZED_IDLE_SSO.
> >     + */
> >     +static const struct amdgpu_dm_ism_config dm_ism_test_cursor_config
> =3D {
> >     +       .filter_num_frames =3D 5,
> >     +       .filter_entry_count =3D 3,
> >     +       .activation_num_delay_frames =3D 10,
> >     +       .filter_history_size =3D 8,
> >     +       .filter_old_history_threshold =3D 0,
> >     +       .sso_num_frames =3D 0,
> >     +};
> >     +
> >     +/**
> >     + * dm_test_ism_cursor_in_hysteresis_disallows_idle - cursor vetoes
> foreign idle
> >     + * @test: KUnit test context
> >     + *
> >     + * Idle optimizations are HW-wide; here another CRTC is modelled a=
s
> having
> >     + * allowed them while this CRTC waits in HYSTERESIS_WAITING. A
> cursor update
> >     + * (BEGIN_CURSOR_UPDATE -> HYSTERESIS_BUSY) must disallow idle so
> that cursor
> >     + * programming does not exit and re-enter idle per update.
> END_CURSOR_UPDATE
> >     + * must re-arm the hysteresis timer without re-allowing, and the
> timer must
> >     + * allow idle again.
> >     + */
> >     +static void dm_test_ism_cursor_in_hysteresis_disallows_idle(struct
> kunit *test)
> >     +{
> >     +       struct amdgpu_device *adev;
> >     +       struct amdgpu_crtc *acrtc =3D alloc_test_acrtc(test, &adev)=
;
> >     +       struct amdgpu_dm_ism_config config =3D
> dm_ism_test_cursor_config;
> >     +       struct dc_stream_state *stream;
> >     +
> >     +       stream =3D setup_commit_test(test, acrtc, &config);
> >     +       setup_idle_delay_history(&acrtc->ism, stream);
> >     +
> >     +       scoped_guard(mutex, &adev->dm.dc_lock) {
> >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> >     +
> DM_ISM_EVENT_ENTER_IDLE_REQUESTED);
> >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state=
,
> >     +
>  (int)DM_ISM_STATE_HYSTERESIS_WAITING);
> >     +
> >     +               /* Another CRTC's ISM allowed HW-wide idle. */
> >     +               adev->dm.dc->idle_optimizations_allowed =3D true;
> >     +
> >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> >     +
> DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
> >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state=
,
> >     +                               (int)DM_ISM_STATE_HYSTERESIS_BUSY);
> >     +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
> >     +               KUNIT_EXPECT_FALSE(test,
> dm_ism_test_idle.last_allow);
> >     +               KUNIT_EXPECT_FALSE(test,
> adev->dm.dc->idle_optimizations_allowed);
> >     +
> >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> >     +
> DM_ISM_EVENT_END_CURSOR_UPDATE);
> >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state=
,
> >     +
>  (int)DM_ISM_STATE_HYSTERESIS_WAITING);
> >     +               KUNIT_EXPECT_TRUE(test,
> delayed_work_pending(&acrtc->ism.delayed_work));
> >     +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
> >     +               KUNIT_EXPECT_FALSE(test,
> adev->dm.dc->idle_optimizations_allowed);
> >     +
> >     +               /* Run the hysteresis timer's event by hand. */
> >     +               cancel_delayed_work(&acrtc->ism.delayed_work);
> >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> >     +
> DM_ISM_EVENT_TIMER_ELAPSED);
> >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state=
,
> >     +
>  (int)DM_ISM_STATE_OPTIMIZED_IDLE_SSO);
> >     +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 2);
> >     +               KUNIT_EXPECT_TRUE(test, dm_ism_test_idle.last_allow=
);
> >     +               KUNIT_EXPECT_TRUE(test,
> adev->dm.dc->idle_optimizations_allowed);
> >     +       }
> >     +
> >     +       amdgpu_dm_ism_flush(&acrtc->ism);
> >     +}
> >     +
> >     +/**
> >     + * dm_test_ism_cursor_in_full_power_leaves_idle - FULL_POWER curso=
r
> is a no-op
> >     + * @test: KUnit test context
> >     + *
> >     + * A CRTC in FULL_POWER_RUNNING has no pending hysteresis timer
> that would
> >     + * allow idle again, so a cursor update there must not disallow
> idle;
> >     + * otherwise idle could stay off after the cursor stops.
> >     + */
> >     +static void dm_test_ism_cursor_in_full_power_leaves_idle(struct
> kunit *test)
> >     +{
> >     +       struct amdgpu_device *adev;
> >     +       struct amdgpu_crtc *acrtc =3D alloc_test_acrtc(test, &adev)=
;
> >     +       struct amdgpu_dm_ism_config config =3D
> dm_ism_test_cursor_config;
> >     +
> >     +       setup_commit_test(test, acrtc, &config);
> >     +       adev->dm.dc->idle_optimizations_allowed =3D true;
> >     +
> >     +       scoped_guard(mutex, &adev->dm.dc_lock) {
> >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> >     +
> DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
> >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state=
,
> >     +                               (int)DM_ISM_STATE_FULL_POWER_BUSY);
> >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> >     +
> DM_ISM_EVENT_END_CURSOR_UPDATE);
> >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state=
,
> >     +
>  (int)DM_ISM_STATE_FULL_POWER_RUNNING);
> >     +
> >     +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 0);
> >     +               KUNIT_EXPECT_TRUE(test,
> adev->dm.dc->idle_optimizations_allowed);
> >     +       }
> >     +
> >     +       amdgpu_dm_ism_flush(&acrtc->ism);
> >     +}
> >     +
> >      /**
> >       * dm_test_ism_exit_from_optimized_idle_disallows_idle - leaving
> OPTIMIZED_IDLE
> >       * @test: KUnit test context
> >     @@ -1615,6 +1723,8 @@ static struct kunit_case dm_ism_test_cases[] =
=3D
> {
> >             KUNIT_CASE(dm_test_ism_commit_allows_idle_on_optimized_idle=
),
> >
> KUNIT_CASE(dm_test_ism_commit_enables_sso_on_optimized_idle_sso),
> >
> KUNIT_CASE(dm_test_ism_commit_disallows_idle_on_timer_aborted),
> >     +       KUNIT_CASE(dm_test_ism_cursor_in_hysteresis_disallows_idle)=
,
> >     +       KUNIT_CASE(dm_test_ism_cursor_in_full_power_leaves_idle),
> >             /* dm_ism_dispatch_power_state previous-state arms */
> >
> KUNIT_CASE(dm_test_ism_exit_from_optimized_idle_disallows_idle),
> >             KUNIT_CASE(dm_test_ism_exit_from_sso_disallows_idle),
> >     --
> >     2.56.0
> >
>
>

--00000000000025b1410661c06abe
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks for the reply! So does that mean I should close the=
 issue, and that this will be fixed in another way? Thanks!</div><br><div c=
lass=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_=
attr">On Thu, Dec 3, 2026 at 1:22=E2=80=AFPM Leo Li &lt;<a href=3D"mailto:s=
unpeng.li@amd.com">sunpeng.li@amd.com</a>&gt; wrote:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px soli=
d rgb(204,204,204);padding-left:1ex"><br>
<br>
On 2026-12-03 07:36, Cl=C3=A1udio Forain wrote:<br>
&gt; Hello, just bumping this, double-checking if there isn&#39;t anything =
missing for this submission. Thanks!<br>
<br>
Hi Cl=C3=A1udio, thanks for the change.<br>
<br>
There&#39;s some internal discussions going on with how amdgpu_dm should ha=
ndle IPS, so this may end up looking different in the future.<br>
For now, this fix makes sense to me.<br>
<br>
Reviewed-by: Leo Li &lt;<a href=3D"mailto:sunpeng.li@amd.com" target=3D"_bl=
ank">sunpeng.li@amd.com</a><br>
&gt; <br>
&gt; On Sun, Nov 15, 2026 at 6:14=E2=80=AFPM Claudio Forain &lt;<a href=3D"=
mailto:claudioforain@gmail.com" target=3D"_blank">claudioforain@gmail.com</=
a> &lt;mailto:<a href=3D"mailto:claudioforain@gmail.com" target=3D"_blank">=
claudioforain@gmail.com</a>&gt;&gt; wrote:<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0[Why]<br>
&gt;=C2=A0 =C2=A0 =C2=A0Idle optimizations are HW-wide, but the Idle State =
Manager (ISM) runs per<br>
&gt;=C2=A0 =C2=A0 =C2=A0CRTC. With two displays, a static CRTC&#39;s ISM re=
aches OPTIMIZED_IDLE and<br>
&gt;=C2=A0 =C2=A0 =C2=A0allows idle optimizations while another CRTC is rec=
eiving legacy cursor<br>
&gt;=C2=A0 =C2=A0 =C2=A0updates, which hold no vblank reference. The cursor=
 CRTC&#39;s ISM then sits in<br>
&gt;=C2=A0 =C2=A0 =C2=A0HYSTERESIS_WAITING, and BEGIN_CURSOR_UPDATE only mo=
ves it to<br>
&gt;=C2=A0 =C2=A0 =C2=A0HYSTERESIS_BUSY without touching idle.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Every cursor update then calls dc_stream_program_cu=
rsor_attributes(),<br>
&gt;=C2=A0 =C2=A0 =C2=A0which exits and re-enters idle through synchronous =
DMUB commands. On DCNs<br>
&gt;=C2=A0 =C2=A0 =C2=A0that set debug.exit_idle_opt_for_cursor_updates,<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0dc_stream_program_cursor_position() does the same, =
for up to four DMUB<br>
&gt;=C2=A0 =C2=A0 =C2=A0commands per cursor update under dc_lock. On Xorg w=
ith an RX 9070 XT<br>
&gt;=C2=A0 =C2=A0 =C2=A0(DCN401) the cursor visibly speeds up and slows dow=
n.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0ISM tracing on v7.3.3 while moving the cursor: of 1=
2675 cursor updates that<br>
&gt;=C2=A0 =C2=A0 =C2=A0started in HYSTERESIS_WAITING, 9172 ran with idle a=
llowed; none of the 866<br>
&gt;=C2=A0 =C2=A0 =C2=A0that started in FULL_POWER_RUNNING did, as vblank w=
as enabled there.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0[How]<br>
&gt;=C2=A0 =C2=A0 =C2=A0When BEGIN_CURSOR_UPDATE moves a CRTC from HYSTERES=
IS_WAITING to<br>
&gt;=C2=A0 =C2=A0 =C2=A0HYSTERESIS_BUSY, disallow idle. The CRTC&#39;s hyst=
eresis timer, re-armed on<br>
&gt;=C2=A0 =C2=A0 =C2=A0END_CURSOR_UPDATE, allows idle again once the curso=
r stops. Only idle is<br>
&gt;=C2=A0 =C2=A0 =C2=A0touched; static screen optimizations are left alone=
. FULL_POWER states<br>
&gt;=C2=A0 =C2=A0 =C2=A0are not changed: no timer is pending there that wou=
ld allow idle again.<br>
&gt;=C2=A0 =C2=A0 =C2=A0The change is not DCN specific, as the cursor attri=
butes path exits idle<br>
&gt;=C2=A0 =C2=A0 =C2=A0on every DCN.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0With this change, the same trace shows none of 2273=
2 cursor updates<br>
&gt;=C2=A0 =C2=A0 =C2=A0running with idle allowed, and idle is allowed agai=
n once the cursor<br>
&gt;=C2=A0 =C2=A0 =C2=A0stops. Static desktop GPU power is unchanged (25.9 =
W average over 40 s,<br>
&gt;=C2=A0 =C2=A0 =C2=A0with and without the change).<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Add KUnit tests for the veto and for FULL_POWER_RUN=
NING leaving idle<br>
&gt;=C2=A0 =C2=A0 =C2=A0untouched.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Fixes: 754003486c3c (&quot;drm/amd/display: Add Idl=
e state manager(ISM)&quot;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0Closes: <a href=3D"https://gitlab.freedesktop.org/d=
rm/amd/-/issues/6115" rel=3D"noreferrer" target=3D"_blank">https://gitlab.f=
reedesktop.org/drm/amd/-/issues/6115</a> &lt;<a href=3D"https://gitlab.free=
desktop.org/drm/amd/-/issues/6115" rel=3D"noreferrer" target=3D"_blank">htt=
ps://gitlab.freedesktop.org/drm/amd/-/issues/6115</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Link: <a href=3D"https://gitlab.freedesktop.org/drm=
/amd/-/issues/4906" rel=3D"noreferrer" target=3D"_blank">https://gitlab.fre=
edesktop.org/drm/amd/-/issues/4906</a> &lt;<a href=3D"https://gitlab.freede=
sktop.org/drm/amd/-/issues/4906" rel=3D"noreferrer" target=3D"_blank">https=
://gitlab.freedesktop.org/drm/amd/-/issues/4906</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Assisted-by: Claude:claude-opus-5-5<br>
&gt;=C2=A0 =C2=A0 =C2=A0Signed-off-by: Claudio Forain &lt;<a href=3D"mailto=
:claudioforain@gmail.com" target=3D"_blank">claudioforain@gmail.com</a> &lt=
;mailto:<a href=3D"mailto:claudioforain@gmail.com" target=3D"_blank">claudi=
oforain@gmail.com</a>&gt;&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0---<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Notes:<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 v2:<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 - New approach. v1 allowed idle only =
when every CRTC was idle, which read<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 other CRTCs&#39; state under o=
nly dc_lock, could leave idle disallowed for<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 good after a CRTC was enabled =
or resumed static, and broke the ISM KUnit<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 commit tests (all found by the=
 <a href=3D"http://sashiko.dev" rel=3D"noreferrer" target=3D"_blank">sashik=
o.dev</a> &lt;<a href=3D"http://sashiko.dev" rel=3D"noreferrer" target=3D"_=
blank">http://sashiko.dev</a>&gt; review). v2 keeps the<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 per-CRTC model: it only disall=
ows idle when a cursor update starts on a<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 CRTC in hysteresis, and that C=
RTC&#39;s own timer allows it again. No other<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 CRTC&#39;s state is read.<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 - Call dc_allow_idle_optimizations() =
directly rather than<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 dm_ism_commit_idle_optimizatio=
n_state(), which would also toggle the<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 PSR/Replay static screen event=
s on every cursor update. The veto shows<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 in the amdgpu_dm_ism_event tra=
ce as HYSTERESIS_WAITING -&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 HYSTERESIS_BUSY on BEGIN_CURSO=
R_UPDATE, and in the DC IPS log with<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 dm_ism_dispatch_power_state as=
 the caller.<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 - Add KUnit tests.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 v1: <a href=3D"https://lore.kernel.or=
g/r/20261109230147.16302-1-claudioforain@gmail.com/" rel=3D"noreferrer" tar=
get=3D"_blank">https://lore.kernel.org/r/20261109230147.16302-1-claudiofora=
in@gmail.com/</a> &lt;<a href=3D"https://lore.kernel.org/r/20261109230147.1=
6302-1-claudioforain@gmail.com/" rel=3D"noreferrer" target=3D"_blank">https=
://lore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com/</a>&gt=
;<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 AI assistance: Claude Code (claude-op=
us-5-5) helped me trace the ISM and<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 idle interaction, wrote the ftrace ca=
pture and analysis scripts, and<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 drafted the code change, the KUnit te=
sts and this changelog. I reviewed<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 all of it and ran the traces, power m=
easurements and KUnit tests myself.<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 Before sending, I ran a local Sashiko=
 review (with Claude) on v2. It<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 found a KUNIT_ASSERT inside a scoped_=
guard, a redundant<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 idle_optimizations_allowed check with=
 a test that could not fail, and<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 a changelog that understated which DC=
Ns are affected; all are fixed here.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 Tested:<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 - RX 9070 XT (DCN401), Xorg, two DP d=
isplays (240 Hz, and 60 Hz rotated),<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 patch applied to v7.3.3: the I=
SM traces in the changelog, plus after<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 DPMS off/on and after a modese=
t of the 60 Hz display. In both, idle was<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 allowed again after the cursor=
 stopped and no cursor update ran with<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 idle allowed.<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 - ISM KUnit suite on amd-staging-drm-=
next (UML): all pass.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 Not tested:<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 - Suspend/resume: CONFIG_SUSPEND is n=
ot set on this machine, so I could<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 not test it as I said I would =
in the v1 thread.<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 - Other DCNs and APUs. With IPS, idle=
 now stays off for the hysteresis<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 window while the cursor moves =
instead of being exited and re-entered on<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 every update; I have not measu=
red the power impact there.<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 - PSR/Replay panels and Wayland compo=
sitors.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0.../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c=
 |=C2=A0 17 +++<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0.../amdgpu_dm/tests/amdgpu_dm_ism_test.c=C2=
=A0 =C2=A0 =C2=A0 | 110 ++++++++++++++++++<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A02 files changed, 127 insertions(+)<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/=
amdgpu_dm_ism.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0index 127eaba4de..21eeae66cb 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_=
dm_ism.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_=
dm_ism.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -401,6 +401,23 @@ static enum amdgpu_dm_ism_even=
t dm_ism_dispatch_power_state(<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mod_delayed_work(system_dfl_wq, &amp;ism=
-&gt;delayed_work,<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0nsecs_to_jiffies(delay_ns));<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0case DM_ISM_STATE_HYSTE=
RESIS_BUSY:<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0/*<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 * Idle optimizations are HW-wide, so another CRTC&#39;s ISM may have=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 * allowed them while this CRTC was still in hysteresis. Every<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 * cursor update would then exit and re-enter idle through DMUB.<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 * Disallow idle when a cursor update starts here; this CRTC&#39;s<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 * hysteresis timer, re-armed on END_CURSOR_UPDATE, allows it<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 * again once the cursor stops. Only idle is touched, not static<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 * screen optimizations.<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0if (ism-&gt;previous_state =3D=3D DM_ISM_STATE_HYSTERESIS_WAITING) {<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_crtc *acrtc =3D ism_to_amdg=
pu_crtc(ism);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct dc *dc =3D drm_to_adev(acrtc-&gt;<=
a href=3D"http://base.dev" rel=3D"noreferrer" target=3D"_blank">base.dev</a=
> &lt;<a href=3D"http://base.dev" rel=3D"noreferrer" target=3D"_blank">http=
://base.dev</a>&gt;)-&gt;dm.dc;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dc_allow_idle_optimizations(dc, false);<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 case DM_ISM_STATE_OPTIM=
IZED_IDLE:<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 sso_delay_ns =3D dm_ism_get_sso_delay(ism, acrtc_state-&gt;stream);<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 if (sso_delay_ns &gt; 0) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/=
tests/amdgpu_dm_ism_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/am=
dgpu_dm_ism_test.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0index a9c6485e2a..6c51129826 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/a=
mdgpu_dm_ism_test.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/a=
mdgpu_dm_ism_test.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -1375,6 +1375,114 @@ static void dm_test_ism_com=
mit_disallows_idle_on_timer_aborted(struct kunit *tes<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 amdgpu_dm_ism_flush(&am=
p;acrtc-&gt;ism);<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0}<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0+/*<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * Config and history shared by the cursor tests b=
elow: a non-zero idle-allow<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * delay parks the FSM in HYSTERESIS_WAITING, and =
sso_num_frames =3D 0 lets the<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * timer cascade straight to OPTIMIZED_IDLE_SSO.<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0+ */<br>
&gt;=C2=A0 =C2=A0 =C2=A0+static const struct amdgpu_dm_ism_config dm_ism_te=
st_cursor_config =3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0.filter_num_frames =3D =
5,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0.filter_entry_count =3D=
 3,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0.activation_num_delay_f=
rames =3D 10,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0.filter_history_size =
=3D 8,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0.filter_old_history_thr=
eshold =3D 0,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0.sso_num_frames =3D 0,<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0+};<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+/**<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * dm_test_ism_cursor_in_hysteresis_disallows_idle=
 - cursor vetoes foreign idle<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * @test: KUnit test context<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ *<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * Idle optimizations are HW-wide; here another CR=
TC is modelled as having<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * allowed them while this CRTC waits in HYSTERESI=
S_WAITING. A cursor update<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * (BEGIN_CURSOR_UPDATE -&gt; HYSTERESIS_BUSY) mus=
t disallow idle so that cursor<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * programming does not exit and re-enter idle per=
 update. END_CURSOR_UPDATE<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * must re-arm the hysteresis timer without re-all=
owing, and the timer must<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * allow idle again.<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ */<br>
&gt;=C2=A0 =C2=A0 =C2=A0+static void dm_test_ism_cursor_in_hysteresis_disal=
lows_idle(struct kunit *test)<br>
&gt;=C2=A0 =C2=A0 =C2=A0+{<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_device *a=
dev;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_crtc *acr=
tc =3D alloc_test_acrtc(test, &amp;adev);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_dm_ism_co=
nfig config =3D dm_ism_test_cursor_config;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct dc_stream_state =
*stream;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0stream =3D setup_commit=
_test(test, acrtc, &amp;config);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0setup_idle_delay_histor=
y(&amp;acrtc-&gt;ism, stream);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0scoped_guard(mutex, &am=
p;adev-&gt;dm.dc_lock) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0amdgpu_dm_ism_commit_event(&amp;acrtc-&gt;ism,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 DM_ISM_EVENT_ENTER_IDLE_REQUESTED);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, (int)acrtc-&gt;ism.current_state,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_S=
TATE_HYSTERESIS_WAITING);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0/* Another CRTC&#39;s ISM allowed HW-wide idle. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0adev-&gt;dm.dc-&gt;idle_optimizations_allowed =3D true;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0amdgpu_dm_ism_commit_event(&amp;acrtc-&gt;ism,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, (int)acrtc-&gt;ism.current_state,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_S=
TATE_HYSTERESIS_BUSY);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_FALSE(test, dm_ism_test_idle.last_allow);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_FALSE(test, adev-&gt;dm.dc-&gt;idle_optimizations_allowe=
d);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0amdgpu_dm_ism_commit_event(&amp;acrtc-&gt;ism,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 DM_ISM_EVENT_END_CURSOR_UPDATE);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, (int)acrtc-&gt;ism.current_state,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_S=
TATE_HYSTERESIS_WAITING);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_TRUE(test, delayed_work_pending(&amp;acrtc-&gt;ism.delay=
ed_work));<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_FALSE(test, adev-&gt;dm.dc-&gt;idle_optimizations_allowe=
d);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0/* Run the hysteresis timer&#39;s event by hand. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0cancel_delayed_work(&amp;acrtc-&gt;ism.delayed_work);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0amdgpu_dm_ism_commit_event(&amp;acrtc-&gt;ism,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 DM_ISM_EVENT_TIMER_ELAPSED);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, (int)acrtc-&gt;ism.current_state,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_S=
TATE_OPTIMIZED_IDLE_SSO);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 2);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_TRUE(test, dm_ism_test_idle.last_allow);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_TRUE(test, adev-&gt;dm.dc-&gt;idle_optimizations_allowed=
);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_flush(&am=
p;acrtc-&gt;ism);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+}<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+/**<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * dm_test_ism_cursor_in_full_power_leaves_idle - =
FULL_POWER cursor is a no-op<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * @test: KUnit test context<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ *<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * A CRTC in FULL_POWER_RUNNING has no pending hys=
teresis timer that would<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * allow idle again, so a cursor update there must=
 not disallow idle;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ * otherwise idle could stay off after the cursor =
stops.<br>
&gt;=C2=A0 =C2=A0 =C2=A0+ */<br>
&gt;=C2=A0 =C2=A0 =C2=A0+static void dm_test_ism_cursor_in_full_power_leave=
s_idle(struct kunit *test)<br>
&gt;=C2=A0 =C2=A0 =C2=A0+{<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_device *a=
dev;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_crtc *acr=
tc =3D alloc_test_acrtc(test, &amp;adev);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_dm_ism_co=
nfig config =3D dm_ism_test_cursor_config;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0setup_commit_test(test,=
 acrtc, &amp;config);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0adev-&gt;dm.dc-&gt;idle=
_optimizations_allowed =3D true;<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0scoped_guard(mutex, &am=
p;adev-&gt;dm.dc_lock) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0amdgpu_dm_ism_commit_event(&amp;acrtc-&gt;ism,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, (int)acrtc-&gt;ism.current_state,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_S=
TATE_FULL_POWER_BUSY);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0amdgpu_dm_ism_commit_event(&amp;acrtc-&gt;ism,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 DM_ISM_EVENT_END_CURSOR_UPDATE);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, (int)acrtc-&gt;ism.current_state,<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_S=
TATE_FULL_POWER_RUNNING);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 0);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0KUNIT_EXPECT_TRUE(test, adev-&gt;dm.dc-&gt;idle_optimizations_allowed=
);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_flush(&am=
p;acrtc-&gt;ism);<br>
&gt;=C2=A0 =C2=A0 =C2=A0+}<br>
&gt;=C2=A0 =C2=A0 =C2=A0+<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0/**<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 * dm_test_ism_exit_from_optimized_idle_disal=
lows_idle - leaving OPTIMIZED_IDLE<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 * @test: KUnit test context<br>
&gt;=C2=A0 =C2=A0 =C2=A0@@ -1615,6 +1723,8 @@ static struct kunit_case dm_i=
sm_test_cases[] =3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_=
commit_allows_idle_on_optimized_idle),<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_=
commit_enables_sso_on_optimized_idle_sso),<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_=
commit_disallows_idle_on_timer_aborted),<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_CASE(dm_test_ism_=
cursor_in_hysteresis_disallows_idle),<br>
&gt;=C2=A0 =C2=A0 =C2=A0+=C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_CASE(dm_test_ism_=
cursor_in_full_power_leaves_idle),<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* dm_ism_dispatch_powe=
r_state previous-state arms */<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_=
exit_from_optimized_idle_disallows_idle),<br>
&gt;=C2=A0 =C2=A0 =C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_=
exit_from_sso_disallows_idle),<br>
&gt;=C2=A0 =C2=A0 =C2=A0-- <br>
&gt;=C2=A0 =C2=A0 =C2=A02.56.0<br>
&gt; <br>
<br>
</blockquote></div>

--00000000000025b1410661c06abe--
