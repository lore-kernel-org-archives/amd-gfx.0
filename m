Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20174606A6A9
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WhdA5Tq0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEA9610E730;
	Fri, 18 Dec 2026 15:14:17 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010049.outbound.protection.outlook.com [52.101.85.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9193210E730
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:14:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uLD0Svcru/f/gVvrvV4pJRCeieRq6g7idTBBGhCB6ydiJw4xKX/0U22B39JUZ5I9W9CUBWlc0qsAq81NfmSF/euuhKhqlD7fGn2Lpn5RExzIebPviE993YOYltmH57GgPZmdypSvh0/yOhJhS33yUo8jper17p1KjFMYtONrOSl549+BIw8KMjpWQx+dt+1lhZ1i9LvK+Fe1b2SJcTq23CuF0PxALLuJNfxbCEFTyZ6QE3eD/Y3sZuv8YO/p2aFJ6nP8JOAm+KcBBP95E2GY3HIL9Ie4lC/PI4dIpPWEtKIeZqhYv8knhafwbfpG0YyCf5df1A0KFLy1eaclWP4/Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LH79/xSAYf7hv3zIuCvHtBj8KlRKzdezCqW6bCqW/EY=;
 b=EPVW+TXl+uAWVvLYSB+66GTp31U1UujcMDaAzdHa5faOzA6YYnLwob6FQe4maYt1gx03LV3Z8vR0/6e5bN+PndG1Aq0V8jPnFXFepTsCBoDo9DUSaVeiwyj0p40vwiqdN0Bu2v9wPCTD4MzWz8d6ZhDctP5XWUiW9SDHOGNpoE5/Q7Rj2spttSJ+qr9N4WbxVEvZBoer0/mOgyeALJbJ47fXD17IeGgUMFYMYu5vhND9HgV7aPPR/x10dOuG3zVCunv52Tr2Cg2V2r240lt7FRL0plvJHslh5qyvMeIKZeKbyhTav0nGkayoScpt7h2QZpU1Ed5XtRr36JHQ+1izhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LH79/xSAYf7hv3zIuCvHtBj8KlRKzdezCqW6bCqW/EY=;
 b=WhdA5Tq0y5UVoMa5TzA6M0tjaCSMH6pT8hzwf537p/1CD4oNt0J+CqxIqLM8UPplJTB4lVe19w5SSDXUKfybkKtNBudWefo6t/t6VmEmvzcIBjo8qlCWKXHLOrwUOuOjus41qoN4Z0sOBopKN//iLb51R+3Rd3iLKH5qOvgl1Pc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by MW6PR12MB8915.namprd12.prod.outlook.com (2603:10b6:303:23e::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 15:14:07 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 15:14:07 +0000
Message-ID: <77b546c9-cd67-4781-bb07-0f9c528c92e0@amd.com>
Date: Fri, 18 Dec 2026 16:14:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: clear userptr PTEs when KFD and gfx BOs are
 invalidated
To: Yongqiang Sun <Yongqiang.Sun@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261218144841.1514721-1-Yongqiang.Sun@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218144841.1514721-1-Yongqiang.Sun@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0108.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a3::11) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|MW6PR12MB8915:EE_
X-MS-Office365-Filtering-Correlation-Id: edc6a496-d676-43f9-ae35-08df5d198f1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261102123227099003|10067099003|56012099006|261009223027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261026121527099003|6133799003|11063799006|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: FTTDkx4O9XBDM3dbpDDiU87uZHdIpSRRGQje/STBHUd3o30grfkUtoZUxCpUvO7+s7fpXArnbl8OJDMM36tVOHE/w9M6lHElWt0bN800YZBxvYAa7Qnm5ryC3UX7EiD9kWd3bMnWCTGzk1k50xejAdDF5W3advXMq39oOtjQ0mo0ESK50tZgxOUnxws7/VU42NpsCtcDevsQgiKAfPlrIAIgoZ/7ApCOLf4a2GEHsoQS7ObwSXA3KE7s57342z/sX0LHSolg393dH0ARUZLjy/j1XriKkH5HpcS8m1BIxBynqbCO9X4Clq1ldZYtNHRCoAas1zPUPpw7f5/iynJWJ3F9BhJReZyWcktsZK5mMkTy9zHh/KbkdZAHf2khJ24JnZCuhUulSyEKseVHW9rHJJROvCU1IUnr16cIU96fLpxMIwT0GFwq5MuYH+OdWkdk0B7mdtEOoWHQvWi4YRbbDZ86jTU7HeR+J778zkCPRSwipEbbeYsZe21O4ykhhkXHUg3/RORKU7T75iCcsXedK8gXUT3MVWBK2lVTlNrYLxsz0aOZa7fdkkEpUiZ8nFLtVSa8VSRbfFzv9No5C8Q+3zW33AEDZ/rhSZbPFQCniNt7tiU4SnI1A6gTfx134ipXKBpEc3/REtCE+GIW6ZAvRjBmwMrbU4LhNPfREW+uEGI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261009223027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261026121527099003)(6133799003)(11063799006)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WmRoOWxkYkFvdmZBT1I0VlJ6bWIwWkl5VFY3Um42elU0ZDhHcnZ4YTBrV3VQ?=
 =?utf-8?B?QzVrV3ZreFRjcVFpamZ6eG5iRmZKS0thQWFXN2c2VGMwSHdET3VuL1lpblF5?=
 =?utf-8?B?NDhzUEFWdEpUOHdpZnhxOGpLZ3pnaVhtTEowOU9rVTc0M2s5dUt0M2x5NG82?=
 =?utf-8?B?TmdRNWNWZUdrK3BuMTZWblgyYlhLZGdrUzRBMVB3bWI5bFlvQWhkelJCcXp6?=
 =?utf-8?B?R3J1OEVGS0NackJSYnJWc2o1d0VJQjV1S05WeWczM1JBZ2crdVppZnZOMTBq?=
 =?utf-8?B?Rllldlc2MmkxVmgxb1RLbkZpTENHNjNKYmVnN05LdW5vV3RVQWpSTTY1NXpV?=
 =?utf-8?B?MTRVdHdqOUsxOFBaL2xuOVFrV0J0ZTZSQmlVaTdiQlQvakVmbzJBRDU1WkJz?=
 =?utf-8?B?TngvRUI3L2c0akdtODg1WHRjRlBkdTVjYksreE94MTl4Q3h2T0FucTBlL3Ra?=
 =?utf-8?B?M1BwcXdQbVY1ZHlBd1hnV3VDdkIzV0l2MXdXWWhLTDU1RmtnNTZLSlRuUVBT?=
 =?utf-8?B?Z1FCVDJ6RUJSWkh0U1FydmowZzNTQ1FWZnFUSGRLSGF0aEhVOEk4VjFyYWFJ?=
 =?utf-8?B?ejJDMklNdnlLNjl5ZklJQ1hCUk8vR3hsUFh6cXF3bWVJYWdESjV5ck1Hbysw?=
 =?utf-8?B?bHdMRmM1RXVST3hWSVdpUk95VVE2WlZqeDB0UjdLUXJlbHpJcWszYzc4bDZI?=
 =?utf-8?B?R283eVdIYlp2K210SkRlZjNNY3VicWw0OHlyZk5NdUNZYXNZUm42Unl5MzNx?=
 =?utf-8?B?SnJKeHhLbWl0cFNNRnp4N2cyRDBhdlljWllvN2VSYjVPczNJUmVrRnYySExC?=
 =?utf-8?B?SEcrRDliQVRLbUtVQy9Ga0tHYTcvUzVLNEZKM1pnS0VpSTNabUdodnpEZ3Zw?=
 =?utf-8?B?N0lpYUQweXY5YlI3Z1N4ZGV1WGIza3pQUU16OENCY1pXWkprK002R0FhWlk0?=
 =?utf-8?B?YUNJNGhhNC85SG94aVgwdzFVLzRBVGZEZW02amQ0QXIwalBUdFhkVitGdGRv?=
 =?utf-8?B?anV2NENZN0VKR0sxbDh2bmwzeXhKSm9CTUdpaUh2WEl6UklseG5McE5YM0p1?=
 =?utf-8?B?eUVweFhNbS9IQ1BhMllZUTZmMm5OWnROcnRWMDUyUC94WmdGb3orTUFTQVFC?=
 =?utf-8?B?eGM1Z1Q3NjlONktmbGFJOFRuUHdCMVdsR3FzeTdOQi9SREdKYjRaMFJDSjI1?=
 =?utf-8?B?bmN6bXVJNDBqUWM1RXVlMys1Z2NyUVBnLzRHM2p1MXN3bEp2Q3BQMGppQmt6?=
 =?utf-8?B?T1QzN1liQ0hUZ29KaUtHOTVMektjdm5LbGVYZERIMmh2VW1ROE42dkx2M1Bu?=
 =?utf-8?B?RFVhZGlnZm84V0IyaUxvTWRYOHRtYWtCenlVempUUkxTL1ZId3VTOU8yVGpa?=
 =?utf-8?B?TXpsamlIaWxET1VnajJvSS9RQTZ4TkxNT3BybGNDYVNiMGc4akc2MFMvUXVI?=
 =?utf-8?B?bGp0RWZ6aUNsNFh1MmpwWXlocjlnNFljbUdHekNyc1p6eENoVm02OVZETEpH?=
 =?utf-8?B?WSt5MENhcXdUVDViTFR5eUYyK2ttUzNaMXBPcUI2TGRtaTN2aE8yTyt6RDlH?=
 =?utf-8?B?YmVUVFZLbm9GbkN0cnNFcmZvYytNSXE3eld2SlBXaEIyWGpIMjZSR2RKSzJS?=
 =?utf-8?B?TkJYa2JKSU9qRjh6YTZROGtpL2N6QXM1VDhSd1h0RU9HQUcrdVhwSnRQY0Rj?=
 =?utf-8?B?T0tWS2tESVBMYjYrOVlkcHJkamt2cVVMTHYzTWJKS2hLQjlvTGs5enVsVE1r?=
 =?utf-8?B?dE9tNXdkSi9LVEF3NTZybmpQWmVHYzQxMC9sNGlLQmQ3SytLK1dYdEdoRW9v?=
 =?utf-8?B?VS8zeTV1SCtoYVlPakx3TGhiS3dXM01MVGs3OFMrZjBqNTFtakk0VzFPNk56?=
 =?utf-8?B?SWxiUmFEY2E0MFZDQnltOVBEbFlXZERYVW1tdS9jMkZXMUlaRkFaREs2NXRr?=
 =?utf-8?B?TTdHa2ZsS2tSVldkc0x2dkp6U1d5b292bGtiSTZMVVFNZzBFTFJiM2dJdldU?=
 =?utf-8?B?ZXNLZ2FVRWVTZ0tuZDRaUzY4WjV1cTdTNVZSclFhazY4aVlBL2Y2MDdSUEdl?=
 =?utf-8?B?QWZBcXNSamhnUEt0TVY5VUp1YXo5dW1aR05McmlVcmFGK3BMZWNhSGxiT0Rl?=
 =?utf-8?B?OWNQS2RmL2hsYVkySThyaVhFb3RCTjhCUXJIMmRKV2gyNGdSM3ZKZ3hxaEpn?=
 =?utf-8?B?bklyeDBZVmVyV0ZMMFlyaEpYWmJGZk9PVXljS1FMdWd2OVNzcFBISTNNaTho?=
 =?utf-8?B?a2lwcjdEVmNxTEdJWWt6RUdoS2tmUDhRM3VRZU85clY0OVhqdXRsV25WSUxH?=
 =?utf-8?Q?Lu78RIdFrN6HZPrx4H?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edc6a496-d676-43f9-ae35-08df5d198f1e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:14:06.9715 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4nWy2uwqfQ7nnXDqWySdIWI3OGn0uMM6QEcKp8XIsQixWuuawX54DRITZPjpSgRC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8915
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 15:48, Yongqiang Sun wrote:
> The gfx and KFD userptr MMU notifiers were separate callbacks. The KFD
> callback only evicted the process's queues and never marked the BO's
> mappings in the VM. The GPU PTEs for the old pages therefore stayed
> valid, so a later command submission on the same VM could still write
> through them after the pages were moved or freed.
> 
> Merge the two callbacks into amdgpu_hmm_invalidate(). For a KFD BO it
> still evicts the queues. For every BO it marks the BO's mappings as
> moved with amdgpu_vm_bo_invalidate(), so the next command submission
> clears the PTEs in amdgpu_vm_handle_moved().
> 
> For a gfx BO, wait for the BOOKKEEP fences on the VM root reservation,
> skipping KFD eviction fences, so that jobs already in flight finish
> before the notifier returns. Waiting on a KFD eviction fence would evict
> the process's queues again.
> 
> Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  |  4 +-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c       | 89 +++++++++----------
>  2 files changed, 46 insertions(+), 47 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index d99b446aa6e59..22e6d7f67b870 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1892,8 +1892,10 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
>  	}
>  	bo->kfd_bo = *mem;
>  	(*mem)->bo = bo;
> -	if (user_addr)
> +	if (user_addr) {
>  		bo->flags |= AMDGPU_AMDKFD_CREATE_USERPTR_BO;
> +		bo->parent = amdgpu_bo_ref(avm->root.bo);
> +	}
>  
>  	(*mem)->va = va;
>  	(*mem)->domain = domain;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> index 4452e6705b9ae..8eb9369a0cb83 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> @@ -52,70 +52,72 @@
>  #include "amdgpu_hmm.h"
>  
>  /**
> - * amdgpu_hmm_invalidate_gfx - callback to notify about mm change
> + * amdgpu_hmm_wait_resv - wait for all users of a reservation object
>   *
> - * @mni: the range (mm) is about to update
> - * @range: details on the invalidation
> - * @cur_seq: Value to pass to mmu_interval_set_seq()
> + * @resv: reservation object
>   *
> - * Block for operations on BOs to finish and mark pages as accessed and
> - * potentially dirty.
> + * Wait for every fence on @resv except the KFD eviction fences. Waiting for
> + * those would trigger an eviction of the KFD queues.
>   */
> -static bool amdgpu_hmm_invalidate_gfx(struct mmu_interval_notifier *mni,
> -				      const struct mmu_notifier_range *range,
> -				      unsigned long cur_seq)
> +static void amdgpu_hmm_wait_resv(struct dma_resv *resv)
>  {
> -	struct amdgpu_bo *bo = container_of(mni, struct amdgpu_bo, notifier);
> -	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
> -	long r;
> +	struct dma_resv_iter cursor;
> +	struct dma_fence *fence;
>  
> -	if (!mmu_notifier_range_blockable(range))
> -		return false;
> +	dma_resv_iter_begin(&cursor, resv, DMA_RESV_USAGE_BOOKKEEP);
>  
> -	mutex_lock(&adev->notifier_lock);
> -
> -	mmu_interval_set_seq(mni, cur_seq);
> +	dma_resv_for_each_fence_unlocked(&cursor, fence) {
> +		/* Skip KFD eviction fences: waiting on one triggers an eviction
> +		 * of the process's KFD queues, which must not happen here.
> +		 */
> +		if (to_amdgpu_amdkfd_fence(fence))
> +			continue;
>  
> -	amdgpu_vm_bo_invalidate(bo, false);
> -	r = dma_resv_wait_timeout(bo->parent->tbo.base.resv,
> -				  DMA_RESV_USAGE_BOOKKEEP, false,
> -				  MAX_SCHEDULE_TIMEOUT);
> -	mutex_unlock(&adev->notifier_lock);
> -	if (r <= 0)
> -		DRM_ERROR("(%ld) failed to wait for user bo\n", r);
> -	return true;
> +		dma_fence_wait(fence, false);
> +	}
> +	dma_resv_iter_end(&cursor);
>  }
>  
> -static const struct mmu_interval_notifier_ops amdgpu_hmm_gfx_ops = {
> -	.invalidate = amdgpu_hmm_invalidate_gfx,
> -};
> -
>  /**
> - * amdgpu_hmm_invalidate_hsa - callback to notify about mm change
> + * amdgpu_hmm_invalidate - callback to notify about mm change
>   *
>   * @mni: the range (mm) is about to update
>   * @range: details on the invalidation
>   * @cur_seq: Value to pass to mmu_interval_set_seq()
>   *
> - * We temporarily evict the BO attached to this range. This necessitates
> - * evicting all user-mode queues of the process.
> + * For a KFD BO we temporarily evict the BO attached to this range. This
> + * necessitates evicting all user-mode queues of the process.
> + *
> + * Block for operations on the BO to finish.
>   */
> -static bool amdgpu_hmm_invalidate_hsa(struct mmu_interval_notifier *mni,
> -				      const struct mmu_notifier_range *range,
> -				      unsigned long cur_seq)
> +static bool amdgpu_hmm_invalidate(struct mmu_interval_notifier *mni,
> +				  const struct mmu_notifier_range *range,
> +				  unsigned long cur_seq)
>  {
>  	struct amdgpu_bo *bo = container_of(mni, struct amdgpu_bo, notifier);
> +	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
>  
>  	if (!mmu_notifier_range_blockable(range))
>  		return false;
>  
> -	amdgpu_amdkfd_evict_userptr(mni, cur_seq, bo->kfd_bo);
> +	if (bo->kfd_bo)
> +		amdgpu_amdkfd_evict_userptr(mni, cur_seq, bo->kfd_bo);
> +
> +	mutex_lock(&adev->notifier_lock);
> +
> +	mmu_interval_set_seq(mni, cur_seq);
> +
> +	amdgpu_vm_bo_invalidate(bo, false);
> +
> +	amdgpu_hmm_wait_resv(bo->parent->tbo.base.resv);
> +
> +	mutex_unlock(&adev->notifier_lock);
>  
>  	return true;
>  }
>  
> -static const struct mmu_interval_notifier_ops amdgpu_hmm_hsa_ops = {
> -	.invalidate = amdgpu_hmm_invalidate_hsa,
> +static const struct mmu_interval_notifier_ops amdgpu_hmm_ops = {
> +	.invalidate = amdgpu_hmm_invalidate,
>  };
>  
>  /**
> @@ -131,14 +133,9 @@ int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr)
>  {
>  	int r;
>  
> -	if (bo->kfd_bo)
> -		r = mmu_interval_notifier_insert(&bo->notifier, current->mm,
> -						    addr, amdgpu_bo_size(bo),
> -						    &amdgpu_hmm_hsa_ops);
> -	else
> -		r = mmu_interval_notifier_insert(&bo->notifier, current->mm, addr,
> -							amdgpu_bo_size(bo),
> -							&amdgpu_hmm_gfx_ops);
> +	r = mmu_interval_notifier_insert(&bo->notifier, current->mm,
> +					 addr, amdgpu_bo_size(bo),
> +					 &amdgpu_hmm_ops);
>  	if (r)
>  		/*
>  		 * Make sure amdgpu_hmm_unregister() doesn't call

