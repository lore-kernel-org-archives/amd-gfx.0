Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F20606A331
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 15:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzoE/BJv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E9F410E1B6;
	Mon, 14 Dec 2026 15:01:50 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52B2E10F700
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:01:44 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so1038805e9.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 07:01:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797260503; cv=none;
 d=google.com; s=arc-20260327;
 b=hJZw8KQjBjWZjyYTHc6ZfOlJQ4Kld5/RSwjaYboB+jUYKIxEiwfvaByGbbuC08e3Fu
 DM+ieR2/EnWwh+k1IQ2bDTYCd6S2sCnbF9hVPfm++duHToBExVdA5MSl0ED3CQsv7y4i
 ITHl0xP5qfrpbBmEyNCPFCDC/E49nxMXmpp9ddBcOTmzyqcfCfQms9pOyiPtS6u6UUxv
 j2JqxEQGvt70HC3vTGpSYh+DnQUC9U8gK//FvH8w/BFOvbvKryqJZEhEj86V34b3ZYOE
 vc8eWimT3nM4Gk9wwfJY3H9EY8xFFHnmusqQv8hiUmMV8Pl92fdrLaue+U6XqVspR09x
 V/dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=pYUTc+ivgLbmSAyyg+PS7ToHtvjtaZlToXaj/IZMaP4=;
 fh=uNrDyZ4Z0PwcDlJzyXftuy6IP6LYjoQtMYJ2TsASHpo=;
 b=mLDJ/jozvhzZgVQa0ioBh2NAWuqOz/TnmEgtKwgH9m4qVl0RunrmknhfwJ/Wy1zYzC
 xhBsEDbE5lYQQ3WGiWuhajKpYLcGaAq5bgCbEpPl41Ct6236t/gTjC7vI0Ni1vahXsT/
 zspUKQMOMnn9Cn63sY3+f6/HN4wysEFeVgUP578WrenIvGzOhZVA42hJEJOKg31sH7Wx
 DgOwne1tuMQAr7GiwHrytpI2cx57vQHfnKwgiiQIGyD+3zvs/smGtw9WvJntgJmKnw0C
 g+ZwbgdPaLpZVPVtJQEQuHiwf8cAN8TZaBIM7It6xv4y+dL25JWUL1qGipc3oAV/ciTp
 mAXA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797260503; x=1797865303; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pYUTc+ivgLbmSAyyg+PS7ToHtvjtaZlToXaj/IZMaP4=;
 b=dzoE/BJvFYd1LeFJOZtPjmeQ9/xw2cL1tA4L7dU6Zs3SmdTsGvagTD8yI9DpKkb4ys
 FS18I/dTuLBTDHPaiL3djRLPT0dRmzDIKLJcZOdk1LGZlGQEnpcBsH1IGFj9nXH12Qu4
 TwnrwMMP7J9+wIb2Emf59z3nH1eTdvbeAK/rSh67BRl1BLGmdvxV+2XL6787U+igVa06
 oV2teek1NWWOWhabb0uujK9AC5bU2ViqM/45V3SAzJuZTXpUugsCvvHYErol8mGZNoAX
 w7WQyLt9SUYP3Fq8icZQ6JbhbdPrY/Xz7HYqKzFHa4ZnOPvbezuBrTJScjl4TKhDCUfV
 QpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797260503; x=1797865303;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pYUTc+ivgLbmSAyyg+PS7ToHtvjtaZlToXaj/IZMaP4=;
 b=QyLs/ccYdiAorgZBF8n7kMNVyT8vc2kUNtJQs/roEJ3njI+SrJC2/A4PyVEeRdHDl1
 2SXaYcMZdP8E35wsP9Np3PG23cqhg5JT4R6ZeJoTSmq3jdq0P7sK7nrp92krPrjswo+a
 7VSM4mjAWuPGFbumnupVjy/eCfgLta1r03D6MeLDIvZIL5kzDMB4E5F+DfG6jlbByaM0
 qJvMrgguMu3xqZjn9L08mjDwlwFj/PQFrn32G/qPi0Jj65N8c5o+gSaq4ZbBwRFW/GN3
 N+jIsJqVBhibSREqU6BaEgXsmC7I2TjlmkzBRkmQ63Uxw+RJ2bMbzZc9Qe55/KPQbvEm
 MARQ==
