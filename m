Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0248A606A32A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 04:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAO0uevI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A504E10E1D4;
	Tue,  1 Dec 2026 04:06:01 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC83910E191
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 04:05:54 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-55d30c054dfso109437681cf.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
 d=google.com; s=arc-20260327;
 b=TWBOKq9G1SAEpPn+0gFvYTiFafIt/RwP5cPZ3MFu/QHOhNIRwPUWqe9Eyt1fkwK6rq
 cmUf/7CfCuTvwIHIrgHL6Nu4Ldqhmd4pgEhefF/RH6TyGQmf96r55O3oYW8kLPJe18nL
 S+lc6ITL7Kv+2ZHk7RL1v8jS5H2QUjCp9j9k8qOSnSkEz8YgwMlderd+H2aMQhQxtG10
 pItCz0SvFzqfzSkzQGyepqrI6QcXyd7OmnDfND812C2y39qOtnifzzaVUhm+g2E0BzGf
 QmmtMrcV+ZOHNFbqw8A0ljMrJjJpUtePFIFRIYeuds6sJ8dPxo4Vq7SpS9ArA4moEELn
 C7Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 fh=ndjx9cQ+gJvjjqUD4XGQtqvw7ZpsyOjsCsz1Tk1QEYk=;
 b=Jx2Zu6C73tk1FzxFjJNnCADEc4UkXZVY2Ehi3VsvvLENKleddVSatQe6qoQjVJcYLk
 jB4kObSIxmtG8zyGsGAjP+eoYr2dTd2qKIHxe8xCvuKg7oSZc03abZD32EYv9SRnl13+
 dN+khtsff7T1xvf1Itw0aRSP9Xgt4WFX4vom3sHdcB98eYFe5dNcI2kFLOWqNOtvu7dy
 ov6jKRoqHzAHwbs2PCTzZ/8ey1h0rXSjGagPJZYrLFNH4McWIfyCWCTYJq1sJdbb9j0z
 7osA8HcI+JBFZymCldictwo0YicU0ACb6NYoMeJgnSuK2WZ3gMASY4V/7j8h5dXfchM+
 5AQQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 b=rAO0uevIA31aIltH01e8BGzBrIBcpzUMl1OBBeNPK8vLmO4ugN1Ki+L2IwV53iD0n3
 2P3N3drXlINVYukV+7R6K3Fvd9MY+pLewH5ftSpWRF4B/pnVp9wxggHm4k/8A02/Skr6
 TNqdtq3bauK4R1rV7jUDJU5UF3nn3JQCBZbdZ0QvG4wT/Z1R2lU9UfYRdwkLaoaFY7tq
 eFVU0zE29smv+sJDKkP91aZzI1KBQoN4MRiP9YyKrbDj69U+PpQlCeidxmJXY5Mul86Y
 zZJzRgmo3HmBkNhLijD9cth4z2kKzpJgLykxzu2kqXtLr/OgW6pgEHZsLAx1vwfDHVan
 /wrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097954; x=1796702754;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
 b=01Nhu2Lb+Jdx1QUgT/nOfDXQ7fPcObE7TWwbVG34yFykjDqjvI+Ob17MXMnoezB8tm
 VnA0/b8KmgNTRYtOGMC42g6y3PyuxzHxEBxnhwjnbsyc7AhyLGeIdB8ABpiFXs61O30E
 /JvCx3Xf5o6KUhJMFQcIbeDK+9O10PuTFwXQHlKZhjtnRlPiNJaxgi8oLzTRup7OY4GX
 zxfhXoNN1k3QdLo27uXmOMwladtyPLdZI0wLM69Xey2d8e96I0LU2iWOUJr9QFoTGoly
 TIWTAYW6Evehr/lo6T2Z2eCkCtM6i16zBhNzegnh0dRUxFGSKSWQSzBQI4jbjQ6Ovx4M
 DikA==
X-Forwarded-Encrypted: i=1;
 AL+hErFkJI/OI5HY+9pm1U0erXixi8dD6T+yZTjwwlm69mDBQx/lBr8/0+K4ZJ5iD4r6+KFHGi1crWfk@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9xkLdVhI21TQIuy4ePtFXF06eS9gB6f9K5+KlAk0H58cONSNo4
 lsfUtynkBCGd9lu0GSlZN6jI0ioZZI20U/E3F5cYS2rR+ikiM17awG6AHkVnHVPEo7/FxQ4c8YV
 iqFJe4Ji7fF25Xm1KB3CqSCTT99ocHQE=
X-Gm-Gg: AZFdTZe4D7qi7GTxhUOJ9Q3fFepEda5OUCYwVZJB2M73HYOoU6f3f3KpH0IvcD1UCsa
 qbEFF5bwVlNRogXWdF6nh62aCcNdeRdJQkmpiNEjZjOMYqHMrtwoGnxeT5Q6ycc6BGbFPkF7/i5
 QUlmvCjOvfhqLfobZ3adq9OnJypUpolqFY/di8yeyvLQDQD3XWD0E+Nb096x98F6vCuQEyzLSU9
 dIeMdBnHoGhC8BQLAwIJGVWWcM2efEIyI/JtPgNdvKm72a7bgWTHQBB003o33XdcyEWdBQs9aJD
 AW0mTE/cAl4DrXWpmbRxcQYxffhWh8oBmwqCTwdwXCea6CM8+gZ/YZSUseKHboXDP/RovlsRhR8
 e+2mJ+qNDoQ+MB/hDWfN/c0KOekXCZg9QPLe6r9QsKEttV7qX9wSNIhySTd758lA0/rJVrfmGyJ
 vxmO5HAOcknONl3PAz5Zkb/t2UParbqD6PgnfTUYDGBiM=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com>
 <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com>
 <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Dongwon Kim <dongwon.kim@intel.com>, 
 Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, 
 Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
 Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com,
 jhubbard@nvidia.com, 
 chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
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
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.
