Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A467F606A32D
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 03:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8f1StSK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 442AD10E503;
	Thu,  3 Dec 2026 03:44:35 +0000 (UTC)
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com
 [209.85.219.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9047A10E446
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 03:44:29 +0000 (UTC)
Received: by mail-qv1-f47.google.com with SMTP id
 6a1803df08f44-921d1820958so6365946d6.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 19:44:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269468; cv=none;
 d=google.com; s=arc-20260327;
 b=VDteKXe3eAeP84bk7XuTiZjDZRjPOyc9lniezoBDi6uNgvJNHbP9HXhd/8ZvmKBmjy
 YrZAtiO9y5IBiibX0KRmVPrxmbT56dEC4Yw5gQTxnowYAgGdhAt5UnulMd1iYD1O/x7C
 Mh4AcMhpMrTdI4IAfmYQtKQLR+MnYiJIaARAKTz84k5oe0NvfF1wGn080wjHjyJXWs3o
 vv2fz4NWYclbwMhunIyGvkdg0b0zhn19mBnXGBE20QknNJsVIYt5MZUVWoI0jSaLsEUU
 d874WqPOOVcdXpwUAaHv0m1feymqkgSRzlVdhWUWf8+GyhYSRLtlhY04WxT583JPl8EJ
 EdTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
 fh=CXItEyWbHI6+oiANYgBs0gp22hY96vU/LhFi+8DyxLs=;
 b=WFbd6hNrHvzD5BhC06KxuQUID/PVe7bDjr05rWgjBGuLEHsfaYRfSvWlV930wa38bX
 m23lPii0TKpJ3qRIb0SKpCYiBDmExLUlI6UGVmmmJ3nbbJ/jmy1PqPbVTnwPF/ywgDLV
 ItZU+pNPlaPV6jiQj4DyAXv2BFRE4nsX91HkIUTEHfxQB6OV5R/gx0oDObCQniOPwuH5
 qyot+UqOAPUA9hW9cHNgfcRdEfQDsCCdygUP/kRxFbyo/5ArrcYaBe8qnO2/YVd4jHNt
 BkodgM1ZEkBPivCV/n8pcboqpsk680Nbe06pkhd8MQmFzgaHwQTd/1de/MceLq30gfxQ
 01Sw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796269468; x=1796874268; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
 b=W8f1StSKLW8C0UP48ABAS5epR/jchoVB9qlYLx2jVd2SNL8wB9VrjHFak9dj13+Mnw
 yhFjqfkwprqZ29FE8T8zD6onv/uRdgjXAwKI1cQqVjZGIt4QO2s0fg8lx0/sVGOeqPxy
 uITzNpTJZK7xq+Iqssn6UZqz2NZChx5qOW6NCexJlbroyp//eF/Yy/u3FTtBF1OYEfid
 3c92FalWp+m55A08SqbPv6X60hVKPVSHK311bE2qnTscmQ1jwReHxLiXN/4H2Nxd01XM
 LuipSDXJ5aPBKzeP6iMOY3FunLnhNlLhSdiy+oq5cPLddfW4Bt181pNyx9lVYk92IWta
 y1pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796269468; x=1796874268;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
 b=mhzTn9W+a6KXkxTvb+QO3jGOowzRi8aiD+ObtmU76McHTW3yHwfKlbhtHq3jLf9CHN
 FSFKg2p83jlYUMpNaf2d0m/DTWHRdSIS4hLBvEXEGGMJxWeIl+PZKfs8gumcuqa0b5yr
 GEuE/H5pMS4gKcF2Jzy3SUCZfZQyLw3KEi1CnQcUymlPSxH0eSiqeZaryFjK0xsoxNGj
 Qh3updmJ2gRUYqV5PmGnhVnFpiNztvYftx17gtwSV+mYSmDUGvjswuAuVdD6DAaZl2wG
 PpuGqXVBxj8YNaohWPawgyAK6cOSQ7e8SpghZR58PXXEJuIZUnqCTdUDzH2iAVdZo49f
 d2YQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2DMFBF43XKG3J37p2QCjlNgWX0oYIdS9skY///gycCxXzfenJTbIymhZEwz90FUQJWjjWv0is@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ZfLLVALwPYgdBOIhAfwJvNx/I5HiZ6+TctkMFwYXM+KMC/M/5
 dAdheOYQffQesCCfv0w+vmud7OnhPSS0JzRLXV0DFn09W9yzIquKvXHxEfxXXNIm8uq2xzhQwRC
 ZlwGc9z8+714ZdXsM6577zhS6MhMwhvk=
X-Gm-Gg: AZFdTZdF8MzezfrhLaQQK6KIVDWn3jzpWkaa3rdyHSN+PqWaND3bFgzP4MZCt4FgjF3
 8PfQUVQICxOKmQ+7gVYF3BnXHI3ovKyXCMd+v6gJHFNNfmXrZl4C7jBPcMBoX9C/YLcsLYeC9Ij
 qxMuWHRjcmD6wJFxNvecNMYZKMbCvKERijtxpisfy4qHbbG4uSls2MDrPmsiAnCfzM5y1/lkHjT
 ezXmq5s2UfPxinPDogKGY1I37VB1cGbng66pekkN7fDvu6FmPTsk9/gzvBDvFmiMRW7BGfZWgqG
 ndfsr/by4S4rmCAhjY4w2xy4ziOVrv4x2Dhi+84Wku2sD2B5i3uKCGJeiMD8wujPdVMmtbU5x66
 BU5TAhK8W8+lIEKstQyHUAjpw55FPGwY6isxLMthdTcK6eFbvCR+C8P47rgTuzDwyGKLegmWV+A
 hZaD/p2Msc+DXnol1dq9GP+39zM9QG6AlK35NsZRY/OA8=
X-Received: by 2002:a05:6214:5094:b0:921:d0e:3980 with SMTP id
 6a1803df08f44-921d4eb0151mr14429346d6.13.1796269468439; Wed, 02 Dec 2026
 19:44:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Thu, 3 Dec 2026 13:44:16 +1000
X-Gm-Features: Aa3M54pUYf08fQcYa_D-J-OlVrO0FtdSRPbl9GiGWA6EOIuUbu92-VG2u9Mq6z0
Message-ID: <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 13:54, Alistair Popple <apopple@nvidia.com> wrote:
>
> On 2026-12-02 at 12:41 +1100, Dave Airlie <airlied@gmail.com> wrote...
> > On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
> > >
> > > On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
> > >
> > > > I think this is clearly where the divide is. I'm with Christian here,
> > > > the exporter allocate the resource, then it owns the lifetime of the
> > > > resource. In order for it to have complete ownership of the lifetime
> > > > of the resource it needs the ability to remove the resource from other
> > > > users (i.e. importers). If the exporter wasn't to free some pages, it
> > > > should have all the information necessary to do so but traversing a
> > > > list of places the object has been imported and a method to forcible
> > > > unlink it from that side.
> > >
> > > If you change iommu mappings without telling the driver you will
> > > create data corruption as new mappings can fall to places the device
> > > is still doing DMA.
> > >
> > > The driver MUST be involved in any reclaim/move/revoke process and
> > > DMABUF already has APIs for that. Managing this lifetime is one of the
> > > main things it does.
> > >
> > > I don't like this notion we can trust one side more than the other, it
> > > isn't like the exporter drivers are amazing clean things either. There
> > > is a reasonable level of nannying..
> >
> > This isn't just about trust, it's about lifetime and ownership. If the
> > exporter owns the resource, the exporter should have all necessary
> > information to invalidate the resource and give it back to the system.
>
> It does - that is what the reclaim/move/revoke callbacks are for - to tell the
> importer to stop using the resource and invalidate any mappings it holds to the
> resource because it's about to give it back to the system.
>
> That necessarily has to live in the importer. Take for example PCIe P2P - there
> might not be any IOMMU involved, so the only way to tear down the mapping is to
> program some importing devices specific MMU (or stop work or whatever importer
> specific thing needs doing).
>
> > > Importers are expected to unmap. I think we have to consider any one
> > > that doesn't to be broken. You can't fix broken with more broken
> > > things like force DMA unmapping and hoping that there is an iommu,
> > > then hoping no corruption happens to crash the system.
> >
> > But we should allow the exporter to tell the imported to invalidate,
> > wait for a response and then have the exporter free it. What the
> > importer does in the invalidate is up to it, but the exporter controls
> > the resource lifetime and any things bound to it. If the importer
> > fails to invalidate the resource then that is a clear problem. But an
> > exporter can at least control all the mappings for the resource and
> > tear them down without leaking things.
>
> I think we may be conflating two things here - the importer contract and a
> method of enforcing it.

Actually I'd forgotten one more point, we are just talking about the
closing down end of the bargain.

We also don't want to trust importers at the setup phase, giving
importers the physical addresses had led to problems in the past,
hence we why make sure we remap the pages through their struct device
before giving them the dma_addr_t pages back, it means the importer
can't just go remapping the physical addresses and bypass any iommu
etc.

In the past these have been buggy importers but they have happened,
they weren't caught in review, who even is on the hook to review a
dma-buf importer in another subsystem, like I get Jason isn't going to
write a bad importer on purpose, but the number of groups that can
write a good importer on purpose is small, it's more likely we get a
bad importer by accident. The resource belongs to the exporter, bugs
stop at it and anything we can do to make importers not open-code a
phys->ANYTHING else is worth doing, because it's clearly been broken
before so we are just opening up bugs that we spend years squishing.

We don't worry about bad exporters because bad exporters will get the
bug reports for bad exports since the pages were allocated by it.

In that sense I do get the "Switzerland" idea. But I still think we
should lean into the exporter controlling what imports receive.

Like we have a flow of
Exporter - advertises a shared-buf available as dma pages or iommufd or whatever
Importer asks for the buf under one of those categories, hands the
metadata to the exporter (could be completely opaque), exporter hands
all the info to the swiss border patrol, it returns the necessary info
for the importer and it gets sent back.

I can see this working for the common cross-device ones, but I'm not
really sure what to do about transport specific things like ualink or
protected VRAM. Since who would write/control the swiss piece of the
library in those cases?

Dave.
