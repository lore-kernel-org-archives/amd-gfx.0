Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C788606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ZPAS00p5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4E1710F6F8;
	Tue, 29 Dec 2026 15:17:58 +0000 (UTC)
Received: from mout.web.de (mout.web.de [212.227.15.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8347B10E650
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 17:50:35 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798480233; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==; d=web.de;
 s=s29768273:rsa-sha256:MPi4xnP7+Ui9QfKkElChyCeWpR3u
 GbpHejbRyJxovbE1SSFuTtNMQA2OHEifRRBu56BhE3fNYnjSvNwtkL1XZekefcrlqpTHMN8+nfJ
 eV7HVmOE9eJunRQWMTH59LI8dzJY2pgspX/lYuDPWtdhnE1/H/Xyxe7OlG6axhsbInIW0SmI4Yc
 +gxvLe+eh/FETzWqZ6eaYlRLGKtl0Xud3nRRDv/T2dnKYsM+t6EgiBVBrgyPMWHlZ2RJMSQDpR3
 /iu6Qb9ILrA4UfpefERfn3f5tWuUvOBfheLMdwsT7l3nQDxieXZ6gbTbHu+YILRE9BGVcnyqxBK
 OLepLF+oN4ay4A==;
Message-Instance: m=1; h=sha256: AcFueOL1SFDiSe82pU0cgfI/ZLAfiDGAqwlxrtRDxLM=:
 CogV55F6rz3cPVw25L/r6E13ffg4EwDqIkQGc+eRLv4=, sha512:
 Hfn40QvdOPvV4+rZt40eQ4LIn8kQoyMAYxumX6U2i4r2uqUZG3Egwja5xKAjZZ8MVQG1vmXqsQFEBEqNhLI2dQ==:
 xc4uLWSpfmvoInUnD4DiVEAu4fUSyvTBP4JDxnXe+TkbTL0W/P7k6XORITvIrQ1CqZ0HTETpkiuDmYSgaqLBFg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1798480223; x=1799085023; i=markus.elfring@web.de;
 bh=GRUTrhlLeoW5dkoDgziEkLq6E7n58bLZJWq2TRbITBQ=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=ZPAS00p5+6ECL/uFIq3/p86dqb+/v4w9siBiAN0ciq9t5rmAgW+s1KJTWkYpZ81r
 e8Xd22Qm6wd/WyK8LuFkMOsJtqnyAzqHLN1cQEwVaBr0+z9dBh3R8tOihQEp9jpsD
 ZuKkQ9Ihkdfb9jsNb18b778/gcmiICxtNVYxoICX3KSfWlqnzInpwon6iwL0OAF4e
 zQfHsKzyGRI/O0uSWBeS8hW47kLwmvNZnxM5WNU12QOSC76hykI2V/aytmjqw2qRA
 aXGesm8Kdg9yQVOz/vVD3yXNeMw9qJwKAoq6Fg/q45d/rNUN2mAqhOPEObQM2ziMC
 oKtNcxtsZlUDtxIUiQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MYLig-1xm8rd1Pnu-00U0Ww; Mon, 28
 Dec 2026 18:50:23 +0100
Message-ID: <35082691-a322-4469-8bab-1ec43ada691b@web.de>
Date: Mon, 28 Dec 2026 18:50:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Mario Limonciello <mario.limonciello@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 David Airlie <airlied@gmail.com>, Harry Wentland <harry.wentland@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Javier Martinez Canillas <javierm@redhat.com>, Leo Li <sunpeng.li@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Rodrigo Siqueira <siqueira@igalia.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: Mario Limonciello <superm1@kernel.org>, Xaver Hugl
 <xaver.hugl@gmail.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261228-superm1-backlight-property-v13-11-ad85c77ae277@kernel.org>
Subject: Re: [PATCH v13 11/13] drm/gud: add connector luminance support
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261228-superm1-backlight-property-v13-11-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GJcCI6CsOKjY1AyYtnmtSUgdKzCvFkHXwMaj4IVViykQbtXRiEv
 yqcndBd+5rwGd0D+2im0RiwcCY1d4QJ2OEROc4rywj/f1g5gjggVaVQ43PXTaXqlsjSQ7cM
 9xPkw9J2UVf+ptlPrNGRWDWfXtN9cu67VFRVAQjWin00uaFR91+pPaZY6nZXZAMcVGKANZc
 qkRBcZuiSLDWbTA/1nIrg==
UI-OutboundReport: notjunk:1;M01:P0:JJKRNy9W79Y=;yrHIKHChSdg2Z3XCZEiX5I+wPv2
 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
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:17:57 +0000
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/gpu/drm/gud/gud_pipe.c
=E2=80=A6
>  void gud_crtc_atomic_enable(struct drm_crtc *crtc,
>  			    struct drm_atomic_commit *state)
>  {
=E2=80=A6
> +	} else {
> +		mutex_lock(&gdrm->state_lock);
> +		gud_usb_set(gdrm, GUD_REQ_SET_STATE_COMMIT, 0, NULL, 0);
> +		mutex_unlock(&gdrm->state_lock);
> +	}
>  	gud_usb_set_u8(gdrm, GUD_REQ_SET_DISPLAY_ENABLE, 1);
=E2=80=A6

Would you become interested to apply a statement like =E2=80=9Cguard(mutex=
)(&gdrm->state_lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus

