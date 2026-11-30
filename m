Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CD1606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 07:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HbfCpPsl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 049E910E07C;
	Mon, 30 Nov 2026 07:32:06 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013060.outbound.protection.outlook.com
 [40.93.196.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50EC610E047
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 07:31:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AW0qYzLciFsY6iDE9YyoozUlni7NV2BuE1b9B6eFoeDmpi41tGimdXyLS7/+ivJk6Nlwa+htJoFSS6eMwgvyNUeaRkKvLLg4YQpnSviRMkZQt6hDdJTQ6tMy8In4yMBVlYH7ALNsM6uQJpq7TF8Is7zb14Z93Tcd9Dj+wZwxd/qJy8Vfzjodx+tD46WNSGMbDHMj6+iPbh9keYAyMJnxEO6KFq49dD5fYh7Gd7azmugljujfpeR1vgXCVqdA6GoMAQiSMoxe7SxZQNwSF3Mm4Lkh8TEwiyfST/4wgBLWjZqM5ZQmmBCTVJ1aZH1SouwAybzkRa8twV6NG8G29WE+xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n2003QD/1WK0vmCj664YdQO6HCUBB27K3qWg2nBab+A=;
 b=a9GZsKdX+IqAPM4TTu7tvFzUlS/AGvBi3wk/ZgSCR0YZaEG1VaKhvjOixth4Xs0kfimqzEeRtd+Eh+HwKm5JqIl38fZlfK3PHbOpxSHDTd6G22D27mVNrwYvHs27jYldrS0ITTH/7qeapLMIICZ2NPK4XOVgcOGP7L3adzR3tyY84V8KOLNC43QArBdcDUFB3WnmrWkKGQR2MYrmm9JuGgA6pgT7WuRd6HZ7xxFVWqVJ+DgXWYpESGb46cYFAfXhSoKvq1U2X4MKwT19PcIEKiaQ0+nBgd4eYT+wfOHXHuj3ufjn7eAkEvmeiTKfrjc22aZ+gcVljqc5ahtW/5R8Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n2003QD/1WK0vmCj664YdQO6HCUBB27K3qWg2nBab+A=;
 b=HbfCpPslHDqAhx+lnHtm9ZIHhEHunJs5qwAEw3WigmFmL5foZoWh48rkY5VOC0F8LOPBpd/XOIRRo+o/0KEMi6beBeTikkzIHmaDvpwhu7Cgh8uslUM6kgOQHj7nGNzBleTT9A38oXicFPkgJXQlQge35jnzIQeftyiOalPBA/s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LY0PR12MB736177.namprd12.prod.outlook.com
 (2603:10b6:404:20e::5) by SJ2PR12MB9007.namprd12.prod.outlook.com
 (2603:10b6:a03:541::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:31:54 +0000
Received: from LY0PR12MB736177.namprd12.prod.outlook.com
 ([fe80::f6be:32f7:2468:296e]) by LY0PR12MB736177.namprd12.prod.outlook.com
 ([fe80::f6be:32f7:2468:296e%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:31:53 +0000
Message-ID: <b7ed7ba0-7d9e-4f07-ad30-07825ded9049@amd.com>
Date: Mon, 30 Nov 2026 01:31:51 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/3] drm/amdkfd: Add awareness of THP of device and
 system RAM in kfd svm driver
To: Philip Yang <yangp@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261122202653.274580-1-xiaogang.chen@amd.com>
 <20261122202653.274580-2-xiaogang.chen@amd.com>
 <5d065c3d-9b78-4039-9457-f2cff0f536b4@amd.com>
Content-Language: en-US
From: "Chen, Xiaogang" <xiaogang.chen@amd.com>
In-Reply-To: <5d065c3d-9b78-4039-9457-f2cff0f536b4@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA1P222CA0013.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:806:22c::29) To LY0PR12MB736177.namprd12.prod.outlook.com
 (2603:10b6:404:20e::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR12MB736177:EE_|SJ2PR12MB9007:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cbd0f4a-91f8-4816-4e67-08df4eb40149
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|5023799004|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026140227099003|261102130727099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261022113327099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: Ww9RN+b7XjwUPjL41Lf1O8rlLJpIgwcaLnGeNCsmFScGbmlYymGCmJA/l0uPE2RGcY6ItVPflCSwMOuDz9vCyN9aR4dCcbTlTvLTdLX3imMEEY4KUrmWOpwqdAEoWODWptU6DVV62cON3scluwIfR0c7mbnbfHLSi+qE69+5/bXyFua4Y1VJc6rbrdww24AT91Jfx/4ZoDpnv6It8/22CFrXttnQmgumAyV7Eav7hX3gWtaQZJIFuNdfEiXWXvHYRWIqXUe/Riq7ntzdIAjh5XdVY43aa7uxzIZlGxeqWUzb/zjYOj25LwYjcamuaQYDob64Wg+a1izRy3sqruBSWUe9DJy0JRwUSMjHvayZBbP8P1Svo+ya2GA9jK1Jep95ti+RMSAE3vd/WKGrUAOOoIEHX10MRnzX8jj95DVuu+7KejPW+P1Vfs4pwwWzhbBEFIrp9ZoWsxtUMQWhPe+A6Or3AN564TxNqdkREtHIucoUTU+pQrEE0gvqCRIPlesnpiLmVNg4nc2DG47r4vENxfGwJaPjsl0+NsRa7itr62fCAamQcOZBocoE2fCtRyUqxDzSs8eM1VNGB3sO+fb7Jmo6VKgei3emHQID0hc+QCRuhhWZXBI5e0XGOLjh64a8xTenT+IQLOtXTqQA6ZAvnDGJHAZNySsaxKjH2nwLmAk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR12MB736177.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261102130727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022113327099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?anYyL2phUVY0OWxtQ0p2MUFEd2dVdWwzZXluN3FOSVdVZDNma0RISXhmTXJr?=
 =?utf-8?B?LzFBMkpsR2doS25xcys5aXNkcFZscUlGVloxWXhjcjhJbU1iRlpsMWI1amZR?=
 =?utf-8?B?aHRJR21CVWtpM09jcU0vRzREaXlPRnFNRmk3YnhDWkI5SnZhNWpaSmdwY0JV?=
 =?utf-8?B?N1hnaldTdnYzVWtDSGtGKzF5TUZsQTNrNmNiNm95b1hMQXBpUFAzWE9sMEI2?=
 =?utf-8?B?T2hIcWtZZEVhOGwrQU9pRW56bmxLQ2swUG0vN2Radjh0TFcvTlA0K0RkVVp4?=
 =?utf-8?B?M3NXSSt6dFZtT0RzTnR5QlBYL0wzaWZPZmFodFJQL1NYRGZsUGt5MGtIVTh2?=
 =?utf-8?B?YzBFTGlRN3c0eEsxbENkRDNaZUNKbG5pWkVLYUNWdUsyMHF3T0gzQ0tPMEI5?=
 =?utf-8?B?Ti9NeEgvY2Nkc1JPeGc0dUVOSU9TSmJSQkFxeXlnT2s4L1pQRTBtb3R6OTRC?=
 =?utf-8?B?ZnZxYUcvc2hOcS9MSHdPN2NYa08yNDljUjVLZjhWYUM3R3BmNTRsMFFPSmtY?=
 =?utf-8?B?Z2lQQ1lTUkJGdDZFSlZDUnNod1VGNHZVQWNsUVR6QTZTZTBBMnZxZVkxRDJ1?=
 =?utf-8?B?aDlXdm13Ly9ydnVhL0NKcFkvRTRMRDFnOEE5S0YzMzEyVlhVcFlvYWo1UVVl?=
 =?utf-8?B?NERDaHppVGtqdkh1VUNqOG1td2RRWEwybld4VGYyLzlCSzVpVTFDTi8vM0tN?=
 =?utf-8?B?b0lGNXFGOW9sN04veHJYT2Y5VnlaY3RNV0lmSENZcjF4czFyU25Qc3ErdTIx?=
 =?utf-8?B?VmdXcVRrS05kVVdGek5ObmNXNHlPYlAwVGFIeXpsODRUdE43WUw5R240U21U?=
 =?utf-8?B?eXh6M3JJU0lDZjcxU2NidWdVSGNZVUlrZXE0UVIrU0toVGxuZFRUY2ZMWVUx?=
 =?utf-8?B?NzgrUE96eW0zbm1NNi90SzgrVk5BNWtkVFdaeDRTU0x3ZHNvZ1ZBZ2FqNjBD?=
 =?utf-8?B?RHdQMzgyZEpFOGVZSTlhSWlRRWI0YjVvYnBnTEN3VnB6ZXVZOXRDcFRGOFUx?=
 =?utf-8?B?M1FZQUVkL1ZQVFJRUkZETFdTNTRvT2QzNUlSTzFmeGZxNWZXclRCNlExMk9u?=
 =?utf-8?B?VUgvRW9xTFJIQ1dzNUJOTzVNTjBrckk5dmZ2c3FRS0VJZmRYNEduaXVIVG4w?=
 =?utf-8?B?am1OKytJTnZVUnhrZFQyMjVQZVlsbExlTmhVblY4K0lYbVhVUkJOVG9PbHlG?=
 =?utf-8?B?QzRyZ0N0aDljY0lrSjROY3B3SitTandhWFc4Q1VqcWt5eWU1Nm9kZ0IydVgz?=
 =?utf-8?B?S0dRbXFuRXVQSm1BRFVaUk5TcC9HcSsza1dGL21maGdaaFdBN21tc0JLd0RG?=
 =?utf-8?B?cnI2UXlvOTE3NzBiNUlLVnduckxUQ3Z1MkVtQW15Q1V1UWFGY0JXdVBUVVdL?=
 =?utf-8?B?R2owYS9FK1BvbThCYzhUNEVQSDYzeHFlNDFBSkN4aUNZS0piYXBtQjFzUlZL?=
 =?utf-8?B?RkY4OTZxNW9ZazNkRVZYOHN1NnEvdlNhQTltRkF1R0dMWVJKckNGc2lHQlBC?=
 =?utf-8?B?T1oySkhmeXJKZUZFRmlJZnhQYXRFR0Y4MHd2T3phVzY3S3J1cTdRd2srWW1n?=
 =?utf-8?B?bHl1U202dW5SZ0l2UlpvbjFQNjlWc3pIY05GNFFiOFpKUitzVVFPQTY0a3Bp?=
 =?utf-8?B?MVZoaURwYW5Bc2hYMHI4ODFPbkZoNzBVRWR5NmZONmdyaWUzQjVZNmVCb3g3?=
 =?utf-8?B?OStHdnQyL3liL2o2NHZvNHY2ektsK1ZBajFBZ0ZhUFFiYTN6OEZzR1h6aVNJ?=
 =?utf-8?B?THVaQUNrYXZFN2RsdFI2SExwTURQVE9EQk9ZVDRnUzRQbFNpN1NqdS9JSEsz?=
 =?utf-8?B?R1BVbVZlYXZ0NVV1OWNoWkZVMnludW14dlFzRWZkenJvYVorNkhKSEFRSlE1?=
 =?utf-8?B?RnZ6STM5ZTdaRGtxMG1IODk4dGxUOWswU0FDLzdoQWlaZWxiZy9sVVhWUVdr?=
 =?utf-8?B?QjZXZDQyS0ZsY0kwZDRiRzN1M3d1em5wTklIam5KR2dta1JpNG1RR2NjWE5s?=
 =?utf-8?B?YUdWSnZRcUlyYWxkT2dMbHZuWk5KTTJJS1NYYjRwdUFrbHB0VnlibmxOVGZJ?=
 =?utf-8?B?Nkt5YnhOSm52RU9RNEs1VGdFL2pRYmhmTFVrRnp3NjhkeTRhLzR1SHNzQzBm?=
 =?utf-8?B?WTFPTmg0K2ZnME94OWp1OEJReFdrRVhReXpaY1hKSkFtMTNJS3BpTnd4a2VC?=
 =?utf-8?B?UkNQL0Iydk05Z0hOWXd1bG1VcDdlbHJTSkFWTkNmRERDSlJxaUtXUVNDS2N1?=
 =?utf-8?B?cElqWC9PS3RCYkltcE15SDdpMnVsQWNIZGpjZXd2WWsvWXE1ZzUwY2xKamJ4?=
 =?utf-8?Q?qHXEdsZXNNw1i6M1Al?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cbd0f4a-91f8-4816-4e67-08df4eb40149
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB736177.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:31:53.3560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zKVlXSFK/FHgF8IOBdlVlt/mG0rAaqBsflRm9Lp+czbR+YjotjlHeptxB60l63j3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9007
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/24/2026 2:32 PM, Philip Yang wrote:
>
>
> On 2026-11-22 15:26, Xiaogang.Chen wrote:
>> From: Xiaogang Chen<xiaogang.chen@amd.com>
>>
>> Extend kfd/svm functions to allocate HPAGE_PMD_SIZE based device 
>> memory by
>> buddy allocator, each drm_buddy_block is HPAGE_PMD_SIZE aligned; and to
>> allocate THP system ram by vma_alloc_folio.
>>
>> Introduce SVM_RANGE_DMA_THP flag that indicates dma map of THP. THP dma
>> addresss will use this flag.
>>
>> Add dev_pagemap_ops->folio_split callback that is called by 
>> folio_split when
>> core MM splits device memory folio.
>>
>> Reset compound folio of device memory after it got released from core 
>> HMM.
>> So, TTM can reuse this VRAM as 4K pages on next range.
>>
>> These are preparations for following support for (THP) migration of zone
>> device-private memory, no function change.
>>
>> Signed-off-by: Xiaogang Chen<xiaogang.chen@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 112 ++++++++++++++++++++---
>>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c     |  39 ++++++--
>>   drivers/gpu/drm/amd/amdkfd/kfd_svm.h     |  18 ++++
>>   3 files changed, 152 insertions(+), 17 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c 
>> b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
>> index 1eb92ac6eb05..5ead98a604b1 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
>> @@ -218,17 +218,45 @@ svm_migrate_addr_to_pfn(struct amdgpu_device 
>> *adev, unsigned long addr)
>>       return (addr + adev->kfd.pgmap.range.start) >> PAGE_SHIFT;
>>   }
>>   +/*
>> + * TTM can reuse a 2MB VRAM block that was previously a device THP.
>> + * Reset unused pages so the next 4K init does not see leftover 
>> head/tail.
>> + */
>> +static void svm_migrate_clear_compound_pages(struct page *page, 
>> unsigned int nr,
>> +                          struct dev_pagemap *pgmap)
>> +{
>> +    unsigned int i;
>> +
>> +    for (i = 0; i < nr; i++, page++) {
>> +        struct folio *new_folio = (struct folio *)page;
>> +
>> +        if (page_count(page))
>> +            continue;
>> +
>> +        page->flags.f &= ~0xffUL;
>> +#ifdef NR_PAGES_IN_LARGE_FOLIO
>> +        ((struct folio *)(page - 1))->_nr_pages = 0;
>> +#endif
>> +        new_folio->mapping = NULL;
>> +        new_folio->pgmap = pgmap;
>> +        new_folio->share = 0;
>> +        page->zone_device_data = NULL;
>> +    }
>> +}
>> +
>>   static void
>> -svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn)
>> +svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn,
>> +               int order)
>>   {
>> -    struct page *page;
>> +    struct page *page = pfn_to_page(pfn);
>>   -    page = pfn_to_page(pfn);
>> -    svm_range_bo_ref(prange->svm_bo);
>> +    /* Init this pfn, not page_folio() — that follows a leftover 
>> tail to the old head. */
>> +    zone_device_folio_init((struct folio *)page, page_pgmap(page), 
>> order);
>>       page->zone_device_data = prange->svm_bo;
>> -    zone_device_page_init(page, page_pgmap(page), 0);
>> +    svm_range_bo_ref(prange->svm_bo);
>>   }
>>   +
>>   static void
>>   svm_migrate_put_vram_page(struct amdgpu_device *adev, unsigned long 
>> addr)
>>   {
>> @@ -249,11 +277,45 @@ svm_migrate_addr(struct amdgpu_device *adev, 
>> struct page *page)
>>   }
>>     static struct page *
>> -svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long 
>> addr)
>> +svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long 
>> addr,
>> +              unsigned long order)
>>   {
>>       struct page *page;
>>   -    page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
>> +    if (order) {
>> +#ifdef CONFIG_TRANSPARENT_HUGEPAGE
>> +        struct folio *folio;
>> +        gfp_t gfp;
>> +
>> +        /*
>> +         * Honour MADV_NOHUGEPAGE and prctl(PR_SET_THP_DISABLE). The
>> +         * sysfs THP policy (thp_vma_allowable_orders()) and
>> +         * vma_thp_gfp_mask() are not exported to modules.
>> +         */
>> +        if (vma_thp_disabled(vma, vma->vm_flags, false))
>> +            return NULL;
>> +
>> +        /*
>> +         * Used by every VRAM to RAM migration (CPU/GPU fault,
>> +         * prefetch, TTM eviction), and the caller falls back to 4K
>> +         * pages on failure. Fail fast like the default "madvise"
>> +         * defrag policy: no direct reclaim or compaction unless the
>> +         * VMA asked for huge pages. Eviction in particular runs under
>> +         * memory pressure, where compaction stalls are most costly.
>> +         */
>> +        gfp = GFP_TRANSHUGE_LIGHT;
>> +        if (vma->vm_flags & VM_HUGEPAGE)
>> +            gfp |= __GFP_DIRECT_RECLAIM;
>> +
>> +        folio = vma_alloc_folio(gfp, order, vma, addr);
>> +        page = folio ? folio_page(folio, 0) : NULL;
>> +#else
>> +        return NULL;
>> +#endif
>> +    } else {
>> +        page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
>> +    }
>> +
>>       if (page)
>>           lock_page(page);
>>   @@ -267,8 +329,13 @@ static unsigned long 
>> svm_migrate_successful_pages(struct migrate_vma *migrate)
>>         for (i = 0; i < migrate->npages; i++) {
>>           if (migrate->dst[i] & MIGRATE_PFN_VALID &&
>> -            migrate->src[i] & MIGRATE_PFN_MIGRATE)
>> -            mpages++;
>> +            migrate->src[i] & MIGRATE_PFN_MIGRATE) {
>> +
>> +            if (migrate->dst[i] & MIGRATE_PFN_COMPOUND)
>> +                mpages += SVM_HPAGE_PMD_NR;
>> +            else
>> +                mpages++;
>> +        }
>>       }
>>       return mpages;
>>   }
>> @@ -312,7 +379,7 @@ svm_migrate_copy_to_vram(struct kfd_node *node, 
>> struct svm_range *prange,
>>                   migrate->dst[i] = 0;
>>                   spage = NULL;
>>               } else {
>> -                svm_migrate_get_vram_page(prange, migrate->dst[i]);
>> +                svm_migrate_get_vram_page(prange, migrate->dst[i], 0);
>>                   migrate->dst[i] = migrate_pfn(migrate->dst[i]);
>>                   mpages++;
>>               }
>> @@ -626,10 +693,17 @@ svm_migrate_ram_to_vram(struct svm_range 
>> *prange, uint32_t best_loc,
>>       return r < 0 ? r : 0;
>>   }
>>   +/* folio can be compound folio or single page */
>>   static void svm_migrate_folio_free(struct folio *folio)
>>   {
>>       struct page *page = &folio->page;
>>       struct svm_range_bo *svm_bo = page->zone_device_data;
>> +    struct dev_pagemap *pgmap = folio->pgmap;
>> +    unsigned int order = folio_order(folio);
>> +
>> +    /* So TTM can reuse this VRAM as 4K pages on the next range. */
>> +    if (order)
>> +        svm_migrate_clear_compound_pages(page, 1U << order, pgmap);
>>         if (svm_bo) {
>>           pr_debug_ratelimited("ref: %d\n", kref_read(&svm_bo->kref));
>> @@ -688,7 +762,7 @@ svm_migrate_copy_to_ram(struct amdgpu_device 
>> *adev, struct svm_range *prange,
>>               j = 0;
>>           }
>>   -        dpage = svm_migrate_get_sys_page(migrate->vma, addr);
>> +        dpage = svm_migrate_get_sys_page(migrate->vma, addr, 0);
>>           if (!dpage) {
>>               pr_debug("failed get page svms 0x%p [0x%lx 0x%lx]\n",
>>                    prange->svms, prange->start, prange->last);
>> @@ -1091,9 +1165,25 @@ static vm_fault_t svm_migrate_to_ram(struct 
>> vm_fault *vmf)
>>       return r ? VM_FAULT_SIGBUS : 0;
>>   }
>>   +static void svm_migrate_folio_split(struct folio *head, struct 
>> folio *tail)
>> +{
>> +    struct svm_range_bo *svm_bo;
>> +
>> +    if (tail == NULL)
>> +        return;
>> +
>> +    tail->pgmap = head->pgmap;
>> +    tail->mapping = head->mapping;
>> +
>> +    svm_bo = folio_zone_device_data(head);
>> +    folio_set_zone_device_data(tail, svm_bo);
>> +    svm_range_bo_ref(svm_bo);
>> +}
>> +
>>   static const struct dev_pagemap_ops svm_migrate_pgmap_ops = {
>>       .folio_free        = svm_migrate_folio_free,
>>       .migrate_to_ram        = svm_migrate_to_ram,
>> +    .folio_split        = svm_migrate_folio_split,
>>   };
>>     /* Each VRAM page uses sizeof(struct page) on system memory */
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c 
>> b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> index 421d3f65fcf1..35cebdad5651 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> @@ -246,7 +246,16 @@ void svm_range_dma_unmap_dev(struct device *dev, 
>> dma_addr_t *dma_addr,
>>           if (!svm_is_valid_dma_mapping_addr(dev, dma_addr[i]))
>>               continue;
>>           pr_debug_ratelimited("unmap 0x%llx\n", dma_addr[i] >> 
>> PAGE_SHIFT);
>> -        dma_unmap_page(dev, dma_addr[i], PAGE_SIZE, dir);
>> +
>> +        /* dma unmap of THP */
>> +        if (dma_addr[i] & SVM_RANGE_DMA_THP) {
>> +            dma_addr[i] &= ~SVM_RANGE_DMA_THP;
>> +            dma_unmap_page(dev, dma_addr[i], 
>> PAGE_SIZE*SVM_HPAGE_PMD_NR,
>> +                       DMA_BIDIRECTIONAL);
>> +        } else {
>> +            dma_unmap_page(dev, dma_addr[i], PAGE_SIZE, dir);
>> +        }
>> +
>>           dma_addr[i] = 0;
>>       }
>>   }
>> @@ -579,10 +588,20 @@ svm_range_vram_node_new(struct kfd_node *node, 
>> struct svm_range *prange,
>>       }
>>         memset(&bp, 0, sizeof(bp));
>> +    /*
>> +     * Keep bp.size equal to the prange size so it matches the
>> +     * amdgpu_amdkfd_reserve_mem_limit() reservation made by the 
>> caller.
>> +     * A 2MB byte_align makes the VRAM manager allocate 2MB-aligned 2MB
>> +     * buddy blocks and trim only the last one to the requested 
>> size, so
>> +     * every full 2MB chunk can still back a device THP.
>> +     */
>>       bp.size = prange->npages * PAGE_SIZE;
>> +    if (SVM_THP_ENABLED && prange->npages >= SVM_HPAGE_PMD_NR)
>> +        bp.byte_align = SVM_HPAGE_PMD_SIZE;
>> +    else
>> +        bp.byte_align = PAGE_SIZE;
>>       bp.bo_ptr_size = sizeof(struct svm_range_bo);
>>       bp.destroy = svm_range_bo_destroy;
>> -    bp.byte_align = PAGE_SIZE;
>>       bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
>>       bp.flags = AMDGPU_GEM_CREATE_NO_CPU_ACCESS;
>>       bp.flags |= clear ? AMDGPU_GEM_CREATE_VRAM_CLEARED : 0;
>> @@ -594,9 +613,16 @@ svm_range_vram_node_new(struct kfd_node *node, 
>> struct svm_range *prange,
>>         r = amdgpu_bo_create(node->adev, &bp, &bo);
>>       if (r) {
>> -        pr_debug("failed %d to create bo\n", r);
>> -        mmput(mm);
>> -        goto create_bo_failed;
>> +        if (bp.byte_align == SVM_HPAGE_PMD_SIZE) {
>> +            /* fall back PAGE_SIZE granularity */
>> +            bp.byte_align = PAGE_SIZE;
>> +            r = amdgpu_bo_create(node->adev, &bp, &bo);
>> +        }
>> +        if (r) {
>> +            pr_debug("failed %d to create bo\n", r);
>> +            mmput(mm);
>> +            goto create_bo_failed;
>> +        }
>>       }
>>         svm_bo = to_svm_range_bo(bo);
>> @@ -957,6 +983,7 @@ svm_range_copy_array(void *psrc, size_t size, 
>> uint64_t num_elements,
>>       *vram_pages = 0;
>>       for (i = 0; i < num_elements; i++) {
>>           dma_addr_t *temp;
>> +
>>           temp = (dma_addr_t *)dst + i;
>>           *temp = *((dma_addr_t *)src + i);
>>           if (*temp&SVM_RANGE_VRAM_DOMAIN)
>> @@ -1675,7 +1702,7 @@ static int svm_range_reserve_bos(struct 
>> svm_validate_context *ctx, bool intr)
>>       uint32_t gpuidx;
>>       int r;
>>   -    drm_exec_init(&ctx->exec, intr ? DRM_EXEC_INTERRUPTIBLE_WAIT: 
>> 0, 0);
>> +    drm_exec_init(&ctx->exec, intr ? DRM_EXEC_INTERRUPTIBLE_WAIT : 
>> 0, 0);
>>       drm_exec_until_all_locked(&ctx->exec) {
>>           for_each_set_bit(gpuidx, ctx->bitmap, MAX_GPU_INSTANCE) {
>>               pdd = kfd_process_device_from_gpuidx(ctx->process, 
>> gpuidx);
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h 
>> b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
>> index 38744e716f74..8767a784e679 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
>> @@ -35,6 +35,24 @@
>>   #include "kfd_priv.h"
>>     #define SVM_RANGE_VRAM_DOMAIN (1UL << 0)
>> +#define SVM_RANGE_DMA_THP (1UL << 1)
>> +
>> +/*
>> + * Size of a PMD-mapped device or system THP. HPAGE_PMD_* expand to
>> + * BUILD_BUG() without CONFIG_TRANSPARENT_HUGEPAGE, so the SVM code 
>> uses
>> + * these instead. Without THP, SVM_THP_ENABLED is false, no compound
>> + * migration is requested, and HMM never reports 
>> MIGRATE_PFN_COMPOUND, so
>> + * the THP paths still compile but are never taken.
>> + */
>> +#ifdef CONFIG_TRANSPARENT_HUGEPAGE
>> +#define SVM_HPAGE_PMD_ORDER    HPAGE_PMD_ORDER
>> +#else
>> +#define SVM_HPAGE_PMD_ORDER    (PMD_SHIFT - PAGE_SHIFT)
>> +#endif
>> +#define SVM_HPAGE_PMD_NR    (1UL << SVM_HPAGE_PMD_ORDER)
>> +#define SVM_HPAGE_PMD_SIZE    (PAGE_SIZE << SVM_HPAGE_PMD_ORDER)
>> +#define SVM_THP_ENABLED IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE)
>> +
> Look at drm_pagemap: commit 04b177544a04 ("drm/pagemap: Guard 
> HPAGE_PMD_ORDER use with CONFIG_ARCH_ENABLE_THP_MIGRATION") took a 
> similar approach, and it was then reverted by 1ff399c4cd13.
>
> I suggest dropping SVM_HPAGE_PMD_* and SVM_THP_ENABLED and using 
> HPAGE_PMD_* directly.

Using  HPAGE_PMD_* directly without guard would trigger build fail 
if CONFIG_PGTABLE_HAS_HUGE_LEAVES is not defined . At 
include/linux/huge_mm.h:

#ifdef CONFIG_PGTABLE_HAS_HUGE_LEAVES
#define HPAGE_PMD_SHIFT PMD_SHIFT
#define HPAGE_PUD_SHIFT PUD_SHIFT
#else
#define HPAGE_PMD_SHIFT ({ BUILD_BUG(); 0; })
#define HPAGE_PUD_SHIFT ({ BUILD_BUG(); 0; })
#endif

Nothing selects CONFIG_PGTABLE_HAS_HUGE_LEAVES, and TRANSPARENT_HUGEPAGE 
doesn't either. It's a def_bool:

config PGTABLE_HAS_HUGE_LEAVES
     def_bool TRANSPARENT_HUGEPAGE || HUGETLB_PAGE

On arch x86 and arm TRANSPARENT_HUGEPAGE will 
make PGTABLE_HAS_HUGE_LEAVES defined, then HPAGE_PMD_* are defined.

I do not know why commit 04b177544a04 got revert: using HPAGE_PMD_ORDER 
without guard would make build fail when TRANSPARENT_HUGEPAGE || 
HUGETLB_PAGE is not defined.

I can make SVM_HPAGE_PMD_* definition without using  HPAGE_PMD_*:

#define SVM_HPAGE_PMD_ORDER    (PMD_SHIFT - PAGE_SHIFT)
#define SVM_HPAGE_PMD_NR    (1UL << SVM_HPAGE_PMD_ORDER)
#define SVM_HPAGE_PMD_SIZE    (PAGE_SIZE << SVM_HPAGE_PMD_ORDER)

PMD_SHIFT and PAGE_SHIFT are always defined on arches that KFD 
supports(x86 and arm)

Also, instead of using CONFIG_TRANSPARENT_HUGEPAGE, I can 
use thp_migration_supported to define  SVM_THP_ENABLED:

/* PMD-level device-private migration needs arch THP migration support */

#define SVM_THP_ENABLED            thp_migration_supported()

On x86 and arm CONFIG_TRANSPARENT_HUGEPAGE will select 
CONFIG_ARCH_ENABLE_THP_MIGRATION, there is no real change. migration.c 
and migration_device.c use CONFIG_ARCH_ENABLE_THP_MIGRATION, so using  
using CONFIG_ARCH_ENABLE_THP_MIGRATION keeps consistence with core mm 
and HMM.

Regards

Xiaogang

>
> Put thp_migration_supported() first in every condition that leads to 
> HPAGE_PMD_*, so the compiler drops the whole branch when THP migration 
> is not supported. For example:
> if (thp_migration_supported() && (migrate->src[i] & 
> MIGRATE_PFN_COMPOUND)) {
>         ... HPAGE_PMD_NR ...
> }



>
> Regards,
> Philip
>>   #define SVM_ADEV_PGMAP_OWNER(adev)\
>>               ((adev)->hive ? (void *)(adev)->hive : (void *)(adev))
>
