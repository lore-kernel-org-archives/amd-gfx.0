Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CE6606A339
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 19:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQf6Zm00
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79FCA10E601;
	Thu, 17 Dec 2026 19:13:30 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 326DD10E601
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 19:13:24 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso10871915e9.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 11:13:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534802; cv=none;
 d=google.com; s=arc-20260327;
 b=C+DBwL2k13jhUX4Jkjwiee5K9u9L4f1pzvdFL8LRj5dgp/dWPJsGiat6EACZnf3mcI
 2nQTg7awzAPZb4qE8Swie4ce8vgRdFo0MYvPmppxgXomfWxPqmfWwQ2xy+fwa4OXPdFP
 qTqbJtBeYHVgg4bwSOe7W8UKjG7ETtCBlMfy1ygYruC0EY4vRByF/Ca0cgG1i6TYwkOA
 Kb+VYVh5DSmKA3+TDrfS2p/4ATm1m+oezrYFrTByt7D6mg8/uX3QDQaHLqcruDjXEPu8
 XGdvHqgGeJ6qkOKQIY6dWejqlyIVI00XrnKDxmrMBZPmzNHcAvRtjXpDX7+RNOz3yFt8
 j+Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=J3Gv7c3BrQtuxIVbkQni9dQklI258fZLRGt4/RtYMmU=;
 fh=Qr1w6rBFZOsBXZYxW6vIVaqyjZr74KUJeyC2hd7acVU=;
 b=WeSdD0juEm0UV75vBTqvCTMx2uMZshi8aKmDU8WlZk+Wd3+tz1h9STmqXksr86qP5E
 gNyGpgLtVI0pJSvb1B/Glp5VO/ZiJTORq+G18zNske2reN5+UuG0P76Us6C48jNeySgg
 yO4kfm5fAiBh81hyzekmaQtjkz4RD2ozatxqCZAIQcLJNCjxWYujwyCxBPyPSToKmhaB
 fkJfcaAUzEETJ+dngZ5L4kMrmreinioCovxpI8RxSYWSu0JcTIp+uIUVMXMcmOEVFOhq
 EH7jEfb4QDBi9sdoslpUgXAjqCTCa5mP3Sx8DnpOawFzX1aGQTuLXVqt6SNwrPhQ3Bp0
 LygQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797534802; x=1798139602; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J3Gv7c3BrQtuxIVbkQni9dQklI258fZLRGt4/RtYMmU=;
 b=SQf6Zm00v9c2AyPpv1DDNbsJ0TyezYUqm90p8dsVIguHgJBAZPvb+uovOOtHPyqbOT
 p9hz7KskpU1J7OYl05TKe+wTnKzcBF9gJGR6rh+TapJcMmwM19/ghbSqDuthHqp8EaYa
 oew5g+WVJ07xOShMENli/aNq95rLqroIB13qsPjPN/AA95Ks3BcL/FQkKQoJEPpgbiYR
 R9KVM97+TFn+iHBLkKaInZTZnL3ygsx7I3NtbLMnWQYYpROINYOYOBTuXS0qJJzHW/Qt
 K3zEeBsC62dr6OixzRinPtUouHt2ueQz+wQVpJN3+oi4aaOknMMSFur71qAlp/VJNA1R
 AgwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797534802; x=1798139602;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=J3Gv7c3BrQtuxIVbkQni9dQklI258fZLRGt4/RtYMmU=;
 b=gd6on3c1KFY4EmeWL0YVG3NmhefgIZb4JXD/k5pJpYIn/CQQOc9lVN94HVQfttGHRe
 5EHhfi8eSBLVj8tpNC+Q8M3I4yVCMUO2Kly9c/zbLfBrlapbxYszg8zqBzCZN/RD/npq
 1D7Z9Sim3DhuTtfMK94IIdKZDppUS4XRjQ5X+PVUCYPDNHXSL6jkdbmgKy5wmm0hwbw4
 tm6hI7Bgo5LPrkV3FtJXOfsmL/SnTgrItJfNXu45YeeXIwFmGaGMXlsJOIZSD6UdgdTg
 auYCIXgl4ooIboOZze2zx3EhX6CYq2bUrG0hESXIZuH+wxc5j7Y6k766/4L8avhvBkxs
 2utA==
X-Gm-Message-State: AB4q+uEWnBxxeeqOkj3qKRhaJqtlb2BN+0faYa16KgYQlZ35XWOq4mRH
 ZMb0iO9/tSbjQ46n0Wxhy2KQ4tL3e00vCRjybCKn/MCpVmLRKGjmptCfbCiwlsOzr74xNRXsA5n
 CSATnpg0WCnkm4xti3tr+nnNzA8vAj5V1wZwxWW4=
