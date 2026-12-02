Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E90606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 14:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ev5Z87lJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B388F11221C;
	Wed,  2 Dec 2026 14:10:00 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 958ED1121D2
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 13:25:06 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-55c5b6584ceso93616351cf.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 05:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796217905; x=1796822705; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JYQVqavuCfL5wFvo47NMU+wKB2fF1B1zjOz6Zqblh2o=;
 b=ev5Z87lJhWJe9Diw5TABJTK7z1x+pkdZ/hN8OOzIsGjw0uc8KQ2Lkfuw5YaWaN3FjJ
 BZl1ThWB51/dFag5eyT6/WYjtRdXuhwy0DKC7V3S3rlVwWipBNzt4IwU6cm82Nf/1Vt3
 Bq4mgeiwrmsrBRaxCUKP3SG/G5mRk+akIe6DU1o++LZlwslNa3117+r0y4PmdmL4NOz6
 pekFgPoA8udivG1Qah5sI5J/rwVtJA+S96R7s/CcQGLkEpDQKFEIOci9rFz0ialkbRpM
 EKV8MHc1hHy254eDyCRH9UKAN3xThiDDCM0aCr9i65/+taG0glSLAjZHbHTa9iOyuSn2
 Fp7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796217905; x=1796822705;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JYQVqavuCfL5wFvo47NMU+wKB2fF1B1zjOz6Zqblh2o=;
 b=tUSr8bd6aQUmQnlDr/sgtscH2viK0OSN1qmBQK0H6vO+x8xXEmFHHSuuj0xgKIkvJP
 syFReMRdOHQAs1RLRQHPFw8eSBZywhpE/SI/h80Go99ToYzw1+0XCIrW7erHMekwMYE/
 WX3Gjcy0T4lPsI4xNxf4VbzakLLrDO5kEaFVe62+GlKNVonqKFxDnSHE0d+dk4kpj7n4
 uAMgZEhjQcS8+Ypr5LXVfnVb70BsbZEnE2FAnHKpIBhuJxD/bzaHPUA29Ymfk3BPsHkS
 OwWEJi/969vcdX338kOnu8eDr2puv8GDD6yul3BPSYH4/7q7xPcCtsp0ESaJiRHHrXAL
 bDjA==
X-Forwarded-Encrypted: i=1;
 AL+hErGvMK/7ziupTXbDeWWk+Pi+rpgR41vBMNWFg1kOsmr+aXEuLI1ZCflSC/7p8wtQrSunqFijpf4w@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/hr1zOTOCcFpf+tpd4X0/d94C9ps1W4XBNGrr7yGOy380OcgMu
 aky5OQ7KKdJB7f3/Sz4JR+z/XcGi5deNmOmmBk+jakhkQT/Ws4wSXfZlIGimF7IFesQ=
X-Gm-Gg: AZFdTZe6w+ro5yqVs+x1gF9PmaHCypWZOsWWqW+COiF+3jQsb4hpZPMrW5vn8Kcg+LK
 fQUXPiKEoeKgcSuwkLGDBY/JxXuj4kmoCeafvmJaPd4M4jzQE2Go2ua4ZHTdWOEET7a1jUM5JoU
 hceOxZDNxZVbPS0sefLRHVhp2YPddTCjl3yF4Ew2NCVws8L6bN3csZR7Sz4dz5jG0Kea2SHZxaB
 FaIoVJ/cOQPCztOLJKSA3T42bJmGn3/M3cK3dz1IEdqCSvwmLXIEwusrmHCIfaSZzlV6+rpBR7F
 BydyFMSKJIr5AkE/56OAvmtjAf21CqQTlbDghh9rCwKoLWi/pWPtnGUcVg0ejoq3imegl55S6f0
 5VdA6U+hJdxNp8LWghaMFg78RcvMoDaejBE+lbBKS2X30WC0VTIZ3jYY66HzbAm+XTZw/9z6X0+
 C62E/HGUxi6ZYTZP9jdyvYzc9inhtZvZxWyGaBqc4YG7Pkg9DwAZksf5zmMgZy39g93MAtXN4Tm
 uHmKJCDDq3tf14DzzuVLO0B+6bcGiHN8di9SLKeeqIYjoSGZWd0sWYJBjQW1mgw8/4DN6nab6N7
 84ak0A==
X-Received: by 2002:a05:622a:428d:b0:55c:54f1:a9fa with SMTP id
 d75a77b69052e-55d769e7ea5mr761514001cf.30.1796217905063; 
 Wed, 02 Dec 2026 05:25:05 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55da87b3ba8sm237044791cf.1.2026.12.02.05.25.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:25:04 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xYkKV-00000003bBw-1j1e;
 Wed, 02 Dec 2026 09:25:03 -0400
Date: Wed, 2 Dec 2026 09:25:03 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Dave Airlie <airlied@gmail.com>
Cc: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Alistair Popple <apopple@nvidia.com>,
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
Message-ID: <20261202132503.GD351887@ziepe.ca>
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
X-Mailman-Approved-At: Wed, 02 Dec 2026 14:09:58 +0000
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

