Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DFB606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mxvx84h6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6745410E568;
	Thu, 17 Dec 2026 15:52:34 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F47010E5AB
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:52:28 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so753940f8f.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 07:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797522747; x=1798127547; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EgoaBQC5xEReLLGKZ5Hn6KSyrE5sLIO85HINwt3cERA=;
 b=Mxvx84h6bHaO+cRvlqMUKcFgoxNHejt2h1n+7td9UlA4rfZ4n8KRU0DRpRFEQBG5iF
 6WT6O/Mzyet3lO6lDvqMJrfB7R5InB5Vb5UacxCHJYImwciSLJhMpoUEu4sFOFlrZ7Fb
 52cyO72/1rGxQ2Uz/skfklzBQobbi3GVgLHOujrB4TztwxXLiLmNjQ2uYt5HV9YuY/d1
 dBJgs24v7eUrdh+BmgVpHSOzfSeGG/KtRuMS+4UqcrxDT/Ksrp4oKvaaJFSR0w9nQfac
 0Z985w3w9e5VPYz30XrogWzBMoyUVaMuSXkZLtM6PSN0aqoh93MLGpYnrUieqsnBIL79
 eqCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797522747; x=1798127547;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EgoaBQC5xEReLLGKZ5Hn6KSyrE5sLIO85HINwt3cERA=;
 b=l6kEmYEYxb7Nohijqnn8jFXnHbQDgkVAKxQP7B+wFVXsH0j5UnGZ6fO9sXI+375qjC
 csAkR8p2+VypttijEg8kL4Pz8ZKQgRniRYmS93CI1eaiweAu4eSW4QhG1XbDNkgNjuIO
 UVVTVfCywKU5BmFVvC7kp8l65jgGFzYlx4WuOu6dq85Xjtd2QYOT8PYmHyjeTHBWQwxm
 Mj7DyvCODqCEOROyC7lx0W5QUG/cwPvGl1LQvGobN9uRgnQXCqqMptUULd+2hoty7xrS
 08u1CqwmiMrgrAI/jVd1D1Ilx1KSH7J7G5ja1o7wulO6xchklfV4+42jYLtKeLD+IR9M
 FMUQ==
X-Gm-Message-State: AB4q+uGaERcltzPU2A1xis8oi/RxpoFkF/9172IEIXELwLQxZuZMjrPW
 CLksrjEH/5L9KI7KibY4qRBf0Ij6nvD/ezIG3M0jy+IjHAFi+HwZt9n0
X-Gm-Gg: AZFdTZdlJvaBo8DT9XsJm2N2KRLr9jzvso3PBTyYfTU5tmqKUMrjFpYmuGo933l6+gd
 Coz2y7Kj6fTI9KwKIyG0Do6AtvI1Nn6PTJ571b1Ns2l56H3gq/ZheL7ZctCLSPfdOwiFbwi2CKd
 DhApC2KaBwpgZ2qtv+eU3GMCIlFcxf0tbwNvPJNsSHpJYA2XGvwqTDQoHEzQgTwDn+IRiDihVlz
 RolEVeyc575HUZ3xM4rqWQJYHlYDktEKPw7cdvIEWUts7IZT5sbNbIbKA8rL6QnPC1UDhoLvZMS
 G9JW8lItBoi/wBMefbi+H/GRJhShJ/bEMWEAdfiyubujL4XL7/Sx7hDWkXgT/4+3fdwHkdlKmSK
 fDNsqau2D0qM1T+ir/L3s2Ck6bHAeLnVau+052Dhuom9xrqywr+TdZuGWucM1AhhN5aymPuC/JK
 /keHjoS4vKpeqENOgzk52cuBaio5GN/G1kCkGCxrNtJLVuIczlSOAiSImm5XwppteiRMjVvyzE0
 iEs+29lX5yD3mPuW2dbT/w+RmojZyeXtGCusGpN5EnkXTQnUDhTcyK+pZRGokNYEDX5D0trf5QM
 +x3zZGvyop1riSkiOWPBIbhQwR8t1aY9fbvkOSU8rQ3pU5t02jpS35j3bMpe4stjzfYEU2PY7QI
 wfeC0Y+RZwb4FvfuJlolgQWwO8c18XK5igFOY
