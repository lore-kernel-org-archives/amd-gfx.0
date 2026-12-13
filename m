Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B6E606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 23:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuIYzN2g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4854A10EB5E;
	Sun, 13 Dec 2026 23:15:40 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA31E10EB5E
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 23:15:33 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so955565e9.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 15:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797203732; cv=none;
 d=google.com; s=arc-20260327;
 b=N40QmYyixNZ9X3eN1nYLx7/1DDAp7ge4Ga3BVZ/flTTJYZhT+U8MjzyXpbmzB7+OqI
 LeQd4IcycOfRrUVjInF9eDZQapqhSV7vdRvzEcrG/wDccl+y1L4IirJt5ANZa2QYcUG6
 Nk+7Z/7yPHS+Ea/Y2DSR3p4VgkN0V03sw2uUGAJrru+YJ92lAroL7tSnjzbqc+xaGiIQ
 V9Ldsf+qXnJ2o4B7YzhJh9QVoQlz/vo+ou3ZQzZ9IMz40XaK5g9OcWRAzAOtOCVWdZHZ
 NzoEMyBZBKAXbPSYRcXGvApxRm8w1zS7gny69eXAvGxljuPpon1kPbwCOyqBWe31q5Pr
 KYgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=uq3wkMv5SPmXaA07UTOPAW69TY6eIvataO/8H1H17kM=;
 fh=Qr1w6rBFZOsBXZYxW6vIVaqyjZr74KUJeyC2hd7acVU=;
 b=lsh9Qp5j9e8tFd21gcOGFNFO9fE9PlE7mb7UsQHkp9fJJcbts0/GJ2zp9k9uGYc4v1
 HjAaK3OyiA0/NFCEnemfZdS6GaiW82fD2VjsUPX3uq8CgjqWIGpKvQ2wsA541jteGnDM
 zEHz3KbzIJHeuCV/gcbwTe0cqrOQxaSU0iQm7RNeIv+gwAPt7mlAgs8rYyzD/DJSpU2g
 tQztr/FEj7pNfY3edqJLxIJIyFjBrSS9qc0LJv6aaYc4GAZvlQdVqiBH/aOsh1qhmbZs
 HZZgi9uyykcWRIO0CvQSJyWXA1L5ia/dlrGTAPUN8P89DIR8ZPBzArYhF6wAd15cktXA
 cEuA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797203732; x=1797808532; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uq3wkMv5SPmXaA07UTOPAW69TY6eIvataO/8H1H17kM=;
 b=wuIYzN2gnq40l8Q3kiXUwMoclSwBo6nFfIqLPqyqSK9yXtmXmJ2y4ryNMziG90hU4t
 iCGb6Q43pd0uULiX1asNAEFG0xaG/c3X/OpyHSKgh4rX5mysUODmbBLkvyBHH4B0zira
 e5RR9VWJK3KTp3GFFBF1OTArBlNZ5dx6KHFISqTDJiLXgGS3X13SchYTcSyMcDb9SPsQ
 oW029nv7GUv5Kqm3jUwAmF1ldS8avyucQIy2z8cJpCoAJOYALX8PVxWL1rjcxehS42yr
 9feonglGXuRZ/ic2BnLosHhYCfoPN2WzDPqvGSj2tf6BsA0svQhisTg6Wl2ws0+SEovc
 WmOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797203732; x=1797808532;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uq3wkMv5SPmXaA07UTOPAW69TY6eIvataO/8H1H17kM=;
 b=q7eUi8g72n+Io2Kn5DwpqqKa+JahRC9FnsJFYv07oyooc8UXcJSQdrg3Dw2f5f4Oc9
 GrpLPzri7UY8nGzIHL6q03EFUzAqwrqcljXfWA9/hkdks64m+bx1otUJGH93j0d2A2wK
 fw4P0cnWkhaMRcgCr/139uOUpvSk4i3a7XfhDa3MinAJX9piu8Pl0RUrPJL9e4tan2Ch
 doVI78AXJ1Ru8qaIE4Ni7jwb5bmgBAR+c3GgP+C8EFzefGZRXPbGjHbdf6x+w5wif3y7
 eQyYWreWeL5wGMY9qHzxj6zEMln/4AttMnNByfk68WZ/NaMBfRiGRm5fiiPzhZOrn57B
 Jiuw==
X-Gm-Message-State: APuU4Z+EaQEFl1FHJsM062YwbYwHtZsp2MqTUYZmo9Y0/hIt5GStpF0j
 djuFqLpsz3zHtUM9uFSVwGi9nlRqH+qoxS0DdPHwJ+h/EuDsoI+IpbYUdqjSaz9rBbBp+Ng1m15
 3KpFb5Mu1F5TCFiWO4MzR1FbPuIWedfs+Rsrt
X-Gm-Gg: AZFdTZdGXIhu32dIwxfI/+1dAkeX4i4Hl8s998zRvE30tF82+dGYPrAPI/na0Iq5puF
 vyPVWnhLcmpieAoisJW53bnr1xIO8HIyZ/VK9mArpmZo4PhqlBIG9c7KPEgDMHj//jwMvJ7r3WM
 f2KyYmOrKKrUjn3Lv62B4JiNC+Hk7rMBfXHZUsZUdx4d2pKUzGd0nTaDvzPjzye9iT0IsTQ5omz
 PC7RLYEGhc7rg/rnH9+bI6SchgoD/CJ6MU25lZ4FXB4+UhFBb4PjZOy2wsq1n0FjdDx7uzELH0Z
 4c2KhWhWk1WuvZS/RVPB8l3tkm7WXq69aFEVKR+R5S8evhED4PKDsNMay0VGAwLk3AelXzUleJB
 gMDlU/GkwN8I82JYrBaWGMQLmaaBhwPyswx+z0uBVnRGnbLqdaulfTLpRdSKDzbmFLeSsdZHEwe
 iwcrdq
