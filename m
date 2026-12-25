Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA0B606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=uxjMRc5E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75CCD10ECD8;
	Mon, 28 Dec 2026 08:25:47 +0000 (UTC)
Received: from mout.web.de (mout.web.de [212.227.15.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14D3D10E08E
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 10:30:51 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798194650; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==; d=web.de;
 s=s29768273:rsa-sha256:ArjOJSOnq9fgxA3fIgPJBHcp1WgK
 BMbozXqkGjHc/DWUtwvo/u+I47FyE3vhOJZoKdPgmsY57PnQaP9ogjq3I0XqhuzAazhb0C5KI5W
 ZNRdDevtKerP85X5GusEEGRy+4HhBcike3JU1YWEBR/oFgy6x8mg4tsXgv2gUX7ct9mVQIvBtPO
 Xq6GdvWaax9T3cZCPvud/Eew8x+bjm7QJyLvYgnJWq00MkDE3laIBmUP/WKs+z5ztU3Sx0rj2JN
 K4GHiniM5ruKzxZ4wfaAsV0HztOJgea/JVi0UgCyFcEOhpfNNnUnqSyDqKdGtr81NeOXpnojZHq
 b3nEHiEH1o413w==;
Message-Instance: m=1; h=sha256: 06Vq13MlfkzayDDDooLF6Q/IO1l73CHUuUAQTN6CR4g=:
 n4S2fE/+fOIqPKvfz6MuySHZ1+0tbLktJANDGrYExeg=, sha512:
 jtP3oThYepmOeCrzrdBHoQ92GQipRIOzbNLN2ETjkWlL9Kqkm7F9w2v3dzJDn+zXOckrmfv0dy9Ttw3sANS/+w==:
 8miUhncJ+2Z6NXk2KqWNbxx2Ei9g1nuitMQ94mVYHnwIybxCxTk/A7OsNRIB78q2tv5KChXooTmp3/xx/GSWKA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1798194637; x=1798799437; i=markus.elfring@web.de;
 bh=yPH/wEAz7H+tWp7LGhbnld3l5YVP+NlWSA+mNS+bsDY=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=uxjMRc5E/YmlqCta91PUDKRDB81xbbxeCxELB2/+lORbls/mMAZ487DM2+ERChbO
 sJzhGClMebGfxAJkhhOO0gpq3WyxdiWpkh+QBe9EudRhfcyrW5q7byElzJry0GrAD
 WS4rFgkRAGWCg8sO4ZronBSidybJjuzFufxFPPa4ERjcBSjMC8cxss4p6feM0obq+
 xViypRYaGN1pD7RsOvtz2VKyYEGW+6CrTDP5PZzAyQ/TsWJYLknGvZlR/qZx/p6jX
 VVFbT78r/GDV16si6RGJkbNbv/CbeMRHcIrdL6r0Ax0Q/Fzn0J9XjDlnHJBZqFyGN
 gzooc/HBDGKQzmDahA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N4NDG-1yNUJn02Fy-011axC; Fri, 25
 Dec 2026 11:30:37 +0100
Message-ID: <75ae1f54-b760-4196-ab63-b366da2079a0@web.de>
Date: Fri, 25 Dec 2026 11:30:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Ginger Li <ginger.jzllee@gmail.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225081747.36195-1-ginger.jzllee@gmail.com>
Subject: Re: [PATCH] drm/amd/display: Avoid lock inversion in HPD RX offload
 work
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261225081747.36195-1-ginger.jzllee@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:wCgzNHjdQYFX6QoFwsMaeiewwhXod5zGX49fmZwNnlG3rLZIenl
 KeDwvKmOfqKl3tw8EcxASGa0YBjpNb/Pn+Xdm67z9w7df58DxGtU/HZX1K5xcg1dUwCbnG9
 DVat9zkmO2E6NE3jIWuBSQqDyjjmHifKKOmedqsBh5pBSWWbe41ZEmZA9pB6zJMtx30r2xW
 V24OYoGP0OsxBN0OA6VoA==
UI-OutboundReport: notjunk:1;M01:P0:Dk32uvgu3/A=;YCk+nOhV7g/KnVrqZMjddTNpBjc
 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
 yGI=
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -1176,10 +1176,15 @@

Would another context hint become helpful for such a diff hunk?
https://en.wikipedia.org/wiki/Diff#mwAcQ


>  		dc_link_dp_handle_automated_test(dc_link);
> =20
>  		if (aconnector->timing_changed) {
> -			/* force connector disconnect and reconnect */
> +			/*
> +			 * force connector disconnect and reconnect; drop dc_lock as
> +			 * the HPD handlers take hpd_lock before dc_lock
> +			 */
> +			mutex_unlock(&adev->dm.dc_lock);
>  			force_connector_state(aconnector, DRM_FORCE_OFF);
>  			msleep(100);
>  			force_connector_state(aconnector, DRM_FORCE_UNSPECIFIED);
> +			mutex_lock(&adev->dm.dc_lock);
>  		}
=E2=80=A6

Can an unlock guard become applicable for the implementation of the functi=
on =E2=80=9Cdm_handle_hpd_rx_offload_work=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/drivers/gpu/drm/amd/display/a=
mdgpu_dm/amdgpu_dm_irq.c#L1178-L1183

How do you think about to increase applications of scope-based resource ma=
nagement accordingly?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus
