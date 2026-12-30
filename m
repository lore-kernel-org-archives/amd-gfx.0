Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DC8606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 01:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szYBy2Mh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9348410E2BC;
	Wed, 30 Dec 2026 01:29:30 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3C0A10E426
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 01:29:24 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so46498165e9.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 17:29:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798594163; cv=none;
 d=google.com; s=arc-20260327;
 b=PdWdwsW3IVpu5IoB+eAJPIT9nmmoOka+Lc5Iy4ovUd4lGx4Y08XP/o/F1qiTll6CrC
 8Iblshakyh352T1rUgdZOFTk2BrS9F6YqAKnjawE0Qhym+dnyJlFt2R7gFYexN8zNZ31
 TFhxniXQN58bB9JeS0VmwTM9r3xhBp4urMK+Kh+04sbxuv/0V5EwZQHbW1kEkRnQm5Ul
 yve34Rp+pLm7RX3ppUnihoLrSRFLUkdOMjmeec1mqRg/8X5N90wWpOYsMOy2aZsg8MuZ
 mDkKkP/Vnd0AuUZsopfkkDndVraoUcdoYuuJJ59LzWmhvSHWGQjiX/LuEMAvHAuCdKRg
 e4PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
 fh=1Hp8IZ3BPZcN3sE0TTiMBE1iLvs1i/UQC2RmPyI9E2s=;
 b=hQIInsWtOxg6agC3I64vHCwPNHzfpMPmzVnnsfqGxaPVHB36sSwQwU2a27lWFX5H+M
 X6y8zykCzZ3AzmRkcCgsppCb+YRgjYemYMaL/6g3mueRcBPQG+86wn46pYj3Pp30Y+v5
 WRTXwGDAby3ndbKcTFnvkdPLmyt7Mf3VoFjUgxydGmBES9DlEmuUgqfxrPkvuogFgsHs
 /s1dmYoeS6tFaEibnhqM9/oQSYjLvp+diZaEloUHsj+Fn0i/vz2vaDWMhPIXvAEZIRL5
 jtbmv0DtZCvVToonLdUvV86YMTcN9+OzSNh3sVg8BpwzB/917ls/9M9sAu2QhGm/+hbp
 AjkA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798594163; x=1799198963; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
 b=szYBy2MhrfAYURlSG83W3EHVpV1EyJclFrgzbsK57s9SwFHCw+TtZXf66M81Kir/xc
 2VTXS2vzksDo8q9g3LSUAwRYoN/dT7WcXxtkKuMGjVLkOfIeJIl89lkuS9BJnUCdhNMF
 2Ccg90kkgVwyZ/x0MaRPBocgSXRPEZ/6GOHNVVXaODkg7MNKmm2dBeRvTw/3utPEthdo
 +tY7f1WyvmgapFJ/IuT+PAOYeNk0GIIajlE340UiiCDgdiHvpri7Rcn9H5PHLxZajyMo
 Lx3MbVv9C+jzssu1/XqSTgp+EHS6w0uGGQi6zyU1VUwN1nsW9O/RcGtF05LLnL7D/m5A
 b5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798594163; x=1799198963;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fiCcKemzPQ4ZF5EdjF4Y3cW0tX6NiEHXr+/Gvn9dLiE=;
 b=uUyvFoN+D5csX8dpMIVZrlGfKLK9ynJHDj641BTz3E6pOYDKB6DdNOcG6DmSlhyH48
 Ut8hQv2401aHqxnL2a5P9b9IbyCCQtTu5tYOCoK//MJoYytsbm4W7V5TSpp4zgXgQZqY
 oZ3uMtjP6BdZKFqFXKKOsYWnryuxm2eZP6isfElI+2MXv7mpqAAGO7W6bvF+jaAtV02T
 rhb/UdWsXva7yana2CFzFHbr5EVZMUQ6Xae37g2G7eg4jLHJzjVmHzS2DpUmf1k6mpkN
 hI3i9NZ23ssuikN72yvZGOmvjNeeJnIyQ7DvxzXK/cJDsqkLERrCG9d/xUiR1rJEY6q+
 qp7w==
X-Forwarded-Encrypted: i=1;
 AL+hErHDYj24znERyC0ZJDlH7k7Igus8H+I1gWRvASkjZHtQbHVWTF1I1MylwdVfYfWpHoQbaBoJyZ3Y@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFY+OUNSoFamjxzpV1zQytOExW/vXDaPDIEUPODQlUG33sQE5Dl
 KS1IMWnvhwp+7ePslZySA5wTMQF0NGPHip3UWG78ICtXM0zxapgKR50Nixjy1jUiHA2msZgF0Za
 iL+77zxGimgarNVFvaDHXlFDf6+csl0E=
X-Gm-Gg: AZFdTZeZURYdQxF5pHaowduoYOWaUB1KYyu0Qo4iwURCN94Ncawxv+lc/FWXx9+ML4y
 I8/lmn4kJHJhOzHU4cLmbKi3QVyeof8H56uYXkAUF5aBFuuq9wnFoQg1iaAsUMhZKiPgFx9AAdA
 YUFigoQTBmDb4nMzZm0KYMAY2oy6U9oirSp4so5C92rNAkqdae0AnAYPGaH0lqQJCq1f59qrtcU
 55A0+7+ZeDsty5QRQtm0GnK+oIHd2rkefRHROKg0YBPaTc2lbydXyimzA+jfRVi7CmuFqDkUw8g
 2mZqTB29L59oGtUXlat6cYvsgt8J4Dld1d/FG5RIqq7ZjgL0RclOb4h9d+3IEtQzhj/DKV7bcWV
 S0MnUiWraJH8p8E4iRwnbjPBagFC4c3a5DmZYxgwG2nPbQZ58KZgqQq/EwDu2S2/C0T2vPy1Ns+
 ZhNhbkXI5x4zR4Bss=
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id
 5b1f17b1804b1-4bdcf8bfb46mr373927675e9.14.1798594162914; Tue, 29 Dec 2026
 17:29:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
 <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
 <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
 <e30f880c8dfc96a0603ea4dbbb0e9de647bea3c3.camel@gmail.com>
In-Reply-To: <e30f880c8dfc96a0603ea4dbbb0e9de647bea3c3.camel@gmail.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 02:29:10 +0100
X-Gm-Features: Aa3M54qwjpdBQc1FMst7a1OtPtE3IXiYJLSi6wcZ4yJKGe3-54SpF8bC5ea9eww
Message-ID: <CADpv5=3AzMaOv+sywV99Q=VXC69-vGWxd7Zm5jTew_EWdKH=WA@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Kent Russell <kent.russell@amd.com>, Mukul Joshi <mukul.joshi@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 2:04 AM Timur Krist=C3=B3f wrote:
> Could offer more information on why it "cannot be properly supported"?

I don't know, sorry. The reviews on amd-gfx don't give a reason either:
https://lists.freedesktop.org/archives/amd-gfx/2026-November/158054.html

Adding Kent and Mukul, who wrote and reviewed that patch. Could one of
you say more? Thanks
