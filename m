Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AD9606A33A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 13:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FLfjMRx7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F11F510F8C7;
	Tue,  1 Dec 2026 13:40:21 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011026.outbound.protection.outlook.com [52.101.57.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAC8810F8B9;
 Tue,  1 Dec 2026 13:40:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YayBwtABzlc/jmC3pQbqhk744jXjofY2z3vmr7sCv1ehPiEd5AE+ucoHP40QNfPkQtbQjEATJwDETeMbLpJWR+wSRTXn5Lup0z42u7X8AUFXcR9W6bpw9K4xXbz1LRTOTwnTq2/l/1FxCLjQchKpvcdO/VdDrOiSLL75VLddoD+9kEGNc6SDWemFNpD1qEm8oYcRilWKN+b3873I0cTc5MjVCKmXq3U5S8FZ1unQC4BDZmQpxxDnEMwvX7P83HYYIcucdQxBhrXxrS88kUr0fQh0kOnEsuMkJ4JItv6pqxet9WJs4I72nTpOYDjJevQt9yjALdOEnJG9HNd36P1yCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OicKCovc/WevNWfu7NbsbJmwM4O+3m8kr1zLKYNGh9k=;
 b=ey1lnIpG5ErKdzZO0QDrPZshla3hIyjEKNHx3XkIyLm3K572JiXiyzo+H6SwOjS4cBOi4JjXH4PA/lm6xGYbjvQOv+jygbASCuO8syD99yKt1q9Q5XYvlIlgTPPt9T4JHz9bNOTYdogyNTdQZ+UhqnSTZwRSRe4T6UkUbr45E8aIDj+EIOxRHLDZBJ+FF6gplmdySwIhpo05cH5/599qurz428eT+2xv/2/kvsuHTXtd9rPQII3h5BWWNrdz+kJdCse0flXEJTze2DUxflmGnr1a+D6IqjGthGRFoZW2tBRVa9g06i7SMIWblJxLrbfMFhjrZhHXzb8ehVy4BRnPiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OicKCovc/WevNWfu7NbsbJmwM4O+3m8kr1zLKYNGh9k=;
 b=FLfjMRx7YR925AQpb4ICavijA8tg6497q+SOivsb7gHXv9vLYZ++cbERRrJh+SNu6ACJS7rQEZPhPdqQmsdO5b2Lg7pc02RQWsiP5ZCuzpwVsk0X7vXwub+vM513RfTrRHNAEQ4IQKz12EEyVPV1b0LVg9SJ5RSjjG+lwwpIUxk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DM6PR12MB4332.namprd12.prod.outlook.com (2603:10b6:5:21e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 13:40:10 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:40:10 +0000
Message-ID: <929f202c-9120-46a7-ba83-98cf37a4a190@amd.com>
Date: Tue, 1 Dec 2026 14:40:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] drm/ttm: Narrow the eviction lock scope when adding
 move fences
To: Perry Yuan <perry.yuan@amd.com>, Natalie Vock <natalie.vock@gmx.de>,
 "Paneer Selvam, Arunpravin" <Arunpravin.PaneerSelvam@amd.com>,
 "Pelloux-Prayer, Pierre-Eric" <Pierre-eric.Pelloux-prayer@amd.com>
Cc: Alexander.Deucher@amd.com, Yifan1.Zhang@amd.com,
 amd-gfx@lists.freedesktop.org,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
References: <20261201090028.86494-1-perry.yuan@amd.com>
 <20261201090028.86494-3-perry.yuan@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261201090028.86494-3-perry.yuan@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0070.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::12) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DM6PR12MB4332:EE_
