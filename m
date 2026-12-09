Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1E0606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 11:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP1U7Ddq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7530B10E655;
	Wed,  9 Dec 2026 11:02:13 +0000 (UTC)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com
 [209.85.208.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A673D10E655
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 11:02:07 +0000 (UTC)
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6b8786bb305so875586a12.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 03:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796814126; x=1797418926; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kRd9aC5hYM317nVxUrek7oDwTu9VsuN49lgi7OdBvM8=;
 b=MP1U7Ddqc1SlCzreBnlDUYH0z6I/4164OowY1J9BwyUoaCyFisshanThV4SqzXUlDn
 vR7WraT+EyQfm0nXdhi6tOHJYLV6X0a90aL5ayZoCfQKFnX+OFtMvm6i36OSMdEA52zn
 0xn5s4Ih1cYmJtJesa8yhWmKHbxt7AU4fMT91EfqdlAprBAgXk97Hfaetq8ey2Lr7vui
 hY3DtBjDjOeQY3KzbvPkcRshLBzuv/APV595agExxOxmgV0QpkEjDEEcKtqfj84vy/Zf
 4L9Kj1k8qmWoCv8+yJUdbXFfF6YkRfHFS8/dfOGGcRxiHaL2ZUKe9tyuPEpJ0A0Wy/zQ
 +pUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796814126; x=1797418926;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kRd9aC5hYM317nVxUrek7oDwTu9VsuN49lgi7OdBvM8=;
 b=wRrn8qAVfnrBBpjFNDg029RiJ9vYdU+Hjzfgfa5PeZVMMfYurzJtfIioAReFzpwaSB
 6RnIVd5cU4PbwteX2Gtm+xUWzSf+ticUXTP6HTaMM8qbXL4acx8DGl+1AymYsOV8bII8
 EPgqPk4T5e6kduLSB0HGFsOUkClcfg10/mr24kuWJXQE+xA8pA5uTpM90U/RNtkK4khy
 RHsgXLFMZmMhPOaUVr6Ziqn2gslPzuvRbn8G6s0LuqPodLGQIE29fEsA8mHhyGH+YdmX
 TZU/F7YP9Jy/CUjEQ0cOOqc557MP1b2OR3rQt+M4JOBnjfNlCA2dPqGARXkgbZl/uXOL
 6WHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHY1muVSkNzFoV+xRoctGK4sXXrOD2kGIAHR/V89kbHORbGULyW1ttmImJtVQwwzwEnLiMPORzD@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGnFhEQ9ZFTdhMtuFB8i+udz89Tgv9uc6cbLIiaNObAvicZXJlf
 b4Y2XTiwldN2iCT+5jG5lGvxEv7ZS2WsbPsP9fAzocAQESY+hmAKe9Hd
X-Gm-Gg: AZFdTZeAz0A6t5QZKfLsc0mx53rTMWa5jconwEMAe4OB7BIciIbrH6iF8adHimsrw+y
 Er8p6K2KqPRhR6PTtgWxiyvxPHZzCgkFcnwmllJ3MXt+3EykOnZWcAmu9BU/FcuZplfXYlsyuQ9
 P4cCpmkMQU09ftIP/C1wPU6/6BQcUg0F/iR9DKFMy0sXFBkGfvJhT+oNXaJu/QfsYtQUybhlxG6
 y8GO4FdpjyyZrlv9zkDhq6hzr57TzS0y586U2fNLWlrf/WtN5Y+JSKAp2Nji4BG5bsemOJtztmO
 9Q7Ga1dB+DhFngLSAPsv8lTlrAQWdR2B0zavGGSp6KTtf/B5BKe1ZN5h7t6FiyL6VCiGABK8/q2
 TV8FwxiVQnYceDroW6XVHtsSmjlKwIGeMcRolKMaovHIyMKT2rtklXDbp7NyQ7CQMMWOTAqdShg
 66Az92H6meVugp3pMFqY7ut2BzE5Ak/0OOfSQj6jHWkEIEIATmvu9A1LGHu16mGRjhtMufLEiov
 yfYm1Q990pP5V8RpLrLmgD9skiGfeRqty9zPXDei+S/OHipeIvFAzd8UNH1qFze/nAOUZezGuXo
 r4bXgr9JEUFrHSmMLv0HFyACM8p/Qfwob82IJUXASrnimnJpJL3fC0XsSm38pjSSWIlHhZW1V6N
 CMWCed/2t/3zsgpkBq61VAYmbzA==
X-Received: by 2002:aa7:c708:0:b0:6bc:5f9e:cf15 with SMTP id
 4fb4d7f45d1cf-6be65f99ba1mr1062484a12.32.1796814125784; 
 Wed, 09 Dec 2026 03:02:05 -0800 (PST)
Received: from [192.168.1.42] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm5887404f8f.37.2026.12.09.03.02.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:02:05 -0800 (PST)
Message-ID: <547f313c48d489d69585c40121189a586305ce6d.camel@gmail.com>
Subject: Re: [PATCH v3 0/4] drm/amd/pm: overdrive support for smu8
 (Carrizo/Stoney)
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: hornejd@etsu.edu, Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng
 <kenneth.feng@amd.com>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, 	amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:02:04 +0100
In-Reply-To: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2026-12-05 at 23:52 -0500, Joshua Horne via B4 Relay wrote:
> This series implements pp_od_clk_voltage for the smu8 backend, so the
> graphics DPM levels of Carrizo and Stoney can be underclocked and
> undervolted, or overclocked where the VBIOS declares an overdrive
> limit. It uses the smu7 format and stays behind PP_OVERDRIVE_MASK.
>=20
> The voltage is GfxVid, which drives the separate VDDGFX rail; the NB
> rail is not touched.

Can you elaborate on what is the NB rail exactly?

> The allowed range is the GfxVid range of the
> enabled VBIOS levels, so nothing goes above the highest stock
> graphics
> voltage. Earlier APU overdrive support is clock-only;

What do you mean by "Earlier APU overdrive support is clock-only"?
Where is that support?

> I can send a
> clock-only version if that is preferred. Patch 4 documents in the
> kernel-doc that a committed level takes effect the next time the GPU
> enters it.

How is that different from overdrive support on other chips?

>=20
> The series is meant to go in after "drm/amd/pm: keep smu8 sclk level
> lookups within the table" [1], which was patch 1 of v1 and v2 and is
> now sent on its own. The series applies and builds without it, but
> with
> the highest level underclocked below the display's minimum engine
> clock, the SclkHardMin lookup returns an index past the end of the
> table, and that fix selects the highest level instead.
>=20
> Known limitation: DCE 11 reads the sclk levels only once, so after a
> large underclock its bandwidth calculations still assume the VBIOS
> clocks. smu7 and vega10 overdrive have the same issue on DCE 11.2 and
> DCE 12; the fix belongs in DC.
>=20
> Tested on an A10-8700P (ASUS X555DA): underclocking, undervolting,
> invalid input and S3. This VBIOS has no overdrive limit, so
> overclocking is untested. Stoney is untested as well; Tested-by from
> Stoney owners would be welcome, or the series can be limited to
> CHIP_CARRIZO.
>=20
> Changes in v3:
> - Sent the lookup fix (v2 1/5) on its own [1]
> - 3/4: removed two redundant comments
> - Rebased onto amd-staging-drm-next
>=20
> Changes in v2 (only 4/5 was resent [2], after the Sashiko review):
> - 4/5: resend SclkHardMin after a commit
> - 4/5: keep the exact clock for a level's VBIOS clock and the
> OD_RANGE
> =C2=A0 limits
>=20
> I used an AI coding assistant (Claude Code) for this series. It wrote
> the code, the changelogs and a draft of this letter, and wrote and
> ran
> the build checks and test scripts. I reviewed the series, ran the
> tests
> on my hardware, and I am responsible for it.
>=20
> [1]
> https://lore.kernel.org/amd-gfx/20261205-smu8-sclk-lookup-fix-v1-1-e16f35=
ce434c@etsu.edu/
> [2]
> https://lore.kernel.org/amd-gfx/179481705669.12281.9149615824591242380@et=
su.edu/
> v1:
> https://lore.kernel.org/amd-gfx/20261113-smu8-overdrive-v1-0-763f07bdfca9=
@etsu.edu/
>=20
> ---
> Joshua Horne (4):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/amd/pm: move smu8_populate_umdpstate_c=
locks() up
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/amd/pm: show the smu8 overdrive sclk t=
able
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/amd/pm: allow editing the smu8 overdri=
ve sclk table
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/amd/pm: stop disabling overdrive on Ca=
rrizo and Stoney
>=20
> =C2=A0drivers/gpu/drm/amd/pm/amdgpu_pm.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=
=A0 6 +
> =C2=A0drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0=C2=A0 1 -
> =C2=A0.../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c=C2=A0=C2=A0=C2=A0 |=
 325
> ++++++++++++++++++++-
> =C2=A0.../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 8 +
> =C2=A04 files changed, 326 insertions(+), 14 deletions(-)
> ---
> base-commit: 910fd45c4364d29810d0d10e848f8f7ef4e7b3ef
> change-id: 20261113-smu8-overdrive-4208a3756d57
>=20
