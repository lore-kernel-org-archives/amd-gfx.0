Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2461C606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 14:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=awqEJIkf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC705112216;
	Wed,  2 Dec 2026 14:09:59 +0000 (UTC)
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com
 [209.85.160.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8760110EA79
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 13:55:19 +0000 (UTC)
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-55b8cd4e2abso132002311cf.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 05:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796219718; x=1796824518; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
 b=awqEJIkfHlV0Ob+UIb4wAvVuzPfwc9fSrRxUFrq/CveMfKZqdvRpu3CKJwZG4y8cju
 8sKkb+QlkZgMfApYCch4sM/byeblcHRwlWoN1lnv5DSaTXLkwFbsbSULX/b8S5N55tjc
 dS/I4QUio5/eW+TX3OqZG+NEmOX1ZLNXxdyh5/vSZbUUVtc2ftGqHCuU2Y/Ozzwv6kqa
 0AmSdt9XyKTP0yg32XOTLvCc1AwYzWJGDTkOUcECwLcYCQbkFhfI4EeLcLVosbqKMZLy
 r7CX8W3q0NjNE913mK0+SE/uuPeSmu2VY3v0Zk3bsRta9nFyc5oT26qIPDDe/CDd22xy
 ZUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219718; x=1796824518;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
 b=gRt0j88FQ3w32eRBuB6nq1TrrqvoBPuLPDZsgiz4sJQph2H1UwDa9UeofEmQgDbzrg
 Rt7oVYy7B5BXF8uL7h6/PF9Q4r45/LJ0pFVm7tCB9cB8Ap+4ElPSENWzzSfx1tumsUk4
 YbsrOi3AlgYcmwbSkDYrp9gUNCdOseGQO1LiS1eMAs4Kx1zuccmP4tI12ZtRkU7ixuUI
 gPkz616IdfkWD3qhAzGQby8CY/0n0whezhC4Q2rbzUfaolgh4ERdCn64a832+QdYctS8
 3A8tSnVMnPNPpO1Jo0dIWwl1DAfVbfgXnAoRYm5SWT6UnGjPz1KxgwUb9rn1sX1ZqZ3q
 YLPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFemhh/suwEWO+jX2OK0/9STi2YLxZIPIqoQwSB6iWqovKZdzEcD8A1Cjtm9ArF1v4i/fmoXIjU@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9EruotdzQvVLQTQ/llivhGiwCtLRUueWUzj/PAqOcoPAmyoe1Z
 hIFZBZbua+fGV+xz5oyCA3TUOsJtYrKlRV2eQhNrqxqXm9dzqRw7yg6eJEhlRuGgx/U=
X-Gm-Gg: AZFdTZcJSdo32P3bpqwdQuXNnLJdcAhLr34fwf6daw8/GRNH0P7p8r5ybZNqYQWL6+6
 FBO4IQq3bNY8Dnw69J5sTV8lBx7MzWZTvNqFpzMUlIKIlJPT12DkGlrHmXngKfzExoCzc9obP3Z
 XpVHINJnbpqimH071zFbqQERV6t/vSTfw1A84mU4QtmXU1wsxxorFvY/Wv8oOPOJww+/cFaJU6E
 N+2gyg+Ro2eNqUCWQVkDc5d1WTFgL3lXiPzDa4Vsn838f18xAo6F5EHp1Y43B322+4KTYhMu0fe
 d+n6G1jM7iaZ3TufFp+iRNsutLVa6g0ccxYzbdmHH757A5XeOr6Fs8kbpXDKvlVBn7Zke7pACiV
 I4Cq6B8vfARuHZpffyssm0V9cfPIqzG1A78c1f44jMn1n5S/eNk3fWQAiHO0PPthimL9wwa6El+
 MnuG9+l72MdE20juynBAMcP3g1LndfPO8BlK1uLyGW3Apr35oraeJJ1K7VX5gPoWUFJ9AkgZCkA
 l4SIhnsiNniMPRO9KxrTsNHDlg5aoKl8TmLsIqWP7/RCMXAdcaA3bnT6zCh3FnkF8wTe5Fh4R0g
 379a
X-Received: by 2002:a05:622a:2609:b0:55a:df3b:38d4 with SMTP id
 d75a77b69052e-55d76b5b9b8mr723301701cf.75.1796219718275; 
 Wed, 02 Dec 2026 05:55:18 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d7889f8b6sm342462761cf.28.2026.12.02.05.55.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:55:17 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xYknl-00000003faS-0UWv;
 Wed, 02 Dec 2026 09:55:17 -0400
Date: Wed, 2 Dec 2026 09:55:17 -0400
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
Message-ID: <20261202135517.GF351887@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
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

On Wed, Dec 02, 2026 at 02:47:54PM +0100, Christian König wrote:
> On 12/2/26 14:28, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:
> > 
> >> So what I'm hearing is that the exporter should be unmapping as a defense
> >> against bad importers. I can definitely understand why that might be useful,
> >> especially as some kind of debug thing, but I don't think we should be basing
> >> the whole API design around the concept we can't trust importer to implement the
> >> contract correctly. Especially as that defense might not actually exist in a lot
> >> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> >> trust the importer got things right.
> > 
> > +1
> > 
> >> I also sense there might be a deeper belief that the mapping of a resource
> >> (ie. the IOVA) is something owned by the resource rather than the user of that
> >> resource. 
> > 
> > Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
> > API is owned by its bound driver. In the kernel it is *never* owned by
> > the memory object being mapped by it.
> 
> Yeah I think that pretty much nailed the disagreement.
> 
> IOMMU was invented in the first place because both HW as well as
> it's SW driver is not trustworthy.
> 
> So for system memory the IOVA should be owned by the core memory
> management and not the SW driver who wants to use it.
>
> The same is true for P2P mappings where the exporter who provides
> the backing store should handle the lifetime of the IOVA for an
> importer.
>
> Letting the importer manage the lifetime is like putting the fox in
> charge of the henhouse and IOMMU pretty much looses its purpose.

It is a valid perspective.

Obviously it is not what Linux implements, how the iommu subsystem is
designed, or how the DMA API works.

Nor do I think the difference in a monolithic kernel is as large and
important as you are making it out to be.

Jason
