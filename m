Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBB5606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OJBNPHG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 011161130A9;
	Thu, 17 Dec 2026 13:58:50 +0000 (UTC)
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com
 [209.85.219.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E540010E483
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 09:53:49 +0000 (UTC)
Received: by mail-qv1-f52.google.com with SMTP id
 6a1803df08f44-923e8083cc7so4097876d6.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 01:53:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797501229; cv=none;
 d=google.com; s=arc-20260327;
 b=RXg9IIuE+S2NT/fjhML/Bsy16newbMXN1veIAE1NkWgcD4qn/D68fj/3uQyla40TR+
 kHJF72FKOQJa+B+IhgrG1zrN9Vlw/UxpyjIPTSPFPPDGhQnneTkZzZOV4dHZfyO8w5yY
 tix3JNLTVmI/c9GuylXA/8xKCt+ArxXubMFUNDgdF30DO/0pcBpiieV5Sh3OCiJsqKeQ
 eXUjJ9ZKOJtEUC9HyYfMyL17/IG1B917Vhf64voRqP//tSEoteeAfiSfTbg/yP+HqTj0
 lD5RIDp+AR07olSqO0yRL+ZpnmOhy7H3poDPwBh7Gm+P2z7hZYcVP0beK7YxOMPxzQLD
 jg8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
 fh=UBoFPHsdsl7IKCViqYG5hPiFg6TkkeSkSWqrpK9mzGs=;
 b=KwEsNvMgmcdbpJx+6cPgG/FYvk7k/RTqpJydb/h6JrxyM2myVuWgJTrJs4LKS+db0f
 VkdZ08Rlcp8g69ciZJXns18Y7sKhmz7QsVrjXz0fgpJdmZzXHo2njlfLIJUinXprQSXe
 DBtoZmFyeKy/OBgWUhpnFeXFNc0LrCRUfWcbfy+gM0u+vtbXYLlz0xDKVm62YVfRG354
 +tu6kl6BcsKuqftF7YxTjtrZ0tTGD4RLJwLSokd5MkShiJ2HtsKxx+Ol8gKxc3AmQJ9N
 oQH+dWJ3c+2SrFwLY602w3wxVUhppow9s4dkAcOK2MOhrWgUrWa0FfdNIAAsCko9ZyJV
 7LeQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797501229; x=1798106029; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
 b=0OJBNPHGB+Ujg0xRxlJDQkovC+Jisv6RjKnYsQASaAlend8QcOSXRIuiOLlx6cvlvX
 s1mxlpgQtkpYxzqgokyt+ysKc7186m5ZZi5gV+7VlvzJqcPn6mm02ACHRrR74+RYfmWP
 egfJ5Yl9XaTiSegZznNGlXte2vbD+l0SffyFSE0wxrK5ychmxlh7d7HabM3yAOzYOVHi
 7ikrl+f+hFK3gMtYP33xjrER01/c6XQsfOMGs5wc0AhEVdOKWdd7gqgOTe+uS/hL8x1+
 w+lPfc6rb2D/lEIGurkyFgonYYZK6uTTmXmvIhlfuzzllcfI+ueU8JMy86BByzkwTXDl
 pAyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797501229; x=1798106029;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2ohzEvmPbqaFzbUtDI0RIIqsHiROHutKm3Uaqj/+om8=;
 b=EEjivRDvoh3UEpbl8Tbbm6nmxNI7pB4udqDuibt1RPeEOyiNIxABYW0jBJA4oFWnxb
 lrKFLI7tJ+D+/iy5xKT4F1Oy61SMC/hEIi1kKdztpbc7Z59/+HEQv6Te8+lhQF7Y4ugm
 K0asgQ65gwBK6pAOwjCQ8fVPdG8YLjsJW0ZIkxIdaoJV/Lzts0EkRrIIRCGp8V5FFDfP
 IXRodv49GNn0NqKAq0GU6HBj8pU5r2ZV68+rvRI9UHurtyVderSU4GoFy5KLVdophqiF
 OUw558LLpE03kZcG+sw6ESBesuV68gGpVJFpiVfkgcDe2sKZoOp5dM2cy35SH4OBwu6M
 O5zQ==
X-Gm-Message-State: AB4q+uF30p8T5KJqvw27xrHtwFLJg7JoHd087LyfgF0mGhxtHalEmgfn
 LuZSlYl+dbnrnY9ROnM/py/rEJIScqfue24iTMpCi9kmPuAvFbyxp+PrCT6RFMpoYuf/wl0KrFF
 96XOWCPZK6SVXO7Ds3L4TZ58FSPqbACU=
X-Gm-Gg: AZFdTZeGtlOIgfOp4ilBIqHuCM/Mg+17YugdOaxtRVs0e2aleDy8XeUN3t8fFa7UnlG
 b3Aaot+vGBtcFxb1LxOmfdMK+RjQFpJyGDYht3Ck56vX7QBmTxMshzn0Ab2mtjyB4KI1SsFQnDf
 ksrUDAItLg7aYJa2cXfMLvKMcU0lQuJr0fqKGwMnwO4n7kYSioV/hgQlWC8O0DFtu/YTk5mdN/R
 9hDYJ+z2gv++JykcIj7mg8FoLXkk5pp6nfzpeuc67NW97M4aTLrU42cf+JItdapWTBhPecjZpae
 GWd1x5o3tMGTPHsY/giCQLRHVIx2FPZ9j+TGEvg8B47ntqi+K7MZZHRKXm3/NNpwd1rcOn4B7nZ
 PBIKf51TBZcZUHLeOAFRcX11Owdipiqxxvc1FDCNwWdpDf2/EOYMp5HOexKhgZS2xeCbNhQ5ZR6
 +BbOw60DNNMtCyhvm4LZx6rvYKmlqD3qw8K8m1Ew==
X-Received: by 2002:a05:622a:350:b0:55d:2cf5:4231 with SMTP id
 d75a77b69052e-56050848de7mr19429571cf.3.1797501228574; Thu, 17 Dec 2026
 01:53:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216164442.1778955-1-pavel.ondracka@gmail.com>
 <sashiko-outbox-274765@kernel.org>
In-Reply-To: <sashiko-outbox-274765@kernel.org>
From: =?UTF-8?Q?Pavel_Ondra=C4=8Dka?= <pavel.ondracka@gmail.com>
Date: Thu, 17 Dec 2026 10:53:31 +0100
X-Gm-Features: Aa3M54o6jW1rJTnd4ZgqNq6XBYpeW1CMA5wqjm-xmvigsqIYtH6tFmRi9ap8Dfo
Message-ID: <CAA2dy43BvdNM_LsxgT5_gaWqYxZzfN+BjmoxN4oMtYZCywSuJQ@mail.gmail.com>
Subject: Re: [PATCH] drm/radeon: Unregister the DRM device on PCI remove
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:58:42 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=C4=8Dt 17. 12. 2026 v 9:18 odes=C3=ADlatel <sashiko-bot@kernel.org> napsal=
:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/radeon: radeon_pci_remove() unsafely tears down rdev with
>   open fds/mmaps
> - [High] drm/radeon: radeon_pci_remove() causes fbdev NULL deref and UAF
>   on close
> --

Both issues seem real, but currently even unbinding an unused GPU is
broken, so IMO the fact that we are not really handling outstanding
users during the unbind should not make matters worse?
Pavel
