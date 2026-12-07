Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515D5606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JmoshpyR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5880110FA72;
	Tue,  8 Dec 2026 13:54:03 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010004.outbound.protection.outlook.com [52.101.46.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B39F210E850;
 Mon,  7 Dec 2026 11:15:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WK0/RuQY7Tys2nQEl71KoqeRw3YlS6wAgqz2Adt1pqNKgogYWzHD0LLNOUVjTraygQfeqimgH/jk5cbKk5jGv5Vb4NHgGNete/sI4pQujjQCnn55+vdNQcK5tRqXWPHPOCb/Og9bqtJTRp/C4XlCOFg4tatkJbU+EiMa/M4TW+S5OQLrkvZ6Yu2ANZqDJWkH0qHor2VVdA3sHAbOKUVS2PIJCplokECeoxOaMCI+7u5dgEhezETSiUSUTifi2sc8az7+qUYlXb2xHvWRIevq66y7Isc8Q8JMOq7v40H2GtSBqzck4bK5QYcRRv3eddG0EqT8W6fLb+Oyyi/OZ9PwcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v7Z5CcV7+nVfxFjrdN00m7O7MKBahWZi6McXvRuVMOk=;
 b=mkkbHpjCx3midh/C2RpgaGze1+jWdJTWIvq8xFjeQ25fiicTHxcfC6Kwn1JI0/ix0SB+nnRP5qrV5G0GsGiTgaAYqL25Dd1pTllVPqmwUcCrQjL3uyZZrfmujSDrRI/URXDI03wU+ZitdSKGENnsoEJKoTv2zajWdJFJ0tWDK3D6CoKANQBfzbvvBD/2PQttLsU8pnE55XUfRCYHaZpeNQGgL8YnZdBWAyMcvPaJUu5neFY7BB/dLmxggU0BqFIVU1ECcqx6ePLSeK5j6Yq2zNbcu2AtIAIxPNOlcIt0hjNonwIBZsErZKYzdrDFPH6PMi1q2JbleAaS3MFYvkDfpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v7Z5CcV7+nVfxFjrdN00m7O7MKBahWZi6McXvRuVMOk=;
 b=JmoshpyRMhkai6J8U8aVg00LPTIeGWUqkIJbB12QTrzTJSOK5mOYHGvLFFqvR2/mIzPtXEIn1uqlekypHZp8J9LJsCQ8JgCKHAxAODUfKmJHjWAijk8bfs5cp8BT/b0SRFAgQZwpAbE1LinDG7jSNr5iOEkQsHfdW0NZpxhr1jqFTaAqzl7KbhxNbyeJvgGNJ4/Yx9el9+mH9fCpQzvBmKM5i9D6Ea0Em12mOCILktzpiauTd0BqzmSt1pgdNyMU0qjnbSwmi3ehAy+hd2X68UfgyonW/+FoDtSfGIQv/VkPy7eFiFA88iFDV4OPfKrQ3EmLYtXgCiahf47wBsctig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS2PR12MB425616.namprd12.prod.outlook.com
 (2603:10b6:8:401::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:15:39 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:15:39 +0000
Date: Mon, 7 Dec 2026 22:15:33 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, Dave Airlie <airlied@gmail.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Dongwon Kim <dongwon.kim@intel.com>, 
 Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, 
 amd-gfx@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, 
 linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
 Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, 
 linux-nvme@lists.infradead.org, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
 Alexey Kardashevskiy <aik@amd.com>, 
 zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com,
 chaitanyak@nvidia.com, 
 Leon Romanovsky <leon@kernel.org>, dkrummrich@nvidia.com
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <axaQtmrJfVrVCQsJ@nvdebian.thelocal>
References: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
 <20261204130114.GI1074888@ziepe.ca>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204130114.GI1074888@ziepe.ca>
X-ClientProxiedBy: SY5P282CA0053.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:20a::12) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DS2PR12MB425616:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cff45cd-38f7-428d-0672-08df54536cf6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|366016|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261102130727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021135927099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: Vm418dVlB4ea0kRjN7CinSTx/CfEB/iLwz89HMcKbiHIaIKXQQQq/CkdGnHij3MHlAOlDAak/U5UEANzSOMpoG39Omu86LwPPgCGAOgv7+XFpWNUhXPyVSovWOaFZRmpVcoC9+55oq9oDuIRzloJKgTU99XtTCy5BqPQpo4zLjC/9wrgFXhnfRnyWNRAsQElFEg4TP4dxc/wJGXyCC7fi8QT9gPO8DYPdCR93Jn9zDSh6PfvlOGTHFRYlmBIVYlwcCNn+8AqvNeq56nyQpqcLP0YtfBYYe4n1NCMYtwz5JJTiprtbHWBYBE+cbRUqjD9ZZZKTL6NOFJ9q6Xd94BXKVDjH1XmNsuRw4r1FGyCc5IXIEMeefHw+/KFMntMp7Vp0REeJ3F1oNHLw6nVGHZRTcw5ZeGFdCSt8xAae3Yl5fSB4Qb6+hU9+amtxHhRY0kXrY1XKbayUysUQloS27YmSPa+rceyLRj8bzh78J8Hbo5I8baHcN47BnzHMEuOMV6QOfozpE6ao3dVdrN3WtvT2vNpRtkQo5PEzGbN+hXDNzkW25HowyGJ5le6BbnqX77Z0EgOrw0KlOWKnouRlj6EO4qU/zTl/93cwQsfjiaIZGny9ffrq5ZKvMwRZ5MRsU8f/mkZGUqSxbZjhCHBCFfl4WMT84DOMWhmxfts8xwKULc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261102130727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021135927099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?VfBNB8guDUlASduvoEDr7aIooYiPRZxmuSBlnVlzhzULUV4rBMqOo/zlNA?=
 =?iso-8859-1?Q?x+Cx1KXvGuPYFYIenRhdJvHoZ51SZNgKszRULTphpHcEIXZc33KkecZ2J6?=
 =?iso-8859-1?Q?HdLPalrabIvYhmr67rouqM7vjVDmlCo1cFITB7OpCYFvoabvxUJ+H/4oI8?=
 =?iso-8859-1?Q?kEC5ibTaia+W9aQlzqN8PWQ9aURqK8P/qt6OM+H8vqUgrzcheQttwCIAP1?=
 =?iso-8859-1?Q?KPu3fbrtDXYfuXWteKv/nRgRbiEmME5uLHlJR+0bZRxYa/Yx0gYpYxZA7Y?=
 =?iso-8859-1?Q?1ZTc8rwAuNSPdJAKMtuHD08c9I1x0Jclf7Yy1Pgog0XV9T3setKZIQg9xs?=
 =?iso-8859-1?Q?GyBLLYB3MfQHRfXgrxKJHi7dKaMasnnUBfrbNgW0Z3E0m4QnZyt1RcsRKB?=
 =?iso-8859-1?Q?m3E9AwAwWX1rczMNzd5YlkVsTPZ6tuu0iUDHTNCOruTHqnkoCD0cDrCA5B?=
 =?iso-8859-1?Q?gIXGIPsNtgfegaXuzR3BseCWuLR3GJWK5JjuSFCuFLeHRgjifNz76daX6e?=
 =?iso-8859-1?Q?M3xfs1cX4AMPpS1d5UbHCj63FSA7D1P5rJLe6rGmE50+A57RQ1b0jsUe5R?=
 =?iso-8859-1?Q?kn/KTywc/4+GKyxRcvOMWZQLTdczvMmlIuMipgOecSp654ihAy+ASBo0iU?=
 =?iso-8859-1?Q?JjmCpHUfNfmk7QQ3s8ooj8LDeJDkpbGYkK8HH/zhMTpdSew2Oyg05R9dwj?=
 =?iso-8859-1?Q?k5Pzm5cOSgTFqj8hNRHdamI3XDdVWglcS23JyTc4tzctwztCOaNvtDFdcT?=
 =?iso-8859-1?Q?vavT0lCnuCTXoldSQqgM1mvdRAoMND1fLpYZyoqqfCgWkcaxq2qy68Z5mu?=
 =?iso-8859-1?Q?uh/qMUt4aLAORWayPipg6boqiIhxMdZjDPm7pt5VRcoU8SwSOsqNxPtpjF?=
 =?iso-8859-1?Q?5jMO/btDUrO8kE1kEpJZXhp+0TRUEiSa0xo1kgdsjop9regWcOxXFky2Jj?=
 =?iso-8859-1?Q?BEKoY2NY76Prv9avwGFBo5Wxkowuod8QihQFzYe233DOg6jiaLA95SuCDs?=
 =?iso-8859-1?Q?KsQG9GOePixVht6flBv0ms/74IH8GlealISQSeYLm1ARz5wdWTUy7yYb5Z?=
 =?iso-8859-1?Q?7YrAufuXUR1QpYDejt8D26H6VI0wWc5pRo7iGGycrPlKMaxtXtTDKtuMIQ?=
 =?iso-8859-1?Q?KYmLHfD8gQ8RVBaGi/eDL9ol2t6+PFHUzdwQE0OHGLNtQEZoB7Gn66dbXf?=
 =?iso-8859-1?Q?DO+/H/Dt4+P8om6lKgwAFirsn8JkPyR5pVE/ZV+kYf73JzJVbmFmfP3e0b?=
 =?iso-8859-1?Q?DkZajGwjW1tb84PLcZ8Ga2D/OzQipoozHN542fKK7xPZUFBECqV10YEwlY?=
 =?iso-8859-1?Q?PqjLxXIfwEz4fW4QIA9nEpajI85rjgQeLzweIM7Q4gAJY7KO+eRipejpqD?=
 =?iso-8859-1?Q?CPBPM/E8TE3aFaSV1++qlxfHDga7LEZWsSzz39cnT6LmRNZODL12O0A2DV?=
 =?iso-8859-1?Q?ExQkNEEIygCEyXR4isIiiXql/DN+ubrcTV5lpYb2E+3n0hZOT+biLqSUXF?=
 =?iso-8859-1?Q?CXf0DtsiPkwCX7VNWgpeon7BhdttiCTUtxkLeSn9NHLSK/CPl6WCMjijlv?=
 =?iso-8859-1?Q?9cr3aHK+yov2F1+BFdepL8D+efosdFoSnVgYXqko6gQpCOvSGUWIjlbl+g?=
 =?iso-8859-1?Q?DdDZ0bQt1U2aQw1O4pkbEPBYlePQUqTb2HYwDwoCIoJBXD/FdGGnF+B0xn?=
 =?iso-8859-1?Q?tK3SDqW2MC38tY4kCKm8vzv0+ou3yxYNNUIgoCovBhZHszAVZSUaVxFtUw?=
 =?iso-8859-1?Q?AMYDWCxidLZo8SfkmtRv28TOvk8subeCymrDZg/DueF0gtXq5TQoscAGUL?=
 =?iso-8859-1?Q?AQ2Y11B0Yg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cff45cd-38f7-428d-0672-08df54536cf6
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:15:39.8113 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ro3Ep1kudDo9vzoNzE/5ntN8oBidatHoHg/nH02yEIXwZ0/X1tPe6xeUC96XhELCReyCfc2hYoEWzeZK40ZL7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB425616
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:54:02 +0000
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-05 at 00:01 +1100, Jason Gunthorpe <jgg@ziepe.ca> wrote...
> On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:
> 
> > In the meantime we had a call with a couple of people and that
> > helped quite a bit to exchange the different views.
> 
> Personally I hope we are close to a breakthrough, everyone has put in
> a lot of effort to understand each position in this last few weeks, so
> thanks to all for that

Appreciate the effort from everyone over the last few weeks. I think we figured
out a path forward. In the end I think most of the issues revolved around code
organisation and what bit of the stack does what.

Specifically Dave and Christian wanted to avoid any middle layers as this has
been problematic for DRM previously. So this will require helper libraries to
be called by exporters to decode an opaque importer context/type and map it.
Exporters will need to be updated to support each specific type, but this was
largely seen as a feature.

Things like physical addresses and IOMMU domains will be isolated from
importers/exporters by way of the helper libraries.

In terms of where the helpers live this wasn't fully settled, although Christian
indicated he'd be willing to consider putting them in drivers/dma-buf so long as the
appropriate experts for each type were listed in MAINTAINERS.

> Waiting to hear the readout from the call..

Hopefully I captured everything accurately, but Dave/Christian if I didn't or if
I missed something please don't hesitate to add corrections. The next steps are
for me to post a new revision of the series that implements what was discussed.

Thanks.

 - Alistair

> Jason