X-MS-Office365-Filtering-Correlation-Id: 903c43b7-10d5-4b8b-241c-08df4fb09e8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261009221227099003|261022105027099003|261026121527099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|261102130727099003|261021123027099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: 43dDY8L63350p5zs55Pi5jwk2TjeI6Xf7kShBmNe9GtYrlWhtysndS25QhibIIZYhFVCrZSfUb0g8x4X9y9i33MEbf+kSg94UqsNWk+a/LgERNxm8YALVa2KP3D7Vw+gvxMVVBKy1FN42AFkyZ2Ezyegg5wk2mdhHahWyOl9/7EeabDnh/58O5PPOY/TjbfyPUCG2MHFJE7KVKw9mOyRS1FP2fihu7x3NXZeJUL9nejNZ8yHGqxI9vJPA02NqhT291WdZweejBcexJR0/NrmPJg+1qYRuGz6fN2fvtnpfumYDtv6GZ6c4y5oNcr6vEI+LyKbyVSMeeV6E9o73upnGUTIBXev/xyYRNYFYbUjUnLK/kuUY91eZbAVNM0WQUVQ6oVc5wTFkE0bDKe03Sa8J49iILIjbL4kuf+ZIr4Nx5TtMgSUlZdBZd1cWpc8SrxIbdaNqKFWRZSK8ZpzfDIQxjh7wCU++Fbrh0FYw/ZeX+PmVXksLgWL4dyszSUw/ZmLIHCLjLnnflf5YuhK2oMv/c/r9uL2kT/OFwq+mXpkiouCFc2XwJnWZoA+r8osg++rtlh70FfzPwTedbXXQS2y+1kDtRr5W9tg/5O6FQUW7Yb/yn1Si5Fr1MdGAyjFyLlXgYacJSofOBfmBHOnOhFqHOhcDCCjb9Vq6b/MKfPcxfo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009221227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261102130727099003)(261021123027099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T0NSc0V0c1dYUWV4UG5GOVV4U0N3RkphSzlKWlE5REJRQkRwMlYzeGFkOGxG?=
 =?utf-8?B?OHpPSFdqSGFjUTBPWENMMFIyQXc5VGVrTVpaMHlwVGxUbkN5Vy80ZzVieG53?=
 =?utf-8?B?WjVJaFVIM0VHTkhSRnNPOUQwclJnQjRSQzAvaWhjdTRUT040R01ZeVQ5STdH?=
 =?utf-8?B?Y3FsQmF3alU3eHpkUVNkc0paV3pIamkyOVYxMjN1TTRUWEgvWkFTWXJGUUhT?=
 =?utf-8?B?T0Q4VlgybVEyQnRiQmQzOVZkSy9yaEtLWll5bituYXpHQXh0UHE3RU8zanhk?=
 =?utf-8?B?dFZJU0Z0T2pkR1QxWlhyeEU4SjAvWUV6UzR6T2ptVHdqZzg0M3kvOFh5WEQ2?=
 =?utf-8?B?VmJ5YUxsdS83Z2RRNFAwUnRYS0h5ZVhFaU03YmZIYVIrdXhDS3JIK2tZRVdN?=
 =?utf-8?B?N0d4UVFPWlFtZ3RNUHNkTDQ5NFU3YXpub2ZOc1ZRcjZXL1BxZm1OdmVuVVhI?=
 =?utf-8?B?RHNZNEVZUEtYeHBaTUVSRlIwbkpXdHRwVEJmZ0l2ZldDY0U3cWpZMmZFR0sy?=
 =?utf-8?B?MXZFckFEeXFRUXk4RlBIQVdzRlF6cnNaYUNUU1Axdmlid2Y5eUMrWm92K01y?=
 =?utf-8?B?ZlhGNjFLaWM4VnQ1NjlEYzN4VXMxeExiL25vZjUwSVBjeXV3cVBlWmx0UDBQ?=
 =?utf-8?B?SXJhdHZsYlFlK1lWVTdxRG5vUGdENkJkN3UwM2xNaFhldzhOS3dDajgrT28z?=
 =?utf-8?B?Y1liWWZxZm1xcm4rdmYrdlFsVDNZcVF4eEw2VzNaME1ucE5zS3EyaXN5N1Jp?=
 =?utf-8?B?MzNyVm54TVkrVHB1YmtpOVhZdG5MZjkya09GV2xJRE1yOFEybThkNUFqa1ZT?=
 =?utf-8?B?NFdWSGhWclBsQUNsMzFUaEZEeDQvZXRiSE9LMUJ2d1QreHdzN3ZFMnMwZ2ZE?=
 =?utf-8?B?dHArWGR6aDIyV2tRaG13dHlYc3ZoNjdSNTJ1VjR6dHdmWEVHcmhXa0UybTRy?=
 =?utf-8?B?SFliMklXQW5xUklFMmgvZk13NXZmQStaNkFVMDhsUXc0Smg2RDhPaXFqK21U?=
 =?utf-8?B?Wld2VlN0T1N3VndtM3Z6Nm9rV3RrblJVWk9lOTBZb3NXNWpaZEUrV0RBS29F?=
 =?utf-8?B?Q0o4d1JnWS9iY2NLSERZR0IyM2ltb2U0aGJBZVVxRHVaMG9GTTFqbnhiUGw2?=
 =?utf-8?B?ajZXY0R3UVMvSitSNVhmK01ya0ZrMzdBMVhEY0xDL0dnQnMwZUR0b3RyaU00?=
 =?utf-8?B?UlZjdTBBd1pvNDlCM29NeTFyTUdrM2hYNHR0NXJOMVI0d29LanlhaGxZZUlO?=
 =?utf-8?B?YUFObDhuZTQ1OUZXMVlWVVZBTklZL2d4QXZZNGgwZ3ZLY2wxSFhYVUVBNVdY?=
 =?utf-8?B?RVpjVXdaU2J6aGFLWjM5ekxZY3ExbmNBZ0RDV1NXbVJsVnZBZ2RteU9KbEwz?=
 =?utf-8?B?Y004anA1WWRtbi9HK3JTZCtuTnJtb1ZKMHlkTUJKWjJucWlrV29DTVlCM2lZ?=
 =?utf-8?B?RlZ6MGRWS2R2MXBNOTVJQzNmUEoxRDUxZGEyUjZSSFFkRXpuNHd0by93STFM?=
 =?utf-8?B?SEc5bWNrVkc3YXdKNk5SL3dpNWJFWWVmcE9oOXUxOERuZVhWWFVieG1YY0t6?=
 =?utf-8?B?QjVJaGFKaEx4Z1V5ei9xaUhEUlljRTQ5QkVsMVg1N2w3SXRFUmNzNE85Rlc3?=
 =?utf-8?B?Z0FLZjFQekovYnU2U3VIZ0U5eTZydGtraGdXeTRrdkVrRHUvZ21QamhUZXdX?=
 =?utf-8?B?MWhMNnA5U1B6eko0K1pUMXlpbTlnYXdMaFFGZVEwd29DN0FyZlFGbXQxWGZO?=
 =?utf-8?B?eVhYdHZEWXIwNmN4V1NoV0xaOXkwVVZ3dHVlQnhNRzJrcWJURno5b2RaMlZP?=
 =?utf-8?B?bHZyOXBBNXNFZlcyb0pmbER4STlxdy9mZlp2VHMxWmljcm90bEdheEpxVElk?=
 =?utf-8?B?TzNLeVFuUmY5RWI5STlERU5zT05hV3JudVlsT3NoVHhCTUFJZzYvQ0ZXOHNN?=
 =?utf-8?B?eVZieGRNOVBaQUp0V2pFclNHNm5VNDNmUFN3MTJaTUx1M2xQTm9PekhySFRV?=
 =?utf-8?B?dW9mL0F2Tk13V1RLZlprLzhWT0F2bWhTMHRSQ3VWTmhnSmMrVkI4RjdKWE5y?=
 =?utf-8?B?dWU2TlE1d0d5OEZQTG9nTjRFOHBLaWR6aWEzdnYrV1dBQktEb2ZaSm55N0hx?=
 =?utf-8?B?dFlzSDRYWUE5bU9mcUY4ZFRqdlBrUnlkdzJvZWlIbTdJZU8xYmlPZ3EvMnJB?=
 =?utf-8?B?RmJIRnN6eXRlOTFsREhtQ3hXeVNQTXRmTzlkSm5rNXFXdDUvNkNnWC9RdUZV?=
 =?utf-8?B?dkJYQ1UwdTVoNWtJN0M4T0czOE5RMXdtRXdSd1hMb01xdnFBRklDdmRaTFlJ?=
 =?utf-8?Q?H2vqF02d73Wk2F541I?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 903c43b7-10d5-4b8b-241c-08df4fb09e8d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:40:10.4687 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jPAGx4yf2Qp0Ai7b8k7bzGmauTOI39QxXR59DQWXADcgbRLcPX66CgumjhoWy09k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4332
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

Hi Perry,

first of all TTM patches needs to be send to Natalie, Arun and the dri-devel mailing list.

I'm also adding Pierre-Eric since we came up with the TTM_NUM_MOVE_FENCES together.

On 12/1/26 10:00, Perry Yuan wrote:
> The resource manager's eviction_lock protects its eviction_fences array.
> When attaching those fences to a BO, TTM also holds eviction_lock while
> dma_resv_add_fence() scans the BO's reservation list for an entry to
> replace. That list is protected by the reservation lock, not by the
> manager lock.
> 
> Take references to pending fences under eviction_lock and add them to
> the reservation object after dropping it. This keeps the list scan out
> of the critical section shared with other allocators using the same
> manager. Skip completed fences, which are no longer dependencies, and
> keep returning -EBUSY for a pending fence in the no-wait path.
> 
> Signed-off-by: Perry Yuan <perry.yuan@amd.com>
> ---
>  drivers/gpu/drm/ttm/ttm_bo.c | 25 +++++++++++++++----------
>  1 file changed, 15 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
> index ef56c18ded1b..45adcd2678a3 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo.c
> @@ -909,33 +909,38 @@ void ttm_bo_unpin(struct ttm_buffer_object *bo)
>  EXPORT_SYMBOL(ttm_bo_unpin);
>  
>  /*
> - * Add the pipelined eviction fencesto the BO as kernel dependency and reserve new
> - * fence slots.
> + * Add pending eviction fences to the BO as kernel dependencies and reserve
> + * new fence slots.
>   */
>  static int ttm_bo_add_pipelined_eviction_fences(struct ttm_buffer_object *bo,
>  						struct ttm_resource_manager *man,
>  						bool no_wait_gpu)
>  {
> +	struct dma_fence *fences[TTM_NUM_MOVE_FENCES];
>  	struct dma_fence *fence;
> -	int i;
> +	int i, count = 0;
>  
>  	spin_lock(&man->eviction_lock);
>  	for (i = 0; i < TTM_NUM_MOVE_FENCES; i++) {
>  		fence = man->eviction_fences[i];
> -		if (!fence)
> +		if (!fence || dma_fence_is_signaled(fence))

I think that should be dropped, skipping adding signaled fences doesn't make things much faster but can hide bugs.

Apart from that looks like a valid improvement to me, but did that really show up in some benchmark? That sounds quite unlikely for real world use cases.

Regards,
Christian.

>  			continue;
>  
>  		if (no_wait_gpu) {
> -			if (!dma_fence_is_signaled(fence)) {
> -				spin_unlock(&man->eviction_lock);
> -				return -EBUSY;
> -			}
> -		} else {
> -			dma_resv_add_fence(bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
> +			spin_unlock(&man->eviction_lock);
> +			return -EBUSY;
>  		}
> +
> +		/* The manager may replace this fence once we drop the lock. */
> +		fences[count++] = dma_fence_get(fence);
>  	}
>  	spin_unlock(&man->eviction_lock);
>  
> +	for (i = 0; i < count; i++) {
> +		dma_resv_add_fence(bo->base.resv, fences[i], DMA_RESV_USAGE_KERNEL);
> +		dma_fence_put(fences[i]);
> +	}
> +
>  	/* TODO: this call should be removed. */
>  	return dma_resv_reserve_fences(bo->base.resv, 1);
>  }

