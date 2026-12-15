Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E09606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=y4sh.dev header.i=@y4sh.dev header.a=rsa-sha256 header.s=cf-bounce header.b=RV7lfOGO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=FfPjr/qy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC0E7112657;
	Wed, 16 Dec 2026 09:39:09 +0000 (UTC)
Received: from bg-bhf.cloudflare-smtp.org (bg-bhf.cloudflare-smtp.org
 [104.30.16.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 725B910E1E1
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 17:52:42 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797357162; d=y4sh.dev; mf=PGJvdW5jZXNAY2Yt
 Ym91bmNlLnk0c2guZGV2Pg==; rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==;
 s=cf-bounce:rsa-sha256:Uu8zfy7p1XeoyvrPRubatRBpH9WyR7inN5kyvWEUP6fFP7N8
 VD13AOMdix9Q2Zr13SK3pIJoYliZ5yI5lcOhypBNqGJZZMW74QgHs7QQ7RTvMe8DBnFInqu6
 GRpx/Dtmqpo7sJEBbUWGOIxtl/Xza1yUjsUGCwiyWSC20cjgrD0ReP92t1fIofuJvl8QAz0W
 6tAnee0/B51DiPoNDyfUVGfrk23o4LzkJmTCtsq061du8eivfzxPoejX30YK2BMdzLId4Jdj
 XoBMQHyJ+VMyUOHSDEITq/G00/3sh20uJ7TZacJCqI7qDJPaktf42v2ZI3Hy0FAF1pJ8Rhc4
 8nkm0g==;
Message-Instance: m=1; h=sha256:rb4SzgBUewiiATlmTdZyEIdJh/XXvU6W7qP4Esu4
 Ypk=:h6T0vbGENQ4roiGNsSMuxvP0IQIDou7+k8SocCuJVoA=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=y4sh.dev; c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357162; x=1797961962; bh=
 h6T0vbGENQ4roiGNsSMuxvP0IQIDou7+k8SocCuJVoA=; b=RV7lfOGO7aNw1XeJ9lwGgG2sUMJ
 ZLydjdAcgxveolnfMLFT+OGVXnJhjrY2pUyv+oLLHXP0vvXhcgT9519207qza1nakuz6nhAjiyO
 BwzOlXr+rZfkkaBdPbvv2oJsr12Uf1+VIO5kXtfpdWwtjc9XvGj/NH3l38Ys+ybR0eisU+NPL+v
 Vl/+Oh8WOJVMvzdzZrIg+vCWL6ZSfYqtrft8LNbMG2bj7+xw0z3tokKxVzA0E9Ce/1S42t0VcL0
 Ltn+8EqHsxIRK0XXhwtOaROCO0PH7UhRmI4B9au6MdA9y/MZnhTB1pCbrn4incKgXi4Fg6/bY0a
 KvQddwopnHauc9g==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.org;
 c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357162; x=1797961962; bh=
 h6T0vbGENQ4roiGNsSMuxvP0IQIDou7+k8SocCuJVoA=; b=FfPjr/qyaIX331JPmQ2nLP5cMHI
 tnC4Kq43n57N2+ehShIJ0EqYNEZXypWRaGYT9Y5F7Y/p5KJ8/a6eQJG4t+E6ThVPxUbqxO30TbL
 tE2zE5dbePIQDMYfgEGmsHQZhFvoeJQvo7T6mwG4n+/Bya2y5KIr719rJRJxltGlka6bFYUxrqk
 /fZZHmdanH1vtAHaTSUFV4g8anSqvjfua6t1Lpy+WWLHUqPXaya4xvUhYUV6oMgoJEEH59dYmEC
 libM8FKatHErON2ucC4rj+rBLRnHO3okfd4y20fFgf8oO7BIE1gPRUga6zhc6kuWjX0K1ILRXiy
 6/Hgy212cJnAl0w==;
Feedback-ID: y4sh.dev:5:6:Cloudflare
Message-ID: <HFxE3Ud5oJxwrIfe03pGXt7frmHt5qGcPurz@y4sh.dev>
From: Yash <_@y4sh.dev>
Date: Tue, 15 Dec 2026 17:41:41 +0000
Subject: Re: [PATCH v2 1/2] drm/amdgpu: unmap exported NPA ranges even if
 the importer is gone
To: "Alex Deucher" <alexander.deucher@amd.com>,
 "Mukul Joshi" <mukul.joshi@amd.com>, "Felix
 Kuehling" <felix.kuehling@amd.com>,
 "Harish Kasiviswanathan" <Harish.Kasiviswanathan@amd.com>
Cc: =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, bobmcd@tuta.io
In-Reply-To: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-1-28b6d8de7c91@tuta.io>
References: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-1-28b6d8de7c91@tuta.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 09:39:08 +0000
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FROM_FMBLA_NEWDOM14,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Gentle ping on this 2-patch series. Happy to rework it if the
approach isn't right.

(Writing from my other address; the patch was sent from bobmcd@tuta.io.)

Thanks,
Yashvardhan

