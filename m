Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8FF606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GVvaz2kn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EE1F11234B;
	Wed,  2 Dec 2026 15:48:02 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010040.outbound.protection.outlook.com [52.101.46.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0157411234B
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:47:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XKlF30yAaxIiPM88ViN7JqDs6qun9zEB9v2VyQpMNebSFnWJct1u+Lep1c2GTWzTeHbL9OmIBQUsd+4jkmLzb7p7lw3MMiYenj2S07MLwmdrsSjzrO2sEwol6vXTkKsfyH0k3n9v1ZqWxLqZ+8YP2GqQrriFKa+KUGdbqQcSCvtJAIwXY5HJ7talLQHZhHrAfoGnj1HCFCeQpbjTv0SnglxlxqttiTJSTH4rwa+E6m5ERO8IKMZlK7dWGB0RCqhqX79QOMIGFgfJ18B0z4w+6Q5D4ZXxgXs/dnJCiRsn7Z1kuVMclsyWwOs0OYI0qt302Q8vSbZvsFynMun3OfuVDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z/e8pKOBHv2QvT/dWS+rRbsFLZzmJxl3ecUDgV1pdvM=;
 b=i8pky5ZHo413XWYuR+8GuC/WH5pTqAbq6qOb1A19JuEjLD/mjT/A6H2/25PrDKs+VkPwGdA3H01KFjQ3cGM9CrpEeJ24p1cLQDovk1OUK0CG7gddn8852dKRxXgq9xrCKG/tC2dVNNHYXwd1Oidz00/UA9cmITv4i2YRnViDFmDcuWc3rXlhnYzhnHsIQVW6Is9GtShooNtg4kSTBh2jm8nS8FYev1rsrOoTMEABJJ8WQaL2c+tfJzSS6iQ8DjdtJ8t1/SB/c7U3+cCVOR04+7HoDr7769tb4qBshX8jDZ0gt0SUvimUm41yAGbnZZ5CxEUcTgjj6BiO2p4c7VBwDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z/e8pKOBHv2QvT/dWS+rRbsFLZzmJxl3ecUDgV1pdvM=;
 b=GVvaz2knNgnXi+qhnFl8DfwJQPJnnvw44HImCT1fnbeBvB6ZPIzYPMB/2TqoTLOCflEim55qTF5R89t5GVRK8RYgMXTCjzsQjjBsYSESh/GEaFDuhxVb/2xQ0eKl7vmN6cLJyRiDXHg6hdwNVV4As4V7t7gx6bNDfKog9bb4mzs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA1PR12MB6701.namprd12.prod.outlook.com (2603:10b6:806:251::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:47:53 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 15:47:52 +0000
Message-ID: <fa8d29c6-0178-4117-a546-05a80016b8c2@amd.com>
Date: Wed, 2 Dec 2026 16:47:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: switch vm->tlb_seq to dma_fence_chain
 handling v3
To: "Li, Chong(Alan)" <Chong.Li@amd.com>,
 "timur.kristof@gmail.com" <timur.kristof@gmail.com>,
 "phasta@kernel.org" <phasta@kernel.org>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
References: <20261127105656.3187-1-christian.koenig@amd.com>
 <LV2PR12MB5773B9D6386E85F5F85836069B4C2@LV2PR12MB5773.namprd12.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <LV2PR12MB5773B9D6386E85F5F85836069B4C2@LV2PR12MB5773.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MN2PR22CA0018.namprd22.prod.outlook.com
 (2603:10b6:208:238::23) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA1PR12MB6701:EE_
X-MS-Office365-Filtering-Correlation-Id: e89e703d-071d-4bbb-f3a8-08df508ba00f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|18002099003|6133799003|261009221227099003|261009223027099003|3023799007|22082099003|56012099006|10067099003|261021123027099003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: dyxawRBMijmP8BBlErX8tUkz+VboldiTrXayiBEgTJDS5rba7+yEiYCuiHWydDebZP9REQVbAD9Nn8gdiJ12CeJ8AAjAcKigaGmGvVOFCXhZo000E89jiZygh61TbLsgGMwzRm4SJV4pskoWTyS4w5NRYx6OHXnVhAFGIf3j6U5yAFEBM3yk62ZqmmydKrjx4JyeWIIGSiD7hF9OzFA5PQGiLC54Eu4jql1+jejTf+SRORB3v4GkQBAv6BXumdf/ZAIMof0I7N2xKhL7XLAxZWmEMMNI3IeocuWu6YCxFFAMoutt4cxuSgKmmK1sCq/a3G8Z3bouiwrC+7oU0VKPGz5s4wLMfmxworTsgnHIP+peuQNloqNf4S1HKfddJtrFq17hZuCAQwQtHQoe8Fi9xCam9XsTncOdHbSzkSUfbDZW0mLDtY5sqtK6qVGDUuujsHrmmsGDrQBUfffRtBMmYT6jmS8WkNfmFgu0nvb9jadIOF0pdOwHTg6ZBzJ/+B+fvju6XHjnnGyloGyi9Ve35W5E6u0tj177CWCktowTDrmTMhtI0cTODAHyJMzA44zmNbPJqGgMkVFA+vxcuLwJyM2tJaHP8VDg0z6Xk6pJI6P8Kz3QqoHJdH/7AAY4JkMlypKQcjo/o9Oy+pVrxVSsYtmXmAPk0+dxxiv8IpuliYA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(6133799003)(261009221227099003)(261009223027099003)(3023799007)(22082099003)(56012099006)(10067099003)(261021123027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ckthT3dmSGN4QnB6SlpwVXJTMGVpRUtrdFcrWmxxUllCUlFzMXBzbFRmT0ZQ?=
 =?utf-8?B?UXhDZlkvOVRoZzNPYUhsUGtaWHJSU0prSy9NdEoxU0hXNVBJV21XZkc5Vkwx?=
 =?utf-8?B?ZEhPZ1NFa0lLT1BGd1ZQby9UdWF3cDBOK2kyQmsvbURneUdDWWtWa0hoRDNB?=
 =?utf-8?B?eFNPd0NYZTQyYjZnekt4ZHdmZVVrOHNCREozL1pQb1lZK3Fxc2lYbldqWmJx?=
 =?utf-8?B?bVpuajRIeG9qZWUrT1MxWkhUaUNJYW81VkRXaWhhcDNGVEJ4ZU5QNGpnQmVD?=
 =?utf-8?B?VWRtdlRLUjJVajBERm8yQU14OWZCYUNDYzZ0cmpPNk94akQ2YkdZYTNYWWI1?=
 =?utf-8?B?ckNuSkJIM3o5anEyc1l3RERqdVVHWjVXYWhWUnpBVkJ3eDYxSFlMSTRhb3Fu?=
 =?utf-8?B?b1B6dmdsaHlmQXdGUHhKNTczVytaV3V3UHYyMGpUVzZ4WDFEcXM2a2VvOCsy?=
 =?utf-8?B?ZXppckMzeExTQU9CemFrbW9BSkIzYjZwL2pLU0V6c2ZvQy9sV0JFaGU5OGsy?=
 =?utf-8?B?UG53NEFqLy92YkJQVDZjZzAwMnFUOXE5Ymk2Q1lHUFEyVzBmYnoxbnUwQlBT?=
 =?utf-8?B?YmJ6WGFtZUpPVmtIanhUMVlCTFkxWXo4eC9CRHdpZzU4SGhmdSt6ZFFiUk8w?=
 =?utf-8?B?UUViK2tGbHp1VlB0T3R0dXVraXQwejIwbVNxaGk0QUxuajYxK0ZxdmNKbXZv?=
 =?utf-8?B?OHN4WllCWHRRdzNzRk5FN0RYVE5RR2ovRWo1TTVJYk1FVjgxNjhPQzZIQlVm?=
 =?utf-8?B?TkZsN2RYRUpWZE9hd2pMandkRzZMVjVnaHM5Z3RoUE1ldC95NWYyVDdTVElp?=
 =?utf-8?B?OXhHUTRNZTZHYUxyYkp2dVcvbllEcXBrVW8zd0hYUStkT0dpZmwwM1U3UExa?=
 =?utf-8?B?MHVVMG5ZL016NEZySmowSENlbUNYaFFVTVpESFNYUUM0UUxRQlRSMXJTUmJi?=
 =?utf-8?B?K2txRlpobWg5SXZ0VlpINDRjQ2pDRDh5N1YyMVJOelR2eWNxOEpGY296dXVX?=
 =?utf-8?B?SVJVT2ZkeStLS2hJT0xOM01zdUcxOTRyVm5lMDUxK3ZhZkhkMzJENkZSUmtE?=
 =?utf-8?B?OTBGMGc2YkMwU0lTSGtDeUNhWkQ0aHRDUnNZSFJGdlNxakFjL2FTRzFNWWdC?=
 =?utf-8?B?WGZKMzVlejB6ZzZvdjJ5L3F4NTcrbFlyV3kwQTlSZjlOL0lFSUwvRU1CbGl3?=
 =?utf-8?B?RUFpeDVnS2czZWZsdnkyQkJuS1JndWJUT0NZK2NqWFZOZ2tKZFJJdXVxZHhM?=
 =?utf-8?B?NTNXRnlxQThEaTVZSXdIYzdGMUdkOXJOeElDd01VYmJja3JFVzVSNFRWaXY1?=
 =?utf-8?B?L1hGVDIzUDFJZkUyOVpmT3NNa0p3ZmxJSmNRQTJiZ0lxUjgycFJoa01yL0V4?=
 =?utf-8?B?bDRXSGVnZVFIZ1FhdGp4eVNtTXNmRDhQRi9ER0pGbzNKNkMyQndyUFdaMVNL?=
 =?utf-8?B?cDgwUVUwTDUzT1plRkpRZUMxWGxlZ1RHb1dyWVFEaHlsSkFDU2xzZzRYZ3Bv?=
 =?utf-8?B?SFJzNm1MMFZzU3REblhmaFRLbTMwOU51K3RCd2QxM0MyWlVPR0NDY1NKRWJS?=
 =?utf-8?B?U0FJWFRFemdWZStmNTcreWZ5Sk1RQXNvYitHMHV2UUt1MENjWUdyNFVqNlRn?=
 =?utf-8?B?ZHV6QU81cGErL251OElUZnk1bUU3TDJzQWxxWHZYUEdqUEVuOEZ3QzExVkVO?=
 =?utf-8?B?WHdwNmpLQno2K2RpTXRRNjVhWnBROFpuOEFHckZReGJ5Z3pBUTc5eEZ1clVM?=
 =?utf-8?B?cDZ6eGRLdEZTNHF6ZFROY3ZGeEJuQXM4cVdmeVlza0JrNUtVQjQrVFJ5cFE4?=
 =?utf-8?B?b01sQWdpNGs0bmMzckJOZnZLSDhwVVk5VEw0ZDRINXBYeHMzSE0rSS9ad25r?=
 =?utf-8?B?UjhoWEZMcXlNTStPTldCY3Y0RDRYUkxOWW8xL0RxeUZveXI0MXhVVFFtT04v?=
 =?utf-8?B?NU4zVHUvZkVMOWhUVzdtd0JWZ2JvK215NkE4WlR1OU54aTVpSXJsS2tmUk5k?=
 =?utf-8?B?VGZ0NU5lK0VjbnZveVJTZU51WEd2Vi9Xc2hhK2E2NUVDYUNvOElEWlJBWVN5?=
 =?utf-8?B?bE5OaExJOWlFNFVXMlVaYm0zaFF5TmRaSXd0T3JzYXYvMzhCeHpTZ0RzNnpq?=
 =?utf-8?B?K2l1UzNpY255K2ZRb05WTkFKM2p1eVBiWlFlOXJaSFptM2NuUFJmbXFwREVM?=
 =?utf-8?B?b2k5TXVmUEJsSVhyNXhHejU5RTk4UFJmYVB5TS85T21jRHVsSWM5K3lCK05i?=
 =?utf-8?B?TjlUaVk0aWdIZncyS3JrYWI5QVBZbXFjSjh5UjN6S3NYbGdkK1NNY3hiY0x0?=
 =?utf-8?Q?2YBhfOo21v3249YB6k?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e89e703d-071d-4bbb-f3a8-08df508ba00f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:47:52.8717 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jHe+RdmO47y+SUqMzsWlppwBJI7yGgBQDeQKqHVKxWqJ6ekZCt9xDrD7fpCyeWos
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6701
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

On 12/2/26 11:33, Li, Chong(Alan) wrote:
> AMD General
> 
> Hi Christian,
> 
> v3 passes the page fault reproducer.
> 
> But I still have two comments.
> The first one is a memory leak.
> The second one is an optional optimization.
> 
> 1.
> Every "goto error" in amdgpu_vm_update_pdes() leaks the chain node: a
> failure of amdgpu_vm_begin_critical(), prepare(),
> amdgpu_vm_pde_update() or commit(). The chain node is not linked into
> vm->last_seq_flush at that point, so amdgpu_vm_fini() does not free
> the chain node either.
> 
> how to fix:
> use the same pattern as amdgpu_vm_update_range():
> 
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1139,16 +1139,17 @@
>         if (r)
>                 goto error;
> 
> -       if (flush_tlb_needed)
> +       if (flush_tlb_needed) {
>                 amdgpu_vm_tlb_flush(&params, chain, vm->last_update);
> -       else
> -               dma_fence_chain_free(chain);
> +               chain = NULL;
> +       }
> 
>         list_for_each_entry_safe(entry, tmp, &vm->kernel.needs_update,
>                                  vm_status)
>                 amdgpu_vm_bo_idle(entry);
> 
>  error:
> +       dma_fence_chain_free(chain);
>         amdgpu_vm_end_critical(&params);
> 
>  error_dev_exit:
> 
> 2. Optional optimization: could release signaled chain nodes earlier
> 
>> +     if (dma_fence_is_signaled(dma_fence_chain_contained(fence))) {
>> +             tlb_seq = fence->seqno;
>> +             dma_fence_put(fence);
>> +     } else {
>> +             do {
>> +                     tlb_seq = to_dma_fence_chain(fence)->prev_seqno;
>> +                     fence = dma_fence_chain_walk(fence);
>> +             } while (fence);
>> +     }
> 
> Only the else branch walks the chain. With CPU page table updates the
> head has always signaled, so the already signaled chain nodes are not
> released until amdgpu_vm_fini().
> 
> The signaled chain nodes could be released earlier,
> for example in amdgpu_vm_tlb_flush():
> 
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1060,6 +1060,8 @@
>         ++vm->tlb_seq;
>         prev = rcu_dereference_protected(vm->last_seq_flush,
>                                          lockdep_is_held(&vm->eviction_lock));
> +       /* Unlink chain nodes which have already signaled */
> +       dma_fence_put(dma_fence_chain_walk(dma_fence_get(prev)));
>         dma_fence_chain_init(chain, prev, dma_fence_get(fence), vm->tlb_seq);
>         rcu_assign_pointer(vm->last_seq_flush, &chain->base);

Good points, I've just send out a new version with those fixed.

Thanks,
Christian.

> 
> 
> Thanks,
> Chong.
> 
> -----Original Message-----
> From: Christian König <ckoenig.leichtzumerken@gmail.com>
> Sent: Friday, November 27, 2026 6:57 PM
> To: Li, Chong(Alan) <Chong.Li@amd.com>; timur.kristof@gmail.com; phasta@kernel.org; amd-gfx@lists.freedesktop.org
> Subject: [PATCH] drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v3
> 
> The vm->tlb_seq handling for per VMID based TLB invalidation was always rather fragile and relied on grabbing the dma_fence spinlock to make sure that callbacks executed in the right order. Otherwise it could happen that different callbacks raced with each other (e.g. callback 1 starting worker while callback 2 incremented the sequence which is read by worker).
> 
> Alan now pointed out that even this doesn't work correctly because different PTDE/PTE updates might use different locks and their signaling is not necessarily in the same order and on the same GPU.
> 
> Ditch the whole approach and drop the callback, instead use a dma_fence_chain to track all PDE/PTE updates and just iterate over them to get the last completed one when asked. Also make sure that PDE updates use the same path as PTE updates for consistency.
> 
> This not only fixes rare GPU page faults in the kernel queues but also potentially issues with the user queues should a PDE update make a TLB invalidation necessary.
> 
> v2: also handle the case where the chain head is already signaled as
>     pointed out by Alan.
> v3: keep stub fence and add NULL pointer check for CPU update
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> Reported-by: Li, Chong(Alan) <Chong.Li@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        | 172 +++++++++---------
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        |  32 +---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c    |   6 +-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c   |   3 -
>  .../gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c  |   2 +-
>  5 files changed, 97 insertions(+), 118 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index a627a30929903..6ecf7669f3b79 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -27,6 +27,7 @@
>   */
> 
>  #include <linux/dma-fence-array.h>
> +#include <linux/dma-fence-chain.h>
>  #include <linux/interval_tree_generic.h>  #include <linux/idr.h>  #include <linux/dma-buf.h> @@ -114,21 +115,6 @@ struct amdgpu_prt_cb {
>         struct dma_fence_cb cb;
>  };
> 
> -/**
> - * struct amdgpu_vm_tlb_seq_struct - Helper to increment the TLB flush sequence
> - */
> -struct amdgpu_vm_tlb_seq_struct {
> -       /**
> -        * @vm: pointer to the amdgpu_vm structure to set the fence sequence on
> -        */
> -       struct amdgpu_vm *vm;
> -
> -       /**
> -        * @cb: callback
> -        */
> -       struct dma_fence_cb cb;
> -};
> -
>  /**
>   * amdgpu_vm_assert_locked - check if VM is correctly locked
>   * @vm: the VM which schould be tested
> @@ -1026,6 +1012,71 @@ uint64_t amdgpu_vm_map_gart(const dma_addr_t *pages_addr, uint64_t addr)
>         return result;
>  }
> 
> +/**
> + * amdgpu_vm_tlb_seq - return tlb flush sequence number
> + * @vm: the amdgpu_vm structure to query
> + *
> + * Returns the tlb flush sequence number which indicates that the VM
> +TLBs needs
> + * to be invalidated whenever the sequence number change.
> + */
> +uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm) {
> +       struct dma_fence *fence;
> +       u64 tlb_seq = 0;
> +
> +       rcu_read_lock();
> +       fence = dma_fence_get_rcu_safe(&vm->last_seq_flush);
> +       rcu_read_unlock();
> +
> +       if (dma_fence_is_signaled(dma_fence_chain_contained(fence))) {
> +               tlb_seq = fence->seqno;
> +               dma_fence_put(fence);
> +       } else {
> +               do {
> +                       tlb_seq = to_dma_fence_chain(fence)->prev_seqno;
> +                       fence = dma_fence_chain_walk(fence);
> +               } while (fence);
> +       }
> +       return tlb_seq;
> +}
> +
> +/**
> + * amdgpu_vm_tlb_flush - prepare TLB flush
> + *
> + * @params: parameters for update
> + * @chain: dma_fence_chain for the signaling callback
> + * @fence: input fence to sync TLB flush with
> + *
> + * Increments the tlb sequence to make sure that future CS execute a VM flush.
> + */
> +static void
> +amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
> +                   struct dma_fence_chain *chain,
> +                   struct dma_fence *fence)
> +{
> +       struct amdgpu_vm *vm = params->vm;
> +       struct dma_fence *prev;
> +
> +       ++vm->tlb_seq;
> +       prev = rcu_dereference_protected(vm->last_seq_flush,
> +                                        lockdep_is_held(&vm->eviction_lock));
> +       dma_fence_chain_init(chain, prev, dma_fence_get(fence), vm->tlb_seq);
> +       rcu_assign_pointer(vm->last_seq_flush, &chain->base);
> +
> +       /* Prepare a TLB flush fence to be attached to PTs */
> +       /* The check for need_tlb_fence should be dropped once we
> +        * sort out the issues with KIQ/MES TLB invalidation timeouts.
> +        */
> +       if (!params->unlocked && vm->need_tlb_fence) {
> +               amdgpu_vm_tlb_fence_create(params->adev, vm, fence,
> +                                          &vm->last_tlb_inv);
> +
> +               /* Makes sure no PD/PT is freed before the flush */
> +               dma_resv_add_fence(vm->root.bo->tbo.base.resv,
> +                                  vm->last_tlb_inv, DMA_RESV_USAGE_BOOKKEEP);
> +       }
> +}
> +
>  /**
>   * amdgpu_vm_update_pdes - make sure that all directories are valid
>   *
> @@ -1043,6 +1094,7 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,  {
>         struct amdgpu_vm_update_params params;
>         struct amdgpu_vm_bo_base *entry, *tmp;
> +       struct dma_fence_chain *chain;
>         bool flush_tlb_needed = false;
>         int r, idx;
> 
> @@ -1054,11 +1106,21 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
>         if (!drm_dev_enter(adev_to_drm(adev), &idx))
>                 return -ENODEV;
> 
> +       chain = dma_fence_chain_alloc();
> +       if (!chain) {
> +               r = -ENOMEM;
> +               goto error_dev_exit;
> +       }
> +
>         memset(&params, 0, sizeof(params));
>         params.adev = adev;
>         params.vm = vm;
>         params.immediate = immediate;
> 
> +       r = amdgpu_vm_begin_critical(&params);
> +       if (r)
> +               goto error;
> +
>         r = vm->update_funcs->prepare(&params, NULL,
>                                       AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES);
>         if (r)
> @@ -1078,73 +1140,22 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
>                 goto error;
> 
>         if (flush_tlb_needed)
> -               atomic64_inc(&vm->tlb_seq);
> +               amdgpu_vm_tlb_flush(&params, chain, vm->last_update);
> +       else
> +               dma_fence_chain_free(chain);
> 
>         list_for_each_entry_safe(entry, tmp, &vm->kernel.needs_update,
>                                  vm_status)
>                 amdgpu_vm_bo_idle(entry);
> 
>  error:
> +       amdgpu_vm_end_critical(&params);
> +
> +error_dev_exit:
>         drm_dev_exit(idx);
>         return r;
>  }
> 
> -/**
> - * amdgpu_vm_tlb_seq_cb - make sure to increment tlb sequence
> - * @fence: unused
> - * @cb: the callback structure
> - *
> - * Increments the tlb sequence to make sure that future CS execute a VM flush.
> - */
> -static void amdgpu_vm_tlb_seq_cb(struct dma_fence *fence,
> -                                struct dma_fence_cb *cb)
> -{
> -       struct amdgpu_vm_tlb_seq_struct *tlb_cb;
> -
> -       tlb_cb = container_of(cb, typeof(*tlb_cb), cb);
> -       atomic64_inc(&tlb_cb->vm->tlb_seq);
> -       kfree(tlb_cb);
> -}
> -
> -/**
> - * amdgpu_vm_tlb_flush - prepare TLB flush
> - *
> - * @params: parameters for update
> - * @fence: input fence to sync TLB flush with
> - * @tlb_cb: the callback structure
> - *
> - * Increments the tlb sequence to make sure that future CS execute a VM flush.
> - */
> -static void
> -amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
> -                   struct dma_fence *fence,
> -                   struct amdgpu_vm_tlb_seq_struct *tlb_cb)
> -{
> -       struct amdgpu_vm *vm = params->vm;
> -
> -       tlb_cb->vm = vm;
> -       if (fence && !dma_fence_add_callback(fence, &tlb_cb->cb,
> -                                            amdgpu_vm_tlb_seq_cb)) {
> -               dma_fence_put(vm->last_seq_flush);
> -               vm->last_seq_flush = dma_fence_get(fence);
> -       } else {
> -               amdgpu_vm_tlb_seq_cb(NULL, &tlb_cb->cb);
> -       }
> -
> -       /* Prepare a TLB flush fence to be attached to PTs */
> -       /* The check for need_tlb_fence should be dropped once we
> -        * sort out the issues with KIQ/MES TLB invalidation timeouts.
> -        */
> -       if (!params->unlocked && vm->need_tlb_fence) {
> -               amdgpu_vm_tlb_fence_create(params->adev, vm, fence,
> -                                          &vm->last_tlb_inv);
> -
> -               /* Makes sure no PD/PT is freed before the flush */
> -               dma_resv_add_fence(vm->root.bo->tbo.base.resv,
> -                                  vm->last_tlb_inv, DMA_RESV_USAGE_BOOKKEEP);
> -       }
> -}
> -
>  /**
>   * amdgpu_vm_update_range - update a range in the vm page table
>   *
> @@ -1177,16 +1188,16 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>                            struct ttm_resource *res, dma_addr_t *pages_addr,
>                            struct dma_fence **fence)
>  {
> -       struct amdgpu_vm_tlb_seq_struct *tlb_cb;
>         struct amdgpu_vm_update_params params;
>         struct amdgpu_res_cursor cursor;
> +       struct dma_fence_chain *chain;
>         int r, idx;
> 
>         if (!drm_dev_enter(adev_to_drm(adev), &idx))
>                 return -ENODEV;
> 
> -       tlb_cb = kmalloc_obj(*tlb_cb);
> -       if (!tlb_cb) {
> +       chain = dma_fence_chain_alloc();
> +       if (!chain) {
>                 drm_dev_exit(idx);
>                 return -ENOMEM;
>         }
> @@ -1291,14 +1302,14 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>                 goto error_free;
> 
>         if (params.needs_flush) {
> -               amdgpu_vm_tlb_flush(&params, *fence, tlb_cb);
> -               tlb_cb = NULL;
> +               amdgpu_vm_tlb_flush(&params, chain, *fence);
> +               chain = NULL;
>         }
> 
>         amdgpu_vm_pt_free_list(adev, &params);
> 
>  error_free:
> -       kfree(tlb_cb);
> +       dma_fence_chain_free(chain);
>         amdgpu_vm_end_critical(&params);
>         drm_dev_exit(idx);
>         return r;
> @@ -2863,7 +2874,6 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
>         struct amdgpu_bo_va_mapping *mapping, *tmp;
>         bool prt_fini_needed = !!adev->gmc.gmc_funcs->set_prt;
>         struct amdgpu_bo *root;
> -       unsigned long flags;
>         int i;
> 
>         amdgpu_amdkfd_gpuvm_destroy_cb(adev, vm); @@ -2876,10 +2886,6 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
>                                       false, MAX_SCHEDULE_TIMEOUT);
>         dma_fence_wait(vm->last_unlocked, false);
>         dma_fence_put(vm->last_unlocked);
> -       dma_fence_wait(vm->last_seq_flush, false);
> -       /* Make sure that all fence callbacks have completed */
> -       dma_fence_lock_irqsave(vm->last_seq_flush, flags);
> -       dma_fence_unlock_irqrestore(vm->last_seq_flush, flags);
>         dma_fence_put(vm->last_seq_flush);
>         dma_fence_put(vm->last_tlb_inv);
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> index f6285a9d9e989..452409e95a5ea 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> @@ -329,8 +329,8 @@ struct amdgpu_vm {
>         struct drm_sched_entity delayed;
> 
>         /* Last TLB seq/fence */
> -       atomic64_t              tlb_seq;
> -       struct dma_fence        *last_seq_flush;
> +       u64                     tlb_seq;
> +       struct dma_fence __rcu  *last_seq_flush;
>         atomic64_t              kfd_last_flushed_seq;
>         uint64_t                tlb_fence_context;
>         struct dma_fence        *last_tlb_inv;
> @@ -545,38 +545,12 @@ int amdgpu_vm_pt_map_tables(struct amdgpu_device *adev, struct amdgpu_vm *vm);
> 
>  bool amdgpu_vm_is_bo_always_valid(struct amdgpu_vm *vm, struct amdgpu_bo *bo);
> 
> -/**
> - * amdgpu_vm_tlb_seq - return tlb flush sequence number
> - * @vm: the amdgpu_vm structure to query
> - *
> - * Returns the tlb flush sequence number which indicates that the VM TLBs needs
> - * to be invalidated whenever the sequence number change.
> - */
> -static inline uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm) -{
> -       unsigned long flags;
> -       spinlock_t *lock;
> -
> -       /*
> -        * Workaround to stop racing between the fence signaling and handling
> -        * the cb. The lock is static after initially setting it up, just make
> -        * sure that the dma_fence structure isn't freed up.
> -        */
> -       rcu_read_lock();
> -       lock = dma_fence_spinlock(vm->last_seq_flush);
> -       rcu_read_unlock();
> -
> -       spin_lock_irqsave(lock, flags);
> -       spin_unlock_irqrestore(lock, flags);
> -
> -       return atomic64_read(&vm->tlb_seq);
> -}
> -
>  void amdgpu_vm_update_fault_cache(struct amdgpu_device *adev,
>                                   unsigned int pasid,
>                                   uint64_t addr,
>                                   uint32_t status,
>                                   unsigned int vmhub);
> +uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm);
>  void amdgpu_vm_tlb_fence_create(struct amdgpu_device *adev,
>                                 struct amdgpu_vm *vm,
>                                 struct dma_fence *dep,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> index d03b9bbe20c7c..0510b68846909 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> @@ -122,8 +122,10 @@ static int amdgpu_vm_cpu_commit(struct amdgpu_vm_update_params *p,  {
>         struct amdgpu_device *adev = p->adev;
> 
> -       if (p->needs_flush)
> -               atomic64_inc(&p->vm->tlb_seq);
> +       if (fence) {
> +               dma_fence_put(*fence);
> +               *fence = dma_fence_get_stub();
> +       }
> 
>         mb();
>         /* A reset flushed the HDP anyway, so that here can be skipped when a reset is ongoing */ diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> index d3a5e8487419e..26af3d54895b1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> @@ -117,9 +117,6 @@ static int amdgpu_vm_sdma_commit(struct amdgpu_vm_update_params *p,
>         WARN_ON(ib->length_dw == 0);
>         amdgpu_ring_pad_ib(ring, ib);
> 
> -       if (p->needs_flush)
> -               atomic64_inc(&p->vm->tlb_seq);
> -
>         WARN_ON(ib->length_dw > p->num_dw_left);
>         f = amdgpu_job_submit(p->job);
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c
> index 180e02de73e9b..06e0fe3ee18a9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c
> @@ -112,7 +112,7 @@ void amdgpu_vm_tlb_fence_create(struct amdgpu_device *adev,
>         spin_lock_init(&f->lock);
> 
>         dma_fence_init64(&f->base, &amdgpu_tlb_fence_ops, &f->lock,
> -                        vm->tlb_fence_context, atomic64_read(&vm->tlb_seq));
> +                        vm->tlb_fence_context, vm->tlb_seq);
> 
>         /* TODO: We probably need a separate wq here */
>         dma_fence_get(&f->base);
> --
> 2.43.0
> 