X-Received: by 2002:a05:6000:29d7:b0:4ab:f5b0:a7f9 with SMTP id
 ffacd0b85a97d-4ec1b30f034mr2726196f8f.4.1797522746465; 
 Thu, 17 Dec 2026 07:52:26 -0800 (PST)
Received: from ?IPv6:2a0a:f640:1902:d9fb:d02b:cbe4:682a:7dd0?
 ([2a0a:f640:1902:d9fb:d02b:cbe4:682a:7dd0])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c573sm13780146f8f.22.2026.12.17.07.52.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:52:25 -0800 (PST)
Message-ID: <0e9194b02a32062630327325abfd94edddb4ae99.camel@gmail.com>
Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, "Lazar,
 Lijo" <lijo.lazar@amd.com>, "Milinkovic, Dusica"
 <Dusica.Milinkovic@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
Cc: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Date: Thu, 17 Dec 2026 16:52:24 +0100
In-Reply-To: <b437328e-ff1d-4111-9ae2-29b0c26d401e@amd.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
 <b371ad4a-6a15-4390-b016-3fb7bed3f799@amd.com>
 <BL1SPRMB00087702332681D89CD370DAED5F2@BL1SPRMB0008.namprd12.prod.outlook.com>
 <c804c3d1-6046-4909-b0fd-102c4d2dc222@amd.com>
 <b437328e-ff1d-4111-9ae2-29b0c26d401e@amd.com>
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

On Tue, 2026-12-15 at 14:57 +0100, Christian K=C3=B6nig wrote:
> On 12/15/26 14:37, Lazar, Lijo wrote:
> > On 15-Dec-26 6:54 PM, Milinkovic, Dusica wrote:
> > > AMD General
> > >=20
> > > > Given that processes are not expected to continue or use stale
> > > > buffers after the device reset, why not just resync the seq
> > > > value (ex: with
> > > amdgpu_fence_write) after a reset?
> > >=20
> > > That is what my first version did. But, Christian pointed out
> > > that the fences can only be force signaled after the HW is
> > > stopped.
> > > Signaling them early also signals the scheduler's finished
> > > fences, so TTM and other waiters may free or reuse the memory of
> > > those jobs while the engines which were not hung are
> > > still running. That doesn't depend on the processes continuing
> > > after the reset, which is why this patch moves the force
> > > completion instead.
> > >=20
> >=20
> > About the resync - what I mentioned is to do this during ip_resume
> > for rings of the only affected IPs. It's not affecting unaffected
> > IPs during a reset. Also, no change to the existing force
> > completion, moving it seems to be creating too many other problems
> > though the right thing to do is to force them after HW unwind.
> >=20
> > For compute, expectation is no client is waiting on those
> > unfinished ones. They would have already exited since a reset event
> > is sent to them. I don't know about gfx or other IP related
> > processes.
> >=20
> > Thanks,
> > Lijo
> >=20
> > > The downside is that moving it touches more than I expected.
> > > Sashiko AI found more problems in v3, all on older ASICs: the UVD
> > > fence lives in VRAM, and the legacy DPM code waits for the fences
> > > of all rings during the reset suspend, which can now deadlock.=20
>=20
> That could deadlock before as well. Waiting for fences inside the
> reset handler is a massive NO-GO.
>=20
> Fixing those properly needs more changes which I can't test.
> > >=20
> > > hi @Koenig, Christian, @Lazar, Lijo
> > > I'd really appreciate your opinion on how to continue. I see a
> > > few options:
> > >=20
> > > 1. Only resync the seq value after the reset. That would be a
> > > small change which fixes the IB test failure, although the fences
> > > would still be signaled early.
>=20
> Clear NAK from my side to that.
>=20
> > > 2. Keep this current approach and somehow handle the UVD and
> > > legacy DPM cases?
>=20
> That is the way to go. I think Timur could maybe help testing those
> older HW generations.
>=20
> Thanks for looking into that,
> Christian.

I can help test.

Can you please explain what are the concerns with UVD and legacy DPM?

Thanks,
Timur



>=20
> > > 3. Maybe a combination: the resync first to fix the reset
> > > failure, and moving the force completion later as a separate
> > > change?
