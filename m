Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9114606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYeQkijD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AC651128D1;
	Thu,  3 Dec 2026 14:04:05 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BACAF112668
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 12:36:44 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-15dd124bbe7so405811c88.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 03 Dec 2026 04:36:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301404; cv=none;
 d=google.com; s=arc-20260327;
 b=gb27b9KqBDdbLtWa5uDK8m3+JjZ7U6ezd39BtRbxdUM1FeuOzBQOvvAS2cfpULiADv
 aSl4c3+h2Z/zXpe7pMDaFheJLg4uJIq1BVyMHf8FZs56/bG1DP96LuvzPSyucZE1WWOB
 1i3bkX2/ht+vXk71OKT+AU5SeVrvdBF1+p+ZaLzgSlsVtzdPm/hXHfsTRmko/WgPR3E3
 U6lb4J5dPg9gtwAXKfW4pkm3LRsc4SJVEkvga5tZc23ixeGdGGR8GrLrlDx9hZsuufxj
 +/DDB5fnaZxrsE74bs0BgxQLditMUpBCcqrIsbSn0K/ljMcUF2Up68muP/e0K62f78Vz
 9Zxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=p9bkk2So+DIrWMNY8JMnbydIK8rWjdGiviELlAiEk44=;
 fh=8cIWn3LrHZtuW2Hg2lA6CCbmgyYMYJke4dzZqPKxs2M=;
 b=BgnKAVsaZ3k4qoEITufjAqlNAGJbYA16VVUF2+YLkFGFTlX1lUtWB+awbAQ+tVU3m4
 uZclqMNA98RNvBbN3rzSeqInNAyfPGvyyqLSsvS/657XRAErDY+SuujA345D6fK0J6JX
 gZS4undnQ8fCX+UPwh078tSCHFTc36WMT5VQg5NId/woaKSTGuNOuMUtUgr+qe1whDTf
 TT8oPlljLDJokG0v7XZkQBs+LOLLsDDjlz915DPePDMahDaHgQ07slYROmTSAQWc5vjK
 9ToagMOETxSl0eBN8jnhFBFByEQdTNJ1lrsRJ4in+oh13aCNkpXjUi4OYgrU2ZtfsNel
 BJ3A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796301404; x=1796906204; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=p9bkk2So+DIrWMNY8JMnbydIK8rWjdGiviELlAiEk44=;
 b=LYeQkijDlM9hLWN+MXeSkLJB0uE+JlYK8ypEVHh+YvirOZlFoXtp3VHas7ZYRuBsrE
 YNr4K6IHokS2AByd4B9FEFMk43R2LEJ5GWpA2Wo6gVSz5Ym2L2CFRSMdgdUq3ckqwcf3
 xnv3dhcKPJoP5jBa65syO7bJ54t/3VgNwfjjdJw1WDefjwuzKJOox1cR+8NEa5FC6YGN
 oeZzcEJboNiXiHzmL4qN/Xj3jnfsfskOjfRlOaIWTDww4aMdHSFnn1AK/LzUAkOfYk/J
 IJYPVuK+fe1MagHJttBJCIu03LqOyfXdP3WSmE+SSZh154ZyfPA5wx2Wr8eKPe1HCJaS
 dPlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796301404; x=1796906204;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=p9bkk2So+DIrWMNY8JMnbydIK8rWjdGiviELlAiEk44=;
 b=F9if6Dj5GDUvH4wqrDzwc89aobAcWwMhg5bG/b4ZO7G0++Sh+DBLLUWNnlI28WJIXy
 K/HBSujuo1SbG8YGGX8PmaDdjULd/L4S2kHbnD5szRKr7oSPrGv6n5wU+OM9SegPwdT1
 wuPxPPn09b01dy+gbzmXSHPy1lHE+XYlM+vdbf7T6xmp0vW0twSi8W7wsA240Yx3FfJS
 f0c8ib55NpptCu28WrzTQlTw3MsYsf5KqZONdmlr97UU88aPa8K6WpPmA+WUtKEUyVPs
 veCGkVjddMDp2yx9+a6FPpc6ohgeR4s37r6WP2acxryCKEuhLxj/BgSuTZobeHQ+T7gO
 XtUA==
X-Gm-Message-State: APuU4Z9DAm+ojZzRnEYIiYhI6EVYJu64gbK8vCgSrQ07/qy4Lgcy57to
 qFntu33+aZKP0oGC120060C4aU3i5rRxRpH0wn1PuS5/QMvl5O5kqyb+AX2fqpAXJFp/abgOnG4
 rjkOOdWJWl5hNDwGDhQOfUDgni45Y4E471K+q
X-Gm-Gg: AZFdTZdhjq/jHfhXKbQ3TQaeSVnORlpjIdZdL0Q6evBNbzp4fm0sLisA747qYOETwGb
 vpVIVeIarqhXaABhvoLO9eqtlgUhhvm7QTiHHhGLGCQUDTrebBUT/cEtviWahNsSzWHH4HCT/nl
 xyXWZ99aMv5Aq0NlZjMocKtvGUO0n/sdlySMiUNTdRi0rIGz5l0Jut7BeE/Xz3besgDES1Mpz3u
 RqygqnRZK8OZDZ6+6C3LWt2VCFv5etSumpRIOHEYlPT0kaxxJwlLxwQYd8kVW+J+uaeFERJLzhw
 JUkiIryd0sh/WWOnpBM7eF5d8owwpHYaXzV5qj7LTDEZZDLchY1WqRicNvhNbV+Z5vn38OOwkmY
 UFP7KyeiVlyvMVWqe4lrmqdILI7YkQRxYERc+vG3VmQnBMe7hEmDwkWwnU9FxtykLvPzOQpN31R
 lEX/9ZFLAmmD/LBGZ18TpraBZW2wlPNOOjP2mjjWfqA9n3buOY6ay5XQ==
X-Received: by 2002:a05:7022:1587:b0:1b2:6d5b:36bc with SMTP id
 a92af1059eb24-1b5568efd35mr52626904c88.23.1796301403393; Thu, 03 Dec 2026
 04:36:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261109230147.16302-1-claudioforain@gmail.com>
 <20261116001151.28754-1-claudioforain@gmail.com>
In-Reply-To: <20261116001151.28754-1-claudioforain@gmail.com>
From: =?UTF-8?Q?Cl=C3=A1udio_Forain?= <claudioforain@gmail.com>
Date: Thu, 3 Dec 2026 06:36:32 -0600
X-Gm-Features: Aa3M54rpraOJDL6eEheD53nB26JXy2FJTrEBSIJ9Oq_jkqaw5cq42DA8C9E4FMI
Message-ID: <CAOKbSHSF6GDdoQze6bN32D8pKASjH6LUHzHJDhOzcbGidO0yeA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amd/display: Disallow idle on cursor update during
 ISM hysteresis
To: amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, alexander.deucher@amd.com, 
 ray.wu@amd.com, alex.hung@amd.com, superm1@kernel.org, siqueira@igalia.com, 
 dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000000f16d00661ba0310"
X-Mailman-Approved-At: Thu, 03 Dec 2026 14:04:01 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000000f16d00661ba0310
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello, just bumping this, double-checking if there isn't anything missing
for this submission. Thanks!

On Sun, Nov 15, 2026 at 6:14=E2=80=AFPM Claudio Forain <claudioforain@gmail=
.com>
wrote:

> [Why]
> Idle optimizations are HW-wide, but the Idle State Manager (ISM) runs per
> CRTC. With two displays, a static CRTC's ISM reaches OPTIMIZED_IDLE and
> allows idle optimizations while another CRTC is receiving legacy cursor
> updates, which hold no vblank reference. The cursor CRTC's ISM then sits =
in
> HYSTERESIS_WAITING, and BEGIN_CURSOR_UPDATE only moves it to
> HYSTERESIS_BUSY without touching idle.
>
> Every cursor update then calls dc_stream_program_cursor_attributes(),
> which exits and re-enters idle through synchronous DMUB commands. On DCNs
> that set debug.exit_idle_opt_for_cursor_updates,
> dc_stream_program_cursor_position() does the same, for up to four DMUB
> commands per cursor update under dc_lock. On Xorg with an RX 9070 XT
> (DCN401) the cursor visibly speeds up and slows down.
>
> ISM tracing on v7.3.3 while moving the cursor: of 12675 cursor updates th=
at
> started in HYSTERESIS_WAITING, 9172 ran with idle allowed; none of the 86=
6
> that started in FULL_POWER_RUNNING did, as vblank was enabled there.
>
> [How]
> When BEGIN_CURSOR_UPDATE moves a CRTC from HYSTERESIS_WAITING to
> HYSTERESIS_BUSY, disallow idle. The CRTC's hysteresis timer, re-armed on
> END_CURSOR_UPDATE, allows idle again once the cursor stops. Only idle is
> touched; static screen optimizations are left alone. FULL_POWER states
> are not changed: no timer is pending there that would allow idle again.
> The change is not DCN specific, as the cursor attributes path exits idle
> on every DCN.
>
> With this change, the same trace shows none of 22732 cursor updates
> running with idle allowed, and idle is allowed again once the cursor
> stops. Static desktop GPU power is unchanged (25.9 W average over 40 s,
> with and without the change).
>
> Add KUnit tests for the veto and for FULL_POWER_RUNNING leaving idle
> untouched.
>
> Fixes: 754003486c3c ("drm/amd/display: Add Idle state manager(ISM)")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6115
> Link: https://gitlab.freedesktop.org/drm/amd/-/issues/4906
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Claudio Forain <claudioforain@gmail.com>
> ---
>
> Notes:
>     v2:
>     - New approach. v1 allowed idle only when every CRTC was idle, which
> read
>       other CRTCs' state under only dc_lock, could leave idle disallowed
> for
>       good after a CRTC was enabled or resumed static, and broke the ISM
> KUnit
>       commit tests (all found by the sashiko.dev review). v2 keeps the
>       per-CRTC model: it only disallows idle when a cursor update starts
> on a
>       CRTC in hysteresis, and that CRTC's own timer allows it again. No
> other
>       CRTC's state is read.
>     - Call dc_allow_idle_optimizations() directly rather than
>       dm_ism_commit_idle_optimization_state(), which would also toggle th=
e
>       PSR/Replay static screen events on every cursor update. The veto
> shows
>       in the amdgpu_dm_ism_event trace as HYSTERESIS_WAITING ->
>       HYSTERESIS_BUSY on BEGIN_CURSOR_UPDATE, and in the DC IPS log with
>       dm_ism_dispatch_power_state as the caller.
>     - Add KUnit tests.
>
>     v1:
> https://lore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com/
>
>     AI assistance: Claude Code (claude-opus-5-5) helped me trace the ISM
> and
>     idle interaction, wrote the ftrace capture and analysis scripts, and
>     drafted the code change, the KUnit tests and this changelog. I review=
ed
>     all of it and ran the traces, power measurements and KUnit tests
> myself.
>     Before sending, I ran a local Sashiko review (with Claude) on v2. It
>     found a KUNIT_ASSERT inside a scoped_guard, a redundant
>     idle_optimizations_allowed check with a test that could not fail, and
>     a changelog that understated which DCNs are affected; all are fixed
> here.
>
>     Tested:
>     - RX 9070 XT (DCN401), Xorg, two DP displays (240 Hz, and 60 Hz
> rotated),
>       patch applied to v7.3.3: the ISM traces in the changelog, plus afte=
r
>       DPMS off/on and after a modeset of the 60 Hz display. In both, idle
> was
>       allowed again after the cursor stopped and no cursor update ran wit=
h
>       idle allowed.
>     - ISM KUnit suite on amd-staging-drm-next (UML): all pass.
>
>     Not tested:
>     - Suspend/resume: CONFIG_SUSPEND is not set on this machine, so I cou=
ld
>       not test it as I said I would in the v1 thread.
>     - Other DCNs and APUs. With IPS, idle now stays off for the hysteresi=
s
>       window while the cursor moves instead of being exited and re-entere=
d
> on
>       every update; I have not measured the power impact there.
>     - PSR/Replay panels and Wayland compositors.
>
>  .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |  17 +++
>  .../amdgpu_dm/tests/amdgpu_dm_ism_test.c      | 110 ++++++++++++++++++
>  2 files changed, 127 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> index 127eaba4de..21eeae66cb 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> @@ -401,6 +401,23 @@ static enum amdgpu_dm_ism_event
> dm_ism_dispatch_power_state(
>                         mod_delayed_work(system_dfl_wq, &ism->delayed_wor=
k,
>                                          nsecs_to_jiffies(delay_ns));
>                 break;
> +       case DM_ISM_STATE_HYSTERESIS_BUSY:
> +               /*
> +                * Idle optimizations are HW-wide, so another CRTC's ISM
> may have
> +                * allowed them while this CRTC was still in hysteresis.
> Every
> +                * cursor update would then exit and re-enter idle throug=
h
> DMUB.
> +                * Disallow idle when a cursor update starts here; this
> CRTC's
> +                * hysteresis timer, re-armed on END_CURSOR_UPDATE, allow=
s
> it
> +                * again once the cursor stops. Only idle is touched, not
> static
> +                * screen optimizations.
> +                */
> +               if (ism->previous_state =3D=3D
> DM_ISM_STATE_HYSTERESIS_WAITING) {
> +                       struct amdgpu_crtc *acrtc =3D
> ism_to_amdgpu_crtc(ism);
> +                       struct dc *dc =3D drm_to_adev(acrtc->base.dev
> )->dm.dc;
> +
> +                       dc_allow_idle_optimizations(dc, false);
> +               }
> +               break;
>         case DM_ISM_STATE_OPTIMIZED_IDLE:
>                 sso_delay_ns =3D dm_ism_get_sso_delay(ism,
> acrtc_state->stream);
>                 if (sso_delay_ns > 0) {
> diff --git
> a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
> index a9c6485e2a..6c51129826 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
> @@ -1375,6 +1375,114 @@ static void
> dm_test_ism_commit_disallows_idle_on_timer_aborted(struct kunit *tes
>         amdgpu_dm_ism_flush(&acrtc->ism);
>  }
>
> +/*
> + * Config and history shared by the cursor tests below: a non-zero
> idle-allow
> + * delay parks the FSM in HYSTERESIS_WAITING, and sso_num_frames =3D 0 l=
ets
> the
> + * timer cascade straight to OPTIMIZED_IDLE_SSO.
> + */
> +static const struct amdgpu_dm_ism_config dm_ism_test_cursor_config =3D {
> +       .filter_num_frames =3D 5,
> +       .filter_entry_count =3D 3,
> +       .activation_num_delay_frames =3D 10,
> +       .filter_history_size =3D 8,
> +       .filter_old_history_threshold =3D 0,
> +       .sso_num_frames =3D 0,
> +};
> +
> +/**
> + * dm_test_ism_cursor_in_hysteresis_disallows_idle - cursor vetoes
> foreign idle
> + * @test: KUnit test context
> + *
> + * Idle optimizations are HW-wide; here another CRTC is modelled as havi=
ng
> + * allowed them while this CRTC waits in HYSTERESIS_WAITING. A cursor
> update
> + * (BEGIN_CURSOR_UPDATE -> HYSTERESIS_BUSY) must disallow idle so that
> cursor
> + * programming does not exit and re-enter idle per update.
> END_CURSOR_UPDATE
> + * must re-arm the hysteresis timer without re-allowing, and the timer
> must
> + * allow idle again.
> + */
> +static void dm_test_ism_cursor_in_hysteresis_disallows_idle(struct kunit
> *test)
> +{
> +       struct amdgpu_device *adev;
> +       struct amdgpu_crtc *acrtc =3D alloc_test_acrtc(test, &adev);
> +       struct amdgpu_dm_ism_config config =3D dm_ism_test_cursor_config;
> +       struct dc_stream_state *stream;
> +
> +       stream =3D setup_commit_test(test, acrtc, &config);
> +       setup_idle_delay_history(&acrtc->ism, stream);
> +
> +       scoped_guard(mutex, &adev->dm.dc_lock) {
> +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> +
> DM_ISM_EVENT_ENTER_IDLE_REQUESTED);
> +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
> +                               (int)DM_ISM_STATE_HYSTERESIS_WAITING);
> +
> +               /* Another CRTC's ISM allowed HW-wide idle. */
> +               adev->dm.dc->idle_optimizations_allowed =3D true;
> +
> +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> +
> DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
> +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
> +                               (int)DM_ISM_STATE_HYSTERESIS_BUSY);
> +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
> +               KUNIT_EXPECT_FALSE(test, dm_ism_test_idle.last_allow);
> +               KUNIT_EXPECT_FALSE(test,
> adev->dm.dc->idle_optimizations_allowed);
> +
> +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> +                                          DM_ISM_EVENT_END_CURSOR_UPDATE=
);
> +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
> +                               (int)DM_ISM_STATE_HYSTERESIS_WAITING);
> +               KUNIT_EXPECT_TRUE(test,
> delayed_work_pending(&acrtc->ism.delayed_work));
> +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
> +               KUNIT_EXPECT_FALSE(test,
> adev->dm.dc->idle_optimizations_allowed);
> +
> +               /* Run the hysteresis timer's event by hand. */
> +               cancel_delayed_work(&acrtc->ism.delayed_work);
> +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> +                                          DM_ISM_EVENT_TIMER_ELAPSED);
> +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
> +                               (int)DM_ISM_STATE_OPTIMIZED_IDLE_SSO);
> +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 2);
> +               KUNIT_EXPECT_TRUE(test, dm_ism_test_idle.last_allow);
> +               KUNIT_EXPECT_TRUE(test,
> adev->dm.dc->idle_optimizations_allowed);
> +       }
> +
> +       amdgpu_dm_ism_flush(&acrtc->ism);
> +}
> +
> +/**
> + * dm_test_ism_cursor_in_full_power_leaves_idle - FULL_POWER cursor is a
> no-op
> + * @test: KUnit test context
> + *
> + * A CRTC in FULL_POWER_RUNNING has no pending hysteresis timer that wou=
ld
> + * allow idle again, so a cursor update there must not disallow idle;
> + * otherwise idle could stay off after the cursor stops.
> + */
> +static void dm_test_ism_cursor_in_full_power_leaves_idle(struct kunit
> *test)
> +{
> +       struct amdgpu_device *adev;
> +       struct amdgpu_crtc *acrtc =3D alloc_test_acrtc(test, &adev);
> +       struct amdgpu_dm_ism_config config =3D dm_ism_test_cursor_config;
> +
> +       setup_commit_test(test, acrtc, &config);
> +       adev->dm.dc->idle_optimizations_allowed =3D true;
> +
> +       scoped_guard(mutex, &adev->dm.dc_lock) {
> +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> +
> DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
> +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
> +                               (int)DM_ISM_STATE_FULL_POWER_BUSY);
> +               amdgpu_dm_ism_commit_event(&acrtc->ism,
> +                                          DM_ISM_EVENT_END_CURSOR_UPDATE=
);
> +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
> +                               (int)DM_ISM_STATE_FULL_POWER_RUNNING);
> +
> +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 0);
> +               KUNIT_EXPECT_TRUE(test,
> adev->dm.dc->idle_optimizations_allowed);
> +       }
> +
> +       amdgpu_dm_ism_flush(&acrtc->ism);
> +}
> +
>  /**
>   * dm_test_ism_exit_from_optimized_idle_disallows_idle - leaving
> OPTIMIZED_IDLE
>   * @test: KUnit test context
> @@ -1615,6 +1723,8 @@ static struct kunit_case dm_ism_test_cases[] =3D {
>         KUNIT_CASE(dm_test_ism_commit_allows_idle_on_optimized_idle),
>         KUNIT_CASE(dm_test_ism_commit_enables_sso_on_optimized_idle_sso),
>         KUNIT_CASE(dm_test_ism_commit_disallows_idle_on_timer_aborted),
> +       KUNIT_CASE(dm_test_ism_cursor_in_hysteresis_disallows_idle),
> +       KUNIT_CASE(dm_test_ism_cursor_in_full_power_leaves_idle),
>         /* dm_ism_dispatch_power_state previous-state arms */
>         KUNIT_CASE(dm_test_ism_exit_from_optimized_idle_disallows_idle),
>         KUNIT_CASE(dm_test_ism_exit_from_sso_disallows_idle),
> --
> 2.56.0
>
>

--0000000000000f16d00661ba0310
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello, just bumping this, double-checking if there isn&#39=
;t anything missing for this submission. Thanks!</div><br><div class=3D"gma=
il_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Su=
n, Nov 15, 2026 at 6:14=E2=80=AFPM Claudio Forain &lt;<a href=3D"mailto:cla=
udioforain@gmail.com">claudioforain@gmail.com</a>&gt; wrote:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex">[Why]<br>
Idle optimizations are HW-wide, but the Idle State Manager (ISM) runs per<b=
r>
CRTC. With two displays, a static CRTC&#39;s ISM reaches OPTIMIZED_IDLE and=
<br>
allows idle optimizations while another CRTC is receiving legacy cursor<br>
updates, which hold no vblank reference. The cursor CRTC&#39;s ISM then sit=
s in<br>
HYSTERESIS_WAITING, and BEGIN_CURSOR_UPDATE only moves it to<br>
HYSTERESIS_BUSY without touching idle.<br>
<br>
Every cursor update then calls dc_stream_program_cursor_attributes(),<br>
which exits and re-enters idle through synchronous DMUB commands. On DCNs<b=
r>
that set debug.exit_idle_opt_for_cursor_updates,<br>
dc_stream_program_cursor_position() does the same, for up to four DMUB<br>
commands per cursor update under dc_lock. On Xorg with an RX 9070 XT<br>
(DCN401) the cursor visibly speeds up and slows down.<br>
<br>
ISM tracing on v7.3.3 while moving the cursor: of 12675 cursor updates that=
<br>
started in HYSTERESIS_WAITING, 9172 ran with idle allowed; none of the 866<=
br>
that started in FULL_POWER_RUNNING did, as vblank was enabled there.<br>
<br>
[How]<br>
When BEGIN_CURSOR_UPDATE moves a CRTC from HYSTERESIS_WAITING to<br>
HYSTERESIS_BUSY, disallow idle. The CRTC&#39;s hysteresis timer, re-armed o=
n<br>
END_CURSOR_UPDATE, allows idle again once the cursor stops. Only idle is<br=
>
touched; static screen optimizations are left alone. FULL_POWER states<br>
are not changed: no timer is pending there that would allow idle again.<br>
The change is not DCN specific, as the cursor attributes path exits idle<br=
>
on every DCN.<br>
<br>
With this change, the same trace shows none of 22732 cursor updates<br>
running with idle allowed, and idle is allowed again once the cursor<br>
stops. Static desktop GPU power is unchanged (25.9 W average over 40 s,<br>
with and without the change).<br>
<br>
Add KUnit tests for the veto and for FULL_POWER_RUNNING leaving idle<br>
untouched.<br>
<br>
Fixes: 754003486c3c (&quot;drm/amd/display: Add Idle state manager(ISM)&quo=
t;)<br>
Closes: <a href=3D"https://gitlab.freedesktop.org/drm/amd/-/issues/6115" re=
l=3D"noreferrer" target=3D"_blank">https://gitlab.freedesktop.org/drm/amd/-=
/issues/6115</a><br>
Link: <a href=3D"https://gitlab.freedesktop.org/drm/amd/-/issues/4906" rel=
=3D"noreferrer" target=3D"_blank">https://gitlab.freedesktop.org/drm/amd/-/=
issues/4906</a><br>
Assisted-by: Claude:claude-opus-5-5<br>
Signed-off-by: Claudio Forain &lt;<a href=3D"mailto:claudioforain@gmail.com=
" target=3D"_blank">claudioforain@gmail.com</a>&gt;<br>
---<br>
<br>
Notes:<br>
=C2=A0 =C2=A0 v2:<br>
=C2=A0 =C2=A0 - New approach. v1 allowed idle only when every CRTC was idle=
, which read<br>
=C2=A0 =C2=A0 =C2=A0 other CRTCs&#39; state under only dc_lock, could leave=
 idle disallowed for<br>
