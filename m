Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55AA606A330
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TOGWh+QB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C4461120F1;
	Wed,  2 Dec 2026 10:49:16 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B424810E30A
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 01:30:45 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-5495d549924so129856871cf.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 01 Dec 2026 17:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796175044; x=1796779844; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
 b=TOGWh+QBwcxNJo/Jt2i1iD3Eke3WIhsmpn1cqF2Xjki0LZjlbKBbG2fBEZGkQckIRr
 yzyN8lgUP1vRi40kdnQ7uROTqZg53dIn1ln16OJB7+lV8NIXYSCLK8gCj85r7+yxmYfg
 YSmfB7nE9/YQw9RO9bf7Eo7r9MnTDbs7rsojTOBD8QFilwSRMTwWv+FoDTBiCE86gxRx
 p34QVhiiLN+H8oFeEENECOW4NKQcwR0m5e9vLdDYsN8NZt+KvyxJudVJtLvCLCUu3+gY
 0dzuRMtoV7V582ABrUOVeM/8Yp7WjaJ9teB8mb1WEBLuhM3R7SQWq8Xp3NK9o8hPg0BS
 /EkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796175044; x=1796779844;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
 b=OZm7QpHhyGMZuo9s/9RLk8Gx5B64dgjUuy/90N9VNE4vyqhQ93WDfwN+yfLdVeoc0S
 041GnCeFY93W8aeq3CEHHqtBvq1VEtsI5DuYzaomOuSCkXXMsGG9haXU5NwMfBmPZJPN
 Cwqqcby5RExDN5cuFo7o3Es/QYCQzvsFD0T5nYAODzzmwi/2iyrfQPCrge7dE/ADb32V
 sBFw5m2NEnGYGaZQ1IIZoHkFv1OuhkjwxK6FalUrdh82aHvpjGQzXDxzVdJK7mh7wny3
 ZvkVnQXHW28/LFsfc2soMDR2wpEx1+3rHDy2dIE0u+9EJ6/F4AaNj4v3rmbu70y6dez8
 zIxA==
X-Forwarded-Encrypted: i=1;
 AL+hErFa68N/w6bfGc16CXMcHp8Czrzf2mwGHxElnRmhT7Bj+JNeNOVEt7e+5xKsQcF5G3g8cugc74QD@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8uF86JzMmd7SXmUS7pPiiIuyVC2yDvrOwp12kCukKnY/Rrm4mY
 IUpGxOv4E5A2zmsnGFcIRBF1oawFo/k8rdq3wBWsv1pyHJPJrxfkKdKImCFRv/tnTkg=
X-Gm-Gg: AZFdTZdQSLUS+Lsd+dfeCQF9SsKoKam2+Dt0lsgEYdR057gUeBJv9Lv1AfdJJ8Kq+gq
 15YK77PsXpxfMwp/wAfZ40T8U1YYM98IXqGd+S4HAEdvTCYen8Zx7auhSCwExUncjIfP+0cSiZ0
 /1kIWX4QYBVo4QPKVJih3zlza1rVP/1+Di9YhEPAPSw5gUShn3AphMl9kGrnqbsls6C5zqBeqii
 a90dmAFJ3Hrva7jqS8ZJ+EcptyAj0nSysu8p3U4mEZH/iYRMM8UWpleTniExlYEUg4x2u99rR4F
 VMNd+85bjpXZRIAKuKm5oj5cMsABBxi/tkMrwty2zoBjq4FoNr1ii1dhEND3sT8NcfUDt+yI0kj
 4UvdIRINM0ixEWUqUmHn6TUMzLtu2BzWwKMa3wLvIhSMQzRAJzabvOWL6U3ZuJSuO6ieRdGTahI
 Ypa9fqc5qAn1fMVNHjkhKHJ8z4NiqUi6fQcmJ7V158XMfHpiipSOX6TQgZlgqz7juaFiHAQBpiN
 LKt7dMH/LjcWZ5qTf92CqXTDj4efcPelvCn5Rt8fkQ/9py/kt2Pwtr+Sd7Xli1gX0X/tVLF6sKm
 jfEI/7f6gH+gh5VRvY7M4t38RQ==
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id
 d75a77b69052e-55dbd821b79mr299151141cf.77.1796175044341; 
 Tue, 01 Dec 2026 17:30:44 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9217efd0637sm181779596d6.42.2026.12.01.17.30.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 17:30:43 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xYZBD-00000002Dzt-0J13;
 Tue, 01 Dec 2026 21:30:43 -0400
Date: Tue, 1 Dec 2026 21:30:43 -0400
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
Message-ID: <20261202013043.GC351887@ziepe.ca>
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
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

On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:

> I think this is clearly where the divide is. I'm with Christian here,
> the exporter allocate the resource, then it owns the lifetime of the
> resource. In order for it to have complete ownership of the lifetime
> of the resource it needs the ability to remove the resource from other
> users (i.e. importers). If the exporter wasn't to free some pages, it
> should have all the information necessary to do so but traversing a
> list of places the object has been imported and a method to forcible
> unlink it from that side.

If you change iommu mappings without telling the driver you will
create data corruption as new mappings can fall to places the device
is still doing DMA.

The driver MUST be involved in any reclaim/move/revoke process and
DMABUF already has APIs for that. Managing this lifetime is one of the
main things it does.

I don't like this notion we can trust one side more than the other, it
isn't like the exporter drivers are amazing clean things either. There
is a reasonable level of nannying..

Importers are expected to unmap. I think we have to consider any one
that doesn't to be broken. You can't fix broken with more broken
things like force DMA unmapping and hoping that there is an iommu,
then hoping no corruption happens to crash the system.

> This directly conflicts with Jason's idea that I'm not giving
> exporters the importers iommu_domain. I think we have to break this
> deadlock to move forward.

I just saw someone in drivers/media do the most insane thing with the
new DMA API, unbelievable. No matter what we build someone will find a
creative way to abuse it.

We need to have a 3rd party "Switzerland" if you want to keep this
direction that limits the exposure of either side to the details.

> I think I'm still with Christian though. I think you need to export a
> "dma-buf" with a list of supported both platform and device specific
> types that it can be imported into.

This was the entire idea behind the mapping type series, it came out
of Intel asking for support for ualink.
 
> for dma-buf the import meta-data is the struct device, the output
> meta-data is a mapped sg for  that device.
> for PCI P2P, import meta-data might be just the PCI address of the
> importer, snooping, atomic access?, maybe we validate it can be
> reached, but then we return PCI BAR + offset/length lists.

No, the output is always a dma_addr_t, the dma api natively supports
P2P. You have to decorate it in a special flow to make it work.

Also nothing uses PCI BAR + offset/length. If you want to make that
you can in your own "Switzerland" <shrug> but it is an unnatural
interface in practice.

Even the P2P permitted placement selection shouldn't be open coded in
drivers, this is a bit tricky to do well and none of the DRM drivers
get there.

> for iommufd, import meta-data is the iommu_domain, the exporter maps,
> and hands back the correct table of addresses

FWIW it is a huge pita to make things work like this inside iommufd
and if it gets messed up then iommufd will explode in a bad way.
It is so much easier to feed through phys_addr_t since we already have
this infrastructure.

But if that end up being the only thing that we disagree on then fine,
but no giving it directly to any DRM drivers.

Jason
