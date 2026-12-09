Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42791606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 10:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bb767Z5k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D724210E662;
	Wed,  9 Dec 2026 10:58:28 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ADB211216D
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 10:58:22 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so537478f8f.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 02:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796813901; x=1797418701; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Jw/uJ/Hfxgm9+nQZsUte/jpX+h239q4theYAxEkNVdE=;
 b=bb767Z5ke6P6bmJ3peIj4lalsA1bvQba6sB5ROzLHRBfu6C+TJHVyHskFEtaMKjaWJ
 qKk8vDe5tKMaDhCtibhxOPGEd9tcsTDGKdHsagq43mjMMajgIbJPi8EKIVnNkjW1suQ/
 9ZUoaVuf3yLas3OJXwdXjVaXC+ODlniae3VopDmw/Wlh8mejxSrc5NqJOvZydTQL3MYQ
 Lcco7YV7EVVgWVMuXkRYlqwj9rncAoNSvbttxeLqx0t1JMr2tUrUB+HhxpVsR2fZiB5D
 HT2fQGjPD8T7t5vWRFY2s0VEKuxc6IAghapNgkAB9vLSCUIzFFv8s+22GeT/8BzfJJG+
 WjCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813901; x=1797418701;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jw/uJ/Hfxgm9+nQZsUte/jpX+h239q4theYAxEkNVdE=;
 b=UUFmluP/YngSCq/J50w0FF6Cc74Fk5dE2w9UGr68+yfgU4hGiFdnPvTum27mtDeP0N
 fzspEZSy3lepPpva3LihRod5zziF8RjcicIn4wh4K6DCiu+7DB6ACNBEWn6HgxP0ckBR
 Z70MMCOKSXVqIKGGoHB4h1jLjfnt4C6uBXaSOzrwgXBFBi+uiLyDLTk+0qq/+VVgNx7Y
 voSEisSX6kNRehio3Fg7pqerSE4tN5kPlbQwktwiz5XRJk/DCWBKhMMWNhOEKHqHyIrD
 A8BdE+4s/xXJ9Iqhwo/iMTtCKUe4DhFHI0ECK/RrEHFTEXyX1ZAS593auNVge4d2prCF
 8ZYA==
X-Forwarded-Encrypted: i=1;
 AL+hErFVdGiLocYCP0VPkQyOUzeXqPY9QQGP1/2R4i9QrXtutcI+GazSto2cPI4ayYK3uwprMqgUfT3o@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG7cMGcufe7gTjt5Txhl1xbM2bpvujibs8ZRaiK88QucjjWleDs
 idCQFxUhmZAIVvB5kbSzGeLi5m9V/RoFWWOnZw4KMmCL6CZJINx7jRZc
X-Gm-Gg: AZFdTZcH+epJNP2ruOVLASy0CMdMpV4oGVNuSH+gcGzE88UdBXXn3hBr90G50WtlYK0
 NFEw9kA593tBTIjpdWrkYU4OrIzkP220StDM2mjZSy/x7MH9i3MLJDbg6PgGtwTEMes1pgYleWp
 mZaKIX0w4x6NaymAI/zL9A7OcPQReLhywjLlGXiiY/10gJ7Z8byrh26WUFRBN9ULV4BMK1Tz37W
 w/nirOeeYIXxBhHdjxdBsBWPZyWcm+y6BDswRMe/ccnx3Fr0dkWA2Uo5sQtfEHHFxCSxq4nrPEe
 g5cWH7+9fNA0zZggwLu6o1G9cb3XTCVRarB0XlOSdJP2rPi5BWudVDCtiLvOXJkoPwz1wO/XhRO
 C/tSj7T/ZM180fqRA6k7i5hAVVROtmvpLc3gzA606AzcmnxKRk/R2WzCE8PRbyx5usvSb4ICtXv
 hndJ6Byro/LOg3PAroNhIVM3DVGRkbWaHf+O3jQ/H9qOxIFrpMuTjo/IUtK5D6kPkst7J6p98MS
 GLwPD6EFijVsbakaGMyQu53aM5u+MTyb6c6MYTwVZvfIp3YI2uFEXYs/d2zGmVvwOWUp+SjkNNT
 Kr2ChVP7Ezjm3qDtKJxHRHwG9u02pesfwqzBrAAUsN+PWuZ6hZh7DFOD82F4yC+HCrKzPX9sYrT
 Y4TB2EP/RZcc94KTxiqOEaeu1Dg==
