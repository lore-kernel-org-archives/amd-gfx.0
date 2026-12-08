Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7C2606A334
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 08:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uAmya/Nv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D62C510E509;
	Tue,  8 Dec 2026 08:36:05 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010068.outbound.protection.outlook.com
 [52.101.193.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA91A10EA05;
 Tue,  8 Dec 2026 08:35:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ATLrpY8F08yMZSp2xO0aSFLCPkTigRDf+yuK2ibV+sWb+aJLdZ1n7Js7POww7FZCpflYLWdnyRA8fs0sb3mZ6WxnD0wS2mLhWtPk5NpaSywXOp/D9YWHQspjVLaMrMtrkfXB6IHQys807stdb10RsMUZp5f557HxTX+irC4Zf+1aq3RlQm1fl8by7gJpTZExJ7xF5Q/j+rBV/ZQhCjjfw8MceSVo2XigI/7umcLdr+mrgdWRHT/nEkQMVS0rAKzQRcs6uNJ4YVd4/qi37M+vGiaEb4tkD++tcQ+JQtULuBX90cowoyMRsxwBLgOGmcTxFBq2QypHGzrMrTCaanIZPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lAx5iXfeZ3ZNXiLuwDtsxkZBd0nPXAXO1EBrOjUOeRU=;
 b=KCCqd7NfL9TOGgYrVHWTGwOhc+C6h96DzEj0J08nUDmMSw3MsBgot7TuH4OywDOT2qG8r8UfFs8bJhp0eYaV9xGmErDLs+Gux7U+U3YC6IyGV16daLSMWtx8LTKM3/iHd7RhMF0FMGGCdHmv/emareADQmJiMoiA1vhAzE/dhB3NHhsF3gAkbj+5KM7McEygTiUrNaLWxlkKyHPC/YPXNCi5PlpFywZoZCls4QE/B9vGB3xSQNbv7MMNVuCkESUScfqXN9wL4/V1Qij0gQGm1zA4rkqAHRUf5k597zAoGFt1SBTaJTtZdw9iYlVz35aLhSvV9HBKVAGb3eKOPinuJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lAx5iXfeZ3ZNXiLuwDtsxkZBd0nPXAXO1EBrOjUOeRU=;
 b=uAmya/Nv8avVDpi4H+/aqJbnGslxjMCQJhm2b3rTBBAWnPM9z3EETZBsYdmFYrki159JX40vHg/q0FMtlxG7/ue3/OMbIFycL3UXkO5YCaFNB1p1ovtsZa9W9hb5c8qzkb0knXzqji80PSkkRdp7JFkkveq7n9YAGoD++Vcgm+Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by LV8PR12MB9205.namprd12.prod.outlook.com (2603:10b6:408:191::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:35:54 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:35:53 +0000
Message-ID: <5b549efb-577e-4721-aab9-d66b565b6077@amd.com>
Date: Tue, 8 Dec 2026 09:35:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "drm/ttm/pool: Try harder for beneficial orders"
To: Matthew Brost <matthew.brost@intel.com>
Cc: Rogerio Lucas <rogeriolucas@gmail.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>, Huang Rui
 <ray.huang@amd.com>, Matthew Auld <matthew.auld@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261205024457.1581691-1-rogeriolucas@gmail.com>
 <20261205024457.1581691-2-rogeriolucas@gmail.com>
 <c07206c0-bf5c-459a-b4e1-529dc9ca1cf2@amd.com>
 <axdHLT36cCyl7AND@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <axdHLT36cCyl7AND@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0114.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::6) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|LV8PR12MB9205:EE_
X-MS-Office365-Filtering-Correlation-Id: 38a0266d-c8ff-4561-ca61-08df550645a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|7416014|1800799024|376014|11063799006|4143699003|18002099003|22082099003|261026140227099003|261026121527099003|261028144727099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261009221727099003|261009223327099003|261009220027099003|261009223027099003|261009221227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: SlMRVTHWOOnRE4sGnXDlYai2VIGC8hae74Rvin0bM47mdAUodmQ94BGAuWUG2fMGLCjrLXe9NpLxtqNe7vQC2d04zkyNzqz3FcXBLS/akoFTWA0FkWcoG1n9jBkuv7V33JmmwIuQm3YL4sNjmB03DihNb8gQNcAbqzb30+2yAxkt8Kg+Ngkrig+HPAsriunt9Jg+y/VOQGDlNekj9CGTSNVxAZzCtS0DvGA0Gv+hKwAhHyW3mdx/thDmuEzYZkZnLTZJFoh5oWIjq+DZ2CqE9AQes50qK68zJLaxk0VJukIsAK52w7Ptc8+s6w7LhcOMlksIaTO4Uv6jC0jv+uE+ts6BeG8KSbl2WJFEk+VKkpKpP6n3drOL/bjZfX9dpuuZF0/gQAWWZOuTErZdIf5I2o9SVpBp5OS9VHkV28oUE4xFb902amndcCNYw5fdBuJpWqBQOen4hm6g1YXtkM9h+0JwdXzoEvj/wIP/445+AkXTFZ+ycbbJSPHuvRelPxN40owwPKWnk+JJ4mrch//ONSHIAzPEQsAsdG2JWifmASy3HU4Pxbvd4ZH3pr74YAkQEncyg6vcgoQf2lZD9mRFnMA1AdJGpgd8qXkmkkVlJ9Ol1lBgg3+TJs5CQzCEO/u4
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009221727099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OEE0Y2V6OXVUeFFSTUtzRndqVHBYSlpHV3BiUWEyc292TXpjNElmeFgwM1Ju?=
 =?utf-8?B?eXMxeldJbHh0dGR1eERvSlFRcUpKMldveklMMDkwWmVrU0k0UkZIY2ZDeExh?=
 =?utf-8?B?dzFkTUFJMmJ6YkVKOXpQYUdMa1FoWXpXaWpvek9nV3R0VjJXWDNreThaMllp?=
 =?utf-8?B?WFN0RkxxalV3ZVpYbFk3bXpPZ0F5dGFnbk5IWWdCWjZoSFR0YW5VMkFDWURO?=
 =?utf-8?B?KzQ2Y29PK0F2akRkeVo1NnBwbnNqaFBMZmh4REcxRmhPRE9jZVBUKzU0Sk1m?=
 =?utf-8?B?L1MvdFV0a3NBZ3VRa21YWXdRVS9hWEVLUXFhZmxUZnNUNlFlU3ljMkNCZWFI?=
 =?utf-8?B?aVpHMjZXVi9BTElCc1NCY0ZoSXVONHo2OGxLY2UvTXRzZ2R1eFFQMWdBbmlV?=
 =?utf-8?B?WWtLTkxGSnRqbEFrRFkrYmRUcGxZV2o3VTAxVjFMUVYyWndVVS8xanZpRVho?=
 =?utf-8?B?cFpiR28zNkxRazRkaFpDRlhmNllPUWFqYjQxVDlac3gweXFXMEJKZVdJM1Nv?=
 =?utf-8?B?Y0tmam53bWUvbHNrYS9mTHNvMUgyQ3ZzMWdIQ3VUYlZlc21ua3U5eU15S2VP?=
 =?utf-8?B?MEkrN0crSEhQWkRjNGNNdmZkblgyV3RzY01lTHZRZ3YxZFJSRTljRlkzR3RM?=
 =?utf-8?B?a3BaR3JCWmdNRVBVTHdEWGsvNHJLd2pnNk90SFF1OUtxY21sSUlraFFnZU5U?=
 =?utf-8?B?UUg0NTBQTzY5T3lJb1dTejEwN2RURHUrdG8yVk9ZOU9JNDFoMStuRXR5QURv?=
 =?utf-8?B?d2Y1dm1WOUo0a0NoMWZHUG03THVNRjNjM3RIcnRzLzZLcVVZd3JCQitKcE14?=
 =?utf-8?B?ZEE1ZXFtS0p3SHhhZy85QTgyQ0Yzdy83bmk1M1F0cEVXSzVBSGRkd3k1YU5y?=
 =?utf-8?B?V0VuenFxeGdrS1hJWkxiWE9ZcEJoTE1nUVFjTnErMEwxaERNdUNWZUFiZEdP?=
 =?utf-8?B?K04yUEdzYmNObmsrVWZuaTBvYzR1dEtESDNrNFZRMk1DRWRLeHMxZnpOT0Z5?=
 =?utf-8?B?KzFoU2lvMjRNTzZOKzJrczFseVVXTSt2MzBqREQ0cnVTNjlUeUtWc29pTDMv?=
 =?utf-8?B?c055QVZONXRyeEluOUNZWFd0RFd0b0xHOVVKUzlJeU5hUXFHTnpUNFkxVGpZ?=
 =?utf-8?B?YVJVOGpMN28rWlZoR2tTRWU4b2hFUlJLUnk3NjNvZ1BRMURPV2RQTXYzdDJT?=
 =?utf-8?B?YTlzMkZhaEdnS2VuNFV2OUNsWCtxRHc2a3FuRE15aE5sb1cyRno5TmJrbTFP?=
 =?utf-8?B?S3lLaTlLMW1VZE5UalRlSDBISkU4d3cwRjNZRWt6WXdvd1RXZ015OEoxWUFm?=
 =?utf-8?B?dlV4NVpXWmVjWG9nWjgzak1aa2dHdnpUQ1BreEI2MWg0anhUOGQ1eThQOVRY?=
 =?utf-8?B?TFV1QzNaa2xpZ2QrYUYreVJSSE1rczVkaTZKa3ZYTVZrRGVzQXFKMmdPWHRQ?=
 =?utf-8?B?WkpSMlA3ZDg0eU45dituZ1RTaklrM2pkRkIwTFhEZWI4UDFGM20vZWRNSnF6?=
 =?utf-8?B?OUJsK3duL1VGendaaEt6MStLdDlHR1dIYkxpaGRMMjZPNHFvUmpkTUNMby9P?=
 =?utf-8?B?QWFiNUJmdlFWQWR6NkI5T2Y1Uk1WeHMxOXNhdDBIeWR2OGo3ZDVQMExPN3ha?=
 =?utf-8?B?UHNBQVErVzd4YjVxNE83VFdPdVpOVVdORUVBOGcxc2ZOQzVDbEZxWk1MQ2RV?=
 =?utf-8?B?VG5WRzJNSlpvbnp4TmV3Tm9EOGFwQ09OM3IyRVRjUFIwcUVMRXg3a3RoL2ph?=
 =?utf-8?B?VXNSTEUxcFlGMW5NNFpwZ2M5aURTQmJud2xMQThFTDN2aDFmYkN0Nkd0Mnd5?=
 =?utf-8?B?YmNrUjZXTGZwajRQMmpjSzNmSkNOWG13V0tSbU9HcGpzRzRTcnVuV29ZUzVH?=
 =?utf-8?B?Nmt6bnFUNEdtUzhYZkRWaVFwOUdqbzlXNnM1RHorU1lRcmJCMUdjbzJobDJm?=
 =?utf-8?B?MElURGhMNkxQVjRtRFZlL3RQZFQxZFhpQkZ5ZXRBdVNqVXBvdWVjK1g2T3I1?=
 =?utf-8?B?MjVsQkVBMlN4TkJtWXhWcGF2VUova0VzNCtnSUhGQTFYR2phYUlSZ1A1Umt4?=
 =?utf-8?B?RW5XQmthUm9HMGZZeDIxQ1pBNFRqcHRGLzRjaTBVMlNNMVRGYzlYK2FnYU5q?=
 =?utf-8?B?MDBsWjNxS2RSQkNCQlJnMzRWU2pnc3VwME82M2pNRkNGM2had1RSNWl3YlRh?=
 =?utf-8?B?SWtHRDB5bTVTWEdOU01lcVRXMmRCTkd0SW1ISTdhNVcrTGU0aE40OGlBTDNi?=
 =?utf-8?B?L2Vhci9rdDdBREljZzduS3B1dStFR1E0WUpwaXBobDdYODNrdWNqOGkraEFn?=
 =?utf-8?Q?GumVwhb4Wb8gtZJoSr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38a0266d-c8ff-4561-ca61-08df550645a2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:35:53.8363 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MBATmuK0RtQzYvWVhRzcOKsBZ1O7s0gcebVRTnPtuegs4VWnkpkUbLdEqjrgQJ9+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9205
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 00:54, Matthew Brost wrote:
> On Mon, Dec 07, 2026 at 09:24:54AM +0100, Christian König wrote:
>> On 12/5/26 03:44, Rogerio Lucas wrote:
>>> This reverts commit dd8dde5745eaf7509d5565d539d0c0bf4148bfe7.
>>>
>>> With __GFP_RETRY_MAYFAIL instead of __GFP_NORETRY, an allocation at the
>>> beneficial order no longer fails fast when compaction cannot form a
>>> block. It enters direct reclaim and the reclaim/compaction retry loops,
>>> for every chunk of every new BO.
>>>
>>> amdgpu sets the beneficial order to 2 MiB, and on APUs most BOs are
>>> system memory. On a Radeon 610M with fragmented memory, the compositor
>>> enters direct reclaim at order 9 from amdgpu_gem_create_ioctl(), and the
>>> cursor and window switching stall. Seen on distribution kernels, with
>>> kwin_wayland and plasmashell on 7.3-rc4 and with gnome-shell on 7.3.5:
>>> 87 direct reclaims in 15 s, all order 9 with gfp_flags 0x386dc2, the
>>> gnome-shell cgroup spending up to 514 ms of each second stalled on
>>> memory with its main thread running in reclaim and compaction rather
>>> than blocked.
>>>
>>> With one page pinned per pageblock on 7.3-rc6, 64 order-9 allocations
>>> with the TTM flags took 12 ms at the median and up to 321 ms with this
>>> commit, against 0.1 ms without it. Each run reclaimed about 280 MiB
>>> directly, pushed about 0.4 GiB to swap, and the retries got one 2 MiB
>>> page in 128 attempts.
>>
>> Clear NAK from my side. This is perfectly intended behavior for amdgpu.
>>
> 
> I will say we have seen this on some Googlebook products based on Intel
> devices, which is the entire motivation behind this large TTM/Xe series
> [1]. This series should provide all the necessary TTM hooks for AMDGPU
> to implement a defragmenter similar to Xe's, which I highly recommend.
> Doing so allows reclaim to be moved entirely out of the foreground path
> (i.e., page flips will not be missed due to reclaim activity). In the
> background, memory that is not ideally placed can then be iteratively
> shuffled around, with reclaim entered in a way that avoids impacting
> page-flip deadlines.
> 
> With that, I don't think a revert here is the right solution.

Yeah essentially I think we need to move this out of the drivers into common functionality.

But saying that I absolutely don't like the approach XE is taking here.

We need to push the pressure down into the core memory management and not start defragmenting allocations in the driver.

Regards,
Christian.

> 
> Matt
> 
> [1] https://patchwork.freedesktop.org/series/180217/ 
> 
>> Regards,
>> Christian.
>>
>>>
>>> Fixes: dd8dde5745ea ("drm/ttm/pool: Try harder for beneficial orders")
>>> Cc: stable@vger.kernel.org # v7.3+
>>> Cc: Matthew Brost <matthew.brost@intel.com>
>>> Cc: Christian Koenig <christian.koenig@amd.com>
>>> Cc: Huang Rui <ray.huang@amd.com>
>>> Cc: Matthew Auld <matthew.auld@intel.com>
>>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>>> Cc: Alex Deucher <alexander.deucher@amd.com>
>>> Cc: dri-devel@lists.freedesktop.org
>>> Cc: amd-gfx@lists.freedesktop.org
>>> Signed-off-by: Rogerio Lucas <rogeriolucas@gmail.com>
>>> ---
>>>  drivers/gpu/drm/ttm/ttm_pool.c | 5 -----
>>>  1 file changed, 5 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
>>> index 1bf37023..48a7d5b6 100644
>>> --- a/drivers/gpu/drm/ttm/ttm_pool.c
>>> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
>>> @@ -183,11 +183,6 @@ static struct page *ttm_pool_alloc_page(struct ttm_pool *pool, gfp_t gfp_flags,
>>>         if (order && beneficial_order && order != beneficial_order)
>>>                 gfp_flags &= ~__GFP_RECLAIM;
>>>
>>> -       if (beneficial_order && order == beneficial_order) {
>>> -               gfp_flags &= ~__GFP_NORETRY;
>>> -               gfp_flags |= __GFP_RETRY_MAYFAIL;
>>> -       }
>>> -
>>>         if (!ttm_pool_uses_dma_alloc(pool)) {
>>>                 p = alloc_pages_node(pool->nid, gfp_flags, order);
>>>                 if (p) {
>>> --
>>> 2.56.1
>>>
>>