X-Gm-Message-State: APuU4Z/kkv4ic2PpeDTyCObmvDuWPGT+IzzYKKkI7Lt2XnmsQF/pGwCr
 HCAJPFpTRmqxwZ8UvNP3FX5W0svTGDBf7mqsXsPnixvzGCLkk/0zooZdbcDuvnzTztooRbHiq11
 fbHCtI9DZXVBgdbRb0cDQbbQ+bmd3QPaG6t521Ho=
X-Gm-Gg: AZFdTZc3NN6bgnpUwgJrXwXbpOKD3NsTRfnKDwQNnDRBoby8R2ekqpjOwxUANcH1slf
 opzvy7mCanN6ptV1JNlqz54CLm73Y7zKs22N7mKx+0sNRXt0LvAa9KQyZM0E/Rz+4zhMZZ/upB4
 M7gdc5gx2BSC+H/rYyeF1+zxnMiLBmwP0kmJklPDqblG+Qr7Dk3ieOOiBAVgc8SQbSqgXIM/51i
 r5Zjhtj0cPW5jhsW2Nwr8e/JcfQtgAKFLRC7pqBBp03kHgpqaAplSzvXrlWcIRB1ArgcUi7qtzi
 KHBm5hAooCJ/C1+9YTlOo0rXeZkNuA/uzSzGdEbUURYXAjBtZlyXojieNZ5w7FY3FOZKYytDk7v
 YfTMVRnPb4xJu486ZnC1VdMW2xdOgKSMuF8+bQBsgH0KSVok6cqDsnG2A8g==
X-Received: by 2002:a05:600c:2259:b0:4bb:6816:127c with SMTP id
 5b1f17b1804b1-4bd896cfb25mr5800185e9.8.1797260502438; Mon, 14 Dec 2026
 07:01:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213164644.5549-1-tribbin@gmail.com>
 <sashiko-outbox-268666@kernel.org>
In-Reply-To: <sashiko-outbox-268666@kernel.org>
From: Robin van Westrenen <tribbin@gmail.com>
Date: Mon, 14 Dec 2026 16:01:29 +0100
X-Gm-Features: Aa3M54qUFNzIJlNgH-f1quRihI92IMfURqiFsLlvekvL4R7E80hMbjN0gxXsFII
Message-ID: <CAF2PE3YLTK_5Q6kEVv-aB+40jxnBcgthrOuW9oqhwt2P-nA3Rw@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: skip the UCLK min=max pin on S3 resume
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000d1217a066299511f"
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

--000000000000d1217a066299511f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Note: This v1 copy was held in the pre-subscription moderation queue and
was released to the list late on 2026-12-14. It is superseded by v5:
https://lore.kernel.org/amd-gfx/20261213221627.25841-1-tribbin@gmail.com/

Both findings apply to the v1 code and were addressed in later versions:
The guard is now cleared as soon as P-State support is observed established
(v2 onward), and the skip is scoped to the first 1-to-0 transition inside
the resume window with firmware-based MCLK switching active (v3-v5). No
action needed on this thread.

Every claim in it is tree-verified: the guard clear exists since v2, and
the v3-v5 scoping (resume-only arming, first 1-to-0 transition, context
fw_based_mclk_switching required) is what bounds both High findings.

