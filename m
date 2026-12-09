Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC7606A331
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0XiCe/n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33BE211267C;
	Wed,  9 Dec 2026 20:50:28 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1941311263B
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:48:01 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1b5d5f9938cso1606880c88.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 11:48:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796845680; cv=none;
 d=google.com; s=arc-20260327;
 b=fTTdrYUIViCoMd5loS66GmebAAiqEe4gjbGpAE9jCVicIvO4sAcEz+jdyaJri23+m4
 K8V6v/6P7k9h8HT52ZVzFM4ehiC5emC7mkWn5wKMO0AEO6uwUk1Q8U8uhb3ePtezRlal
 rbrdBIoS6ea27MJ0Oo/GT+RyUXBChMN3MlHFqpCrafnMh9JfaaHdEmhZNZU4ng1wCnn6
 4jAUmA/POauY6h+OrRClCbYlOsBiyqQdQbeQiB9NhkZ6Di0JUE5eQoD6uoPH1sjHQLYO
 FOrjuw7AC5WDk2WNZJk+5ir9t36Co5N2hhMSw/fMp8wQdq4IPYPyIwRLjmtCw2WMlHPF
 2OTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=hzMwK3F3fGDtKxHmo68MLkTJafQXk4Dzh65s+hZ3Qnk=;
 fh=hs9oynQb3YjZT40omR8IZyt+l0QN8nu4Bye5abBVWug=;
 b=eHW/oJacOEGlGP8ML9ziqJJpr+/o2rP2xPpbpx0aKgGeRTvahDOXYINIp83bYay6+O
 91ta2dEZYBFvcYcI5QKhu/ImKThD0oICmgSzSgDSjgBxOsFd73E25hVP3ORunj5VmGGb
 rg/wo2Cb5TS+pTzSj/xZwuxkinrXCnTCzX6ZMVgA+lLzQ3h8X3ifeLcCVBnVIcbV0CSz
 C3/0tvOWc27Nina+nt0rg6PRc/Ieya6qmXwJk9jjcBA//Q28BEUt5EuvoaNLIwUSQUtC
 0UGFifijGqMI2uN6r9UCe26Dxn4U6EdbK6iIRrx2u7Jnx9L/dkktuFCcu0Qmosw3LH6n
 6AUg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796845680; x=1797450480; darn=lists.freedesktop.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hzMwK3F3fGDtKxHmo68MLkTJafQXk4Dzh65s+hZ3Qnk=;
 b=z0XiCe/n3/xo0lsssGiYqY7yNMR15bXzz/Gz33QEDdj/coPFAg0PjYMdp1UoYL1sl4
 Tyho3dBUCZ360NKGjwijidMEMfHz2Ad9NOWjUJf8CbaoB6dTD+u4QTWKgbBrAWfPL8Zy
 Ajqey3sLtypnvj4ZdyP1GnW59ZQveiXhEP7Hp8N9PFKcHuDX+ZQVXRH21gCjpWSCDE0n
 Js9WgJK4m4k+o7+SAKlC+3+Yk0JJZH/cPcz4uqmfg5OAW330Wxi1DG8Bm/WGV4a63j3Y
 Op0k3ZUZcl7O5R+FpGMIQ6WaCW6k3oiykI1d3QkaFyRxxdJoeRKjlWNPRehn3GHzuk/9
 1qpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796845680; x=1797450480;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hzMwK3F3fGDtKxHmo68MLkTJafQXk4Dzh65s+hZ3Qnk=;
 b=RfwzqsUqDyOnMF+UQ+BJN0eWp6SUKQRNEc2/EHEF+ofBNEQgD7wcBRGoNlGjA9a8Bz
 8TxuSSebB1yuCSE3wMY+Zwb5x/cqbXnFgGY5JVcRb+jYIW112KOIXEhh+mwbOyzyi+J0
 +RY75rXK/1/vi0y3L0GVPvbZ4IrqFnOt6loQ0mho6n91Tzjul66FP8kciHsHfPiXs4b4
 lPcUwride0y/XRJxSzElDz80OITI5J5pchydCd2WT2xMI6oTohjvNrKaAArmR76SE1QT
 MIUrMV3ACVPw5/L3BVVAlp2GIGWJ3EPSma1pQd7aCJgqFYfqE5t1ncW4Yyg2NUT+vFaK
 Yydw==
