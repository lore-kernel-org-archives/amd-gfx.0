Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD520606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 23:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPqnkXog
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47FB210EB35;
	Mon, 28 Dec 2026 23:40:40 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6F5810F3F4
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 23:40:34 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so38597925e9.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 15:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798501233; x=1799106033; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mnNJuJ7Xt99gQlN+O2NzoXKujBn17Ho/hpAdKlkGmeM=;
 b=HPqnkXogLWRFR5gsh/WymZkUEqlFr2eDAtf0yG/bG8yVEwnf3JB4lkxtFj2mENUmM2
 /Sh0Nc9faJQk/F5rwPVOLDphgUf/CLtiqhTJYwIa804FsNOibAhRipFT/R0YHzun63ps
 9lNwWgwbH2H/+pLVZi7kt/cclo8OYiGYOtMAXxFlBZYdeHOaqc7DnPg6wfChCW8VvY1G
 ugWfMUzo1vlpdU0dKbKhU6Zmz1TXsS8iJhIf7FPESS+52jqDFAlQDpgSRde0An4fAmDS
 nYbR1mcTqaRwIpAFl2xQviQOsOsuLFyMzODecaChLRjcUGgSWGpwuHtPHe+TFQfaBkre
 ckCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798501233; x=1799106033;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mnNJuJ7Xt99gQlN+O2NzoXKujBn17Ho/hpAdKlkGmeM=;
 b=yJvcPyo35cBmz6w7dTAuOV1p6XCA00h3drJ5tYG0qphFdFOnrNxYvxhFt1dRgkd9M2
 EnivxgnA2IsKxEGeU0lTo/pjcri3RsoAKaSwViLZRsxzqLPOM56qhW029w3fd1dLI4p3
 GT0E8BDzOrQcPXwpINIPEYeHdyUisGHSE+smY218bmQgRxAwYZ3sDuYtoIa+1HgzkTrY
 Ef/7g/g2LUmrzTfBM+cd7wEyAVvWXP9nIWeHdQ4VflwNAbiRR1DN95goDH1k4l7nr79/
 U/07eLiOHZNVrm8tIhQlW4RI+UcqB52t4Q6SN4pddHZfVX4E0mW84qQH8YgJ6ZdQUFGs
 gpFA==
X-Forwarded-Encrypted: i=1;
 AL+hErFsIp9SutHsTpO65+B+kYkuD5eNDBKqzttCLXFGzotX48mB9HW/hEMNJ1dnsZVyY+aWvOaLubf4@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHC+osNMVYnCDw/L74o8I2ORR0eDWZk823jB7n4aZ0JnPrPb8Hw
 6YRdHLpE4kQaNGoVaY4xLNeIqS3QqYAOOkqaWoU0U0ooPm+oxVbx7a+B
X-Gm-Gg: AZFdTZfk69nlWosa5Cw7XUHdboKND4qSLhyjbl/5LGTfB1sKq1Xd9pKtv1lm2KuLdDx
 w+tsZd0DWV2DlP/JG8rYXG2gj1sHD/a6TdIApcidEsF/bm48dZ5eP+M3yRtIJDmunkitoH4vvyl
 k8XFIsCeVU9DZ41fVO8He0nIM+LfmqyIKeIIMxKj8hwz1KoTMq2KpNjMBRkHsnGU4ckZ0S/mVb4
 +asAl4vebS1BRRGgWJzLtr4+8yPwlqE2/BWDhMlivNvpnEi4hmxYANJ+nkRLo0JgnYNBRuNEPUc
 BXQ5eUThv43baHg4Ul+mp55zSzdSmn0qDD7E2nANsgZZ8HTlJwB1IZDUL0RGR0RpnXCeR+ui4sV
 Jec8CCMJ/3ZHaQWQiyM9IiEEnjHBHREugy8L0LfOWWILujB6Q3DbREvgkiUY5IxxotlD3BOQJk5
 niCQLUiVnEZAOODScP9Nyt5t+ZbysTiqd7+twV9B0e2MLhKSopMJiaq9Oe9pj9OBjxp6v0MCUM2
 YpqNtpOkY1B38YGlKyM1jWq3xn4jIPD1ia+egAz7lsLi4kUq5Z6p1Sr7mw0bVd9KznE6aNoEMVx
 hIsFPnZ8SR+Wkvgzi6abmWsx4o6RXfR5FMhpSighJqfXC9cxKmsueiQl+wLm
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id
 5b1f17b1804b1-4bdcf85be56mr340335925e9.3.1798501232828; 
 Mon, 28 Dec 2026 15:40:32 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm499735415e9.3.2026.12.28.15.40.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:40:31 -0800 (PST)
Message-ID: <62affdcfcae94a183072e54ea63438acad7390e8.camel@gmail.com>
Subject: Re: [PATCH] drm/amdgpu: allow VCE suspend during GPU reset
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Jiajun Li <fuwaki.me@outlook.com>, amd-gfx@lists.freedesktop.org, Alex
 Deucher <alexander.deucher@amd.com>, Christian =?ISO-8859-1?Q?K=F6nig?=
 <christian.koenig@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>, 
 dri-devel@lists.freedesktop.org