On Wed, Dec 02, 2026 at 11:41:46AM +1000, Dave Airlie wrote:
> On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
> >
> > On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
> >
> > > I think this is clearly where the divide is. I'm with Christian here,
> > > the exporter allocate the resource, then it owns the lifetime of the
> > > resource. In order for it to have complete ownership of the lifetime
> > > of the resource it needs the ability to remove the resource from other
> > > users (i.e. importers). If the exporter wasn't to free some pages, it
> > > should have all the information necessary to do so but traversing a
> > > list of places the object has been imported and a method to forcible
> > > unlink it from that side.
> >
> > If you change iommu mappings without telling the driver you will
> > create data corruption as new mappings can fall to places the device
> > is still doing DMA.
> >
> > The driver MUST be involved in any reclaim/move/revoke process and
> > DMABUF already has APIs for that. Managing this lifetime is one of the
> > main things it does.
> >
> > I don't like this notion we can trust one side more than the other, it
> > isn't like the exporter drivers are amazing clean things either. There
> > is a reasonable level of nannying..
> 
> This isn't just about trust, it's about lifetime and ownership. If the
> exporter owns the resource, the exporter should have all necessary
> information to invalidate the resource and give it back to the system.

Importers own their DMA mappings and are the only things that should
ever be touching them. That is the way we expect DMA APIU to be used,
it is why Rust has the DMA API wrapped with the bound driver concept.

It is an extremely abnormal lifetime to suggest that some driver
should be operating the DMA API of someone elses device.

I don't agree at all that having exporters operating the DMA API of
importer devices makes any sense from a kernel lifetime perspective.

> > Importers are expected to unmap. I think we have to consider any one
> > that doesn't to be broken. You can't fix broken with more broken
> > things like force DMA unmapping and hoping that there is an iommu,
> > then hoping no corruption happens to crash the system.
> 
> But we should allow the exporter to tell the imported to invalidate,
> wait for a response and then have the exporter free it.

We have that already.

> What the importer does in the invalidate is up to it, but the
> exporter controls the resource lifetime and any things bound to
> it. 

Once the exporter asks for it to be invalidated it gets to assume
nothing is touching it anymore.

There is no reason for it to operate the DMA API of another driver,
and doing so doesn't give more protections or a better life time
design.

> If the importer fails to invalidate the resource then that is a
> clear problem. But an exporter can at least control all the mappings
> for the resource and tear them down without leaking things.

It really can't. Without an iommu the dma unmap does nothing. If you
unmap while DMA is still running you risk random corruption from
future maps.

Choosing to unmap without synchronizing in the HW is an extreme
dangerous action, and IMHO, accepting this buggy choice should be in
side the driver that is doing it, not hidden in layers of software.

> > I just saw someone in drivers/media do the most insane thing with the
> > new DMA API, unbelievable. No matter what we build someone will find a
> > creative way to abuse it.
> >
> > We need to have a 3rd party "Switzerland" if you want to keep this
> > direction that limits the exposure of either side to the details.
> 
> If I had rust for this I'd be happier, but we don't get a
> switzerland,

Why not? This thread had several offers of some kind of dmabuf related
mapping library whatever you want to call it.

That's a fine Switzerland.

> but we should at least be speaking in terms of ownership and lifetime
> of resources and what can reasonable be defended against.

IMHO most of the problem here is the push to make unreasonable and
difficult design choices because we have to defend against other
drivers in the kernel. While somehow, against all reason, insisting
that the exporting DRM drivers should be given the most sensitive
access of everything.

> Okay maybe on that one we can give in, I do think path + offset/length
> lists might make sense for things like NVLINK/UALINK though were there
> is more arbitrary path to the resource than just what is CPU
> visible,

I think UALINK type devices you want a VRAM offset relative to the end
point. That gets converted into a fabric address through the fabric
mapping hardware.

> but maybe dma_addr_t can encapsulate that, but for some things it

No. Do not abuse dma_addr_t for things that do not come from the DMA
API, I think this has been said many times over the years. :(

> > Even the P2P permitted placement selection shouldn't be open coded in
> > drivers, this is a bit tricky to do well and none of the DRM drivers
> > get there.
> 
> Because nobody has written the code to do it?

Lack of abstractions in dmabuf to help manage all of this, IMHO.

> > FWIW it is a huge pita to make things work like this inside iommufd
> > and if it gets messed up then iommufd will explode in a bad way.
> > It is so much easier to feed through phys_addr_t since we already have
> > this infrastructure.
> 
> It's easier, but you don't respect lifetimes then.

Ridiculous. iommufd can be trusted to honor the existing invalidate
callback. Far more than we can trust a random DRM driver to operate
the iommu API correctly.

It is completely lifetime inappropriate for any other drivers to be
reaching into the iommu_domain object entirely and fully controlled by
iommufd. It breaks the encapsulation, complicates the code, and
invites creative abuses from the GPU drivers.

Do not use lifetimes as a justification for this backwards design.

Jason
