Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA1D606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyCeXEgy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01A07112A04;
	Wed, 16 Dec 2026 15:10:44 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27E911129F5
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:10:37 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so1527133f8f.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797433835; x=1798038635; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=y1Hc8y5yZxXyP7psYCNHQRlASD5Cw5r2wAb89GsSlcQ=;
 b=tyCeXEgyOMXsOR78Uf0d7OyquCd3i0DrPOV/7QeIEYC6N+IITreb8IBrKilkUUyCkZ
 qRCQmgxDWqse/0d6B02MiFdPaiEdCyF4inmiEwWL2lDfhgNeKJnpdErHJrxjew7ViAQK
 66M+Dh1ZBgcFVo7ik8FwNs+qRB1a8K3qI7h4jvEGQ89bv1IuKuf3kNnwyRUwl4Op6q5L
 0Oa2uKzAvxipiUpqbTslZQ6OLa0KGqdL9hwWho7nTWZdv4ciQ8vgRj91mnd+3ctMyudc
 1pP71G1AhVjGPjH1YdpDeRjlonKrcdTsbgoXAs7TzUwYrlzpBnr4doIOnXYth7jcgNuz
 dcGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433835; x=1798038635;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y1Hc8y5yZxXyP7psYCNHQRlASD5Cw5r2wAb89GsSlcQ=;
 b=SHl2h8bV19W42erDOu8TU6EqQfgSFUzEmQiSB4DMgVavFM555E8OuGUQf8HJD0q4JR
 kTuvU5zAuFCennmFDW0bgR6hz/6f4a3vR3ksTktvHopaF2kYqG9FFETMLTc4ZAE/VFAG
 jJI2ykrKvAXTGFAw9w5EdpMbvn5HZ+depw3M0bHAmn5KnXZIuL3TOHuUTyPkK3inTET5
 TDyq3PkX1wjavRe9DNCt9TgPelU6uRc1OjGuCJ7AtCnOvMMjI5pgiC0pkhwvdIUSeKxo
 m5E1OLd0sWwJ2LWmhBKulzXIk9cE+m/bX0w0UijFlp3jffOa61AZvVFbV5LMDHmG03f7
 PEOw==
X-Gm-Message-State: AB4q+uE5PrxQF4PlJABrJ/tFV7Vw6yh/xS/6Q7iFwZKKStUarluZ2M45
 T8puLxfnFjaVv8UwgAgsJ/zwACB95TlMrIOb6uXiOtEpQM8JT6bvgZma
X-Gm-Gg: AZFdTZcAKmABLAaSrzO/0C77P9r2JlqS9A6HEltKEvwBwDEANSfg3d6u14pOrX/iq2R
 oYSbJpQHwy73zaCjylZ+cNP9GQOsg6GtBQJAi2rOdsVHfl6vBYyz7F8f5prAY1/TcmeXG4GucvT
 th7txcLjhdbhQDem5rHQq+YA4aGafb1qXAAbyuNaJ/4oFs65pSAxI2S7SjS8/OKWzfuDi6cSsDA
 TR9zjbEGjwb17bkzufYRGgoitJmAbzjvZYsEpHOECX+OkvFfQRzNKgnHdEfdHJCXyM2CY66X0u1
 XKjFwFh7Wi540sDPHQ21Cd9+SzxFMValkbBaAhJgl3X5NgqPxhb9ASAPXcAvNA4LktmOoIKbpo0
 svGcU9Rk0PzGW3LfcrGz6lrpwhn2Cy8lrx+KU1ln9DgETCCcbSk4Is5LFvYE3VVupKAhiKDtRJH
 Ojaq7yU6e1fRrCxtczXWRHQbUXXC6Iz4xRjozN1xcZTEbovfegciQG0lysgkl0/DC2WsRC6/X26
 DnD0DoqcG9cBt7bp8hdmioiRdxYyRrPqqaYrHKXRvHtFNj8nrTMV8WgOnMmQoI7o4keb8NNOqLu
 iKTdejK/j+Ippj8VScXki2Ti7mT+7KfvclQ8YL4EFp7zS/2D5wb9055Un8LItnXgJL8gnwD/4xq
 vawYIdGv9zes=
