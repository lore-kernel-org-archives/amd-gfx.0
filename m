Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F36606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=y4sh.dev header.i=@y4sh.dev header.a=rsa-sha256 header.s=cf-bounce header.b=dhJaKhp+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=QZebuuAM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3C5D11264E;
	Wed, 16 Dec 2026 09:39:08 +0000 (UTC)
X-Greylist: delayed 630 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 17:52:06 UTC
Received: from bg-bhf.cloudflare-smtp.org (bg-bhf.cloudflare-smtp.org
 [104.30.16.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DFAA10ED3E
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 17:52:05 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797357126; d=y4sh.dev; mf=PGJvdW5jZXNAY2Yt
 Ym91bmNlLnk0c2guZGV2Pg==; rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==;
 s=cf-bounce:rsa-sha256:JhWG06k8TWGeUXSquUKw9AthY6bQuyi939LjtYDdQ5k2SRRg
 NijXhXeJ0vhh9a0P0WhsikJtBHqr3S60VFY94rdd4l/g9UPZYnT/qZAMbTfqr/o7mGEBurSR
 +3C5NdNRMF51auwx36rIyNLROarqBkMEy0mJD8KP15BT7V9Zp7I7DqxJKplF0J/RP2ujD1gf
 Gya5jPJsriMEStnQC70EmisNKW0C4/IzmwZXkRy9fwNWntdRmyPlDBfLArNFkbitvIBiNi9t
 uK43K4TewqJ6UmhEk2r4YyHncruEor0Wm+m5FSwNxqXv7fIjqNsyxb2FdzJ9X1XPWfg7UE6C
 XntSjw==;
Message-Instance: m=1; h=sha256:Q+4vF49fypJshI9Q8FCbOp6YEskvKMOqhvmD7WV8
 zNk=:WPeUjo0zrlfiIuB+TgZT6ty+jEhNV7JivRldX+Kzcv4=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=y4sh.dev; c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357126; x=1797961926; bh=
 WPeUjo0zrlfiIuB+TgZT6ty+jEhNV7JivRldX+Kzcv4=; b=dhJaKhp+xflNUcBs+iePAkh8e9a
 GjwbavGJCdLxRe0rPTFFuInqCwix13Qt8TlhLQygrsv2GWEa+GpF/WcDTfZgFDgWyJxZ2NtNmQ9
 m/KQFS9jvDhQU3IciUlBCGeubyruyx3SUGTLZJvpcL/cOpZjcMg/rvnHTkW+EWC00a4JlWarjSo
 IoCVFdBUm4659AIgP5XwSCIOAo4HpeBIYcLbBddVlvLa27xasISZyg6sFkRM56fO9PPtUlSgCo8
 lldgzVb5pPp/O1tyrgInWnBuf9XRb7vBs0z6BzRsmQnDKxGfIkpHCP/ydOtmdEKDMbILDYiwdAB
 +dNGHCwCkgYKt+A==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.org;
 c=relaxed/relaxed; 
 h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
 :resent-date:resent-from:resent-to:resent-cc:list-id:list-help
 :list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
 :list-owner:list-archive:otp-token:otp-token; t=1797357126; x=1797961926; bh=
 WPeUjo0zrlfiIuB+TgZT6ty+jEhNV7JivRldX+Kzcv4=; b=QZebuuAMK0AxFf62Li/TJMWKcWU
 oqdYqq3PPKVZjQ7l/9G9hPrLpC8A8IGnWdeA40JzGniSShysoQQgVH+OZkSxY0L2ixWXysfyDNM
 ybrDYlSBlIe7AyMV3JoeFMKuF2npbCq8cCBznOmyId4dWy9XFVws90v/J9YZDgjaAWStsNlAIwn
 4L3s7ko5fR+bSgFgokugiIil1OR1UNuVZHZVgl9Z1BET5IoNGNLxDwLM3WzA9ohy9wtC5gGgBHW
 +/18n8iFShZm3pecovoFzgCQ4+ICAVxGYhgX9ZYbgasx+DhxFdANrURaYa/wJc0AEYx1KW0O9bD
 QATdpiNdE5pvROg==;
Feedback-ID: y4sh.dev:5:6:Cloudflare
Message-ID: <ns8WSTN8FLtIa8UMsK04kyTiYyQdWTDHv9UM@y4sh.dev>
From: Yash <_@y4sh.dev>
Date: Tue, 15 Dec 2026 17:41:32 +0000
Subject: Re: [PATCH] drm/amd/ras: fix heap overflow when appending bad page
 records
To: "Alex Deucher" <alexander.deucher@amd.com>,
 "YiPeng Chai" <YiPeng.Chai@amd.com>, "Tao Zhou" <tao.zhou1@amd.com>
Cc: =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, bobmcd@tuta.io
In-Reply-To: <20261203-fix-u2-amdgpu-ras-umc-overflow-v1-1-ca3149ac7f69@tuta.io>
References: <20261203-fix-u2-amdgpu-ras-umc-overflow-v1-1-ca3149ac7f69@tuta.io>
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

Gentle ping on this fix for a heap overflow in the RAS bad page
append path. Any comments, or can it be picked up?

(Writing from my other address; the patch was sent from bobmcd@tuta.io.)

Thanks,
Yashvardhan

