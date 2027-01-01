Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EB7606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 22:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bomRWKZr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA4C810E008;
	Fri,  1 Jan 2027 22:38:45 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79D9E10E008
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 22:38:39 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4f221208dadso134477f8f.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 01 Jan 2027 14:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798843118; x=1799447918; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ZuoZoVR0kQpwhneInLMBN0BAQs0RR3odPelOJEjJhgg=;
 b=bomRWKZrYvZ5xgzikdLYmhwVnCSyp7zlak64ypQLGvVIlVPo70Qc+2Ris6tOHZd0c2
 b5ptigN0/bAYxtwoh1JN4q91pHCsSxBhYQXaMPNNJmVaf8NeJgos2N7Wp3FeT2D+gVUQ
 +awHaEaMnVHJenY2+3+dKSbiv5y6n6IL9ZGbs7o/asdNDAIE6S0xvkaGYSncKKZkX/3t
 8013rski4u0Z+d97bF5B7oYpyoekny6X7/e5AQVk3Lm0oGxFRaSspJfWOWsee26lW9cj
 SzgFFLi0j+Sj1Pi3OGXUDECO9NgV4DBE3Reo1CVUJo4mkx9Piq2ARHIrVyyggEfBmiNW
 aZYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798843118; x=1799447918;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZuoZoVR0kQpwhneInLMBN0BAQs0RR3odPelOJEjJhgg=;
 b=x1tHnJTW9yiriyhxlyfB57EgrlYZmpwRKuTtdKg4qc2tBk7ZYDdKWTa1Su/gVSNito
 l7EgHocxLo+Goa0MUWC21zeYlshF77GZeb39Cdz03mpDy8Y0MrlNhZBcM6NulmD8Vhp7
 gIo0ZlLaaUtNZiplk1bKtOW3QGpgEEkrxBuLixSGuzTRwmbXanKIcGQ7E10CRKdJY6pl
 gEa5453z/3MZD0h9aDAOieCUHZ8a1V7YK5tWXdSrXjlwDx7GMzzWQkRal7tk0cFlcZae
 6M6RYSCq5V612V6OhMd4vv7VOv5cx/CPmhEATFPVekZfbteys8nJ4JeqOxQ4RTUsewv9
 Uq1w==
X-Forwarded-Encrypted: i=1;
 AL+hErGOw00A+RZRUy8I+6qF4vvwzgtVjPvISLGJwGphdpB6QhbKAVsBpqEW89hKKwyTrDVKRrc7rkuX@lists.freedesktop.org
X-Gm-Message-State: AB4q+uElaRWHZDLCnhGhZMfEgV6bvHgg8HbVmh9coiVgB/oMbH7hCngY
 WAhzS1smBq09ShZskpp4ASMhuHwqbstGpTqt0Cd/81AlQMvs9dKmaPMe
X-Gm-Gg: AZFdTZftOKDHANwozvw39X67PXtbGlqefKqIJlbhpPpbBKiOFfIZkX+Uc/t17s4ttgf
 AAL3fMJSuffZwv4927YYVQAA1pqWfLe1V3gVXeL+e24asFB7RQ5bUudFMfHKFNDh2265PR9HpTz
 VA4Y25SRTmCRfUDfQa/pI1Mr9dJ0qE2Y61jI5aaPLCwIuBNu2X2lrYidhVb7jRkTI+Gf83rdWdN
 yQLBKuZUxYw3+BVnQHpqGpKbi7xPl9q8NdF4zuZdRq+VSRcL0ZeJc4TNts01jlizGc1bZ5/Uc45
 h1zSyC7AeZphIyzDfDEgNVqTrF/UbjTH2GxV0Xf/4qZcXvlmif7+vh7VjkzUjsLbemmDeSXvzr5
 aUJRZMJmZyeb1TR4M757hT8vF8afcGtSADXdWLNhMx84ItBR0oQyKQsB70IsVCiRr9rQYhnAhJx
 WFrgXVFDa82JHLtj8BBz9nPNa6iZXqNL0WNRYPNiyx1t/RsjAuWtfBwMmTtRZVQIk20vvEzMTbV
 /EgwaAOtLn/t9tKZJj/9zOijpbrFu5cJhBUX6e4DRf3R3W4xp9u4oyEzgvKe1O0gldLi2riJKGR
 +6J0e3btHgDyz5hS1cVtLK0IY4I1fLwOnkR1HTEf8CQjkkVdTlu9LgMv2axS0Qxeiu5qJvfwMcs
 mtMnoVvW2npOmo8gAq64nz4ZEvyf+mXIe
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id
 ffacd0b85a97d-4effe7bd1fbmr51401297f8f.40.1798843117788; 
 Fri, 01 Jan 2027 14:38:37 -0800 (PST)
Received: from ?IPv6:2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5?
 ([2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a588sm52558213f8f.5.2027.01.01.14.38.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 14:38:36 -0800 (PST)
Message-ID: <da82419ac8661d5eff991243f471de70b8e14650.camel@gmail.com>
Subject: Re: [PATCH v7 08/14] drm/amdgpu/gfx12: add a gfx engine soft reset
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Christian Koenig <christian.koenig@amd.com>, 
 lijo.lazar@amd.com, mnovales@amd.com
Date: Fri, 01 Jan 2027 23:38:33 +0100
In-Reply-To: <20261217063402.2388301-8-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-8-Jesse.Zhang@amd.com>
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

On Thu, 2026-12-17 at 14:32 +0800, Jesse Zhang wrote:
> Some hangs leave the gfx streaming engine of the CP front-end stuck,
> eg.
> waiting for packet data that never arrives. Neither a queue nor a
> pipe
> reset can stop it, so they end in a full GPU reset.
>=20
> Implement soft_reset_engine() for the graphics engine: halt PFP/ME,
> pulse GRBM_SOFT_RESET.SOFT_RESET_CPF/CPG with
> CP_SOFT_RESET_CNTL.GFX_ONLY_SOFT_RESET and GFX_HQD_REG_RESET, restart
> PFP/ME and map the kernel gfx queue again.
> MEC, MES and the compute queues keep running. The MES lock is held
> across
> the pulse, as MES fetches its queues through CPF, and the CP DMA is
> drained around it, as a request in flight leaves the ME busy. The
> hung
> PFP leaves a VMID reset pending, which the CP must not be doing while
> it
> is reset and which survives the pulse: clear CP_VMID_RESET before the
> pulse and before PFP boots again.
>=20
> MES is suspended meanwhile, and the gfx user queues the reset clears
> are
> saved and restored around it. If the CP doesn't go idle, the reset
> fails
> and a full reset follows.
>=20
> v4: Implement soft_reset_engine() directly instead of a reset_engine
> gfx
> =C2=A0=C2=A0=C2=A0 callback (Timur).
> v5: Clear CP_VMID_RESET, before and after the pulse (Timur).
> =C2=A0=C2=A0=C2=A0 Don't restore CP_PFP_IB_CONTROL: RLC sets it again by =
itself
> (Timur).
> v6: Check the HQD restore result and take the existing reset failure
> =C2=A0=C2=A0=C2=A0 path if the queue owner is busy.

I've got one more concern for this (and GFX11):
Have you checked stability and power consumption before and after the
new GFX engine soft reset?

The reason I ask that is because on older GPUs, the clock and power
gating settings need to be re-initialized, ie. UNGATE before the soft
reset and GATE afterwards (see gfx_v8_0_soft_reset).
Without that, GFX8 consumes more power after the reset, and GFX6
becomes unstable (even falls off the PCIe bus).

Is that not a concern for GFX11-12?

Thanks & best regards,
Timur
