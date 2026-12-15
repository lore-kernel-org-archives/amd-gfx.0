Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D363606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l2qzIS1U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE1E110FF50;
	Tue, 15 Dec 2026 14:41:06 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010054.outbound.protection.outlook.com [52.101.85.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8189B10FD88;
 Tue, 15 Dec 2026 10:52:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LyJo4xQcSWBZUMd9sl5WRysbEKdB8OZBYy1cOJ5KmYJ5MEY9N1YtRS8ak6Kgb0CM/61KTBGIAqRtApEszYgQUB6PvanVw9njlz7C4C3XzGYMAjLcJjs91AOxj6g+ttB/jnXLk6YD3tbhY51eJTfa+qNDO5pT/cmVbKcLlciDIzlKC3GgG6QJsog5BioSvzwyV4pSNP5tWpU+kkPIrmpMWi99MrHVsWQLkfwKL8f2So9TJcUJ3C39CzYqE9MMFXgNKw0gQI/ma2JtdmsFQ9oUsYr3HPJXP2prIKdRdZP2V0WE8XYrFeV7O2LQCJIjdVrIzEoHMHHO4WJR2tnup6q4AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UK6I4QAbrQC1VBQuvaIr3xbzgoH06C3IsKUD+eNtblg=;
 b=Jbf4t6jiU0lnZ0kpYsSzqkh1FopekYFd5K591eCtZZ62MxRZZ/g69qzMYT6P0pdDEbw5oTMgI7mWqFeFQDWkGru2ie2Y/IRiAo/Zbsp+pH1d7iYG9sGypY6yL0ls3r3Hm2WV3DfqFhPkuM37giWR5COy5Gn+KB6NfczHL8AQuRXm6M8KzSJ0pUU1Fo8ktEpfotD2XZsIa05GmB7xLeBPjw1JMKH2yvHFz7rGMZurUCtn5UNhs0ko8iMoBNdiav9FUjTQgqyXxNF99XhsE7IpZ30/mF+n6vozdv0IqGM1RihS3x2Co8rBFvXSWeOFClUVzBgOY0bzGzkB2Swxe1rvmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UK6I4QAbrQC1VBQuvaIr3xbzgoH06C3IsKUD+eNtblg=;
 b=l2qzIS1UAcyrHa/7LbXj79g6rksz8Ofd4Kws5TIEM/VIY9LYU3Po3q0WHKLUQ8t87DXfBU4b+aMRI8PFKN/bXf8NOQGqMo+IUdH6XIVrrcdshra/c1PVaZu4WceoUfbu+NixeiD0TsdYTrvTdyXFY0u2b9CpSIVnJbFUubE6IziOT5aHhoA4U+I1rnXJdyFBmgSUSv+OIO5tJUYBRGwH/KhOqCCkpRmH2kAyJl0KKNe5e0g07GU4KAWKIAtQzL2SXzLcF5GlgdRNRXW8oJN17eDVam6MVM39eJZtLoS7HYm7bNO70cIgKmk5vHyMfl+bGD5fvPA7gDHsfi93kcq0HQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by SJ0PR12MB6735.namprd12.prod.outlook.com
 (2603:10b6:a03:479::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:52:50 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:52:50 +0000
Date: Tue, 15 Dec 2026 21:52:44 +1100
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
Message-ID: <ayEbLxWQcij4iFzS@nvdebian.thelocal>
References: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
 <20261204130114.GI1074888@ziepe.ca>
 <axaQtmrJfVrVCQsJ@nvdebian.thelocal>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axaQtmrJfVrVCQsJ@nvdebian.thelocal>
X-ClientProxiedBy: SY5P300CA0050.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:1fe::9) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|SJ0PR12MB6735:EE_
X-MS-Office365-Filtering-Correlation-Id: cbf9de5f-82c8-41d7-1b43-08df5a998fbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261009223027099003|261021135927099003|261021121427099003|261102130727099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 7OmJD5aKzCiROMh8ZsNHYOc8O/UlSYI4YNXspSLXrU0k/9N+JCDwBqtXqvJ0ESYNZGc78GBpyoUQUcNilf9Fthz61eygvXtgzsdtY/v6rWGP/5h/EuiDdxpd1ISZ1mKbcsXtcelszgWqTVLWSVMYA+S8H3p6q5nsJairmS6RESrzoXdFpyoKrwAcm8x4JQplNZ/DkUhj9TOqXtLJQhs1a7zQi53uUU0jkf/rc5SnPKTxDmcUOLb7mGnAyloUvsCEKQAXJEXOIG6907bNsOym/uAdmROlNOIKaJa5bgYtd7pCHkl6eWXGa6Wcj1ZjpvchAXS48SDw0zHodDROuEQng4L+AkMipXlYxjSnEABX5F27Dz6zCUGlP/LlBzU3pqi0RXuy6Q+b7bcxPgDpM0iDU2qfVlapDs60K50uKhDBPQrK+e0Teo499MMH7/PGxcROjfr+ISaC42TxgfX/RZF1gb32fsrQpC0OGb0RnetdsHjMLyPLRdD6m1Vt5uRvu+pEeGYzbZ4AHPAe3eT8uV/omWhd4Jsl25t/5HrXsVC8unnZb91i6RWsII8ajV4iMAIrtVHhhPzVTv391dmlZSE5j/w2Vwj3CbYG6j31ee4RDknXOhBJt71GUtnZC8c6ArE9svgCPnaUHOMzMLDkJMXuPy6Bjqj721n/R80X8u5mwaI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021135927099003)(261021121427099003)(261102130727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?+jYM4s78VefKAuXRKEPryb0JRg8dzbNdpiEvL6c3+H10PQyM9hg1W4hUXt?=
 =?iso-8859-1?Q?oO/nTiDSHSeaG3S0gDvZlVEQZesbiDS8lvokk5pOaMY21RaZOqZ2tIiZ+t?=
 =?iso-8859-1?Q?XLj9528JubaI6MsK6gzyWQC1P8TxYuzyZ86LLSlWgMzNTWZ1YsiKYuU1e5?=
 =?iso-8859-1?Q?AyL1cW0iL2r76vtxKi1ge/tgD9WxGX0+aawRJ9qXC/x8ztxvk+eOYrqh81?=
 =?iso-8859-1?Q?wl6MOixM0eA/QFwbul5s2rJdkSHY/T6alAiDTS8LF2DrZa/tEH3AFlvXnW?=
 =?iso-8859-1?Q?rl8VI2ChpbP8MMH5TqUmghOdRTti9oE2g0HvBgsuHMZcf/pJzceijWS++4?=
 =?iso-8859-1?Q?/B0HKuiMBI7Y1OfgFe7cQFniKjZ8UV7ipy8vy3EPdZ1S7kOQ7D3f+F3p2z?=
 =?iso-8859-1?Q?Q9+iS/lukBzjD1sD8mysNno5oQSm1hcP3yP0zYlPA0bzWpnFFefbeRJ5zd?=
 =?iso-8859-1?Q?9C6MSLJRdBeJYLftOCopwAgUMpizu0SmQOGJJTAFLsTfOFhjAIaxypHeZi?=
 =?iso-8859-1?Q?PgRD5BRS5xEup4ICgXALip6aEoqK+HEV2ibD0hMAeZtbm0LqsVvmVpfUSl?=
 =?iso-8859-1?Q?a34yI3+N4Y/dztaWfFnN3Y5oBDbP8dGAXvJ7Qe8F73JBwf8tk4hPHoiuqy?=
 =?iso-8859-1?Q?v8Wt9WmASbz13i2Ul0VuDp2skGqqHKWBG38hIU8ChKR0mTGeemQBQDDqSb?=
 =?iso-8859-1?Q?jwtGIryNzo3e0viGyJeXxpMchbnnPKONL/qmI36KyzOT8B9CUNWc35G28E?=
 =?iso-8859-1?Q?b6DQcFKIX8aqiiJ2FCnyepNB8Kj9eWlRO+TN1WywfhcFhEiRcHQRsWWHv8?=
 =?iso-8859-1?Q?OyGZZtSl+N8xsbyANAy20uS63TKJj2UuqJK+7JcpN1uNxQ590/wnSxCJTd?=
 =?iso-8859-1?Q?97Kfx/HobQkEcaKzOGN7GuPzbNwbANgCSZyU9DAe5ZEyZIFQrgLhC+hC1/?=
 =?iso-8859-1?Q?RdwZXBdyJQ4orMCPiel0xVxjXAjEX/L90lSAIAGMg7PnN0rl+4m79cusw/?=
 =?iso-8859-1?Q?a9oRVzMc3KFOODdd/yNOWSBwQOM9jOd2VVXUFw0v5tbeois63m3JlZW2oj?=
 =?iso-8859-1?Q?gpcuB/uQ2HgyTn0zJxFKjQV/iuRtv8o/8kVIN/WPIPCjPR2ZPW4FxRjIKu?=
 =?iso-8859-1?Q?EEabQ0oy2PGTT/N07RjL2kvoas/NsMR6oYbt28eIIT+EzKUF842F5ifZXt?=
 =?iso-8859-1?Q?3rKUq00y6uzVNx4A5W1J5aVzd6x8P4Aupvx5ZukpOLH7lKSs/xcFPrpXhb?=
 =?iso-8859-1?Q?4ICOtOEe01Pp4d3Dc0X7x/AmoMyRGsVNGimvBhe+0pYS8JbBAZoT/pfQ5h?=
 =?iso-8859-1?Q?Kbu6PE59t+GJp+lh108opj7+ajHAkCX7P0D54uVeeMuB14t06p/a+InLZX?=
 =?iso-8859-1?Q?swNX5lwDTy4Z9PUdWgW5oC7KjaB/7tJM8UAjGrwt8s4KCfzWHuQky/cZqW?=
 =?iso-8859-1?Q?Xlr3Pe45KK0YX+HJAjsxqk05cHU0l62uRu7vsgBerQmBtRfV3yrajsEP3s?=
 =?iso-8859-1?Q?/JV6q125Bux0ZRFHwZPa454MCrEMo91nbzVGFwyIr7I5um4DJY/SSkFzrf?=
 =?iso-8859-1?Q?lwc7PvnNVY5qSVWqse7P2wuKmFk0ng1iAdXqV7UEZ+6pW56rP8NE2QAKNj?=
 =?iso-8859-1?Q?Yk7wNavP/QHV0BGd8onu0XOSegOPFi16+L8QQPE0HNlalHPHdG8TXD4DTJ?=
 =?iso-8859-1?Q?jJwit9/PDXersFkNHibtY9s2mkZuK1TDj9i2z2UyDymUkqeBgRkY8ji/7O?=
 =?iso-8859-1?Q?+UfMguChtCBuSpbLLj7LbUWAfLUjNVQGY0t9ZrgMzstEoQd2mLXpzXOhJQ?=
 =?iso-8859-1?Q?5R1FvRbwhA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cbf9de5f-82c8-41d7-1b43-08df5a998fbf
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:52:50.0776 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KGfdfJDoJvLgYi06LhM/f6btBDAqE98MApd5vQpCvV5eGiQFk9ZVOUS3AEdhzhLM9pV9Yd1O+aNEZs9GNLkNlg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6735
X-Mailman-Approved-At: Tue, 15 Dec 2026 14:41:05 +0000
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

On 2026-12-07 at 22:15 +1100, Alistair Popple <apopple@nvidia.com> wrote...
> On 2026-12-05 at 00:01 +1100, Jason Gunthorpe <jgg@ziepe.ca> wrote...
> > On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:
> > 
> > > In the meantime we had a call with a couple of people and that
> > > helped quite a bit to exchange the different views.
> > 
> > Personally I hope we are close to a breakthrough, everyone has put in
> > a lot of effort to understand each position in this last few weeks, so
> > thanks to all for that
> 
> Appreciate the effort from everyone over the last few weeks. I think we figured
> out a path forward. In the end I think most of the issues revolved around code
> organisation and what bit of the stack does what.
> 
> Specifically Dave and Christian wanted to avoid any middle layers as this has
> been problematic for DRM previously. So this will require helper libraries to
> be called by exporters to decode an opaque importer context/type and map it.
> Exporters will need to be updated to support each specific type, but this was
> largely seen as a feature.
> 
> Things like physical addresses and IOMMU domains will be isolated from
> importers/exporters by way of the helper libraries.
> 
> In terms of where the helpers live this wasn't fully settled, although Christian
> indicated he'd be willing to consider putting them in drivers/dma-buf so long as the
> appropriate experts for each type were listed in MAINTAINERS.
> 
> > Waiting to hear the readout from the call..
> 
> Hopefully I captured everything accurately, but Dave/Christian if I didn't or if
> I missed something please don't hesitate to add corrections. The next steps are
> for me to post a new revision of the series that implements what was discussed.

I ended up changing the title because it was quite a bit different from what was
posted here previously. In case anyone missed it here's the link:

https://lore.kernel.org/all/20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com/

It's still a bit rough, but I think it implements most of what was discussed.

 - Alistair
