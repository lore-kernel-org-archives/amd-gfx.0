Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC02606A685
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 13:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kjJLpuPF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC84B112F95;
	Fri,  4 Dec 2026 13:56:28 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 777D5112F51
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 13:01:17 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-38699cf08dfso1113712eec.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796389277; x=1796994077; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
 b=kjJLpuPFe6GFhqXUjdipnkjveU2uH5YdLesM35tQXpS/fXB3vB8fGlZ1N2G9l+gZg1
 8XPlNQ5iA+DuPukFxl6tBe8NEP72TPe9qhek0ZEvHKU1PH7Y2jL/ja2fTdpxKw7oakhm
 pCtD+9vlBz8Hz4K3g2c+YoGng2Gp3+MHKPvzm0wQY7eOzVHOewlPIZ8iQZybN/Cm/fJU
 N77mqH+Uut2BuGO6xEayJuXoLgWJMM0qHxuT6tPWIZ9Rj+oaw58fUuN4hYxkd29y/Was
 Q1RRIq1X3shsaqSSqL3W2UJEphXeRiixtOhmHaBZIOx5DT/VoaKNaKc6MUhwtE1t4Xyq
 lJCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389277; x=1796994077;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
 b=02j4BDHbGRQho9pzmXSm5RawlCXGikMss+ykO7xHd8X1sTGzTY1sEtY/7LyGaT4jBB
 Jp8m70wjxyx05bIvK30ZpIF1NTxRjMFA9FspJ8shY9DTRt6zwHE+TmQbh3G9p2uJcE6S
 bwFJ9afPDTi1koCZ9VYIKAgFzXL4QyScAPeCML0koPgrdpSsMFvsywKxz2BwsZIh+x4v
 V9pDzSqTVV91NuwMHiKtEnsG4a/yOQsm+NQQiymzyK1o0XS812deDMHdmOk1m0ghscAi
 cmxo7SfrQSa+zOg7oGEs81Qtq9YdKYGp7nTORXaGMPqa3LL3Bw1SKygWv0qf3vIU9rQ9
 uZpw==
X-Forwarded-Encrypted: i=1;
 AL+hErGJaq/nJikVvxa81TZKtifT9tVYiUGDguO48zd4444HAZ2/VGo2YRXlnRveXCCOUxRHMFQYTZQ7@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+1MK8JkxyFzDteVk45HMES/oRSnc67JFagPAq64xI/FL8n3keY
 W9bVOCjs7dBYfjMr/H2MV06aTHFu9yKjYyrofjjaQ+kBTtb++equBzh2cbMPfUp6N3I=
X-Gm-Gg: AZFdTZf/qT5CYrHjf0TGjkXDP8X/N7croYNOIP7SB4TA7U4vPKXrVcIT9bNfHiFQSgG
 Kn57G26jegtJ64A+v8CdNYUfH3TIvj6tZECBEC2VLOICywlz+Hy8GaK+QkLkmOqVlWQ8ZBRLPjB
 SPS9xzwIxNcmplR+Bwtrym/5WucvQ8uuLhfIZrZNKy+sZXkoRivytJtQmyOLYeYMNzfNO8BSUTE
 SgOy8xenG1xZfdNKF7ev9IvE5UFwB9z7Ge9DEUuS7tkzhwb+4/kSy53Q3zlfQqqjRIDTiurUBGR
 dEbjvKjv2awTq75LluQduwYRHNMvSvBvzFhl60JmWCWN6JaY7WuXAyR/CgLECqjWkOWSlJ6s8dF
 npAfUBqt5iz3gQLKLkL0JPZDOCiijnxfqbPEHXlDHiCcKmL4YZbEAtuZ83r0hppv2BqBPjrOLI9
 87PrpaXoQJSi221XqXjI9uTjsiCHMrdbjzmlXBzB2lIioAZ0thACgzvUHkCspEqdeBpO41ltVs2
 URpFWdrdAgVQuFqhI74mlkdOU3+n+mFQ+JnzOYMbnZvo8Jpr5K2Enll93HCbobGG8vW6+XzHb2n
 rnM=
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id
 5a478bee46e88-38751e585ddmr1912937eec.0.1796389276099; 
 Fri, 04 Dec 2026 05:01:16 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521f1360sm8031675eec.20.2026.12.04.05.01.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:01:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xZSuY-00000009FUI-1gIH;
 Fri, 04 Dec 2026 09:01:14 -0400
Date: Fri, 4 Dec 2026 09:01:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
 Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Simona Vetter <simona.vetter@ffwll.ch>,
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
Message-ID: <20261204130114.GI1074888@ziepe.ca>
References: <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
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

On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:

> In the meantime we had a call with a couple of people and that
> helped quite a bit to exchange the different views.

Personally I hope we are close to a breakthrough, everyone has put in
a lot of effort to understand each position in this last few weeks, so
thanks to all for that

Waiting to hear the readout from the call..

Jason