X-Received: by 2002:a05:600d:11:b0:4bd:95c1:1454 with SMTP id
 5b1f17b1804b1-4bd95c115e4mr26061795e9.5.1797433835312; 
 Wed, 16 Dec 2026 07:10:35 -0800 (PST)
Received: from [192.168.1.43] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9286ea0fsm29633715e9.1.2026.12.16.07.10.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:10:33 -0800 (PST)
Message-ID: <957c31156290bd69c6ead089a8779192012a7a42.camel@gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, Craig
 Andrews <candrews@integralblue.com>, Alex Deucher
 <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, ZhenGuo
 Yin	 <zhenguo.yin@amd.com>
Date: Wed, 16 Dec 2026 16:10:31 +0100
In-Reply-To: <93545055-d94c-4ce4-99bf-133a5947f83e@amd.com>
References: <bc507ca7-c9ac-437e-a568-ae9ca7215026@amd.com>
 <20261216022244.1472243-1-candrews@integralblue.com>
 <3067972a-2bfb-4732-ab26-f9e112fe2195@amd.com>
 <dc9cdec5911ff1ededd7ef83bde0001172d9fbdc.camel@gmail.com>
 <93545055-d94c-4ce4-99bf-133a5947f83e@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

On Wed, 2026-12-16 at 16:03 +0100, Christian K=C3=B6nig wrote:
> On 12/16/26 13:24, Timur Krist=C3=B3f wrote:
> > On Wed, 2026-12-16 at 13:07 +0100, Christian K=C3=B6nig wrote:
> ...
> > > > > We also wanted to drop soft recovery and use queue recovery
> > > > > instead
> > > > > exactly because of such issues.
> > > >=20
> > > > For Polaris, gfx_v8_0 has no per-queue reset, so I assume that
> > > > means
> > > > a full GPU reset there. That would at least give the
> > > > application
> > > > VK_ERROR_DEVICE_LOST.
> > > Timur worked on that but I'm not sure what the status is now.
> >=20
> > Starting from Linux 7.3 on all GFX6-8 we now have soft reset (the
> > naming not to be confused with soft recovery), which resets the GFX
> > block without disturbing other blocks and without clearing VRAM.
> > See amdgpu_device_ip_soft_reset()
> >=20
> > (In theory, GFX7-8 could support queue reset but I couldn't get it
> > to
> > work reliably yet. In practice the soft reset works well enough.)
> >=20
> > My 20 cents on the soft recovery is that now that we have a decent
> > recovery method (other than full ASIC reset) on every GPU
> > generation we
> > should just remove the soft recovery because it's harmful. I say
> > it's
> > harmful because the kernel has no way of really knowing if it
> > actually
> > worked. So it can repeatedly fail and get into a loop of failed
> > soft
> > recoveries.
>=20
> Agree completely.
>=20
> > >=20
> > > Queue reset is basically soft reset but instead of resetting just
> > > the
> > > currently running waves until the fence in question signals with
> > > an
> > > error we cancel everything submitted by the same VMID (e.g.
> > > application).
> >=20
> > You are mixing up soft reset vs. soft recovery here.
> > soft recovery =3D kill all waves running under a given VMID
>=20
> Not quite, the KMD stops sending wave kill commands as soon as it
> sees the blocked fence signaled.
>=20
> So submissions from the same application behind the one killed can
> still execute normally.
>=20
> The whole thing is just not very reliable and can crash badly, but we
> always knew that.

Let me clarify what I meant above. I've seen various occasions where
subsequent submissions from the same context failed after a successful
soft recovery, which basically just gave me a black screen that I
couldn't get out of. In the logs I saw that it was just repeating soft
recoveries endlessly. That's when I realized what was wrong with the
concept of soft recovery.

That being said, I also need to admit that soft recovery _was_ a good
idea when it was first added (as we didn't have anything better back
then). We just moved on and have better alternatives now.


>=20
> > queue reset =3D reset a single HW queue
> > soft reset =3D reset an entire IP block
>=20
> Yeah either of that should be the preferred solution I think.

If we both agree, I can send a series to delete soft recovery for good.
What do you guys think about that?

Thanks,
Timur