On Mon, Dec 14, 2026 at 3:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/amd/display: resume_uclk_pin_guard never cleared in
>   dcn3_update_clocks()
> - [High] drm/amd/display: dcn3_update_clocks() desyncs
>   p_state_change_support from SMU
> --
>
> commit e065a1bb242f110e8a614f8c516db7abc1c0e269
> Author: Robin van Westrenen <tribbin@gmail.com>
>
> drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume
>
> This commit adds a resume_uclk_pin_guard flag to struct clk_mgr_internal,
> sets it in dcn3_update_clocks() on boot and resume, and skips pinning
> PPCLK_UCLK to its maximum frequency while the flag is set.
>
> > diff --git
> a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> > index 80bdaf762a236..9f21349e519bf 100644
> > --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> > +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> > @@ -216,6 +216,9 @@ static void dcn3_update_clocks(struct clk_mgr
> *clk_mgr_base,
> >               /* this is from resume or boot up, if forced_clock cfg
> option used, we bypass program dispclk and DPPCLK, but need set them for
> S3. */
> >               force_reset =3D true;
> >
> > +             /* Resume/boot: hold off the UCLK min=3Dmax pin
> (resume_uclk_pin_guard). */
> > +             clk_mgr->resume_uclk_pin_guard =3D true;
> > +
> >               dcn2_read_clocks_from_hw_dentist(clk_mgr_base);
> >
> >               /* force_clock_mode 0x1:  force reset the clock even it i=
s
> the same clock as long as it is in Passive level. */
>
> [Severity: High]
> Is resume_uclk_pin_guard ever cleared back to false?  Nothing in the tree
> clears it, contradicting the commit message and field comment.  Even if
> a later force_reset did clear it, force_reset only fires when dispclk_khz
> is 0 or force_clock_mode & 0x1 is set, not during normal runtime.
>
> On boot, dcn3_init_clocks() zeroes clk_mgr_base->clks, so the first
> dcn3_update_clocks() latches resume_uclk_pin_guard to true.  That makes
> the PPCLK_UCLK min=3Dmax lockout permanently dead code, leaving SMU free =
to
> switch MCLK on P-state-unsupported modes and risking display underflows.
>
> > @@ -265,8 +268,9 @@ static void dcn3_update_clocks(struct clk_mgr
> *clk_mgr_base,
> >                       update_pstate_unsupported_clk) {
> >               clk_mgr_base->clks.p_state_change_support =3D
> p_state_change_support;
> >
> > -             /* to disable P-State switching, set UCLK min =3D max */
> > -             if (!clk_mgr_base->clks.p_state_change_support) {
> > +             /* to disable P-State switching, set UCLK min =3D max; sk=
ip
> while guard open */
> > +             if (!clk_mgr_base->clks.p_state_change_support &&
> > +                             !clk_mgr->resume_uclk_pin_guard) {
> >                       if (dc->clk_mgr->dc_mode_softmax_enabled &&
> >                               new_clocks->dramclk_khz <=3D
> (int)(dc->clk_mgr->bw_params->dc_mode_softmax_memclk * 1000))
> >                               dcn30_smu_set_hard_min_by_freq(clk_mgr,
> PPCLK_UCLK,
>
> [Severity: High]
> Does setting clk_mgr_base->clks.p_state_change_support to false before
> checking resume_uclk_pin_guard desynchronize the cached clock state from
> the SMU?
>
> Just below, dcn3_update_clocks() caches new_clocks->dramclk_khz but only
> sends the PPCLK_UCLK hard-min floor when clks.p_state_change_support is
> true.  While the guard skips the max-UCLK pin, SMU gets neither the pin
> nor the required dramclk_khz floor, risking display underflow or flicker.
>
> Even if resume_uclk_pin_guard were cleared later,
> should_update_pstate_support() returns false while
> clks.p_state_change_support is already false, so the skipped pin is never
> sent retroactively until p_state_change_support cycles through true.
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/20261213164644.5549-1-tribbin@gmail.com?pa=
rt=3D1
>

--000000000000d1217a066299511f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Note: This v1 copy was held in the pre-subscription modera=
tion queue and was released to the list late on 2026-12-14. It is supersede=
d by v5:<br><a href=3D"https://lore.kernel.org/amd-gfx/20261213221627.25841=
-1-tribbin@gmail.com/">https://lore.kernel.org/amd-gfx/20261213221627.25841=
-1-tribbin@gmail.com/</a><br><br>Both findings apply to the v1 code and wer=
e addressed in later versions:<br>The guard is now cleared as soon as P-Sta=
te support is observed established (v2 onward), and the skip is scoped to t=
he first 1-to-0 transition inside the resume window with firmware-based MCL=
K switching active (v3-v5). No action needed on this thread.<div><br>Every =
claim in it is tree-verified: the guard clear exists since v2, and the v3-v=
5 scoping (resume-only arming, first 1-to-0 transition, context fw_based_mc=
lk_switching required) is what bounds both High findings.</div></div><br><d=
iv class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gm=
ail_attr">On Mon, Dec 14, 2026 at 3:05=E2=80=AFPM &lt;<a href=3D"mailto:sas=
hiko-bot@kernel.org">sashiko-bot@kernel.org</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1p=
x solid rgb(204,204,204);padding-left:1ex">Thank you for your contribution!=
 Sashiko AI review found 2 potential<br>
issues to consider:<br>
- [High] drm/amd/display: resume_uclk_pin_guard never cleared in<br>
=C2=A0 dcn3_update_clocks()<br>
- [High] drm/amd/display: dcn3_update_clocks() desyncs<br>
=C2=A0 p_state_change_support from SMU<br>
--<br>
<br>
commit e065a1bb242f110e8a614f8c516db7abc1c0e269<br>
Author: Robin van Westrenen &lt;<a href=3D"mailto:tribbin@gmail.com" target=
=3D"_blank">tribbin@gmail.com</a>&gt;<br>
<br>
drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume<br>
<br>
This commit adds a resume_uclk_pin_guard flag to struct clk_mgr_internal,<b=
r>
sets it in dcn3_update_clocks() on boot and resume, and skips pinning<br>
PPCLK_UCLK to its maximum frequency while the flag is set.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mg=
r.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
&gt; index 80bdaf762a236..9f21349e519bf 100644<br>
&gt; --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
&gt; +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
&gt; @@ -216,6 +216,9 @@ static void dcn3_update_clocks(struct clk_mgr *clk=
_mgr_base,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* this is from =
resume or boot up, if forced_clock cfg option used, we bypass program dispc=
lk and DPPCLK, but need set them for S3. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0force_reset =3D =
true;<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Resume/boot: hold =
off the UCLK min=3Dmax pin (resume_uclk_pin_guard). */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr-&gt;resume_uc=
lk_pin_guard =3D true;<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn2_read_clocks=
_from_hw_dentist(clk_mgr_base);<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* force_clock_m=
ode 0x1:=C2=A0 force reset the clock even it is the same clock as long as i=
t is in Passive level. */<br>
<br>
[Severity: High]<br>
Is resume_uclk_pin_guard ever cleared back to false?=C2=A0 Nothing in the t=
ree<br>
clears it, contradicting the commit message and field comment.=C2=A0 Even i=
f<br>
a later force_reset did clear it, force_reset only fires when dispclk_khz<b=
r>
is 0 or force_clock_mode &amp; 0x1 is set, not during normal runtime.<br>
<br>
On boot, dcn3_init_clocks() zeroes clk_mgr_base-&gt;clks, so the first<br>
dcn3_update_clocks() latches resume_uclk_pin_guard to true.=C2=A0 That make=
s<br>
the PPCLK_UCLK min=3Dmax lockout permanently dead code, leaving SMU free to=
<br>
switch MCLK on P-state-unsupported modes and risking display underflows.<br=
>
<br>
&gt; @@ -265,8 +268,9 @@ static void dcn3_update_clocks(struct clk_mgr *clk=
_mgr_base,<br>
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
 switching, set UCLK min =3D max; skip while guard open */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!clk_mgr_base-&gt=
;clks.p_state_change_support &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0!clk_mgr-&gt;resume_uclk_pin_guard) {<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0if (dc-&gt;clk_mgr-&gt;dc_mode_softmax_enabled &amp;&amp;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0new_clocks-&gt;dramclk_khz &lt;=3D=
 (int)(dc-&gt;clk_mgr-&gt;bw_params-&gt;dc_mode_softmax_memclk * 1000))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn30_smu_set_hard_min_by_freq(clk=
_mgr, PPCLK_UCLK,<br>
<br>
[Severity: High]<br>
Does setting clk_mgr_base-&gt;clks.p_state_change_support to false before<b=
r>
checking resume_uclk_pin_guard desynchronize the cached clock state from<br=
>
the SMU?<br>
<br>
Just below, dcn3_update_clocks() caches new_clocks-&gt;dramclk_khz but only=
<br>
sends the PPCLK_UCLK hard-min floor when clks.p_state_change_support is<br>
true.=C2=A0 While the guard skips the max-UCLK pin, SMU gets neither the pi=
n<br>
nor the required dramclk_khz floor, risking display underflow or flicker.<b=
r>
<br>
Even if resume_uclk_pin_guard were cleared later,<br>
should_update_pstate_support() returns false while<br>
clks.p_state_change_support is already false, so the skipped pin is never<b=
r>
sent retroactively until p_state_change_support cycles through true.<br>
<br>
-- <br>
Sashiko AI review =C2=B7 <a href=3D"https://sashiko.dev/#/patchset/20261213=
164644.5549-1-tribbin@gmail.com?part=3D1" rel=3D"noreferrer" target=3D"_bla=
nk">https://sashiko.dev/#/patchset/20261213164644.5549-1-tribbin@gmail.com?=
part=3D1</a><br>
</blockquote></div>

--000000000000d1217a066299511f--
