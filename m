Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9B5606A680
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 13:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=K6oT8i6d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C5A3112F93;
	Fri,  4 Dec 2026 13:56:28 +0000 (UTC)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38825112F4F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 13:00:11 +0000 (UTC)
Received: by mail-dl1-f43.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so981172c88.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 05:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796389210; x=1796994010; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
 b=K6oT8i6dOhoHG/hZAQkIF06S4tEYzzKUKXXEOfgjguo43D4izs58YV59PZIFYUTmht
 5b/wXCIWoprIEn6sAWoU+CrC/lDAQs8tAYJG2S6y2tcO7+1lv9MDZg4Cl6OkLfmwTNSs
 1wS/k9xR/PhWkphjxSJjhkwkGaPfmui+tK7hG2GlueSxS+QLI+IuLLyml79krOSMw96f
 jmrq4E9xmdyMXtI4scU5IjDJA5tNNTREpO2Kb6QiJmlxQeaWpiYsJmCe3fYC17+dud4Q
 T1FWf2KsdK5ODB+5OM1MWBjuwUyviu1o9hA9RAi7OhppIuG3h+sjXEhXxYcCRGY6MTcK
 W1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389210; x=1796994010;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
 b=NpLX+3S485zeU927/E8Kg3McKQCFRipJ7Kph+AdO9c106KE6nETYOKYohaDSs0e6D6
 kXmxlA9kTvjGgJ1jiMzOXICHQLWEPK4LB7/6Y7uWl2QUWschNrRL+avIGz4MbxuJG6Va
 o5/4S32G5wVh2VceK5CcnZscf2Cayk6hZ252buorvSbO/MVyhJLQS7e3cRk2dp8vqjnM
 VRNqnqRVI0/BVkK/4qOEMt+wg3CVJ2YR4mClHr8YQkCHGLGh7j/I5rtJbj/ZsKxUj2hb
 VHcErqeiJYT2ZA89Fij6fycBe0qsrWA6GDSOgRTH/6mYHQJut8NFuEfblui3n8ZGQ2zB
 i3ew==
X-Forwarded-Encrypted: i=1;
 AL+hErGp1a5Q1s1OZnBRf4qFeZ1v+OmBbf+oasQt63LFvvXPJ89EBOzVttAMqeSfWlg3AncgeChcVPmp@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Sp8N8eZcn5BIYkeCboKvL7eZU9mck6umZPHc/tmkqLhYRDfGT
 uI/ZEjAcnasVsZGwhjPK+drKaBoZRHnJMKklH0+s6T6eDzoeBJ1+zGFZ0ku+AbuVSKA=
X-Gm-Gg: AZFdTZefDWrMduKwhPc2yy+KOk3nLUBjrkV5dWco2Ee64CNIZU+NkA63lbfOeT469ud
 AjhjJgdaAp0cx59sIitb2cwXRa2F4r1S6n7aUGrBg05kgHXQxq+uF1e4XLvEhGhdQeoXjerGxtc
 9RP7QOmV6POZB76SlyTHLgJyCLRIdUoUotlOBCGw2qcAloBB9fOcCLopQLe6YtZ0V4qPhrsVXFo
 1+Eio+u52jPSw+wMu/BtZrDS5y5jbQzsBz4MbnsakXIlkgI2UJ5npIWgqDCdrcoxr0MM5pNXDC7
 SeaRmZZ0TXaENgESojko2pm9U7eoG4hhkMzGzXwCVNghs/Dn5FEL9Re2ssVURKo+fyb3ac4sybb
 nRer9Ww+vuEtQfX6fKBbLcOjn46r2PAO5DJOD5kBbgW+xMADbsTG2x9YQ7xXPecVKqUsLn+r0u+
 ems0YVyNqhSrDPOnZKdz8nQsBG7xFrgFdkMB20CgUiQpG48zujpQaVW89Ib72tPbDngFnasH0EX
 BJSLu8kRaOANcgLQFH9VIsgtSpbg0LI+1YBIzTOpOhRdRm7VddnOvR+XeUz0/fwaAVCQd9xoMyw
 TQk=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id
 a92af1059eb24-1b5d705e2d9mr1965389c88.5.1796389209725; 
 Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bcc82sm9263297eec.14.2026.12.04.05.00.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xZStU-00000009FGT-0Sit;
 Fri, 04 Dec 2026 09:00:08 -0400
Date: Fri, 4 Dec 2026 09:00:08 -0400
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
Message-ID: <20261204130008.GH1074888@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
 <axEBLdsRSxIauygL@nvdebian.thelocal>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axEBLdsRSxIauygL@nvdebian.thelocal>
X-Mailman-Approved-At: Fri, 04 Dec 2026 13:56:23 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:33:54PM +1100, Alistair Popple wrote:
> > I can see this working for the common cross-device ones, but I'm not
> > really sure what to do about transport specific things like ualink or
> > protected VRAM. Since who would write/control the swiss piece of the
> > library in those cases?
> 
> That might come back to what Christian was suggesting earlier - separate those
> cases out and for them dma-buf for ualink/nvlink/XGMI is really just a way to
> hand some opaque data back to the importer.

They probably have to provide their own swiss library for their own
protocols.

A library for phys_addr_t, a library for ualink, etc.

They have different opaque types and there is clarity when they are
being used.

Jason
