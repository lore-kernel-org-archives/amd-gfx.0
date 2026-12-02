Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AD9606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 14:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=h4osfH4q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8078112217;
	Wed,  2 Dec 2026 14:10:00 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF0FE1121DF
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 13:28:12 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-55d30c054dfso124768911cf.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 05:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796218091; x=1796822891; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
 b=h4osfH4qQb4R9xnfGeIEDsD4xX5iWU4MaBPNIHLFYkF05K3YSJCHFm9uy/6GQD5C8v
 jykCOMwzSW8bZYzitEaqQ85czyCZCQR+k/7YJocP5OSw4zFkEJOEBeYgn9KtfPI4MiNd
 aFDLPoTi0hSl5e28PUTAgqVP7ExY/C2oDYhRVh/5cIRvY6rZp6WNLqKDZC57ZbForptF
 T+NNNzVP1w5FTaIb9A/JYJm0tMFZdYlURKtxt+uCy+nG02X0Zv80aeeaf5gBLf/I1lJr
 ou4VG+WApeNT+eAxfSSDTRcKpo6uw2R3u5q2c7b1KZtsWSSDg4RzoVgXSljxZ4GtG9o2
 dhYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218091; x=1796822891;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
 b=NrjJMEwMNLQ/yXK7co/vejdgvrXouW0jupfzqf+9LM3hWG9zsucTLzLSLD9RZsVqoN
 XBasBWv3+gf3CrAxG8dCvzpi+/f3m+6xTPfNp8fcnirhtvKs1F9SBazSEUxM26IFCsia
 Mru5Yiczhj31cVqh1GeNWLw+D6B4EkGxtDBttwBPvu9+YEu0hZ9T6m0YG3/UOFqOLt6p
 xP/d5Il9zq8B93CfVDt76HQhH4NC2hszeJpSUl97jQ3rrbDjNUz6aBLEWaRFaFwV0Dyz
 mmwb3ZdZs7gorYzgvcJFbTW7OkDyN7A9Ok0JI5cg7nGXGWWwu4z3MH/XfdM68NTalyIb
 dlzA==
X-Forwarded-Encrypted: i=1;
 AL+hErEUhiJVrUD9lPwqXtHadIM7Xf1UPsVL3glTivJYwZ1ARhhqV51wn/UIbE7aSC5hAo9olpmT4uMf@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+7O519zDus+ebeGk6HU3WLRUz9BIe17h9kMWj5X7t5zscKic/O
 VMWs4+4qDvrd+n/G7clB+6jMnhJ/yx9RTWkL5M9vgd85xUrMHyLkSy0xklillFbbr5Q=
X-Gm-Gg: AZFdTZdK9ty6o1qVM08uAjO4AvWOvkNl+QdtptvdXgflHG50a7eUS+Y069YOGPa8ajH
 Cg4mMLfrnEADubJHQz7Ve86SErTGy0ZCP4fGk77CBKMFleGPCSEtE/G6vG+BwqOUyMHdmQHGqgb
 J6JBssKEmCG150rV/H86XJiDaQo2M7vtvEg/IaSq+Rfjh5tCwBoMoR2VJHmEJdBhBWopYJn11Sa
 RY2eufyuqS/xvYAXq5idJRsFJjnhZnJ17h8Ei7zli9hO+Znvjdb5UoEWJJQLSotiQRUL3jAJlJo
 Lf6LB2TQjXzo3zeUxvSM28MvRC6bymgIUI4COE4TzDHmcXJAugdnxlSgswBdbUzjb/PIWGvCTO/
 qv4OWySiNRcoapmnumeeGV4EshIt1kr45bMz0vLLme70hVUrS2I0a8uGjSTEJfHCdCp2LQIqVPq
 9GFfzG/cNFHd/d6fZpHCEiZ3F0HVmTGINC9BSa0EdWcmuL8WNO4LHKjsLw9pTra/0d8ToXWMYmd
 +MHdWKHudQL4ZCuMdmyh6+nrbYny++Ukpm8KecLNsK6puuq2SnwoGGafmQmYNBUkOUvDIGcYtha
 HbUN
X-Received: by 2002:a05:622a:8413:20b0:55d:8490:b561 with SMTP id
 d75a77b69052e-55d8490bbb8mr532300271cf.62.1796218091635; 
 Wed, 02 Dec 2026 05:28:11 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55da87b3ba8sm237111041cf.1.2026.12.02.05.28.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:28:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xYkNW-00000003bp0-0chd;
 Wed, 02 Dec 2026 09:28:10 -0400
Date: Wed, 2 Dec 2026 09:28:10 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alistair Popple <apopple@nvidia.com>
Cc: Dave Airlie <airlied@gmail.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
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
Message-ID: <20261202132810.GE351887@ziepe.ca>
References: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>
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

On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:

> So what I'm hearing is that the exporter should be unmapping as a defense
> against bad importers. I can definitely understand why that might be useful,
> especially as some kind of debug thing, but I don't think we should be basing
> the whole API design around the concept we can't trust importer to implement the
> contract correctly. Especially as that defense might not actually exist in a lot
> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> trust the importer got things right.

+1

> I also sense there might be a deeper belief that the mapping of a resource
> (ie. the IOVA) is something owned by the resource rather than the user of that
> resource. 

Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
API is owned by its bound driver. In the kernel it is *never* owned by
the memory object being mapped by it.

Jason
