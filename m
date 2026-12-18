Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2443606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 10:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF3de9h/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 659C2113585;
	Fri, 18 Dec 2026 10:46:47 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD2CD113585
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 10:46:40 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1162527f8f.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 02:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797590799; x=1798195599; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=KmzCjLOXrvAtA7Iab4dMzbAHPCJ5hOgYozrK9sIIWG8=;
 b=tF3de9h/iiuM73Bpk+eafhPgFQ2F/sUrM6jJkW/Xm32D4wXip/U/TmkM4fbkrvpF/i
 LpOuHWgIaDfernuqM0wFXW4Sf4gb6rDX70WWxLc/vD+yJc2Bkih+CTtZmu/q98GXftA3
 TpWinAUnWDFxsBeWYMyAl6BdT4jPzBpWYSdo0wAqLNBxTZ7XN3EOCLALmDEnFVUKPdeQ
 deZjfsqmBV+QP5ZdfqNn97VY4VPwEjR+VtCa5xsTuFmxpeGDZCUWAZnAbi9zxUBEyOY7
 VUbNYxEpnarOkHogfMdYjzjBh3rcN08EbefdJmX7NjJg8/sNvcqSH87KkGA3Mv/0LM7E
 fXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797590799; x=1798195599;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KmzCjLOXrvAtA7Iab4dMzbAHPCJ5hOgYozrK9sIIWG8=;
 b=whlNY4GIJDsh5YeJMf9zVgMc24zgWDU43pl8ZN4O1pmK2hvOMoORQGrbX6CPPFVvu+
 kgPizEwAjlJuNyhemYrtFMZoiYnTjibaBk9ChhFrgWegB5sEEY5/zvTo+KudyLjE6/Wy
 fQATm0pBAFWw/Ya31BYtESEUBYJ1n4jE4rr2dp3aWP4x/E3byFBeoWNtqCTu+eqtzzHq
 kQoBTOQuzsGVGS/dLkBLQ39dfElUXRXE7Z9l5jRWAMQthMbCm+RlJRAgLKyNL6YMdjtN
 /2NhsLTqZA/XOBB7Y3ao3/NEw82q/uHJcm1oo2aVe7J7gunXsdhfWBT5gLPUQqnTlvpV
 I+ew==
X-Gm-Message-State: AB4q+uF/3bRcsazoJpjlZ42UXemvzr8u/0M3L5CXE10Vav/YPHNZRH13
 aNWtLAFoUS7tvLVVp9KTdx6Bmm79L1vLCPhUMntbgt9p3pkLDacPsaZe
X-Gm-Gg: AZFdTZclWktmAG/L/JHVvKRabeCgDwppjoPJCUlLWcDvl/YVeU/9V7EflENFWmdotCR
 DO4Ir5BkxgbXkc2rUbk6fbsEzWTMrqMtNyl9W7DwXo9klSyOUN2/YjOLifcAWwZZjyLWegmuULZ
 658GTofMlDnZxUSKbxQssWCF8UdtpCMKDYSpebn7IJvGBzDFpkyzePjY+cKjfnLi141I3xBcDbm
 LLBBBkCST5Al/4SwJ865y+XmmyvSY2fAm5Q9T6Su6n6dnx5qwyuEy1RxOKGoiWhqc2JNziIWjpS
 HFEkLquzWwlsqYVT0ULqZo5t9iGX0W3iNrqJWcQ0L04SRByWB3NyqftcK6j9n5g7bgKn1Vt5TdM
 hPeZ28TpEOyzFujHfGnFDivaSI6WA+YFrKv0cfihFowexkzQw8eQ7R8G8RBtUSE6rKmvClIN6AR
 k2rQqlXHQqbiv6fDoTsyQkpH1MVSeD28R5pmVE4BfY7ezH5rxxsCV7dG3R+nX1QNkZVHUE0eAIG
 IRaaA1bMOup6G6xCT37bCWb2U03dCrNVYoZ848Z7WjyuNR/EC61UqOJOfqPsfZmeQZdk9Noj0/K
 kUEcOUODwzTRw0OwZrjx5GdRhR9fU/Parnh/OmZ9lolSQScrAgdIIzWT
X-Received: by 2002:a05:600c:6219:b0:4bd:971e:bdff with SMTP id
 5b1f17b1804b1-4bda5f5e1a3mr22903005e9.20.1797590798998; 
 Fri, 18 Dec 2026 02:46:38 -0800 (PST)
Received: from [10.103.200.150] ([81.0.78.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcacd4sm231178425e9.9.2026.12.18.02.46.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:46:38 -0800 (PST)
Message-ID: <55a1068b07895b9612b7cd3b5ad128d35788d083.camel@gmail.com>
Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>, "Koenig, Christian"	
 <Christian.Koenig@amd.com>, "Lazar, Lijo" <Lijo.Lazar@amd.com>, "Deucher,
 Alexander" <Alexander.Deucher@amd.com>, "Zhang, Jesse(Jie)"
 <Jesse.Zhang@amd.com>
Cc: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Date: Fri, 18 Dec 2026 11:46:37 +0100
In-Reply-To: <BL1SPRMB000874FAC058DF1AF200EA53ED5D2@BL1SPRMB0008.namprd12.prod.outlook.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
 <b371ad4a-6a15-4390-b016-3fb7bed3f799@amd.com>
 <BL1SPRMB00087702332681D89CD370DAED5F2@BL1SPRMB0008.namprd12.prod.outlook.com>
 <c804c3d1-6046-4909-b0fd-102c4d2dc222@amd.com>
 <b437328e-ff1d-4111-9ae2-29b0c26d401e@amd.com>
 <0e9194b02a32062630327325abfd94edddb4ae99.camel@gmail.com>
 <BL1SPRMB000874FAC058DF1AF200EA53ED5D2@BL1SPRMB0008.namprd12.prod.outlook.com>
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

On Thu, 2026-12-17 at 18:38 +0000, Milinkovic, Dusica wrote:
> AMD General
>=20
> On Thu, 2026-12-17 at 16:53 +0100, Timur Krist=C3=B3f wrote:
> > On Tue, 2026-12-15 at 14:57 +0100, Christian K=C3=B6nig wrote:
> > > > > 2. Keep this current approach and somehow handle the UVD and
> > > > > legacy DPM cases?
> > >=20
> > > That is the way to go. I think Timur could maybe help testing
> > > those
> > > older HW generations.
> >=20
> > I can help test.
> >=20
> > Can you please explain what are the concerns with UVD and legacy
> > DPM?
>=20
> Hi Timur,
> thanks for helping!
>=20
> Please have a look at v5, "[PATCH v5] drm/amdgpu: force complete HW
> fences only after the engines are stopped" on amd-gfx. We are still
> discussing, but we'd really appreciate your review as well, since you
> have been working on the GPU reset too.

I would like to wait for Lijo and Christian's conversation to reach a
conclusion, and will take a look at the next version of the patch. I
hope that's OK with you.

Can I ask you to split these things off into two separate patches for
the sake of clarity? Or would that not work?

>=20
> The concerns are:
> UVD: unlike the other rings, the UVD fence isn't in the writeback
> memory but in VRAM, right behind the UVD firmware. After a full ASIC
> reset VRAM can't be accessed until the ASIC is posted again, while
> with this patch the fences are only force completed after the reset.
> So v5 signals the UVD fences in software only, without touching the
> fence memory, and keeps the fallback timer from reading it during the
> reset. amdgpu_uvd_resume() writes the fence memory again during the
> resume.

From the way you're describing it, it sounds like the fence value is
updated when UVD is resumed. Assuming that these things still happen in
the correct order (ie. force completion before the UVD IP block is
resumed), I think there is no special casing needed.

That being said, I don't really see why the fence value matters after
the reset. AFAIU it is going to be updated anyway when the next
submission finishes. Maybe I am not seeing the full picture and am
missing a detail here?

>=20
> Legacy DPM: amdgpu_dpm_compute_clocks() (legacy DPM and powerplay, so
> SI/CIK/VI) waited for the fences of all rings without a timeout. It's
> called from display commits and the SI UVD/VCE idle work and suspend.
> Since the fences are now only signaled after the reset, a waiter
> there could block the reset. v5 stops waiting once a reset starts and
> skips the clock update then.

Thank you. I see the problem.

I wonder why that function waits for all fences, it doesn't make much
sense to me. I would naively assume that the intention may have been to
avoid switching the power state while the GPU has work pending, but
there seems to be nothing to prevent it from accepting (and executing)
new submissions while the power state is being changed.

Do you have any insight on why the wait is there in the first place?
If it isn't needed then maybe we should just delete it instead of
complicating the logic further.

>=20
> What would help most is a GPU reset, e.g. through
> /sys/kernel/debug/dri/<N>/amdgpu_gpu_recover, on a GPU with UVD and
> legacy DPM or powerplay (SI/CIK/VI), ideally while a UVD video decode
> is running, and checking that the reset succeeds and video decode
> still works afterwards.

Please keep me on CC for the next version, I'll be happy to test it.

(As a side note, unrelated to your patch some people reported seeing
some perf issues with UVD after a reset on some GPUs, so I will also
need to look into that.)

Thanks & best regards,
Timur
