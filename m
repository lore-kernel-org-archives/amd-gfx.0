Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C7A606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cXee8UNP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0BC010F025;
	Tue, 22 Dec 2026 19:28:51 +0000 (UTC)
X-Greylist: delayed 12287 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 16:02:05 UTC
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch
 [109.224.244.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45F4410E59E
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 16:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797955313; x=1798214513;
 bh=l6w7BHJ6jpJp2NPyfvy89Lxloxy4BhvHHoGUwooncK8=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=cXee8UNPiolJI1OipOIr8Pk4zPTtChCnKygDgAuN+H16JSGU/ek9jXFG+ZWBR9k4J
 9nyt+YqCVhsoLWibPXGYhcwnlk8jzow0IuQu7kHOsw1Smk36cfa+pMNFcbgpIbX0Zr
 B37Y1QsXJ8o1hvsRnTVDg3SqRwTqTW42PrzVllChHdy4OZvj3KnjwfUDbaFyE+tapV
 DKlKZszjbh23C1ab39TnaN2I2LNv94SXl1Re587Hc7OaOCh/Oe9XzmOZ68Vgxgf3WW
 nR6erx90+F/dZozUURgBqaCGkYHQZX9AUe/AapLDSNRNHFufWNdAj+HfMcmiiuRNEJ
 9bLiUsK8r2QzQ==
Date: Tue, 22 Dec 2026 16:01:48 +0000
To: Sourav Nayak <nonameblank007@gmail.com>
From: Aadhavan Pazhani <advnpzn@proton.me>
Cc: devnull+advnpzn.proton.me@kernel.org, airlied@gmail.com,
 alexander.deucher@amd.com, amd-gfx@lists.freedesktop.org,
 christian.koenig@amd.com, dri-devel@lists.freedesktop.org,
 harry.wentland@amd.com, simona@ffwll.ch, siqueira@igalia.com,
 sunpeng.li@amd.com
Subject: Re: [PATCH] drm/amd/display: fix backlight control on BOE094D LCD
 panels
Message-ID: <qrsWcC5SMeRJPfrdzZ_xaBcn4UlJrH0RsP2IQ979KWkraDKCwa89Tc6Z_GCrod0NL1KeWl6uzwZawrDWcvZ_kGC396ktAHRbFwBz6cPYRYs=@proton.me>
In-Reply-To: <232CDA72-C170-4408-9907-621F66320AE1@gmail.com>
References: <232CDA72-C170-4408-9907-621F66320AE1@gmail.com>
Feedback-ID: 125605781:user:proton
X-Pm-Message-ID: 0793de42bd2bd39ed9bb3ae4e2fc0f476fe2ef86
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

Thanks for testing this on the HP Victus 15-fb0xxx!

For reference, here is the separate regression thread:
https://lore.kernel.org/all/12d4f7f1-3954-4403-bba0-6bb45dbcf120@gmail.com/

(Re-sending in plain text so your Tested-by tag gets archived on lore.)

On Tuesday, December 22nd, 2026 at 7:53 PM, Sourav Nayak <nonameblank007@gm=
ail.com> wrote:

> Hi Aadhavan,
>
> Tested this on an HP Victus 15-fb0xxx (8A3D, AMD Cezanne, BOE 0x094D)
> running Linux 7.4.0. It fixes the backlight regression completely
> max_brightness returns to normal curves and brightness works as expected.
>
> Tested-by: Sourav Nayak <nonameblank007@gmail.com>
>
> Thanks,
> Sourav

Thanks,
Aadhavan