=C2=A0 =C2=A0 =C2=A0 good after a CRTC was enabled or resumed static, and b=
roke the ISM KUnit<br>
=C2=A0 =C2=A0 =C2=A0 commit tests (all found by the <a href=3D"http://sashi=
ko.dev" rel=3D"noreferrer" target=3D"_blank">sashiko.dev</a> review). v2 ke=
eps the<br>
=C2=A0 =C2=A0 =C2=A0 per-CRTC model: it only disallows idle when a cursor u=
pdate starts on a<br>
=C2=A0 =C2=A0 =C2=A0 CRTC in hysteresis, and that CRTC&#39;s own timer allo=
ws it again. No other<br>
=C2=A0 =C2=A0 =C2=A0 CRTC&#39;s state is read.<br>
=C2=A0 =C2=A0 - Call dc_allow_idle_optimizations() directly rather than<br>
=C2=A0 =C2=A0 =C2=A0 dm_ism_commit_idle_optimization_state(), which would a=
lso toggle the<br>
=C2=A0 =C2=A0 =C2=A0 PSR/Replay static screen events on every cursor update=
. The veto shows<br>
=C2=A0 =C2=A0 =C2=A0 in the amdgpu_dm_ism_event trace as HYSTERESIS_WAITING=
 -&gt;<br>
=C2=A0 =C2=A0 =C2=A0 HYSTERESIS_BUSY on BEGIN_CURSOR_UPDATE, and in the DC =
IPS log with<br>
=C2=A0 =C2=A0 =C2=A0 dm_ism_dispatch_power_state as the caller.<br>
=C2=A0 =C2=A0 - Add KUnit tests.<br>
<br>
=C2=A0 =C2=A0 v1: <a href=3D"https://lore.kernel.org/r/20261109230147.16302=
-1-claudioforain@gmail.com/" rel=3D"noreferrer" target=3D"_blank">https://l=
ore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com/</a><br>
<br>
=C2=A0 =C2=A0 AI assistance: Claude Code (claude-opus-5-5) helped me trace =
the ISM and<br>
=C2=A0 =C2=A0 idle interaction, wrote the ftrace capture and analysis scrip=
ts, and<br>
=C2=A0 =C2=A0 drafted the code change, the KUnit tests and this changelog. =
I reviewed<br>
=C2=A0 =C2=A0 all of it and ran the traces, power measurements and KUnit te=
sts myself.<br>
=C2=A0 =C2=A0 Before sending, I ran a local Sashiko review (with Claude) on=
 v2. It<br>
=C2=A0 =C2=A0 found a KUNIT_ASSERT inside a scoped_guard, a redundant<br>
=C2=A0 =C2=A0 idle_optimizations_allowed check with a test that could not f=
ail, and<br>
=C2=A0 =C2=A0 a changelog that understated which DCNs are affected; all are=
 fixed here.<br>
<br>
=C2=A0 =C2=A0 Tested:<br>
=C2=A0 =C2=A0 - RX 9070 XT (DCN401), Xorg, two DP displays (240 Hz, and 60 =
Hz rotated),<br>
=C2=A0 =C2=A0 =C2=A0 patch applied to v7.3.3: the ISM traces in the changel=
og, plus after<br>
=C2=A0 =C2=A0 =C2=A0 DPMS off/on and after a modeset of the 60 Hz display. =
In both, idle was<br>
=C2=A0 =C2=A0 =C2=A0 allowed again after the cursor stopped and no cursor u=
pdate ran with<br>
=C2=A0 =C2=A0 =C2=A0 idle allowed.<br>
=C2=A0 =C2=A0 - ISM KUnit suite on amd-staging-drm-next (UML): all pass.<br=
>
<br>
=C2=A0 =C2=A0 Not tested:<br>
=C2=A0 =C2=A0 - Suspend/resume: CONFIG_SUSPEND is not set on this machine, =
so I could<br>
=C2=A0 =C2=A0 =C2=A0 not test it as I said I would in the v1 thread.<br>
=C2=A0 =C2=A0 - Other DCNs and APUs. With IPS, idle now stays off for the h=
ysteresis<br>
=C2=A0 =C2=A0 =C2=A0 window while the cursor moves instead of being exited =
and re-entered on<br>
=C2=A0 =C2=A0 =C2=A0 every update; I have not measured the power impact the=
re.<br>
=C2=A0 =C2=A0 - PSR/Replay panels and Wayland compositors.<br>
<br>
=C2=A0.../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |=C2=A0 17 +++<br>
=C2=A0.../amdgpu_dm/tests/amdgpu_dm_ism_test.c=C2=A0 =C2=A0 =C2=A0 | 110 ++=
++++++++++++++++<br>
=C2=A02 files changed, 127 insertions(+)<br>
<br>
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c b/driver=
s/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c<br>
index 127eaba4de..21eeae66cb 100644<br>
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c<br>
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c<br>
@@ -401,6 +401,23 @@ static enum amdgpu_dm_ism_event dm_ism_dispatch_power_=
state(<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 mod_delayed_work(system_dfl_wq, &amp;ism-&gt;delayed_work,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ns=
ecs_to_jiffies(delay_ns));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0case DM_ISM_STATE_HYSTERESIS_BUSY:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Idle optimizatio=
ns are HW-wide, so another CRTC&#39;s ISM may have<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * allowed them whi=
le this CRTC was still in hysteresis. Every<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * cursor update wo=
uld then exit and re-enter idle through DMUB.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Disallow idle wh=
en a cursor update starts here; this CRTC&#39;s<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * hysteresis timer=
, re-armed on END_CURSOR_UPDATE, allows it<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * again once the c=
ursor stops. Only idle is touched, not static<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * screen optimizat=
ions.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ism-&gt;previou=
s_state =3D=3D DM_ISM_STATE_HYSTERESIS_WAITING) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0struct amdgpu_crtc *acrtc =3D ism_to_amdgpu_crtc(ism);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0struct dc *dc =3D drm_to_adev(acrtc-&gt;<a href=3D"http://base.de=
v" rel=3D"noreferrer" target=3D"_blank">base.dev</a>)-&gt;dm.dc;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0dc_allow_idle_optimizations(dc, false);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case DM_ISM_STATE_OPTIMIZED_IDLE:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sso_delay_ns =3D dm=
_ism_get_sso_delay(ism, acrtc_state-&gt;stream);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (sso_delay_ns &g=
t; 0) {<br>
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test=
.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c<br>
index a9c6485e2a..6c51129826 100644<br>
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c<br>
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c<br>
@@ -1375,6 +1375,114 @@ static void dm_test_ism_commit_disallows_idle_on_ti=
mer_aborted(struct kunit *tes<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 amdgpu_dm_ism_flush(&amp;acrtc-&gt;ism);<br>
=C2=A0}<br>
<br>
+/*<br>
+ * Config and history shared by the cursor tests below: a non-zero idle-al=
low<br>
+ * delay parks the FSM in HYSTERESIS_WAITING, and sso_num_frames =3D 0 let=
s the<br>
+ * timer cascade straight to OPTIMIZED_IDLE_SSO.<br>
+ */<br>
+static const struct amdgpu_dm_ism_config dm_ism_test_cursor_config =3D {<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.filter_num_frames =3D 5,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.filter_entry_count =3D 3,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.activation_num_delay_frames =3D 10,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.filter_history_size =3D 8,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.filter_old_history_threshold =3D 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0.sso_num_frames =3D 0,<br>
+};<br>
+<br>
+/**<br>
+ * dm_test_ism_cursor_in_hysteresis_disallows_idle - cursor vetoes foreign=
 idle<br>
+ * @test: KUnit test context<br>
+ *<br>
+ * Idle optimizations are HW-wide; here another CRTC is modelled as having=
<br>
+ * allowed them while this CRTC waits in HYSTERESIS_WAITING. A cursor upda=
te<br>
+ * (BEGIN_CURSOR_UPDATE -&gt; HYSTERESIS_BUSY) must disallow idle so that =
cursor<br>
+ * programming does not exit and re-enter idle per update. END_CURSOR_UPDA=
TE<br>
+ * must re-arm the hysteresis timer without re-allowing, and the timer mus=
t<br>
+ * allow idle again.<br>
+ */<br>
+static void dm_test_ism_cursor_in_hysteresis_disallows_idle(struct kunit *=
test)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_device *adev;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_crtc *acrtc =3D alloc_test_acrtc(=
test, &amp;adev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_dm_ism_config config =3D dm_ism_t=
est_cursor_config;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct dc_stream_state *stream;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0stream =3D setup_commit_test(test, acrtc, &amp;=
config);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0setup_idle_delay_history(&amp;acrtc-&gt;ism, st=
ream);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0scoped_guard(mutex, &amp;adev-&gt;dm.dc_lock) {=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_commi=
t_event(&amp;acrtc-&gt;ism,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 D=
M_ISM_EVENT_ENTER_IDLE_REQUESTED);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, (int)acrtc-&gt;ism.current_state,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_STATE_HYSTERESIS_WAITING)=
;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Another CRTC&#39=
;s ISM allowed HW-wide idle. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0adev-&gt;dm.dc-&gt;=
idle_optimizations_allowed =3D true;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_commi=
t_event(&amp;acrtc-&gt;ism,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 D=
M_ISM_EVENT_BEGIN_CURSOR_UPDATE);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, (int)acrtc-&gt;ism.current_state,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_STATE_HYSTERESIS_BUSY);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, dm_ism_test_idle.calls, 1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_FALSE(=
test, dm_ism_test_idle.last_allow);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_FALSE(=
test, adev-&gt;dm.dc-&gt;idle_optimizations_allowed);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_commi=
t_event(&amp;acrtc-&gt;ism,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 D=
M_ISM_EVENT_END_CURSOR_UPDATE);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, (int)acrtc-&gt;ism.current_state,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_STATE_HYSTERESIS_WAITING)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_TRUE(t=
est, delayed_work_pending(&amp;acrtc-&gt;ism.delayed_work));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, dm_ism_test_idle.calls, 1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_FALSE(=
test, adev-&gt;dm.dc-&gt;idle_optimizations_allowed);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Run the hysteres=
is timer&#39;s event by hand. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cancel_delayed_work=
(&amp;acrtc-&gt;ism.delayed_work);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_commi=
t_event(&amp;acrtc-&gt;ism,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 D=
M_ISM_EVENT_TIMER_ELAPSED);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, (int)acrtc-&gt;ism.current_state,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_STATE_OPTIMIZED_IDLE_SSO)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, dm_ism_test_idle.calls, 2);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_TRUE(t=
est, dm_ism_test_idle.last_allow);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_TRUE(t=
est, adev-&gt;dm.dc-&gt;idle_optimizations_allowed);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_flush(&amp;acrtc-&gt;ism);<br>
+}<br>
+<br>
+/**<br>
+ * dm_test_ism_cursor_in_full_power_leaves_idle - FULL_POWER cursor is a n=
o-op<br>
+ * @test: KUnit test context<br>
+ *<br>
+ * A CRTC in FULL_POWER_RUNNING has no pending hysteresis timer that would=
<br>
+ * allow idle again, so a cursor update there must not disallow idle;<br>
+ * otherwise idle could stay off after the cursor stops.<br>
+ */<br>
+static void dm_test_ism_cursor_in_full_power_leaves_idle(struct kunit *tes=
t)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_device *adev;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_crtc *acrtc =3D alloc_test_acrtc(=
test, &amp;adev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct amdgpu_dm_ism_config config =3D dm_ism_t=
est_cursor_config;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0setup_commit_test(test, acrtc, &amp;config);<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0adev-&gt;dm.dc-&gt;idle_optimizations_allowed =
=3D true;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0scoped_guard(mutex, &amp;adev-&gt;dm.dc_lock) {=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_commi=
t_event(&amp;acrtc-&gt;ism,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 D=
M_ISM_EVENT_BEGIN_CURSOR_UPDATE);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, (int)acrtc-&gt;ism.current_state,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_STATE_FULL_POWER_BUSY);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_commi=
t_event(&amp;acrtc-&gt;ism,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 D=
M_ISM_EVENT_END_CURSOR_UPDATE);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, (int)acrtc-&gt;ism.current_state,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(int)DM_ISM_STATE_FULL_POWER_RUNNING)=
;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_EQ(tes=
t, dm_ism_test_idle.calls, 0);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_EXPECT_TRUE(t=
est, adev-&gt;dm.dc-&gt;idle_optimizations_allowed);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_dm_ism_flush(&amp;acrtc-&gt;ism);<br>
+}<br>
+<br>
=C2=A0/**<br>
=C2=A0 * dm_test_ism_exit_from_optimized_idle_disallows_idle - leaving OPTI=
MIZED_IDLE<br>
=C2=A0 * @test: KUnit test context<br>
@@ -1615,6 +1723,8 @@ static struct kunit_case dm_ism_test_cases[] =3D {<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_commit_allows_idle_on_op=
timized_idle),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_commit_enables_sso_on_op=
timized_idle_sso),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_commit_disallows_idle_on=
_timer_aborted),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_CASE(dm_test_ism_cursor_in_hysteresis_dis=
allows_idle),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0KUNIT_CASE(dm_test_ism_cursor_in_full_power_lea=
ves_idle),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* dm_ism_dispatch_power_state previous-state a=
rms */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_exit_from_optimized_idle=
_disallows_idle),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 KUNIT_CASE(dm_test_ism_exit_from_sso_disallows_=
idle),<br>
-- <br>
2.56.0<br>
<br>
</blockquote></div>

--0000000000000f16d00661ba0310--
