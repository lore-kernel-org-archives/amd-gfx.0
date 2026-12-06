Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0419D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beerstra.org header.i=@beerstra.org header.a=rsa-sha256 header.s=mail header.b=vzxwf89E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20A3210E7EB;
	Mon,  7 Dec 2026 04:11:46 +0000 (UTC)
Received: from mail.beerstra.org (mail.beerstra.org [217.148.134.188])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26A9110E99B
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 12:40:35 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=beerstra.org;
 s=mail; t=1796560832;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=j3ywDeW1MOkIsbzFY4z6qHzL0P1Cg5GJ8CdsOdk6RlA=;
 b=vzxwf89E63e+3Y5+H6VlmPF+Ix5M+1SBwrUQj9zpQZVaAuPddZhOdiJl9F8B9ivbWQn3C7
 K/RNGN//cL9qwK7JPXAPW806xgf/FGpBMQok0PEGnRG0Lcl6Y4rFzR6a0JWu4NjowLRfIh
 wzQpcblMqPFcbEffTRncbdXd3pQ7mcVPvrZ5iIcBU7zY5HkQbPgOX2NDkG5BeayZKVHDiW
 gllVBLibyetGQJFxZ43hLILX6zYKCpOILyoUCWGBhEs0GSX+dalwkZgpBW/QDg4k88128e
 ayJR+lLfe4MkU59Uwd2RIe0phMwogWXn6R/WRHK8kr825JC3aDm9twaavD8zdg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
From: Jeroen Beerstra <jeroen@beerstra.org>
In-Reply-To: <589ace3e-5c10-400c-8273-159bf92d8b56@leemhuis.info>
Date: Sun, 6 Dec 2026 13:40:21 +0100
Cc: amd-gfx@lists.freedesktop.org, stable@vger.kernel.org,
 regressions@lists.linux.dev
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
Message-Id: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
References: <729A37E1-250D-469B-B89D-E24DFA4CABE6@beerstra.org>
 <33652FC5-C83F-44F1-9339-E8DFCC417953@beerstra.org>
 <589ace3e-5c10-400c-8273-159bf92d8b56@leemhuis.info>
To: Thorsten Leemhuis <regressions@leemhuis.info>
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> Op 6 dec 2026, om 11:55 heeft Thorsten Leemhuis =
<regressions@leemhuis.info> het volgende geschreven:
>=20
> hmmm, a xfs commits is a bit odd, but definitely possible. Just to be
> sure: could you first verify if latest 6.18.y is still affected and if
> reverting that commits there fixes the problem (you might need to =
revert
> later xfs changes that touch the area to do that, if there are any).
>=20
> Ciao, Thorsten

Was surprised about that one too. Will do and at the same try if I can =
find a way to provide some more info about the problem, I understand =
=E2=80=98hard lockup=E2=80=99 is not much to start with. The fact that =
there is no logging and the systeem needs a cold boot afterwards, =
pressing the reset button is not sufficient to return to a working =
state, must tell something though.

Regards,

Jeroen Beerstra

