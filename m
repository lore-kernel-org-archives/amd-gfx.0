Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECB2606A338
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeCs6AsO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2B5B1121A4;
	Wed,  9 Dec 2026 11:03:39 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF64F1121A5
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 11:03:33 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso5042165e9.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 03:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796814212; x=1797419012; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TX10bxNM8F+7gLZ27VVmimpVo4hX5w+rZc9AVC6qc9E=;
 b=BeCs6AsO+sEwgEhcnby0r1RppfzaQwDf95ymVEvbcJ81FM6pofQU0O+I73FdFrfcPy
 N26cR8iPCuXg7/JtSsP8Dt5Y5mJ+i8bwAeUmQewx8mQ1ApGBBHMQdfW5XlT0Gqm34/NY
 D2miw6AOTaSI2Dyqu6ndimdDJB100Mdt81Gm3DUBGA1zCV5hDeQv316CryQnkLCbo3NO
 BO0kBKol3OK8aowua1M2eRsUPAGelQiXKgP96jnqEcbWcIsHkxwHuNq1L6AYF1j9MVLP
 PByyu2yXaRR8SwirOrpWPeuBpU5ZuQ6/2R7YSEXWW4IIWD5deDtmfO2a6iXCry5InnoC
 MVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796814212; x=1797419012;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TX10bxNM8F+7gLZ27VVmimpVo4hX5w+rZc9AVC6qc9E=;
 b=JrFMjMyXp6LREYP45MjaB3xRVo3bTtz+w4Ig5g58x+D/ty77K2x2S9pDXvr+0dVRbE
 Z80ZcKtJ135ctuNNcJzFqJDWl54qzq84KsFyZlaN9edhU5tnV01DBbn6N7bI6eweo2BQ
 vuPqZ0Spy2HMOcRu1hHDl9SWPVCYbVRBcNCX92/Nidyv/4hwIrKJmDZNqQith79nJt+s
 GljK7x2iigShse+2UxtK02pMax0XDOgEzopcTDaLreKvHlDz5Lq15cQjNEp282kP6E4H
 Bfslt1cO9q3tW0CvsGdZZlY2BidFiILtK8w9O5/AchIzaQ9jSEWW2HcioW1AI+/QP2KK
 sIRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGTz1dAta5UY+TL1w2mIViZ6lmm8qiWa8+dsUMupFExxacMiaWNZ13GBRnFjnipUmRQlA4ItAuW@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/b+D97onWP+pFfcuCmXUxvA83hPJsnDUWBxFlkH/9SWiWAyds/
 6iRMgn+o2gKJ2acv2BCRoQ3cxOUOnKa/9DB00MUMWD2gWHQeNCYQSC5Q
X-Gm-Gg: AZFdTZeRRLieVnoPJa2Zo4mkpWB+5FOGX0uGSuMEQ3b8ZP6985029XsPP0g4PznS4e3
 EF5ScgsHL9mBZAaAZDKn8Cvv9Cgza1yNzd/SQHbBSHDw4RxgwzUHt6TYW3v7KquushL4+FUN/gK
 Z8V5HUE3RvnfYdX3++TjRGJKfBx9x7JHjE2xz2QeW6It9nbkDD5oM3RkEZ7LZZZjvsunBKLpJfr
 3S3ZetiF20vdqH0YuJPX85v7rcRVrZ/j1V89BfKjZNwLAfN9E9H7w9lFj9Ai8yh5dp/AT+O/EY+
 qg/RKYJkPODXRI3Ve+KLuLBK2RmWm/QISZsLyWjYeeYx0yCqQW8FdIJAKNUWwMzh2k8WnduroYR
 mq1xQ84txsiowZCv4SQM15V+XNFP4HCvy/Fux5IUQpuswI1NZ/8uWukwE3gDzH6wKTbuvtQlsQQ
 q2Hgw7+sfsohOwHVKsYSCFZkpbaYRa8TmvMOxFGXPgb8XMU9XFdNb1d6+F1ZAJ9mu06K3IebuNQ
 luET6GMjkQLNZ24mScfaVwZfTsAFdEiK2SE7ZIhXpVmwjzdkrO2fBzEJpcUbzkadnxYvohYIzo5
 Adk/GZFEnQkSZh7Hs8GdpG1N4CjaTJcIwsre1LI22yQQyv8bNCEj/fabRumUYGwqEaPF1D/6L3+
 4fHR9
