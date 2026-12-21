Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FD2606A333
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 19:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3bjVN1R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C91A10EE7E;
	Mon, 21 Dec 2026 19:32:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C88F10EE50;
 Mon, 21 Dec 2026 19:31:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 48BBB60F7C;
 Mon, 21 Dec 2026 19:31:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D77FF1F000D9;
 Mon, 21 Dec 2026 19:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797881514;
 bh=m5oX1p+9W+X35QT2motdFz6jzRzkWWq4LnsxVOXJBag=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=C3bjVN1RJ2NSBzn06iQj7kS2hyedmcxIR9x+JSIJSdAfDlfSgnQWt1ZM3nHdqehss
 UUDZSUpKHT1b5KFSg04+62tcIVMaObh6lBHeyRVnV7JTRlwUvHG0vD+O7KCLCAQL4E
 1fVqh5udr9u8PQqxBcYoAuQDRbqhZpbEJYkVxHr+/dvNGaDBqN4iNZgNO1b4dThClL
 yPirYgs80ISW9F6xxttfSRqEdsWgrIPIB2VTfKAi4FTS1pKN29zuzebfaS2zaEV0LY
 0dw/DisUSyB2F3XxxLDDtLyI3Oqu3ez3sX+Ke90wrjeI+JmYRwA1HJJ6IRhdOewXMP
 8YtIPO/SH8LZw==
Message-ID: <sashiko-outbox-282899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amd/display: Fixes for HPO test
 regressions
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-872-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-872-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 19:31:53 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: dead dal_ddc_open() in
  acquire_aux_engine_without_ddc_pin()
--

commit 505a34354b72f770d5c7375dc5d1614e93b7e835
Author: Sridevi Arvindekar <sridevi.arvindekar@amd.com>

drm/amd/display: Fixes for HPO test regressions

This commit updates HPO HDMI FRL link encoder setup, enables I3C pad RX
for AUX transactions, and adjusts virtual link encoder assignment.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c b/drivers/gpu/d=
rm/amd/display/dc/dce/dce_aux.c
> index 6cb5e8152cf10..4abf51c8ab52c 100644
> --- a/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
> +++ b/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
> @@ -432,14 +432,24 @@ static bool acquire_aux_engine_without_ddc_pin(
>  	struct dce_aux *engine,
>  	struct ddc *ddc)
>  {
> -	(void)ddc;
>  	if ((engine =3D=3D NULL) || !is_engine_available(engine))
>  		return false;
> =20
> +	/* Open the DDC in AUX mode so the I3C PAD set_config hook runs and
> +	 * enables the PAD RX (disabled by default); otherwise DPCD reads time
> +	 * out even though the connector has no native I2C/DDC pin. */
> +	if (ddc !=3D NULL &&
> +		dal_ddc_open(ddc, GPIO_MODE_HARDWARE,
> +			GPIO_DDC_CONFIG_TYPE_MODE_AUX) !=3D GPIO_RESULT_OK)
> +		return false;

[Severity: Medium]
Can this dal_ddc_open() call ever run?

Both callers (dce_aux_transfer_raw_without_ddc_pin() and
dce_aux_transfer_dmub_raw()) only run when force_to_use_aux is set and
pass ddc->ddc_pin.  Because ddc_service_construct() skips
dal_gpio_create_ddc() when force_to_use_aux is true, ddc is always NULL.

Unlike dcn401_init_hw(), dcn60_init_hw() does not open a temporary DDC
pin in AUX mode during init.  On DCN60 connectors without a native DDC
pin, DC_I3CPAD_RXSEL is therefore still never cleared, and DPCD AUX reads
continue to time out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-872-sashal@kernel.org?part=3D1