X-Received: by 2002:a05:600c:4790:b0:4bd:8462:77e6 with SMTP id
 5b1f17b1804b1-4bd84627969mr4148175e9.6.1797203732143; Sun, 13 Dec 2026
 15:15:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213221627.25841-1-tribbin@gmail.com>
 <sashiko-outbox-267358@kernel.org>
In-Reply-To: <sashiko-outbox-267358@kernel.org>
From: Robin van Westrenen <tribbin@gmail.com>
Date: Mon, 14 Dec 2026 00:15:21 +0100
X-Gm-Features: Aa3M54oqZISXDTXJ8DZEK65zwrZ9W50AF8fGCf27s6Dxn-y_e2XEPJrp4lBdHXE
Message-ID: <CAF2PE3Z-VUodArmfNYG5VepKE0hBeS_AGV+bvWfkibbdy_sAEg@mail.gmail.com>
Subject: Re: [PATCH v5] drm/amd/display: skip the UCLK min=max pin on S3 resume
To: amd-gfx@lists.freedesktop.org, sashiko-bot@kernel.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>
Content-Type: multipart/alternative; boundary="0000000000000b20c106628c1ae2"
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000000b20c106628c1ae2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for the detailed review. Responding point by point. The code
is unchanged here; the observations are from testing on the reported
hardware (RX 6950 XT / Navi 21, one 3440x1440@165 panel) with a custom
kernel built from this tree (7.2.0-uclk+), probes on dcn3_update_clocks
and the SMU hard-min path.

1. Two-phase resume disarm / premature clear

The concern rests on dc->current_state having zero streams after
resume, so the first dc_commit_streams() validates with plane_count =3D=3D
0 and dlg forces p_state_change_support =3D true, arming and immediately
clearing the guard before the real planes attach.

I believe the premise does not hold for S3: the D3 case of
dc_set_power_state() does not call dc_state_destruct() (only the deeper
power-off case does), so current_state and its streams survive across
S3. More directly, in every recorded resume the first post-resume
dcn3_update_clocks() call arms the guard on the force_reset path and
commits the p_state_change_support 1->0 transient within that same
call, skipping the pin there; the following call still shows the guard
armed (uclk_guard=3D1) with pss=3D0. An arm-then-clear call never appears
in any of the six patched resumes or the 0-display-resume + hotplug
case. The 1920x1080 viewport cap applies to plane-less pipes; in the
observed resume sequence the first commit carries planes, so that path
does not run ahead of the transient.

If a resume ordering exists on other hardware where the first commit is
plane-less, I would like to see it =E2=80=94 on the reported hardware the g=
uard
survives to the FAMS-entry call in every case.

2. One-shot scope, the second send, and the commit-message trace

Correct that the guard skips at most one 1->0 transition per resume and
that a commit whose context has fw_based_mclk_switching clear is not
skipped. Both are intentional:

- The skip is scoped to the FAMS-entry override because that is the
  send whose release failed in the reproduction. The second 1124 send
  in the repro trace came 16 s later, after pss had flapped back to 1
  and dropped again =E2=80=94 part of the stuck-state instability, not an
  independent trigger. With the entry pin skipped the instability never
  developed: six consecutive S3 cycles recovered to pss=3D1/fams=3D1 in
  ~80-110 ms via a single 96 MHz supported-branch send, with zero
  min=3Dmax=3D1124 sends in every trace.

- The fams-clear case is deliberate: a mode that genuinely lacks P-State
  switching (context fams=3D0) must keep the stock pin, because its
  dummy-P-State watermarks assume a pinned UCLK. Skipping there would
  reintroduce the unprogrammed-UCLK problem the fams requirement was
  added to prevent.

