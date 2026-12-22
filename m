Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4E0606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q95D+a8W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2003710FC56;
	Tue, 22 Dec 2026 19:29:00 +0000 (UTC)
Received: from mail-244104.protonmail.ch (mail-244104.protonmail.ch
 [109.224.244.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C766210E510
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797943036; x=1798202236;
 bh=r7RFilHqBx2A2qwsWL0riAu/UF6ea2zstKkBdgCyIJw=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Q95D+a8W/97GdHF+GWX8dXVOG/D+sXe6Ez1cMidQN/ZJrXnM4GgK69xkAYHzqwKsi
 vFjDttRz1FxZYOytKJ2hDqD2B/sH68OYRdqcQXUI9SzrlftT6et3py2KJSQXYoL4Ig
 1oSlhT/k2HWd0Mxoe8k+gON3Vm+9UUp6f/lQarzLhMCetG/1Npc6rkfqLOKthACvM1
 qJpbtKqq9tJi6r5Hs+VnR9rEDo6mLWYlzvNW7r8va8qCIZU3AxrRQLO8xD/SDKSBow
 6jqWxhdV7xthaluOHfJLBM+RRLNaKEN1ajdw0KvhrO05Wie4F24m/VPuyl1TL+m6KB
 OEWqK0u9COZmg==
Date: Tue, 22 Dec 2026 12:37:12 +0000
To: Sourav Nayak <nonameblank007@gmail.com>
From: Aadhavan Pazhani <advnpzn@proton.me>
Cc: Chenyu Chen <chen-yu.chen@amd.com>, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 amd-gfx@lists.freedesktop.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <linux@leemhuis.info>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>
Subject: Re: [REGRESSION] drm/amd/display: brightness control broken on BOE
 0x094D (HP Victus 15-fb0xxx (8A3D)), since 7.3-rc1 (CACP)
Message-ID: <NVNgDjj-uKRaG7eqsbHGvHmkRFBBvsGRfd3JPmcf9peWtbptjfEjZYNwKnv5F4_Wl7Mhnj2RmkL9A8VUzGGqu7EdN5Ix36-LMS_DTruKpA0=@proton.me>
In-Reply-To: <12d4f7f1-3954-4403-bba0-6bb45dbcf120@gmail.com>
References: <12d4f7f1-3954-4403-bba0-6bb45dbcf120@gmail.com>
Feedback-ID: 125605781:user:proton
X-Pm-Message-ID: 4683bc6c284776cc216a1536f1e52e2672f5fdf9
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 22 Dec 2026 19:28:51 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sourav,

> I also tested a fix posted recently and it seems to fix it completely.

Thanks for testing my patch on 7.4.0 and for investigating the
regression.

On my HP Victus 15-fb0xxx (8A3D), repeated post-boot reads of
DPCD 0x317 consistently returned 0xd7, which has both the OLED
and MiniLED capability bits set according to dpcd_sink_ext_caps,
despite the panel being an LCD.

With the existing remove_sink_ext_caps quirk applied, the panel
is correctly identified as LCD, max_brightness changes from
512000 to 65535, and actual_brightness reads successfully.
Both the brightness keys and desktop slider work with automatic
backlight selection.

> could adding a fallback to PWM be better than setting false for
> brightness control support?.

I had also tried forcing PWM using amdgpu.backlight=3D0 without
success. Given that the panel reports incorrect capabilities,
I think reusing the existing quirk, as done for BOE092A, is
appropriate here since it also corrects the panel classification.

I haven't independently verified whether '7b0cc3085216' introduced the regr=
ession though.

Could you also reply to the original patch thread with your
Tested-by tag so that it can be picked up there?

Thanks,
Aadhavan Pazhani

-------- Original Message --------
On Tuesday, 12/22/26 at 16:08 Sourav Nayak <nonameblank007@gmail.com> wrote=
:
Hi,

backlight brightness control on my HP Victus 15-fb0xxx (AMD Cezanne,
eDP=C2=A0panel=C2=A0BOE 0x094D) stopped working starting in Linux 7.3-rc1 a=
nd
remains broken in=C2=A0Linux 7.4.0. It was working fine on tested 7.2.13 ke=
rnel.

Current issues seem to be,

=C2=A0- /sys/class/backlight/amdgpu_bl0/max_brightness is exposed as 512000
(Aux mode) instead of PWM range, and actual_brightness reads a bogus
value (860806595).

- Also seems to be not responding to any curve writes, setting
amdgpu.backlight=3D0 also not working that required on 7.0.x or below
kernels (as i only used those before moving to 7.2.13 kernel that seems
to mitigate all issues)

this commit '7b0cc3085216' ("drm/amd/display: Enable CACP on Linux")
seems to be the cause merged in 7.3-rc1

- This makes any panel with dpcd_sink_ext_caps.bits.oled=3D1 set as panel
type oled in the amdgpu_dm_set_set_panel_type() function, which enables
the AMD_CACP_SUPPORT making it skip LCD type check and fail to CACP
feature support check and returns false as panel is not type MINILED
inside function another check causing this issue=C2=A0(correct me if i'm wr=
ong).

From initial investigation i think it also affects other boards like
mine. I also tested a fix posted recently and it seems to fix it completely=
.

- Fix:
https://lore.kernel.org/amd-gfx/20261222-boe094d-backlight-v1-1-df358bca067=
7@proton.me/#r

Tested-by: Sourav Nayak <nonameblank007@gmail.com>

tested with 7.4.0 released kernel with HP Victus 15-fb0xxx (8A3D).

If possible can this fix be merged for 7.5 as a regression fix? and from
looking at code merged in 7.3-rc1 could adding a fallback to PWM be
better than setting false for brightness control support?.

Regards,
Sourav