X-Gm-Message-State: APuU4Z9e+BIJYoaQuzwJ1Shd6pDflgHXXcc2kHKQlzrvLg+BOuqhDbw0
 PWMP8UqEAu/la6Jl2r/fE4kdRenBSfqrhh30zAHne71SclojewQWUUW3ZSrg0YUOdM7pM35l8OZ
 76fVrrVEGGFF3qpZpTqOpK2sWFcuCoh+DMmsv
X-Gm-Gg: AZFdTZcSWG9MtNQAZJ3gjinpZRFG0e7pHTcvjJ+4hx0ghJ0TRHNOt89ajhVruhwIr0Q
 guDnSJTuouURuLz7H0mSxWK+dlSfo5+sqfajGKTX3hWkr4fxRiVd4Xe4GZKpJ1HmzidG0PxsRlS
 3u2IVBV1/NRjBrnj6KzK55mGRd+e4RG7igEDvW4vI9uyMbsHP2UlCmoNcRoCRBIuvzazeQtAtBQ
 /k9iuFOctQepyGg1+1O4X57OWWuQPMT5/kIFwrFGZjSAu2c7ZitUAsD3Kg+FIV9xzgscbn8WyHp
 IwI1b7DfHvsfj5rYgKfTszPejbsSjPI8+15zkzFUpAum3RLNdQcYsDRV3z4jDoCu0eaVzpGbXYT
 zqz10doNBokr3T/B/YQQvPt6VI8C7hsm48wsOsyxnQTdec3/QL9B4W9X7rk8nFo6oTM+1CKXZjY
 WlZAiq5SGl2fwZtFngfTD8Hk4P/CUM9D3pQNJqkqj5L9ZYc/ZWAA==
X-Received: by 2002:a05:7022:b057:20b0:1b3:b833:6565 with SMTP id
 a92af1059eb24-1b5fe831238mr2956897c88.20.1796845679867; Wed, 09 Dec 2026
 11:47:59 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 11:47:58 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dylan Steil <steildylanj@gmail.com>
Date: Wed, 9 Dec 2026 11:47:58 -0800
X-Gm-Features: Aa3M54panleckG8LSFhpCpHSI4gFntVYsF9o4tm_iEj2uSr746SdxxKXGth2xAM
Message-ID: <CAC1vfiCLhKf8rt_sqEKtsm2-6GC5cwedfM808ya8DtU0d1rCow@mail.gmail.com>
Subject: Re: [BUG] drm/amd/display: MST payload accounting leaks after failed
 link training, payloads placed past slot 63,
 monitors black until reboot
To: amd-gfx@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="00000000000076fc6a066238bcc4"
X-Mailman-Approved-At: Wed, 09 Dec 2026 20:50:22 +0000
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000076fc6a066238bcc4
Content-Type: text/plain; charset="UTF-8"

Following up on my own report: this is already fixed.

ece3dae13fb1 ("drm/amd/display: Abort DPMS ON when enabling the link
fails"), in stable 7.3.8 as 4aa51b904cac, describes exactly this failure
(payload allocated after a failed MST link enable, later payloads start
after the leaked slots, black until reboot). I was on 7.3.6 and had only
compared the payload accounting helpers with mainline, not
link_set_dpms_on().

Please disregard the candidate patch in my first mail; it is not needed
with that fix and should not be combined with it.

Sorry for the noise, and thanks for the fix.

--00000000000076fc6a066238bcc4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Following up on my own report: this is alread=
y fixed.<br><br>ece3dae13fb1 (&quot;drm/amd/display: Abort DPMS ON when ena=
bling the link fails&quot;), in stable 7.3.8 as 4aa51b904cac, describes exa=
ctly this failure (payload allocated after a failed MST link enable, later =
payloads start after the leaked slots, black until reboot). I was on 7.3.6 =
and had only compared the payload accounting helpers with mainline, not lin=
k_set_dpms_on().<br><br>Please disregard the candidate patch in my first ma=
il; it is not needed with that fix and should not be combined with it.<br><=
br>Sorry for the noise, and thanks for the fix.</div></body></html>

--00000000000076fc6a066238bcc4--
