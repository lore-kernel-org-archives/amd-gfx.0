Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3FB606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 19:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEe54kGO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8007D10E81F;
	Wed, 30 Dec 2026 19:10:26 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95E4A10E81F
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 19:10:19 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso4541593f8f.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 11:10:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798657818; cv=none;
 d=google.com; s=arc-20260327;
 b=Fwgt0HmxJxWVNLdpDDEmptixEgqvrrEHASqPfeUwovIIuvCYMubfjxraHORAGncWo0
 KoZPqN1ROWxHGs3l4CzDQVODr97UT7jY7c0AUVI+AAOyRVMy4m1fUnVexofHDkeCYFpC
 DqBk96iEt/NxhrSzZfIDw/yWvZLbNZMynTA7FVzxGsbOg1cPZSKvoCGAW8J3rqpLYAxz
 7EOrfmFHqqTJYLLNIlU29SlQ1BLuA9mR5BV5jJCRX3Z7aVur2ysaGIn3lNJQmfomo2dU
 vPZxMhKnsmH6u1rBuKlWd168uCPnbFpZNuOFPEYeOxAFW1H90uPojcMEfCHL1eofGSfw
 8SAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
 fh=UBoFPHsdsl7IKCViqYG5hPiFg6TkkeSkSWqrpK9mzGs=;
 b=hMxb4TLe0EHawhV6zncox890tjDQC0YuwuBbnbjhNWt3tALOYA8nUq5cbC8ONmnTpz
 edku4qgKmC1dgZNRyQB8a0h2s5uCYUIyEzaxZ5l1ms4QC51iMsSKI2q06hW3ANC8essh
 Uo4uInQeUCSzS82zyQpiXqPxw/w1XIBPc3eM0BprOKB1gb9fJK8kJtxG06fJJdKvzwNH
 FRy+Q12e2RZR+SgV69MHEsE9IdOENXzzeSroSp7Dmwcp47ozgUHVoMraSlSN/iiKnJ3s
 Xh1Kvnb0sMCkaz3ucDSf+VZOc6EKC7VWxFL9VI5PVu+xb9LnqwAfCK08yX1iyKxFNvYd
 O9Bw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798657818; x=1799262618; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
 b=xEe54kGOfBvDcX5GSYLNDtg7z3dAB2jjGKgwyfg+11G3o5VK5QPqhIfwVq0sIRqHXw
 aOZo3jtgRb3R53DXN8GWGcGsUOjECTLZT+xgTLCTIZirlpDNkIW/snZwRNdIdKlrlnzY
 LStSkmhHSDIXxi4HZZgkQkrJLWaPK+COgoVsvFN2guzND1hmphU9XhfQM/lJJNp/+l8D
 0Yd9497YrYuRjddD4C0qlJvJz7kvrGI7bn/6pfIKlgetmNEAoGf8HIGK+EPuQrSxZRhJ
 YOiPk1SVwU2W2p5mubTxI4raedbzcurSuP5QJFv6oDYcGuX3mpH6+zTc00nBzUD1WVno
 c35Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798657818; x=1799262618;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3qmlVgut6n9iF4b2yoMx6rN4yEmp2Ei1AyYwqXQEg1o=;
 b=KCSZo/zCdou8FUy8DXcsvYqou7IrTn2sJ0qTUpzmxRLpZaC2TuVu2Jh4I1++SbfMMa
 BVU1ZMW3+GwOVKk5hXxIXJhVSLHxeBEjDoMbmOE+0HrjaTuCUZMz5+yn4Tpi32MklNjN
 YI8aevxETQoDCYlWNvM04ZBKG+60z5jj+vm8Maw6ydZ63vtq5Y2H/zPfPs7fStFDZnD9
 NmkZNOxWG1DFIEa1m3dVMy5pPzOHIdf//OjvKncYwdwrbX7c3+uClJ0DVELBrjXN7axj
 I2vUVAh6QQT3cOh6hv95JW34PAK2dfcuHepjlggGKbkft/OZF0yaKjvgUlZxDB4EhG95
 hMeg==
X-Gm-Message-State: AB4q+uHRMcS8j579QmkWz4e3W/dNXAxXZ4E1jqGAFhCwJo/jflI3fV9l
 d9j3EBzIsAgx1k9nCvar3dgnZVRu2+2t6t6NpqUnuQybOSbrVVC/qnJVbo9kGyuh6becIFOGYMW
 p+K1jGWtrt1sUXoJzZUgMLmsvCD4Gt+M=
X-Gm-Gg: AZFdTZeBLW9NW/EqiMdF6q903JYFKqrhLSQRL178zsNIjCoc9IElV5pksqF6pmy1vcz
 vvDFSyfzz97QJB90BfMEF9ovdTvk27A4Vsmr2cOHVYWcifc4VKd42LRMYKYFmGeOU5K9nge/CQr
 aI+WVR0My7s9qegXyoG9r7gr9Muir82fxjn8po0nwkryF4IotvsQlnFEG1Ndbk5FryUWKQdr/qM
 8oSXLiwXasltSlWWWSiXKamiuT9pbW1iVuX9Mhm5Zy27QH3AbwvNApXY9XdVDRVLUT4UDrmQwds
 rFT12FQ43ipByH93SFeiNWPc7vsncVSGepDsjrUVsXPh6LcWIcDGQe8944LsncuN/W8kZz+erEf
 KnJqVYjr8roJOLlkx3WDMHMsdqfXiWQ7uGW40w3j58/wmRVagTXOUQyytK1lk9XGcWiLuTFgeBX
 iIv0a6HdfTfW3DRyrD
X-Received: by 2002:a05:6000:2ac8:b0:4f1:5ee8:6339 with SMTP id
 ffacd0b85a97d-4f170d2c6demr7907894f8f.10.1798657817676; Wed, 30 Dec 2026
 11:10:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230175738.261074-1-gyula.sbk@gmail.com>
 <20261230175738.261074-3-gyula.sbk@gmail.com>
 <sashiko-outbox-293175@kernel.org>
In-Reply-To: <sashiko-outbox-293175@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 20:10:06 +0100
X-Gm-Features: Aa3M54rE_60h-pTcteUzmmgq1L85S7G01NvvF_163M4uuHIUWj8y5H_AwwwxQj8
Message-ID: <CADpv5=1a=m6H-J0OB8MVhK3huoT3wOTDKkp2tzNNqTwXoNv0nA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] drm/amdgpu: compare the userptr pages with the BO
 locked
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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

> - [Medium] drm/amdgpu: extra notifier_lock acquisition in amdgpu_cs_parser_bos()
> - [Medium] drm/amdgpu: O(num_pages) userptr scan moved inside drm_exec lock section

I don't think these are worth a v4, same for the one on 3/3. If I need
to send a v4 anyway, I'll get rid of the extra lock in 2/3.