X-Received: by 2002:a05:600c:4e8b:b0:4bb:a602:6c8b with SMTP id
 5b1f17b1804b1-4bc0ed24c6emr50762985e9.14.1796814211622; 
 Wed, 09 Dec 2026 03:03:31 -0800 (PST)
Received: from [192.168.1.42] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11da44e0sm28183435e9.10.2026.12.09.03.03.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:03:31 -0800 (PST)
Message-ID: <22362c7f8f4f62cd927765756d1c7ddb70867648.camel@gmail.com>
Subject: Re: [PATCH v3 1/4] drm/amd/pm: move
 smu8_populate_umdpstate_clocks() up
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: hornejd@etsu.edu, Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng
 <kenneth.feng@amd.com>
Cc: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, 	amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:03:29 +0100
In-Reply-To: <20261205-smu8-overdrive-v3-1-46890aa116e7@etsu.edu>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
 <20261205-smu8-overdrive-v3-1-46890aa116e7@etsu.edu>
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

On Sat, 2026-12-05 at 23:52 -0500, Joshua Horne via B4 Relay wrote:
> From: Joshua Horne <hornejd@etsu.edu>
>=20
> The overdrive support added next updates the UMD pstate clocks from a
> new helper placed before smu8_set_power_state_tasks(). Move the
> function
> above it, so that no forward declaration is needed.
>=20
> No functional change.

I would prefer to just add a forward declaration in the patch that will
use this function, in order to avoid the extra churn.

>=20
> Signed-off-by: Joshua Horne <hornejd@etsu.edu>
> ---
> =C2=A0.../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c=C2=A0=C2=A0=C2=A0 |=
 24 +++++++++++-
> ----------
> =C2=A01 file changed, 12 insertions(+), 12 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> index 5a3f697a37a2..a19f7a258c67 100644
> --- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> +++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
> @@ -846,6 +846,18 @@ static int smu8_update_low_mem_pstate(struct
> pp_hwmgr *hwmgr, const void *input)
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> +static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr)
> +{
> +	struct phm_clock_voltage_dependency_table *table =3D
> +				hwmgr-
> >dyn_state.vddc_dependency_on_sclk;
> +
> +	hwmgr->pstate_sclk =3D table->entries[0].clk / 100;
> +	hwmgr->pstate_mclk =3D 0;
> +
> +	hwmgr->pstate_sclk_peak =3D table->entries[table->count -
> 1].clk / 100;
> +	hwmgr->pstate_mclk_peak =3D 0;
> +}
> +
> =C2=A0static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const
> void *input)
> =C2=A0{
> =C2=A0	int ret =3D 0;
> @@ -986,18 +998,6 @@ static void smu8_reset_acp_boot_level(struct
> pp_hwmgr *hwmgr)
> =C2=A0	data->acp_boot_level =3D 0xff;
> =C2=A0}
> =C2=A0
> -static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr)
> -{
> -	struct phm_clock_voltage_dependency_table *table =3D
> -				hwmgr-
> >dyn_state.vddc_dependency_on_sclk;
> -
> -	hwmgr->pstate_sclk =3D table->entries[0].clk / 100;
> -	hwmgr->pstate_mclk =3D 0;
> -
> -	hwmgr->pstate_sclk_peak =3D table->entries[table->count -
> 1].clk / 100;
> -	hwmgr->pstate_mclk_peak =3D 0;
> -}
> -
> =C2=A0static int smu8_enable_dpm_tasks(struct pp_hwmgr *hwmgr)
> =C2=A0{
> =C2=A0	smu8_program_voting_clients(hwmgr);
