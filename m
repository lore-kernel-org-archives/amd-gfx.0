Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1777606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Jbd9fflW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D499010F6F2;
	Tue, 29 Dec 2026 15:17:58 +0000 (UTC)
X-Greylist: delayed 783 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 08:55:33 UTC
Received: from mout.web.de (mout.web.de [212.227.17.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6802A10E520
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 08:55:33 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798448131; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==; d=web.de;
 s=s29768273:rsa-sha256:jTWimLkBL4CFQ5Vkw5s1qWRgjfIp
 Q1ezO4qdR1nMLqLfAM5s17K76BZMM08h/KkuMSxVCE7Y6muU6GjY/hGh2cOyfgsc55pjbe7CWRN
 6qtHB+35pvWKWW8+YaS+8pQclGj3w+Y9QVQFlbMr2KC495TL4kS/BZjWGCjiE1D09i1hrDiz+yS
 hGlTjXY7HXU05/a+pPZpVSLZVvAdG0uCOi2E7trsj/fViSbyvjartl3a5d1J/oeNmsF2VFOx5av
 lwp84tYVxUP1i8YZXK7bxPSipeUEZdi5CumIpnB0YU/THAgBFJLIBYICI8jgfLhlA4vby/SwoO4
 3gdeFCqmkPn6yQ==;
Message-Instance: m=1; h=sha256: Lnhv8C7cB79+xgIXaW/WRmWoyRYUEc/KctKo/rjCNZs=:
 xJYjj3cxhgecNn5oURHkaKHVRKK+c6NGdYCV24mqJII=, sha512:
 vrgaoQNuySQhU+GFwWxOzgAyCYTJjBni0IXRA0KUmiiO8s8Up7z2F70sQTuwhbYoiTlTOR8sd2qtyjP/vgKOtg==:
 NuOetip6d9malrH5pdfLxHe47hxDPJl/e3Pq1FaZB5bmGUbDs5m3i9TTxkyE0v5saMPaIyCDq0KK1wWRfHQuhg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1798448131; x=1799052931; i=markus.elfring@web.de;
 bh=HAUag8ZtR1EBlaZEgmm+Afno4aeY5az/9RD5497y4RA=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=Jbd9fflWm6r/yVvTZDXCmi0jdKgm/KZ1cTzmjBRjbFeCCYZTqyPZmEytgTc9sHfi
 DpCt2t3gof7p+laxGJeDBefyZur2d3jq1Iq/mSHjrpAQMvl1xS/j+QIRL+VkBU0R/
 egoLr+6uBECoViupa+wfTlKvWbluZ5kI2zd04Dj5qrZEBDYJ/TXuqDCSMvd9fwAzN
 FwcG3DUW+z4q4sJIE1XTRPgW49ONxsfOGS+XLCB7jCch22BHXbkufdDL+PzX8+qmV
 spNbVbF/grnSo8Mwb3TFroTtvsxLX8fuH+CbNT1SRb/M4uc7Rc6GOS8m3aGVh7bW4
 dpPNuag+8FziCxzgUA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M3Ez1-1xlgoG13CX-005qxY; Mon, 28
 Dec 2026 09:42:09 +0100
Message-ID: <f24612ec-90d3-4a02-a112-96f6242631bd@web.de>
Date: Mon, 28 Dec 2026 09:42:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Xiang Liu <xiang.liu@amd.com>, amd-gfx@lists.freedesktop.org,
 Tao Zhou <tao.zhou1@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Candice Li <candice.li@amd.com>,
 Hawking Zhang <Hawking.Zhang@amd.com>, Stanley Yang <Stanley.Yang@amd.com>
References: <20261228025136.2488454-24-YiPeng.Chai@amd.com>
Subject: Re: [PATCH 24/38] drm/amd/ras: add RAS policy query and limit MP1
 direct messaging
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261228025136.2488454-24-YiPeng.Chai@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:o32NXJLRxhe0OVEdO0Pwm6UeO6XCr9DaT9Q25ejfB2GkDsysJlh
 qg/ujTxXkJ5dH1ikrEsJdka6oZwgCuQ/BOXiZ6QxcegZsVUoLn9YLtwGrtP3BZ6z8yESI/i
 7Ff2BKL25PvWz2XpH8UfXPX2sIg1qqY//1njF7XjcL0REREEnMct6iTcKc3ktvtZvvvMErH
 NCe53auhHh4wXk4A0qmXQ==
UI-OutboundReport: notjunk:1;M01:P0:DXUb8IsjK4U=;Dcmwj76XOPL6CCc4r8iqLwSeR4Y
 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
 g8Q1gGisQMMokzo6ITzOdsJV64p2NZbBt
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/gpu/drm/amd/ras/core/ras_mp1.c
> @@ -175,6 +175,22 @@ int ras_mp1_get_record(struct ras_core_context *ras=
_core,
=E2=80=A6
> +int ras_mp1_get_ras_policy(struct ras_core_context *ras_core,
> +		struct ras_mp1_policy_info *info)
> +{
=E2=80=A6
> +	mutex_lock(&mp1->op_mutex);
> +	ret =3D mp1->ip_func->get_ras_policy(ras_core, info);
> +	mutex_unlock(&mp1->op_mutex);
> +
> +	return ret;
> +}
=E2=80=A6

Would you become interested to apply a statement like =E2=80=9Cguard(mutex=
)(&mp1->op_mutex);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus
