Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA83C606A336
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=DzicuxUV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B371D1120E8;
	Wed,  2 Dec 2026 10:49:08 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF2FE10FA90
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 16:22:40 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-5365d725440so104647651cf.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 01 Dec 2026 08:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796142160; x=1796746960; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
 b=DzicuxUVcH0rN9Ktk5oD4pEsN33Czo3PH60H45UXHVwjktb8AfziN8BRgfhnAHcnLb
 kw+VzxEZ/JJ1MS0fj3FiGM3/nhXJBr4eQRvg+5isxZqvmF5OPgyYkdZ2/BPs9e7aCQrT
 87zFvGOrWJSbogqE4iWVCChwIeEiRXv5zve9FnZiW3g/rtwj47IkC/rMk+cJuf2aux7d
 BPLuku1cpztOlL97BFLUoR5R6s/QG8LURwy3t0tKZUlJN5WIYFk1xCaQZ++QoHvmkRUU
 VtOcR9Wz/Qgt78/QTebzUYMwwyRaBFlABtCdIizOy2J3f/D/huxJmINIVA8uG3HaOhGP
 R5XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796142160; x=1796746960;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
 b=pNyia1ScRf2TPnpkyFcnGdz5ITpg2ZJDaxZqkNe0bbqsTyg+VVbWzlln4aRCMTmZm5
 hBMPbxZJMcA8xurwOVuGiovqm8UqT2RJnFmaCQl2D0hQta8SudUN62jWA7D61TGZtEyi
 wJFIv80Fdk0DMHDoEAYb1vIf7Y9zJvf3w5/zafkCJym5o3Mk+1Iimay3DNB7NGKOme1M
 PJIYUOJV9o9J/aqMEZJBf1GywTHkL6k/i4gaMevR1UdCMfLT7rgDN/HT0+w78hDmXXCB
 7PTHVdn/TV1mp0seZTunz4nenmanDzJmtvs3Fpreke0RpffKoDfRtc7gwvCLMqekIQ/c
 GwEw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZEZSsFNeSgWNe7Pso5lk5JKX2tAYEm9dkIOHJ8C+1qs3yMYb5bJfgOMtwB4TcnhjnE+a724WH@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9FSGDmXKkvAErHpxAMUb35eqF503bkLR0/pdxS3NdkLTft1oU5
 hFWuYyCl8mlBDj1TS/vRzddfDv5Xf8yfc7YfWPdLrgeqEPNGXE3u4PD0/2z36in8U2Y=
X-Gm-Gg: AZFdTZfCwesflZJFzIoqY7kpxfvXUsj5/OBtgjuLU9xMnWAJ8TolaCOPu1HL6SV5fRo
 kUj02dMM5pr0WADE9KC/uomOIFs0Ez2kod5u0XyMiVcmqK7WmMYIiVeZfVoakRkg/BI4DtAzSBX
 p/dPhV3kcZh/a//ynTv+LQ4Vdc1rkp9B2JYl53fKw8OEggfJtu4OGCzDrzeNHLhxzNtM4/0Kekh
 a9xDBrs4p7mwtcxsvEyPKHt7sPeB9UojyP8FrSvFdXOXrxRrG9lcSEYy1BbpM1kDz0YX+KKENak
 o0Df5U2vLu+P9RiAE5KZYj8YKw4VH2v9a0APIwUJWCVeyNfKw0+6fnMAZ+Ul4qde1g6ZAzj3pub
 Ja2BG4gOlMl0Q+e8omG/tWYtVgp8298vJSRD55nPl9cKBBXhsZUytVqYnIZBpLFwaZrMbK5Y5ob
 AQ4J0N4Laj2IrM8wQJTEO9LuMxnultcX31Q5L8zpwhABVb8oSlm9TJcvPX004R+5wELbMM3cn2W
 K1uIBbOxxQiFh93e5GdSnrMeGJl1yaStl6gHe57yIqOWfgq2MJNJ9kXDyL5b7enMui/RtEN+vSo
 8KqlRxJEWcSu76oq99xkJaDPGQ==
X-Received: by 2002:ac8:5a46:0:b0:533:2ef6:d98a with SMTP id
 d75a77b69052e-55d76a518c8mr735735561cf.29.1796142159801; 
 Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d7884c35dsm309236071cf.16.2026.12.01.08.22.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xYQco-000000019hR-2jDf;
 Tue, 01 Dec 2026 12:22:38 -0400
Date: Tue, 1 Dec 2026 12:22:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Simona Vetter <simona.vetter@ffwll.ch>,
 Matthew Brost <matthew.brost@intel.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Dongwon Kim <dongwon.kim@intel.com>, Kevin Tian <kevin.tian@intel.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Baolu Lu <baolu.lu@linux.intel.com>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 linux-nvme@lists.infradead.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>,
 Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
 Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
 treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
 Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261201162238.GJ1856591@ziepe.ca>
References: <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:49:01 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:24:49PM +0100, Christian König wrote:

> First of all a physical address is only what the CPU can see, but
> there are a lot of use cases where you need to access resources the
> CPU can't reach. For example hidden device memory or even system
> memory where the CPU intentionally has no address for because of
> digital rights management reasons etc... Taking a look at all the
> use cases I have seen I would say that DMA-buf actually contains
> more non CPU accessible resources than CPU accessible ones.

I think these cases are the private interconnect like "XGMI,
GDS/GWS/OA, I2C, I2S" you mentioned.

It is really clear any solution needs something for DMA API users that
must be phys_addr_t based, and something to negotiate the universe of
botique interconnects that cannot use the DMA API.

Jason