X-Received: by 2002:a05:6000:200f:b0:498:bc2a:8f31 with SMTP id
 ffacd0b85a97d-4e045d5dd40mr3915961f8f.19.1796813901136; 
 Wed, 09 Dec 2026 02:58:21 -0800 (PST)
Received: from [192.168.1.42] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02885a604sm5672550f8f.24.2026.12.09.02.58.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:58:20 -0800 (PST)
Message-ID: <21994ba70a617f860fb373d348e559ab7b3a0dfd.camel@gmail.com>
Subject: Re: [PATCH] drm/amd/pm: keep smu8 sclk level lookups within the table
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: hornejd@etsu.edu, Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng
 <kenneth.feng@amd.com>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, 	amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 11:58:17 +0100
In-Reply-To: <20261205-smu8-sclk-lookup-fix-v1-1-e16f35ce434c@etsu.edu>
References: <20261205-smu8-sclk-lookup-fix-v1-1-e16f35ce434c@etsu.edu>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2026-12-05 at 23:43 -0500, Joshua Horne via B4 Relay wrote:
> From: Joshua Horne <hornejd@etsu.edu>
>=20
> smu8_get_sclk_level() returns the table size for a minimum clock
> above
> the highest level and -1 for a maximum clock below the lowest level,
> and the callers send that to the SMU as the level index.
>=20
> This happens each time DPM is started, so at every driver load:
> smu8_program_bootup_state() looks up the boot engine clock from the
> IntegratedSystemInfo table, which is below the lowest graphics level
> on
> at least some Carrizo VBIOS images (200 MHz vs. 300 MHz on an
> A10-8700P), so PPSMC_MSG_SetSclkSoftMax is sent with 0xffffffff. A
> valid
> limit is sent shortly after when the performance level is applied, so
> it
> went unnoticed. The display's minimum engine clock is not taken from
> the
> table either.

Why are you mentioning the display engine's minimum clock?
How does this patch affect that?

>=20
> Select the nearest level instead.
>=20
> Fixes: bdecc20a986b ("drm/amd/powerplay: add Carrizo dpm support")
> Signed-off-by: Joshua Horne <hornejd@etsu.edu>
> ---
> This was patch 1/5 of the smu8 overdrive series [1]. It fixes
> existing
> code and does not depend on the rest, so I am sending it on its own,
> unchanged.
>=20
> It was tested as part of that series on an A10-8700P (ASUS X555DA),
> not on its own.
>=20
> I used an AI coding assistant (Claude Code) while working on this. It
> found the bug, wrote the change and a draft of the changelog, and
> wrote
> and ran the build checks and test scripts. I reviewed the change and
> the
> changelog, ran the tests on my hardware, and I am responsible for the
> patch.
>=20
> [1]
> https://lore.kernel.org/amd-gfx/20261113-smu8-overdrive-v1-0-763f07bdfca9=
@etsu.edu/
> ---
> =C2=A0drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c | 4 +++-
> =C2=A01 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> index 5a3f697a37a2..8e64f2af019e 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> @@ -123,7 +123,9 @@ static uint32_t smu8_get_sclk_level(struct
> pp_hwmgr *hwmgr,
> =C2=A0	default:
> =C2=A0		break;
> =C2=A0	}
> -	return i;
> +
> +	/* a clock outside of the table selects the nearest level */
> +	return clamp(i, 0, (int)table->count - 1);

Why do you cast the table count to int? Is that necessary?

> =C2=A0}
> =C2=A0
> =C2=A0static uint32_t smu8_get_uvd_level(struct pp_hwmgr *hwmgr,
>=20
> ---
> base-commit: 910fd45c4364d29810d0d10e848f8f7ef4e7b3ef
> change-id: 20261205-smu8-sclk-lookup-fix-f35f0294987e
>=20