X-Gm-Gg: AZFdTZcSle1kJuKtdBgkSEJli0OC2kFtwhYQEQiVi5AfR4M67H1Bc3SJCm3XTDQI93S
 HlBxajE9PZt2tsSvQR/rZIfAFxxnxHlDC2btpszwKWWDX//8H790a4ne/aJE+MxnFYBxMuzT31W
 92CpqqzpqER4CZsP/jSLhbcvIJM2CVCp7IyKihNMSTAtE5jBJ1dDl+1kwrD2yRkAmmk61Atgpus
 Jqd163elHpqRqAy1tQSo9zL+y7UO6ax8w/baw0NpFHc2G4nOwhAQoQs9Y6/cHNpnv04wO+1BYLF
 lA5bicz+JhpfOTdSZCbZLA5jbNJ5xBOmjMukgJ7x1y9PrWengKHP4ZQhbI98LFYe1/dP5rBA0JG
 M59FO//78BShU53qfH71Rz+etu2jd6hBAmh/RSBonK97a+7iru3LPDvznTw==
X-Received: by 2002:a05:600d:8:b0:4bb:efbd:20fb with SMTP id
 5b1f17b1804b1-4bd9e0db79cmr42634415e9.32.1797534802532; Thu, 17 Dec 2026
 11:13:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213221627.25841-1-tribbin@gmail.com>
 <sashiko-outbox-267358@kernel.org>
 <CAF2PE3Z-VUodArmfNYG5VepKE0hBeS_AGV+bvWfkibbdy_sAEg@mail.gmail.com>
In-Reply-To: <CAF2PE3Z-VUodArmfNYG5VepKE0hBeS_AGV+bvWfkibbdy_sAEg@mail.gmail.com>
From: Robin van Westrenen <tribbin@gmail.com>
Date: Thu, 17 Dec 2026 20:13:11 +0100
X-Gm-Features: Aa3M54q2m8Nv4kfp2MhQkcMR-U6OkCwJB361TxG_qNeY9_00_VFek4Pzb5edCIE
Message-ID: <CAF2PE3ZM-48c9JK0EdmvQtJipWgVX3DtC-dU9yxg-F8d41bpZg@mail.gmail.com>
Subject: Re: [PATCH v5] drm/amd/display: skip the UCLK min=max pin on S3 resume
To: amd-gfx@lists.freedesktop.org, sashiko-bot@kernel.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>
Content-Type: multipart/alternative; boundary="0000000000006060e90662d92f28"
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

--0000000000006060e90662d92f28
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Gentle ping on this one too. The two questions in my reply below are
still open: whether the bounded FAMS-entry skip is acceptable, or the
fix should target the release path / SMU re-advertisement after resume
instead; and whether the guard should also cover
dc_lock_memory_clock_frequency(). A pointer on either would be enough
to get started.

The patch is hardware-verified on the reported hardware (six S3
cycles, zero min=3Dmax=3D1124 sends, clean recovery in each) and has been
part of my daily work driver since: no post-resume clock sticking,
idle power in the low 20s W instead of the ~39 W stuck state.

Happy to re-test on my hardware if that helps.

Thank you,
Robin van Westrenen

On Mon, Dec 14, 2026 at 12:15=E2=80=AFAM Robin van Westrenen <tribbin@gmail=
.com>
wrote:

> Thank you for the detailed review. Responding point by point. The code
> is unchanged here; the observations are from testing on the reported
> hardware (RX 6950 XT / Navi 21, one 3440x1440@165 panel) with a custom
> kernel built from this tree (7.2.0-uclk+), probes on dcn3_update_clocks
> and the SMU hard-min path.
>
> 1. Two-phase resume disarm / premature clear
>
> The concern rests on dc->current_state having zero streams after
> resume, so the first dc_commit_streams() validates with plane_count =3D=
=3D
> 0 and dlg forces p_state_change_support =3D true, arming and immediately
> clearing the guard before the real planes attach.
>
> I believe the premise does not hold for S3: the D3 case of
> dc_set_power_state() does not call dc_state_destruct() (only the deeper
> power-off case does), so current_state and its streams survive across
> S3. More directly, in every recorded resume the first post-resume
> dcn3_update_clocks() call arms the guard on the force_reset path and
> commits the p_state_change_support 1->0 transient within that same
> call, skipping the pin there; the following call still shows the guard
> armed (uclk_guard=3D1) with pss=3D0. An arm-then-clear call never appears
> in any of the six patched resumes or the 0-display-resume + hotplug
> case. The 1920x1080 viewport cap applies to plane-less pipes; in the
> observed resume sequence the first commit carries planes, so that path
> does not run ahead of the transient.
>
> If a resume ordering exists on other hardware where the first commit is
> plane-less, I would like to see it =E2=80=94 on the reported hardware the=
 guard
