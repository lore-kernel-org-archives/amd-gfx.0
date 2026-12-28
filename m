Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7287606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 23:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UK6lmD60
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8085710E7D1;
	Mon, 28 Dec 2026 23:27:34 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C99410E4D0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 23:27:28 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso4225915f8f.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 15:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798500446; x=1799105246; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nQqDbtqDYX7yEZNkH2/P/6y5Mf2JZF4Qg+3Sr+irhHk=;
 b=UK6lmD60SYrN302VvASgxsQJYxGNbxcyFEY9X6qLCW43pDrnUy7MwmNqSM5aohcHKw
 7KgCKJMPpzBc0v9BELZRuyEEzqkZ1ftM7HawcFoRNhPjKlcZ97JMW3nTdeiYsTRuBw2M
 dxjcfGIaNRP3fltlMeFRcmKxDowIyELOVonxE+ogpvh+FiGY5vBHTUyX4W+vo2SF/tRE
 HlJKZC1Flbltk6VW8qzyNaaPJ4m9p6q64kwEftSMrRD0W/suLOEHQJszCuEJkpJbpbcD
 JYbGNi3Oq0lhSfEfnI9Sqe/I64Vt4FZKpAiTPia+nUo5dfxU13F4JURTuQX15xLKWkmC
 kWjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798500446; x=1799105246;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nQqDbtqDYX7yEZNkH2/P/6y5Mf2JZF4Qg+3Sr+irhHk=;
 b=zBRx1FaXk+moQk+3LOUmVquhEq1fflOFp5G8KSZjPTeFWcwJkxtsR7WvTkBFCU4xN5
 giueqlexBTSIW9J2yj2UKdTLrYQtD8xdzyhzxNECA8+hHp4DUo9ws/U3D3lLsBShJ7tF
 mbamKG06PY3FKUzXaQxD5oNEpPEY1GgcfzuRrKdu8wZ+MzR6CLMaeAFdrpGiEtoen8Lh
 Tv+gqZ5NjUdaglcC/fBiWA798usycHEsDT97T49Q1pZZIT7DLsiAQuxAKmzGbd3VErtH
 e+EBIc5SMYwccqQUg4JL9BmhV1/7BWg5MuTm0yz8kmRWQbO7ZZV6ywuq0fY/Is3UKxPS
 2+fA==
X-Gm-Message-State: AB4q+uGx3gWlD7bbgHG+3BOHqVSw9oZJYIpQLYVmRaaynlvWPypRJ6uI
 NlNhTp7IONw2XAy/uF4k7bitFPcYVOqcTMwfNrDN/b5LmWUq4ymOrvN4
X-Gm-Gg: AZFdTZfYPun1zHL/v/EnSVoAf9yaXDDuhUHweup13J01OzE7lZxzKSlCiflXQkC1doP
 cegbrKkUq8vTNUe/LH0x6VRbGny70538lc6Adu7Uv6bx1vbjXaamhk8rlfftEn+r4hq1+9ucij3
 BF5ps61dRmj+lJpHg1GQO+RpKwkWS1akEHwGsFsD3ig1dylVDXX8k1e02kFfpr0rdj0svpzbgn5
 HktCLfiy5a3SuzAq46auIdNIcz++NZ4F+Sm/WeDGZiINeuy/xOUig+9CTIQj3onL1e4Y9NglZve
 +CvAFJ5k/D9eV6ell+GnpWkPJReIUeK4TvWyc7jd1p9UcOlrHfIkAipwZgCmYwUPm9TTgvh/wM9
 csrfonBCh7olwXKAsPX0RYwIzgyjjC7GOh3WFSGVbqxG/jfp0XBa615H2d1sc30xd43hrx+6OhA
 4h+EaJQX7gTCJALVdAmiwLmkBrD0F4YdO/gPeL1FmYa7h4IV1z3qClhnGPvWOyurrIb2qcg/HJX
 xapoQPnOnooqZMD4gzfmcfd7ByJRdeOqPGgP9azeS8UZLSguSsaMPSr+3agwAHHDVfjj0RCoMrb
 3ux/vxR0PmwP1W7XunDVqE5uLo3rk1G+SqGlQTk4dMho14OR+N2+68q11lHndg==
X-Received: by 2002:a05:6000:144f:b0:4f1:4fab:1c62 with SMTP id
 ffacd0b85a97d-4f14fab1eedmr19394451f8f.21.1798500446205; 
 Mon, 28 Dec 2026 15:27:26 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff6109d84sm45625154f8f.48.2026.12.28.15.27.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:27:24 -0800 (PST)
Message-ID: <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Gyula =?UTF-8?Q?Seb=C5=91k?= <gyula.sbk@gmail.com>, 
 sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, Alex
 Deucher <alexander.deucher@amd.com>, Christian =?ISO-8859-1?Q?K=F6nig?=
 <christian.koenig@amd.com>
Date: Tue, 29 Dec 2026 00:27:22 +0100
In-Reply-To: <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 2026-12-27 at 21:52 +0100, Gyula Seb=C5=91k wrote:
> > Should AMDGPU_PL_DOORBELL also be removed from the
> > AMDGPU_PTE_SYSTEM check
> > immediately below?
> >=20
> > With AMDGPU_PTE_VALID cleared and AMDGPU_PTE_SYSTEM still set, a 2
> > MiB
> > doorbell mapping passes AMDGPU_PTE_SYSTEM into
> > amdgpu_gmc_get_vm_pde().
> > gmc_v12_1_get_vm_pde() expects invalid PDEs to leave
> > AMDGPU_PTE_SYSTEM
> > clear and adds AMDGPU_PTE_SNOOPED, producing
> > AMDGPU_VM_NORETRY_FLAGS_GFX12.
>=20
> The system bit does stay set, but without the valid bit an access
> through the entry still faults. On GFX12.1 the PDE then matches the
> no-retry encoding, which only picks the kind of fault, and GFX12.1
> always runs with noretry=3D1 anyway.

Can you give more details why? As far as I remember, retry faults used
to be enabled by default on GFX12.1 a while ago. They seem to be
working fine on GFX12.0 at least, so I'm very surprised to hear they
are broken on 12.1.

>=20
> > On pre-Vega10 GPUs, clearing AMDGPU_PTE_VALID also skips the huge-
> > page
> > descent in amdgpu_vm_ptes_update(), writing AMDGPU_PTE_SYSTEM into
> > a PDE
> > bit that must remain 0.
>=20
> With the default module parameters those chips use a 10-bit block
> size
> and a 9-bit fragment size, so the doorbell PTE is still written at
> the
> PTB level and never into a PDE.
>=20
> If you'd rather have the entry look like a cleared one, I can drop
> AMDGPU_PL_DOORBELL from the system check as well in a v2.

Unfortunately the bot can't reply to your response.