The one-shot scope is stated in the commit message ("the first 1-to-0
transition"); a later drop of support sends the stock pin again by
design.

3. FAMS-entry watermark / delegation contract

Agreed: skipping the entry pin leaves a window where the dummy-P-State
watermarks assume a pinned UCLK while the SMU is not pinned. The commit
message records this as an accepted, bounded gap. The trade-off is
deliberate: in the release-failure case the stock pin is what latches
UCLK at the top of the table (the reported bug =E2=80=94 ~38 W idle instead=
 of
~16 W), whereas the skip leaves UCLK at its post-resume level for the
~100 ms window until the supported branch reprograms it. No underflow,
flicker, or corruption was observed in the six resumes or the hotplug
case, but I agree this is the main theoretical risk of the approach.

4. dc_lock_memory_clock_frequency

Valid observation: dcn3_set_hard_min_memclk(current_mode=3Dtrue) reads
clks.p_state_change_support and pins the top of the table when false,
outside the guard's scope. That path never fired during the tested
resumes (zero 1124 sends in all traces), and it is stock behavior for
pss=3Dfalse modes; extending the guard to it would widen the deviation
from stock. Noted for the record; happy to cover it in a follow-up if
maintainers consider it warranted.

5. Root cause and placement

Agreed the guard is a bounded workaround, not a root fix. The
reproduction's failure is the release of the entry pin after resume =E2=80=
=94
and in an earlier episode an SMU-side hold where the driver requested
456 and the sensor stayed at 1124. Why pss/fams read clear after resume
is still not established (bandwidth re-establishment vs SMU
re-advertisement). The alternative direction is fixing the resume
re-init / release path rather than suppressing the entry send; this
patch was kept scoped and reversible for that reason.

Questions for maintainers:

- Is the bounded FAMS-entry skip acceptable, or should the fix target
  the release path / SMU re-advertisement after resume instead?
- Should the guard also cover dc_lock_memory_clock_frequency()?

Probe-trace excerpts (ftrace kprobes at dcn3_update_clocks entry and
dcn30_smu_set_hard_min_by_freq; uclkupd fields are the entry snapshot =E2=
=80=94
pstate/prev_pstate: clks p_state_change_support, fams: clks
fw_based_mclk_switching, uclk_guard: resume_uclk_pin_guard, cfams:
context fw_based_mclk_switching; uclkmin clk=3D2 is PPCLK_UCLK):

S3 resume, one of the six patched cycles:

      KMS thread-2695    [011] .....   106.767459: uclkupd:
(dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D0 dramc=
lk=3D0
pstate=3D1 prev_pstate=3D1 fams=3D0 uclk_guard=3D0 cfams=3D1
      KMS thread-2695    [011] .....   106.775168: uclkupd:
(dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D912500
dramclk=3D96000 pstate=3D0 prev_pstate=3D1 fams=3D0 uclk_guard=3D1 cfams=3D=
1
      KMS thread-2695    [010] .....   106.879002: uclkupd:
(dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D1 dispclk=3D912500
dramclk=3D96000 pstate=3D0 prev_pstate=3D0 fams=3D1 uclk_guard=3D1 cfams=3D=
1
      KMS thread-2695    [010] .....   106.879003: uclkmin:
(dcn30_smu_set_hard_min_by_freq+0x4/0xc0 [amdgpu]) clk=3D2 mhz=3D96

The first call arms the guard on the force_reset path (dispclk=3D0) and
commits the 1->0 transient with cfams=3D1, skipping the pin; the only
UCLK send in the cycle is the 96 MHz recovery send.

0-display resume, guard arming late on the hotplug commit:

      KMS thread-2695    [002] .....  1802.455304: uclkupd:
(dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D0 dramc=
lk=3D0
pstate=3D1 prev_pstate=3D1 fams=3D0 uclk_guard=3D0 cfams=3D1
      KMS thread-2695    [002] .....  1802.462121: uclkupd:
(dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D912500
dramclk=3D96000 pstate=3D0 prev_pstate=3D1 fams=3D0 uclk_guard=3D1 cfams=3D=
1
      KMS thread-2695    [001] .....  1802.566757: uclkmin:
(dcn30_smu_set_hard_min_by_freq+0x4/0xc0 [amdgpu]) clk=3D2 mhz=3D96

Same pattern: armed on the hotplug commit, skip confined to the
FAMS-entry transient, single 96 MHz recovery send; zero min=3Dmax=3D1124
sends in either trace. Full traces from all cycles are available on
request.

Robin van Westrenen

On Sun, Dec 13, 2026 at 11:34=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/amd/display: resume guard violates FAMS UCLK pin and
>   watermark contract
> - [Medium] drm/amd/display: skipped UCLK pin omits dramclk floor and
>   desyncs P-State cache
> - [Medium] drm/amd/display: dcn3_update_clocks() prematurely clears
>   resume_uclk_pin_guard
> - [Medium] drm/amd/display: FAMS guard in dcn3_update_clocks()
>   mismatches commit trace
> --
>
> commit 879fb3bd5517ccc1d44c8fd1b6d861756c558930
> Author: Robin van Westrenen <tribbin@gmail.com>
>
> drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume
>
> This commit adds a resume_uclk_pin_guard flag to dcn3_update_clocks() to
> skip pinning PPCLK_UCLK to its maximum frequency on the first post-resume
> transition into firmware-based MCLK switching.
>
> > The captured post-resume state
> > has p_state_change_support and fw_based_mclk_switching clear and
> > dramclk_khz at the lowest level, and the probe trace shows
> > dcn3_update_clocks() sending UCLK min=3Dmax=3D1124 twice through the
> > !p_state_change_support branch.
>
> [Severity: Medium]
> Can the new guard suppress either a commit with fw_based_mclk_switching
> clear or the second UCLK min=3Dmax send reported in this trace?
>
> dm_resume() calls dcn3_init_clocks() only once per S3 resume, and the
> first dcn3_update_clocks() call populates a non-zero dispclk_khz via
> dcn2_read_clocks_from_hw_dentist(), so resume_uclk_pin_guard can arm at
> most once.  Reaching the !p_state_change_support send a second time
> requires either an intervening p_state_change_support =3D=3D true call (w=
hich
> clears resume_uclk_pin_guard) or a dc_mode_softmax update with
> prev_p_state_change_support =3D=3D false, so the second send still pins U=
CLK
> to max.
>
> In addition, the guard requires
> context->bw_ctx.bw.dcn.clk.fw_based_mclk_switching to be true, so when th=
e
> post-resume context has fw_based_mclk_switching clear, even the first sen=
d
> is not skipped.
>
> > diff --git
> a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> > index 80bdaf762a236..de3a18eff086f 100644
> > --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> > +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> > @@ -216,6 +216,13 @@ static void dcn3_update_clocks(struct clk_mgr
> *clk_mgr_base,
> >               /* this is from resume or boot up, if forced_clock cfg
> option used, we bypass program dispclk and DPPCLK, but need set them for
> S3. */
> >               force_reset =3D true;
> >
> > +             /* Resume only: boot keeps the stock pin, which a mode th=
at
> > +              * genuinely lacks P-State switching needs.
> update_clocks_done
> > +              * marks the first post-probe call as boot rather than
> resume.
> > +              */
> > +             if (clk_mgr_base->clks.dispclk_khz =3D=3D 0 &&
> clk_mgr->update_clocks_done)
> > +                     clk_mgr->resume_uclk_pin_guard =3D true;
> > +
> >               dcn2_read_clocks_from_hw_dentist(clk_mgr_base);
> >
> >               /* force_clock_mode 0x1:  force reset the clock even it i=
s
> the same clock as long as it is in Passive level. */
> > @@ -252,6 +259,10 @@ static void dcn3_update_clocks(struct clk_mgr
> *clk_mgr_base,
> >       clk_mgr_base->clks.prev_p_state_change_support =3D
> clk_mgr_base->clks.p_state_change_support;
> >       p_state_change_support =3D new_clocks->p_state_change_support;
> >
> > +     /* P-State support observed; close the resume guard */
> > +     if (p_state_change_support)
> > +             clk_mgr->resume_uclk_pin_guard =3D false;
> > +
>
> [Severity: Medium]
> Does the two-phase S3 resume commit disarm resume_uclk_pin_guard before
> real planes are attached?
>
> amdgpu_dm_atomic_commit_tail() commits streams via dc_commit_streams()
> before amdgpu_dm_commit_planes().  Because dc->current_state has zero
> streams after resume, dc_commit_streams() validates with plane_count =3D=
=3D 0,
> where dcn20_populate_dml_pipes_from_context() caps the synthetic viewport
> to 1920x1080 and dcn20_calculate_dlg_params() forces
> p_state_change_support =3D true.
>
> That first dcn3_update_clocks() call arms resume_uclk_pin_guard, reads a
> non-zero dispclk_khz (preventing re-arming), and immediately clears
> resume_uclk_pin_guard before Phase 2 attaches the real planes that enter
> FAMS.  Even if Phase 1 enters fw_based_mclk_switching,
> legacy_commit_state_hw() runs optimize_bandwidth() before returning and
> clears the guard before Phase 2.
>
> Clearing resume_uclk_pin_guard directly from
> new_clocks->p_state_change_support also disarms it on safe_to_lower =3D=
=3D
> false calls where should_update_pstate_support() returns false, before
> clks.p_state_change_support is actually established.
>
> [ ... ]
>
> > @@ -265,8 +276,14 @@ static void dcn3_update_clocks(struct clk_mgr
> *clk_mgr_base,
> >                       update_pstate_unsupported_clk) {
> >               clk_mgr_base->clks.p_state_change_support =3D
> p_state_change_support;
> >
> > -             /* to disable P-State switching, set UCLK min =3D max */
> > -             if (!clk_mgr_base->clks.p_state_change_support) {
> > +             /* to disable P-State switching, set UCLK min =3D max; sk=
ip
> the
> > +              * firmware-MCLK-switching entry pin for the first
> unsupported
> > +              * transition after a resume while the guard is armed
> > +              */
> > +             if (!clk_mgr_base->clks.p_state_change_support &&
> > +                             !(clk_mgr->resume_uclk_pin_guard &&
> > +
>  clk_mgr_base->clks.prev_p_state_change_support &&
> > +
>  context->bw_ctx.bw.dcn.clk.fw_based_mclk_switching)) {
>
> [Severity: Medium]
> Is it safe to skip the PPCLK_UCLK min=3Dmax pin during FAMS entry while
> DMUB delegation is disabled and dummy P-State watermarks are active?
>
> dcn30_fpu_calculate_wm_and_dlg() only enables fw_based_mclk_switching whe=
n
> natural hardware MCLK switching is unsupported, and
> dcn30_setup_mclk_switch_using_fw_based_vblank_stretch() sets WM_A P-State
> watermark to 4 seconds so DCHUB never asserts ALLOW_DRAM_CLK_CHANGE
> naturally.  dcn30_prepare_bandwidth() disables DMUB FAMS delegation via
> dc_dmub_srv_p_state_delegate(dc, false, context) and relies on this UCLK
> pin until dcn20_optimize_bandwidth() enables delegation.
>
> Skipping the pin leaves PMFW free to attempt uncoordinated MCLK switches
> once dcn20_post_unlock_program_front_end() clears
> force_pstate_change_control, risking SMU MCLK switch stalls, display FIFO
> underflow, or visual corruption.  In the release-failure case targeted by
> the commit message where dcn20_optimize_bandwidth() never runs, this
> unpinned and un-delegated state persists indefinitely rather than being
> bounded to a resume window.
>
> Adding two DCN30-only workaround booleans (resume_uclk_pin_guard and
> update_clocks_done) to the shared struct clk_mgr_internal also spreads
> generation-specific state across all DCE and DCN clock managers instead o=
f
> fixing why dcn20_optimize_bandwidth() or P-State support fails on resume.
>
> [Severity: Medium]
> Does latching clks.p_state_change_support =3D false while skipping the SM=
U
> UCLK pin omit the dramclk floor and desynchronize the P-State cache from
> PMFW?
>
> Right below this block, dcn3_update_clocks() caches clks.dramclk_khz =3D
> new_clocks->dramclk_khz, but gates dcn30_smu_set_hard_min_by_freq(clk_mgr=
,
> PPCLK_UCLK, ...) on clks.p_state_change_support, which was just set to
> false.  Zero PPCLK_UCLK hard-min messages are sent, leaving SMU UCLK at
> post-resume DPM0 during active scanout even on FAMS modes that require a
> higher dramclk_khz floor, such as Navi 24 FPO modes in
> dcn30_fpu_calculate_wm_and_dlg() requiring DRAMSpeed above 1700 MT/s to
> avoid bandwidth underflow.
>
> If dcn20_optimize_bandwidth() does not run afterward (for example on an
> early return in dc_post_update_surfaces_to_stream() when a flip is
> pending, or the post-resume release failure), clks.p_state_change_support
> remains false while SMU UCLK was never pinned.  Any later non-softmax
> commit to a mode genuinely lacking P-State switching then sees
> should_update_pstate_support() return false, permanently suppressing both
> the UCLK min=3Dmax pin and raised dramclk_khz updates until a
> P-State-supported mode is committed.
>
> Conversely, dcn3_set_hard_min_memclk() reads the stale
> clks.p_state_change_support =3D=3D false and pins UCLK to max anyway.
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/20261213221627.25841-1-tribbin@gmail.com?p=
art=3D1
>

--0000000000000b20c106628c1ae2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thank you for the detailed review. Responding point by poi=
nt. The code<br>is unchanged here; the observations are from testing on the=
 reported<br>hardware (RX 6950 XT / Navi 21, one 3440x1440@165 panel) with =
a custom<br>kernel built from this tree (7.2.0-uclk+), probes on dcn3_updat=
e_clocks<br>and the SMU hard-min path.<br><br>1. Two-phase resume disarm / =
premature clear<br><br>The concern rests on dc-&gt;current_state having zer=
o streams after<br>resume, so the first dc_commit_streams() validates with =
plane_count =3D=3D<br>0 and dlg forces p_state_change_support =3D true, arm=
ing and immediately<br>clearing the guard before the real planes attach.<br=
><br>I believe the premise does not hold for S3: the D3 case of<br>dc_set_p=
ower_state() does not call dc_state_destruct() (only the deeper<br>power-of=
f case does), so current_state and its streams survive across<br>S3. More d=
irectly, in every recorded resume the first post-resume<br>dcn3_update_cloc=
ks() call arms the guard on the force_reset path and<br>commits the p_state=
_change_support 1-&gt;0 transient within that same<br>call, skipping the pi=
n there; the following call still shows the guard<br>armed (uclk_guard=3D1)=
 with pss=3D0. An arm-then-clear call never appears<br>in any of the six pa=
tched resumes or the 0-display-resume + hotplug<br>case. The 1920x1080 view=
port cap applies to plane-less pipes; in the<br>observed resume sequence th=
e first commit carries planes, so that path<br>does not run ahead of the tr=
ansient.<br><br>If a resume ordering exists on other hardware where the fir=
st commit is<br>plane-less, I would like to see it =E2=80=94 on the reporte=
d hardware the guard<br>survives to the FAMS-entry call in every case.<br><=
br>2. One-shot scope, the second send, and the commit-message trace<br><br>=
Correct that the guard skips at most one 1-&gt;0 transition per resume and<=
br>that a commit whose context has fw_based_mclk_switching clear is not<br>=
skipped. Both are intentional:<br><br>- The skip is scoped to the FAMS-entr=
y override because that is the<br>=C2=A0 send whose release failed in the r=
eproduction. The second 1124 send<br>=C2=A0 in the repro trace came 16 s la=
ter, after pss had flapped back to 1<br>=C2=A0 and dropped again =E2=80=94 =
part of the stuck-state instability, not an<br>=C2=A0 independent trigger. =
With the entry pin skipped the instability never<br>=C2=A0 developed: six c=
onsecutive S3 cycles recovered to pss=3D1/fams=3D1 in<br>=C2=A0 ~80-110 ms =
via a single 96 MHz supported-branch send, with zero<br>=C2=A0 min=3Dmax=3D=
1124 sends in every trace.<br><br>- The fams-clear case is deliberate: a mo=
de that genuinely lacks P-State<br>=C2=A0 switching (context fams=3D0) must=
 keep the stock pin, because its<br>=C2=A0 dummy-P-State watermarks assume =
a pinned UCLK. Skipping there would<br>=C2=A0 reintroduce the unprogrammed-=
UCLK problem the fams requirement was<br>=C2=A0 added to prevent.<br><br>Th=
e one-shot scope is stated in the commit message (&quot;the first 1-to-0<br=
>transition&quot;); a later drop of support sends the stock pin again by<br=
>design.<br><br>3. FAMS-entry watermark / delegation contract<br><br>Agreed=
: skipping the entry pin leaves a window where the dummy-P-State<br>waterma=
rks assume a pinned UCLK while the SMU is not pinned. The commit<br>message=
 records this as an accepted, bounded gap. The trade-off is<br>deliberate: =
in the release-failure case the stock pin is what latches<br>UCLK at the to=
p of the table (the reported bug =E2=80=94 ~38 W idle instead of<br>~16 W),=
 whereas the skip leaves UCLK at its post-resume level for the<br>~100 ms w=
indow until the supported branch reprograms it. No underflow,<br>flicker, o=
r corruption was observed in the six resumes or the hotplug<br>case, but I =
agree this is the main theoretical risk of the approach.<br><br>4. dc_lock_=
memory_clock_frequency<br><br>Valid observation: dcn3_set_hard_min_memclk(c=
urrent_mode=3Dtrue) reads<br>clks.p_state_change_support and pins the top o=
f the table when false,<br>outside the guard&#39;s scope. That path never f=
ired during the tested<br>resumes (zero 1124 sends in all traces), and it i=
s stock behavior for<br>pss=3Dfalse modes; extending the guard to it would =
widen the deviation<br>from stock. Noted for the record; happy to cover it =
in a follow-up if<br>maintainers consider it warranted.<br><br>5. Root caus=
e and placement<br><br>Agreed the guard is a bounded workaround, not a root=
 fix. The<br>reproduction&#39;s failure is the release of the entry pin aft=
er resume =E2=80=94<br>and in an earlier episode an SMU-side hold where the=
 driver requested<br>456 and the sensor stayed at 1124. Why pss/fams read c=
lear after resume<br>is still not established (bandwidth re-establishment v=
s SMU<br>re-advertisement). The alternative direction is fixing the resume<=
br>re-init / release path rather than suppressing the entry send; this<br>p=
atch was kept scoped and reversible for that reason.<br><br>Questions for m=
aintainers:<br><br>- Is the bounded FAMS-entry skip acceptable, or should t=
he fix target<br>=C2=A0 the release path / SMU re-advertisement after resum=
e instead?<br>- Should the guard also cover dc_lock_memory_clock_frequency(=
)?<br><br>Probe-trace excerpts (ftrace kprobes at dcn3_update_clocks entry =
and<br>dcn30_smu_set_hard_min_by_freq; uclkupd fields are the entry snapsho=
t =E2=80=94<br>pstate/prev_pstate: clks p_state_change_support, fams: clks<=
br>fw_based_mclk_switching, uclk_guard: resume_uclk_pin_guard, cfams:<br>co=
ntext fw_based_mclk_switching; uclkmin clk=3D2 is PPCLK_UCLK):<br><br>S3 re=
sume, one of the six patched cycles:<br><br>=C2=A0 =C2=A0 =C2=A0 KMS thread=
-2695 =C2=A0 =C2=A0[011] ..... =C2=A0 106.767459: uclkupd: (dcn3_update_clo=
cks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D0 dramclk=3D0 pstate=3D=
1 prev_pstate=3D1 fams=3D0 uclk_guard=3D0 cfams=3D1<br>=C2=A0 =C2=A0 =C2=A0=
 KMS thread-2695 =C2=A0 =C2=A0[011] ..... =C2=A0 106.775168: uclkupd: (dcn3=
_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D912500 dramc=
lk=3D96000 pstate=3D0 prev_pstate=3D1 fams=3D0 uclk_guard=3D1 cfams=3D1<br>=
=C2=A0 =C2=A0 =C2=A0 KMS thread-2695 =C2=A0 =C2=A0[010] ..... =C2=A0 106.87=
9002: uclkupd: (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D1 di=
spclk=3D912500 dramclk=3D96000 pstate=3D0 prev_pstate=3D0 fams=3D1 uclk_gua=
rd=3D1 cfams=3D1<br>=C2=A0 =C2=A0 =C2=A0 KMS thread-2695 =C2=A0 =C2=A0[010]=
 ..... =C2=A0 106.879003: uclkmin: (dcn30_smu_set_hard_min_by_freq+0x4/0xc0=
 [amdgpu]) clk=3D2 mhz=3D96<br><br>The first call arms the guard on the for=
ce_reset path (dispclk=3D0) and<br>commits the 1-&gt;0 transient with cfams=
=3D1, skipping the pin; the only<br>UCLK send in the cycle is the 96 MHz re=
covery send.<br><br>0-display resume, guard arming late on the hotplug comm=
it:<br><br>=C2=A0 =C2=A0 =C2=A0 KMS thread-2695 =C2=A0 =C2=A0[002] ..... =
=C2=A01802.455304: uclkupd: (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to=
_lower=3D0 dispclk=3D0 dramclk=3D0 pstate=3D1 prev_pstate=3D1 fams=3D0 uclk=
_guard=3D0 cfams=3D1<br>=C2=A0 =C2=A0 =C2=A0 KMS thread-2695 =C2=A0 =C2=A0[=
002] ..... =C2=A01802.462121: uclkupd: (dcn3_update_clocks+0x4/0x5f0 [amdgp=
u]) safe_to_lower=3D0 dispclk=3D912500 dramclk=3D96000 pstate=3D0 prev_psta=
te=3D1 fams=3D0 uclk_guard=3D1 cfams=3D1<br>=C2=A0 =C2=A0 =C2=A0 KMS thread=
-2695 =C2=A0 =C2=A0[001] ..... =C2=A01802.566757: uclkmin: (dcn30_smu_set_h=
ard_min_by_freq+0x4/0xc0 [amdgpu]) clk=3D2 mhz=3D96<br><br>Same pattern: ar=
med on the hotplug commit, skip confined to the<br>FAMS-entry transient, si=
ngle 96 MHz recovery send; zero min=3Dmax=3D1124<br>sends in either trace. =
Full traces from all cycles are available on<br>request.<br><br>Robin van W=
estrenen</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmai=
l_attr">On Sun, Dec 13, 2026 at 11:34=E2=80=AFPM &lt;<a href=3D"mailto:sash=
iko-bot@kernel.org" target=3D"_blank">sashiko-bot@kernel.org</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Thank you for y=
our contribution! Sashiko AI review found 4 potential<br>
issues to consider:<br>
- [Medium] drm/amd/display: resume guard violates FAMS UCLK pin and<br>
=C2=A0 watermark contract<br>
- [Medium] drm/amd/display: skipped UCLK pin omits dramclk floor and<br>
=C2=A0 desyncs P-State cache<br>
- [Medium] drm/amd/display: dcn3_update_clocks() prematurely clears<br>
=C2=A0 resume_uclk_pin_guard<br>
- [Medium] drm/amd/display: FAMS guard in dcn3_update_clocks()<br>
=C2=A0 mismatches commit trace<br>
--<br>
<br>
commit 879fb3bd5517ccc1d44c8fd1b6d861756c558930<br>
Author: Robin van Westrenen &lt;<a href=3D"mailto:tribbin@gmail.com" target=
=3D"_blank">tribbin@gmail.com</a>&gt;<br>
<br>
drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume<br>
<br>
This commit adds a resume_uclk_pin_guard flag to dcn3_update_clocks() to<br=
>
skip pinning PPCLK_UCLK to its maximum frequency on the first post-resume<b=
r>
transition into firmware-based MCLK switching.<br>
<br>
&gt; The captured post-resume state<br>
&gt; has p_state_change_support and fw_based_mclk_switching clear and<br>
&gt; dramclk_khz at the lowest level, and the probe trace shows<br>
&gt; dcn3_update_clocks() sending UCLK min=3Dmax=3D1124 twice through the<b=
r>
&gt; !p_state_change_support branch.<br>
<br>
[Severity: Medium]<br>
Can the new guard suppress either a commit with fw_based_mclk_switching<br>
clear or the second UCLK min=3Dmax send reported in this trace?<br>
<br>
dm_resume() calls dcn3_init_clocks() only once per S3 resume, and the<br>
first dcn3_update_clocks() call populates a non-zero dispclk_khz via<br>
dcn2_read_clocks_from_hw_dentist(), so resume_uclk_pin_guard can arm at<br>
most once.=C2=A0 Reaching the !p_state_change_support send a second time<br=
>
requires either an intervening p_state_change_support =3D=3D true call (whi=
ch<br>
clears resume_uclk_pin_guard) or a dc_mode_softmax update with<br>
prev_p_state_change_support =3D=3D false, so the second send still pins UCL=
K<br>
to max.<br>
<br>
In addition, the guard requires<br>
context-&gt;bw_ctx.bw.dcn.clk.fw_based_mclk_switching to be true, so when t=
he<br>
post-resume context has fw_based_mclk_switching clear, even the first send<=
br>
is not skipped.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mg=
r.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
&gt; index 80bdaf762a236..de3a18eff086f 100644<br>
&gt; --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
&gt; +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
&gt; @@ -216,6 +216,13 @@ static void dcn3_update_clocks(struct clk_mgr *cl=
k_mgr_base,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* this is from =
resume or boot up, if forced_clock cfg option used, we bypass program dispc=
lk and DPPCLK, but need set them for S3. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0force_reset =3D =
true;<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Resume only: boot =
keeps the stock pin, which a mode that<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * genuinely lacks P-=
State switching needs. update_clocks_done<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * marks the first po=
st-probe call as boot rather than resume.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (clk_mgr_base-&gt;=
clks.dispclk_khz =3D=3D 0 &amp;&amp; clk_mgr-&gt;update_clocks_done)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0clk_mgr-&gt;resume_uclk_pin_guard =3D true;<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn2_read_clocks=
_from_hw_dentist(clk_mgr_base);<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* force_clock_m=
ode 0x1:=C2=A0 force reset the clock even it is the same clock as long as i=
t is in Passive level. */<br>
&gt; @@ -252,6 +259,10 @@ static void dcn3_update_clocks(struct clk_mgr *cl=
k_mgr_base,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr_base-&gt;clks.prev_p_state_change_su=
pport =3D clk_mgr_base-&gt;clks.p_state_change_support;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0p_state_change_support =3D new_clocks-&gt;p_=
state_change_support;<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 =C2=A0 =C2=A0/* P-State support observed; close the resume gua=
rd */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (p_state_change_support)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr-&gt;resume_uc=
lk_pin_guard =3D false;<br>
&gt; +<br>
<br>
[Severity: Medium]<br>
Does the two-phase S3 resume commit disarm resume_uclk_pin_guard before<br>
real planes are attached?<br>
<br>
amdgpu_dm_atomic_commit_tail() commits streams via dc_commit_streams()<br>
before amdgpu_dm_commit_planes().=C2=A0 Because dc-&gt;current_state has ze=
ro<br>
streams after resume, dc_commit_streams() validates with plane_count =3D=3D=
 0,<br>
where dcn20_populate_dml_pipes_from_context() caps the synthetic viewport<b=
r>
to 1920x1080 and dcn20_calculate_dlg_params() forces<br>
p_state_change_support =3D true.<br>
<br>
That first dcn3_update_clocks() call arms resume_uclk_pin_guard, reads a<br=
>
non-zero dispclk_khz (preventing re-arming), and immediately clears<br>
resume_uclk_pin_guard before Phase 2 attaches the real planes that enter<br=
>
FAMS.=C2=A0 Even if Phase 1 enters fw_based_mclk_switching,<br>
legacy_commit_state_hw() runs optimize_bandwidth() before returning and<br>
clears the guard before Phase 2.<br>
<br>
Clearing resume_uclk_pin_guard directly from<br>
new_clocks-&gt;p_state_change_support also disarms it on safe_to_lower =3D=
=3D<br>
false calls where should_update_pstate_support() returns false, before<br>
clks.p_state_change_support is actually established.<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -265,8 +276,14 @@ static void dcn3_update_clocks(struct clk_mgr *cl=
k_mgr_base,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0update_pstate_unsupported_clk) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr_base-&gt=
;clks.p_state_change_support =3D p_state_change_support;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* to disable P-State=
 switching, set UCLK min =3D max */<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!clk_mgr_base-&gt=
;clks.p_state_change_support) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* to disable P-State=
 switching, set UCLK min =3D max; skip the<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * firmware-MCLK-swit=
ching entry pin for the first unsupported<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * transition after a=
 resume while the guard is armed<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!clk_mgr_base-&gt=
;clks.p_state_change_support &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0!(clk_mgr-&gt;resume_uclk_pin_guard &amp=
;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr_base=
-&gt;clks.prev_p_state_change_support &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0context-&gt;=
bw_ctx.bw.dcn.clk.fw_based_mclk_switching)) {<br>
<br>
[Severity: Medium]<br>
Is it safe to skip the PPCLK_UCLK min=3Dmax pin during FAMS entry while<br>
DMUB delegation is disabled and dummy P-State watermarks are active?<br>
<br>
dcn30_fpu_calculate_wm_and_dlg() only enables fw_based_mclk_switching when<=
br>
natural hardware MCLK switching is unsupported, and<br>
dcn30_setup_mclk_switch_using_fw_based_vblank_stretch() sets WM_A P-State<b=
r>
watermark to 4 seconds so DCHUB never asserts ALLOW_DRAM_CLK_CHANGE<br>
naturally.=C2=A0 dcn30_prepare_bandwidth() disables DMUB FAMS delegation vi=
a<br>
dc_dmub_srv_p_state_delegate(dc, false, context) and relies on this UCLK<br=
>
pin until dcn20_optimize_bandwidth() enables delegation.<br>
<br>
Skipping the pin leaves PMFW free to attempt uncoordinated MCLK switches<br=
>
once dcn20_post_unlock_program_front_end() clears<br>
force_pstate_change_control, risking SMU MCLK switch stalls, display FIFO<b=
r>
underflow, or visual corruption.=C2=A0 In the release-failure case targeted=
 by<br>
the commit message where dcn20_optimize_bandwidth() never runs, this<br>
unpinned and un-delegated state persists indefinitely rather than being<br>
bounded to a resume window.<br>
<br>
Adding two DCN30-only workaround booleans (resume_uclk_pin_guard and<br>
update_clocks_done) to the shared struct clk_mgr_internal also spreads<br>
generation-specific state across all DCE and DCN clock managers instead of<=
br>
fixing why dcn20_optimize_bandwidth() or P-State support fails on resume.<b=
r>
<br>
[Severity: Medium]<br>
Does latching clks.p_state_change_support =3D false while skipping the SMU<=
br>
UCLK pin omit the dramclk floor and desynchronize the P-State cache from<br=
>
PMFW?<br>
<br>
Right below this block, dcn3_update_clocks() caches clks.dramclk_khz =3D<br=
>
new_clocks-&gt;dramclk_khz, but gates dcn30_smu_set_hard_min_by_freq(clk_mg=
r,<br>
PPCLK_UCLK, ...) on clks.p_state_change_support, which was just set to<br>
false.=C2=A0 Zero PPCLK_UCLK hard-min messages are sent, leaving SMU UCLK a=
t<br>
post-resume DPM0 during active scanout even on FAMS modes that require a<br=
>
higher dramclk_khz floor, such as Navi 24 FPO modes in<br>
dcn30_fpu_calculate_wm_and_dlg() requiring DRAMSpeed above 1700 MT/s to<br>
avoid bandwidth underflow.<br>
<br>
If dcn20_optimize_bandwidth() does not run afterward (for example on an<br>
early return in dc_post_update_surfaces_to_stream() when a flip is<br>
pending, or the post-resume release failure), clks.p_state_change_support<b=
r>
remains false while SMU UCLK was never pinned.=C2=A0 Any later non-softmax<=
br>
commit to a mode genuinely lacking P-State switching then sees<br>
should_update_pstate_support() return false, permanently suppressing both<b=
r>
the UCLK min=3Dmax pin and raised dramclk_khz updates until a<br>
P-State-supported mode is committed.<br>
<br>
Conversely, dcn3_set_hard_min_memclk() reads the stale<br>
clks.p_state_change_support =3D=3D false and pins UCLK to max anyway.<br>
<br>
-- <br>
Sashiko AI review =C2=B7 <a href=3D"https://sashiko.dev/#/patchset/20261213=
221627.25841-1-tribbin@gmail.com?part=3D1" rel=3D"noreferrer" target=3D"_bl=
ank">https://sashiko.dev/#/patchset/20261213221627.25841-1-tribbin@gmail.co=
m?part=3D1</a><br>
</blockquote></div>

--0000000000000b20c106628c1ae2--