> survives to the FAMS-entry call in every case.
>
> 2. One-shot scope, the second send, and the commit-message trace
>
> Correct that the guard skips at most one 1->0 transition per resume and
> that a commit whose context has fw_based_mclk_switching clear is not
> skipped. Both are intentional:
>
> - The skip is scoped to the FAMS-entry override because that is the
>   send whose release failed in the reproduction. The second 1124 send
>   in the repro trace came 16 s later, after pss had flapped back to 1
>   and dropped again =E2=80=94 part of the stuck-state instability, not an
>   independent trigger. With the entry pin skipped the instability never
>   developed: six consecutive S3 cycles recovered to pss=3D1/fams=3D1 in
>   ~80-110 ms via a single 96 MHz supported-branch send, with zero
>   min=3Dmax=3D1124 sends in every trace.
>
> - The fams-clear case is deliberate: a mode that genuinely lacks P-State
>   switching (context fams=3D0) must keep the stock pin, because its
>   dummy-P-State watermarks assume a pinned UCLK. Skipping there would
>   reintroduce the unprogrammed-UCLK problem the fams requirement was
>   added to prevent.
>
> The one-shot scope is stated in the commit message ("the first 1-to-0
> transition"); a later drop of support sends the stock pin again by
> design.
>
> 3. FAMS-entry watermark / delegation contract
>
> Agreed: skipping the entry pin leaves a window where the dummy-P-State
> watermarks assume a pinned UCLK while the SMU is not pinned. The commit
> message records this as an accepted, bounded gap. The trade-off is
> deliberate: in the release-failure case the stock pin is what latches
> UCLK at the top of the table (the reported bug =E2=80=94 ~38 W idle inste=
ad of
> ~16 W), whereas the skip leaves UCLK at its post-resume level for the
> ~100 ms window until the supported branch reprograms it. No underflow,
> flicker, or corruption was observed in the six resumes or the hotplug
> case, but I agree this is the main theoretical risk of the approach.
>
> 4. dc_lock_memory_clock_frequency
>
> Valid observation: dcn3_set_hard_min_memclk(current_mode=3Dtrue) reads
> clks.p_state_change_support and pins the top of the table when false,
> outside the guard's scope. That path never fired during the tested
> resumes (zero 1124 sends in all traces), and it is stock behavior for
> pss=3Dfalse modes; extending the guard to it would widen the deviation
> from stock. Noted for the record; happy to cover it in a follow-up if
> maintainers consider it warranted.
>
> 5. Root cause and placement
>
> Agreed the guard is a bounded workaround, not a root fix. The
> reproduction's failure is the release of the entry pin after resume =E2=
=80=94
> and in an earlier episode an SMU-side hold where the driver requested
> 456 and the sensor stayed at 1124. Why pss/fams read clear after resume
> is still not established (bandwidth re-establishment vs SMU
> re-advertisement). The alternative direction is fixing the resume
> re-init / release path rather than suppressing the entry send; this
> patch was kept scoped and reversible for that reason.
>
> Questions for maintainers:
>
> - Is the bounded FAMS-entry skip acceptable, or should the fix target
>   the release path / SMU re-advertisement after resume instead?
> - Should the guard also cover dc_lock_memory_clock_frequency()?
>
> Probe-trace excerpts (ftrace kprobes at dcn3_update_clocks entry and
> dcn30_smu_set_hard_min_by_freq; uclkupd fields are the entry snapshot =E2=
=80=94
> pstate/prev_pstate: clks p_state_change_support, fams: clks
> fw_based_mclk_switching, uclk_guard: resume_uclk_pin_guard, cfams:
> context fw_based_mclk_switching; uclkmin clk=3D2 is PPCLK_UCLK):
>
> S3 resume, one of the six patched cycles:
>
>       KMS thread-2695    [011] .....   106.767459: uclkupd:
> (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D0 dra=
mclk=3D0
> pstate=3D1 prev_pstate=3D1 fams=3D0 uclk_guard=3D0 cfams=3D1
>       KMS thread-2695    [011] .....   106.775168: uclkupd:
> (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D91250=
0
> dramclk=3D96000 pstate=3D0 prev_pstate=3D1 fams=3D0 uclk_guard=3D1 cfams=
=3D1
>       KMS thread-2695    [010] .....   106.879002: uclkupd:
> (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D1 dispclk=3D91250=
0
> dramclk=3D96000 pstate=3D0 prev_pstate=3D0 fams=3D1 uclk_guard=3D1 cfams=
=3D1
>       KMS thread-2695    [010] .....   106.879003: uclkmin:
> (dcn30_smu_set_hard_min_by_freq+0x4/0xc0 [amdgpu]) clk=3D2 mhz=3D96
>
> The first call arms the guard on the force_reset path (dispclk=3D0) and
> commits the 1->0 transient with cfams=3D1, skipping the pin; the only
> UCLK send in the cycle is the 96 MHz recovery send.
>
> 0-display resume, guard arming late on the hotplug commit:
>
>       KMS thread-2695    [002] .....  1802.455304: uclkupd:
> (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D0 dra=
mclk=3D0
> pstate=3D1 prev_pstate=3D1 fams=3D0 uclk_guard=3D0 cfams=3D1
>       KMS thread-2695    [002] .....  1802.462121: uclkupd:
> (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D91250=
0
> dramclk=3D96000 pstate=3D0 prev_pstate=3D1 fams=3D0 uclk_guard=3D1 cfams=
=3D1
>       KMS thread-2695    [001] .....  1802.566757: uclkmin:
> (dcn30_smu_set_hard_min_by_freq+0x4/0xc0 [amdgpu]) clk=3D2 mhz=3D96
>
> Same pattern: armed on the hotplug commit, skip confined to the
> FAMS-entry transient, single 96 MHz recovery send; zero min=3Dmax=3D1124
> sends in either trace. Full traces from all cycles are available on
> request.
>
> Robin van Westrenen
>
> On Sun, Dec 13, 2026 at 11:34=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
>> Thank you for your contribution! Sashiko AI review found 4 potential
>> issues to consider:
>> - [Medium] drm/amd/display: resume guard violates FAMS UCLK pin and
>>   watermark contract
>> - [Medium] drm/amd/display: skipped UCLK pin omits dramclk floor and
>>   desyncs P-State cache
>> - [Medium] drm/amd/display: dcn3_update_clocks() prematurely clears
>>   resume_uclk_pin_guard
>> - [Medium] drm/amd/display: FAMS guard in dcn3_update_clocks()
>>   mismatches commit trace
>> --
>>
>> commit 879fb3bd5517ccc1d44c8fd1b6d861756c558930
>> Author: Robin van Westrenen <tribbin@gmail.com>
>>
>> drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume
>>
>> This commit adds a resume_uclk_pin_guard flag to dcn3_update_clocks() to
>> skip pinning PPCLK_UCLK to its maximum frequency on the first post-resum=
e
>> transition into firmware-based MCLK switching.
>>
>> > The captured post-resume state
>> > has p_state_change_support and fw_based_mclk_switching clear and
>> > dramclk_khz at the lowest level, and the probe trace shows
>> > dcn3_update_clocks() sending UCLK min=3Dmax=3D1124 twice through the
>> > !p_state_change_support branch.
>>
>> [Severity: Medium]
>> Can the new guard suppress either a commit with fw_based_mclk_switching
>> clear or the second UCLK min=3Dmax send reported in this trace?
>>
>> dm_resume() calls dcn3_init_clocks() only once per S3 resume, and the
>> first dcn3_update_clocks() call populates a non-zero dispclk_khz via
>> dcn2_read_clocks_from_hw_dentist(), so resume_uclk_pin_guard can arm at
>> most once.  Reaching the !p_state_change_support send a second time
>> requires either an intervening p_state_change_support =3D=3D true call (=
which
>> clears resume_uclk_pin_guard) or a dc_mode_softmax update with
>> prev_p_state_change_support =3D=3D false, so the second send still pins =
UCLK
>> to max.
>>
>> In addition, the guard requires
>> context->bw_ctx.bw.dcn.clk.fw_based_mclk_switching to be true, so when t=
he
>> post-resume context has fw_based_mclk_switching clear, even the first se=
nd
>> is not skipped.
>>
>> > diff --git
>> a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
>> b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
>> > index 80bdaf762a236..de3a18eff086f 100644
>> > --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
>> > +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
>> > @@ -216,6 +216,13 @@ static void dcn3_update_clocks(struct clk_mgr
>> *clk_mgr_base,
>> >               /* this is from resume or boot up, if forced_clock cfg
>> option used, we bypass program dispclk and DPPCLK, but need set them for
>> S3. */
>> >               force_reset =3D true;
>> >
>> > +             /* Resume only: boot keeps the stock pin, which a mode
>> that
>> > +              * genuinely lacks P-State switching needs.
>> update_clocks_done
>> > +              * marks the first post-probe call as boot rather than
>> resume.
>> > +              */
>> > +             if (clk_mgr_base->clks.dispclk_khz =3D=3D 0 &&
>> clk_mgr->update_clocks_done)
>> > +                     clk_mgr->resume_uclk_pin_guard =3D true;
>> > +
>> >               dcn2_read_clocks_from_hw_dentist(clk_mgr_base);
>> >
>> >               /* force_clock_mode 0x1:  force reset the clock even it
>> is the same clock as long as it is in Passive level. */
>> > @@ -252,6 +259,10 @@ static void dcn3_update_clocks(struct clk_mgr
>> *clk_mgr_base,
>> >       clk_mgr_base->clks.prev_p_state_change_support =3D
>> clk_mgr_base->clks.p_state_change_support;
>> >       p_state_change_support =3D new_clocks->p_state_change_support;
>> >
>> > +     /* P-State support observed; close the resume guard */
>> > +     if (p_state_change_support)
>> > +             clk_mgr->resume_uclk_pin_guard =3D false;
>> > +
>>
>> [Severity: Medium]
>> Does the two-phase S3 resume commit disarm resume_uclk_pin_guard before
>> real planes are attached?
>>
>> amdgpu_dm_atomic_commit_tail() commits streams via dc_commit_streams()
>> before amdgpu_dm_commit_planes().  Because dc->current_state has zero
>> streams after resume, dc_commit_streams() validates with plane_count =3D=
=3D 0,
>> where dcn20_populate_dml_pipes_from_context() caps the synthetic viewpor=
t
>> to 1920x1080 and dcn20_calculate_dlg_params() forces
>> p_state_change_support =3D true.
>>
>> That first dcn3_update_clocks() call arms resume_uclk_pin_guard, reads a
>> non-zero dispclk_khz (preventing re-arming), and immediately clears
>> resume_uclk_pin_guard before Phase 2 attaches the real planes that enter
>> FAMS.  Even if Phase 1 enters fw_based_mclk_switching,
>> legacy_commit_state_hw() runs optimize_bandwidth() before returning and
>> clears the guard before Phase 2.
>>
>> Clearing resume_uclk_pin_guard directly from
>> new_clocks->p_state_change_support also disarms it on safe_to_lower =3D=
=3D
>> false calls where should_update_pstate_support() returns false, before
>> clks.p_state_change_support is actually established.
>>
>> [ ... ]
>>
>> > @@ -265,8 +276,14 @@ static void dcn3_update_clocks(struct clk_mgr
>> *clk_mgr_base,
>> >                       update_pstate_unsupported_clk) {
>> >               clk_mgr_base->clks.p_state_change_support =3D
>> p_state_change_support;
>> >
>> > -             /* to disable P-State switching, set UCLK min =3D max */
>> > -             if (!clk_mgr_base->clks.p_state_change_support) {
>> > +             /* to disable P-State switching, set UCLK min =3D max; s=
kip
>> the
>> > +              * firmware-MCLK-switching entry pin for the first
>> unsupported
>> > +              * transition after a resume while the guard is armed
>> > +              */
>> > +             if (!clk_mgr_base->clks.p_state_change_support &&
>> > +                             !(clk_mgr->resume_uclk_pin_guard &&
>> > +
>>  clk_mgr_base->clks.prev_p_state_change_support &&
>> > +
>>  context->bw_ctx.bw.dcn.clk.fw_based_mclk_switching)) {
>>
>> [Severity: Medium]
>> Is it safe to skip the PPCLK_UCLK min=3Dmax pin during FAMS entry while
>> DMUB delegation is disabled and dummy P-State watermarks are active?
>>
>> dcn30_fpu_calculate_wm_and_dlg() only enables fw_based_mclk_switching wh=
en
>> natural hardware MCLK switching is unsupported, and
>> dcn30_setup_mclk_switch_using_fw_based_vblank_stretch() sets WM_A P-Stat=
e
>> watermark to 4 seconds so DCHUB never asserts ALLOW_DRAM_CLK_CHANGE
>> naturally.  dcn30_prepare_bandwidth() disables DMUB FAMS delegation via
>> dc_dmub_srv_p_state_delegate(dc, false, context) and relies on this UCLK
>> pin until dcn20_optimize_bandwidth() enables delegation.
>>
>> Skipping the pin leaves PMFW free to attempt uncoordinated MCLK switches
>> once dcn20_post_unlock_program_front_end() clears
>> force_pstate_change_control, risking SMU MCLK switch stalls, display FIF=
O
>> underflow, or visual corruption.  In the release-failure case targeted b=
y
>> the commit message where dcn20_optimize_bandwidth() never runs, this
>> unpinned and un-delegated state persists indefinitely rather than being
>> bounded to a resume window.
>>
>> Adding two DCN30-only workaround booleans (resume_uclk_pin_guard and
>> update_clocks_done) to the shared struct clk_mgr_internal also spreads
>> generation-specific state across all DCE and DCN clock managers instead =
of
>> fixing why dcn20_optimize_bandwidth() or P-State support fails on resume=
.
>>
>> [Severity: Medium]
>> Does latching clks.p_state_change_support =3D false while skipping the S=
MU
>> UCLK pin omit the dramclk floor and desynchronize the P-State cache from
>> PMFW?
>>
>> Right below this block, dcn3_update_clocks() caches clks.dramclk_khz =3D
>> new_clocks->dramclk_khz, but gates dcn30_smu_set_hard_min_by_freq(clk_mg=
r,
>> PPCLK_UCLK, ...) on clks.p_state_change_support, which was just set to
>> false.  Zero PPCLK_UCLK hard-min messages are sent, leaving SMU UCLK at
>> post-resume DPM0 during active scanout even on FAMS modes that require a
>> higher dramclk_khz floor, such as Navi 24 FPO modes in
>> dcn30_fpu_calculate_wm_and_dlg() requiring DRAMSpeed above 1700 MT/s to
>> avoid bandwidth underflow.
>>
>> If dcn20_optimize_bandwidth() does not run afterward (for example on an
>> early return in dc_post_update_surfaces_to_stream() when a flip is
>> pending, or the post-resume release failure), clks.p_state_change_suppor=
t
>> remains false while SMU UCLK was never pinned.  Any later non-softmax
>> commit to a mode genuinely lacking P-State switching then sees
>> should_update_pstate_support() return false, permanently suppressing bot=
h
>> the UCLK min=3Dmax pin and raised dramclk_khz updates until a
>> P-State-supported mode is committed.
>>
>> Conversely, dcn3_set_hard_min_memclk() reads the stale
>> clks.p_state_change_support =3D=3D false and pins UCLK to max anyway.
>>
>> --
>> Sashiko AI review =C2=B7
>> https://sashiko.dev/#/patchset/20261213221627.25841-1-tribbin@gmail.com?=
part=3D1
>>
>

--0000000000006060e90662d92f28
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br><br>Gentle ping on this one too. The two questio=
ns in my reply below are<br>still open: whether the bounded FAMS-entry skip=
 is acceptable, or the<br>fix should target the release path / SMU re-adver=
tisement after resume<br>instead; and whether the guard should also cover<b=
r>dc_lock_memory_clock_frequency(). A pointer on either would be enough<br>=
to get started.<br><br>The patch is hardware-verified on the reported hardw=
are (six S3<br>cycles, zero min=3Dmax=3D1124 sends, clean recovery in each)=
 and has been<br>part of my daily work driver since: no post-resume clock s=
ticking,<br>idle power in the low 20s W instead of the ~39 W stuck state.<b=
r><br>Happy to re-test on my hardware if that helps.<br><br>Thank you,<br>R=
obin van Westrenen</div><br><div class=3D"gmail_quote gmail_quote_container=
"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 14, 2026 at 12:15=E2=80=
=AFAM Robin van Westrenen &lt;<a href=3D"mailto:tribbin@gmail.com">tribbin@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex"><div dir=3D"ltr">Thank you for the detailed review. Responding p=
oint by point. The code<br>is unchanged here; the observations are from tes=
ting on the reported<br>hardware (RX 6950 XT / Navi 21, one 3440x1440@165 p=
anel) with a custom<br>kernel built from this tree (7.2.0-uclk+), probes on=
 dcn3_update_clocks<br>and the SMU hard-min path.<br><br>1. Two-phase resum=
e disarm / premature clear<br><br>The concern rests on dc-&gt;current_state=
 having zero streams after<br>resume, so the first dc_commit_streams() vali=
dates with plane_count =3D=3D<br>0 and dlg forces p_state_change_support =
=3D true, arming and immediately<br>clearing the guard before the real plan=
es attach.<br><br>I believe the premise does not hold for S3: the D3 case o=
f<br>dc_set_power_state() does not call dc_state_destruct() (only the deepe=
r<br>power-off case does), so current_state and its streams survive across<=
br>S3. More directly, in every recorded resume the first post-resume<br>dcn=
3_update_clocks() call arms the guard on the force_reset path and<br>commit=
s the p_state_change_support 1-&gt;0 transient within that same<br>call, sk=
ipping the pin there; the following call still shows the guard<br>armed (uc=
lk_guard=3D1) with pss=3D0. An arm-then-clear call never appears<br>in any =
of the six patched resumes or the 0-display-resume + hotplug<br>case. The 1=
920x1080 viewport cap applies to plane-less pipes; in the<br>observed resum=
e sequence the first commit carries planes, so that path<br>does not run ah=
ead of the transient.<br><br>If a resume ordering exists on other hardware =
where the first commit is<br>plane-less, I would like to see it =E2=80=94 o=
n the reported hardware the guard<br>survives to the FAMS-entry call in eve=
ry case.<br><br>2. One-shot scope, the second send, and the commit-message =
trace<br><br>Correct that the guard skips at most one 1-&gt;0 transition pe=
r resume and<br>that a commit whose context has fw_based_mclk_switching cle=
ar is not<br>skipped. Both are intentional:<br><br>- The skip is scoped to =
the FAMS-entry override because that is the<br>=C2=A0 send whose release fa=
iled in the reproduction. The second 1124 send<br>=C2=A0 in the repro trace=
 came 16 s later, after pss had flapped back to 1<br>=C2=A0 and dropped aga=
in =E2=80=94 part of the stuck-state instability, not an<br>=C2=A0 independ=
ent trigger. With the entry pin skipped the instability never<br>=C2=A0 dev=
eloped: six consecutive S3 cycles recovered to pss=3D1/fams=3D1 in<br>=C2=
=A0 ~80-110 ms via a single 96 MHz supported-branch send, with zero<br>=C2=
=A0 min=3Dmax=3D1124 sends in every trace.<br><br>- The fams-clear case is =
deliberate: a mode that genuinely lacks P-State<br>=C2=A0 switching (contex=
t fams=3D0) must keep the stock pin, because its<br>=C2=A0 dummy-P-State wa=
termarks assume a pinned UCLK. Skipping there would<br>=C2=A0 reintroduce t=
he unprogrammed-UCLK problem the fams requirement was<br>=C2=A0 added to pr=
event.<br><br>The one-shot scope is stated in the commit message (&quot;the=
 first 1-to-0<br>transition&quot;); a later drop of support sends the stock=
 pin again by<br>design.<br><br>3. FAMS-entry watermark / delegation contra=
ct<br><br>Agreed: skipping the entry pin leaves a window where the dummy-P-=
State<br>watermarks assume a pinned UCLK while the SMU is not pinned. The c=
ommit<br>message records this as an accepted, bounded gap. The trade-off is=
<br>deliberate: in the release-failure case the stock pin is what latches<b=
r>UCLK at the top of the table (the reported bug =E2=80=94 ~38 W idle inste=
ad of<br>~16 W), whereas the skip leaves UCLK at its post-resume level for =
the<br>~100 ms window until the supported branch reprograms it. No underflo=
w,<br>flicker, or corruption was observed in the six resumes or the hotplug=
<br>case, but I agree this is the main theoretical risk of the approach.<br=
><br>4. dc_lock_memory_clock_frequency<br><br>Valid observation: dcn3_set_h=
ard_min_memclk(current_mode=3Dtrue) reads<br>clks.p_state_change_support an=
d pins the top of the table when false,<br>outside the guard&#39;s scope. T=
hat path never fired during the tested<br>resumes (zero 1124 sends in all t=
races), and it is stock behavior for<br>pss=3Dfalse modes; extending the gu=
ard to it would widen the deviation<br>from stock. Noted for the record; ha=
ppy to cover it in a follow-up if<br>maintainers consider it warranted.<br>=
<br>5. Root cause and placement<br><br>Agreed the guard is a bounded workar=
ound, not a root fix. The<br>reproduction&#39;s failure is the release of t=
he entry pin after resume =E2=80=94<br>and in an earlier episode an SMU-sid=
e hold where the driver requested<br>456 and the sensor stayed at 1124. Why=
 pss/fams read clear after resume<br>is still not established (bandwidth re=
-establishment vs SMU<br>re-advertisement). The alternative direction is fi=
xing the resume<br>re-init / release path rather than suppressing the entry=
 send; this<br>patch was kept scoped and reversible for that reason.<br><br=
>Questions for maintainers:<br><br>- Is the bounded FAMS-entry skip accepta=
ble, or should the fix target<br>=C2=A0 the release path / SMU re-advertise=
ment after resume instead?<br>- Should the guard also cover dc_lock_memory_=
clock_frequency()?<br><br>Probe-trace excerpts (ftrace kprobes at dcn3_upda=
te_clocks entry and<br>dcn30_smu_set_hard_min_by_freq; uclkupd fields are t=
he entry snapshot =E2=80=94<br>pstate/prev_pstate: clks p_state_change_supp=
ort, fams: clks<br>fw_based_mclk_switching, uclk_guard: resume_uclk_pin_gua=
rd, cfams:<br>context fw_based_mclk_switching; uclkmin clk=3D2 is PPCLK_UCL=
K):<br><br>S3 resume, one of the six patched cycles:<br><br>=C2=A0 =C2=A0 =
=C2=A0 KMS thread-2695 =C2=A0 =C2=A0[011] ..... =C2=A0 106.767459: uclkupd:=
 (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D0 dram=
clk=3D0 pstate=3D1 prev_pstate=3D1 fams=3D0 uclk_guard=3D0 cfams=3D1<br>=C2=
=A0 =C2=A0 =C2=A0 KMS thread-2695 =C2=A0 =C2=A0[011] ..... =C2=A0 106.77516=
8: uclkupd: (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispc=
lk=3D912500 dramclk=3D96000 pstate=3D0 prev_pstate=3D1 fams=3D0 uclk_guard=
=3D1 cfams=3D1<br>=C2=A0 =C2=A0 =C2=A0 KMS thread-2695 =C2=A0 =C2=A0[010] .=
.... =C2=A0 106.879002: uclkupd: (dcn3_update_clocks+0x4/0x5f0 [amdgpu]) sa=
fe_to_lower=3D1 dispclk=3D912500 dramclk=3D96000 pstate=3D0 prev_pstate=3D0=
 fams=3D1 uclk_guard=3D1 cfams=3D1<br>=C2=A0 =C2=A0 =C2=A0 KMS thread-2695 =
=C2=A0 =C2=A0[010] ..... =C2=A0 106.879003: uclkmin: (dcn30_smu_set_hard_mi=
n_by_freq+0x4/0xc0 [amdgpu]) clk=3D2 mhz=3D96<br><br>The first call arms th=
e guard on the force_reset path (dispclk=3D0) and<br>commits the 1-&gt;0 tr=
ansient with cfams=3D1, skipping the pin; the only<br>UCLK send in the cycl=
e is the 96 MHz recovery send.<br><br>0-display resume, guard arming late o=
n the hotplug commit:<br><br>=C2=A0 =C2=A0 =C2=A0 KMS thread-2695 =C2=A0 =
=C2=A0[002] ..... =C2=A01802.455304: uclkupd: (dcn3_update_clocks+0x4/0x5f0=
 [amdgpu]) safe_to_lower=3D0 dispclk=3D0 dramclk=3D0 pstate=3D1 prev_pstate=
=3D1 fams=3D0 uclk_guard=3D0 cfams=3D1<br>=C2=A0 =C2=A0 =C2=A0 KMS thread-2=
695 =C2=A0 =C2=A0[002] ..... =C2=A01802.462121: uclkupd: (dcn3_update_clock=
s+0x4/0x5f0 [amdgpu]) safe_to_lower=3D0 dispclk=3D912500 dramclk=3D96000 ps=
tate=3D0 prev_pstate=3D1 fams=3D0 uclk_guard=3D1 cfams=3D1<br>=C2=A0 =C2=A0=
 =C2=A0 KMS thread-2695 =C2=A0 =C2=A0[001] ..... =C2=A01802.566757: uclkmin=
: (dcn30_smu_set_hard_min_by_freq+0x4/0xc0 [amdgpu]) clk=3D2 mhz=3D96<br><b=
r>Same pattern: armed on the hotplug commit, skip confined to the<br>FAMS-e=
ntry transient, single 96 MHz recovery send; zero min=3Dmax=3D1124<br>sends=
 in either trace. Full traces from all cycles are available on<br>request.<=
br><br>Robin van Westrenen</div><br><div class=3D"gmail_quote"><div dir=3D"=
ltr" class=3D"gmail_attr">On Sun, Dec 13, 2026 at 11:34=E2=80=AFPM &lt;<a h=
ref=3D"mailto:sashiko-bot@kernel.org" target=3D"_blank">sashiko-bot@kernel.=
org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x">Thank you for your contribution! Sashiko AI review found 4 potential<br>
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
</blockquote></div>

--0000000000006060e90662d92f28--