Date: Tue, 29 Dec 2026 00:40:30 +0100
In-Reply-To: <TY3PR01MB112119E102EA64E364B481D18FD26A@TY3PR01MB11211.jpnprd01.prod.outlook.com>
References: <TY3PR01MB112119E102EA64E364B481D18FD26A@TY3PR01MB11211.jpnprd01.prod.outlook.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-24 at 16:44 +0800, Jiajun Li wrote:
> amdgpu_vce_suspend() returns -EINVAL when a VCE session handle is
> open
> because the driver cannot suspend a running encoding session.
>=20
> The same callback runs during a GPU reset. Since commit 173360fe49c2
> ("drm/amd: Pass IP suspend errors up to callers"),
> amdgpu_device_ip_suspend_phase2() stops at the first error instead of
> ignoring it.
>=20
> On Vega 10, phase 2 tries to suspend VCE first. The error prevents it
> from suspending PSP, SMU, GFX and SDMA, leaving their status.hw flags
> set. The ASIC reset still runs. The driver then skips PSP resume
> because
> status.hw is still set, and SMU firmware loading fails:
>=20
> =C2=A0 amdgpu: suspend of IP block <vce_v4_0> failed -22
> =C2=A0 amdgpu: GPU pre asic reset failed with err, -22 for drm dev,
> 0000:0a:00.0
> =C2=A0 amdgpu: BACO reset
> =C2=A0 amdgpu: GPU reset succeeded, trying to resume
> =C2=A0 amdgpu: VRAM is lost due to GPU reset!
> =C2=A0 amdgpu: fw load failed
> =C2=A0 amdgpu: smu firmware loading failed
> =C2=A0 amdgpu: GPU reset end with ret =3D -22
>=20
> The GPU remains unusable after the reset. An open session is enough
> to
> trigger this; the encoder does not have to be submitting work.
>=20
> An encoding session cannot survive a GPU reset that loses VRAM, so
> there is no point in refusing suspend here. Return 0 during reset,
> but
> keep returning -EINVAL on system suspend if a VCE session is open.
>=20
> Tested on a Radeon RX Vega 56 (VCE 4.0) running amd-staging-drm-next
> at
> e7b61e848adb, using ffmpeg with h264_vaapi and full GPU resets
> triggered
> via the amdgpu_gpu_recover debugfs file. Without this patch, recovery
> failed with -EINVAL in both runs: once while ffmpeg was encoding and
> once with ffmpeg paused by SIGSTOP and the VCE session still open.
> With
> this patch, four consecutive resets succeeded in a single boot (three
> while encoding and one with ffmpeg stopped), and a new h264_vaapi
> encode
> succeeded after each reset.
>=20
> On the patched kernel, S3 suspend and resume worked when idle. With a
> VCE session open, amdgpu still refused suspend with -EINVAL.
>=20
> Fixes: 173360fe49c2 ("drm/amd: Pass IP suspend errors up to callers")
> Cc: stable@vger.kernel.org=C2=A0# 6.19+
> Signed-off-by: Jiajun Li <fuwaki.me@outlook.com>
> ---
> Only VCE 4.0 was tested. amdgpu_vce_suspend() is shared by all VCE
> generations.
>=20
> I chose 6.19+ for stable based on a comparison of the v6.18 and v6.19
> sources. I did not test a reset on either release.
>=20
> This patch does not preserve the original encoding session. In all
> four
> debugfs resets with the patch, the original ffmpeg process terminated
> with SIGABRT (in the SIGSTOP case, after I sent SIGCONT). The driver
> logged no errors when destroying VCE handles in any of these runs.
>=20
> After amdgpu refused S3 suspend, a vce0 ring timeout triggered
> another
> GPU reset. That reset also succeeded.
>=20
> I also tested Aaron Dyck's RFC v2 [1] on the same base without this
> patch. Recovery still failed with -EINVAL both while ffmpeg was
> encoding
> and with ffmpeg stopped. The RFC handles the state left behind by a
> failed recovery. This patch fixes one cause of that failure and does
> not depend on the RFC.
>=20
> [1]
> https://lore.kernel.org/all/20261218202232.1584120-1-aaron.p.dyck@gmail.c=
om/
>=20
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c | 7 +++++++
> =C2=A01 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
> index e2cdd5a46..b918bdab8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
> @@ -308,6 +308,13 @@ int amdgpu_vce_suspend(struct amdgpu_device
> *adev)
> =C2=A0	if (adev->vce.vcpu_bo =3D=3D NULL)
> =C2=A0		return 0;
> =C2=A0
> +	/*
> +	 * Active VCE encoding sessions cannot survive a GPU reset,
> so do not
> +	 * block IP suspend during recovery.
> +	 */
> +	if (amdgpu_in_reset(adev))
> +		return 0;
> +

The problem is definitely valid, and doesn't only apply to reset. A
normal suspend / resume would also trigger the same issue.
I think the solution should be to simply cancel all encoding sessions,
as follows:

for (i =3D 0; i < AMDGPU_MAX_VCE_HANDLES; ++i) {
	atomic_set(&adev->vce.handles[i], 0);

There is no need to send anything to the FW since it is going to be
completely reinitialized after reset (or suspend/resume) anyway.


> =C2=A0	for (i =3D 0; i < AMDGPU_MAX_VCE_HANDLES; ++i)
> =C2=A0		if (atomic_read(&adev->vce.handles[i]))
> =C2=A0			break;
>=20
> base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
