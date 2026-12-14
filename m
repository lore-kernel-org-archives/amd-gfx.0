Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C11C606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 10:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=09yEUGci
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9945810E665;
	Mon, 14 Dec 2026 10:48:29 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011016.outbound.protection.outlook.com [52.101.52.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B27DD10F46D
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 10:48:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UcuScBqx8718Y/GBs0DYVBjju6abahzc592eLsy/xCM0uTYss+9ls4W5WhgfEyv5SfZfq5kG97NRD92t/OGDsolA8QLSDxieCzduHUI+iUKBE3LasjdoW/SuWgjgBEByGzaDzm/8uh3desgTGOXSmfFX+IHE32cCfYW2MkEHVdQHMIN0AVMpQwdtrvNl8NSSMl9ibbL4PO9sj8o0CoUftv9+Mavb3hNNogAvgacmqmWFzngclZHBvKMByBJ6isamIY24XnbZ1JCGwpQzcEb9oyWclnjUtCjwqP+IvNc1DEPSsk08cI+7dCn8UgVvQapCGDktdns85CNbz+YrWhCXTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FEBXHT9apzVVB58yN2HdWkRDsl+t32C8Yl0zxN5d7ZM=;
 b=TQJtvVdKhhJUTS6rScyjhlZWiclifngeM8oF2R+50ZWrH2cDve/oQZoxeimAh76h9D2H5HLNJbseWAUhY4HTHWOwuM6ZkCW5GQe3APRCbBihcuBR9KqLUl+YUDHdpwwDMHCfGVzgDBkoq3YUU/Wxg2FgFpkrmdWOgKvMlYPNjQaduWOnI/79jH/Nss7zjGKxV94Vq8pLZ+PZzKMcMvbm/G9+jY0uOCWZKwIbvBxMFC/DmkFYnjs2BIx7dx+Uxn3fs5VgIiR88PejCDpuP/mKydeI5a5XoSv+Oykwdh6zIO+8BnWbRRS0jgROng/aNL1vQYPNIe8KShw+iNTSeYbbCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FEBXHT9apzVVB58yN2HdWkRDsl+t32C8Yl0zxN5d7ZM=;
 b=09yEUGciJLxp7yI1Cz7OslulZ5c4PF3ua1tyEtNSsnTa/vspM6j7NzoJLQxUJSQo8Nae03kmFVyYoKkmpnqUo/V7/P6dQJMpZWnI/1mezgH09Bin7rdm/2jVkUFOASI94vS/BJ0kb1YMLY8rlHflKX825rH2koNO5vwQ4CCfYGw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA1PR12MB7272.namprd12.prod.outlook.com (2603:10b6:806:2b6::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 10:48:20 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Mon, 14 Dec 2026
 10:48:20 +0000
Message-ID: <6e0f2526-b14a-4caf-b7bc-ae88dd1015fb@amd.com>
Date: Mon, 14 Dec 2026 11:48:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: clear freed mappings before restarting KFD
 queues
To: Amir Shetaia <amir.shetaia@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <felix.kuehling@amd.com>,
 Harish Kasiviswanathan <harish.kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
References: <20261211214811.3219956-1-amir.shetaia@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261211214811.3219956-1-amir.shetaia@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0422.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA1PR12MB7272:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c09cebd-79f7-4f71-c4ba-08df59cfc490
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|10067099003|6133799003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261026121527099003|261009223027099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: cH6UfZz8GTqijeAGTUeBE8jxWhSWztBGZZ4/wXB9SrOFSSwRFRhgdrn74WuEQGPVEIPxAM2HSR6Io9oOnqJGZVHcOv0/9rbs4lMiKC/gncWq/xyILmPaAVDQqH3YLmnvxYuuf+hpDH+KthgzUCVRl+yczoXr0hEwj6T2YeJw/cT6330FVED2V+OlJ0G6/HllHCHjkPN7B+Xbh8ZDPvoya/gG2WYdcme2hpxrwqD5Uq0MSA4D3uOpGmdcuAp/ctKOU1CQ5Frs48oe4FDYUAqdISMoutB5fPpbcsYturnb70bez7Hp+T00Kq6nba1q98Hq4nIMK/77wTXRhQvdDGu4JvNC0ktVwu/RoBxrksWIXlYZ7CFU3d+wm4DfAsF0pp7wCCAdSwzJD11FcNYtohuVDiZuSefEjpPYXO6mpSK8dezYxXeMfUevssA/gasgzsVZuKHguhasjaaQvIFERe27IBmsBycayOoO5BGzSGfYNwayXWMUbhhF66O8l55Pj5RoI/HcOLRQD1jA6OZEdn5hVjoX2+hH/ZYpUgNMRhwArGMWFA5MrN1T0WRhQFJ+Ff1f4JKFwwPg0De3Yja9EvDogP6GEwsUCnuKZeCNofkcV1veyhGckpmjcMOR6krG2DFtu+nXC3twTqx/ZvWNMFwC29oyevsp7X/ifa7GRDSrVrM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(6133799003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261009223027099003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TGZyYUlGN2I2b0ZVdDZaYlRmV3lwVGZqa0tWNFlJSktLQmpSQVNYYVdxRDNM?=
 =?utf-8?B?bUt1elltK0krMkhKOERLUVN5YkEvYTFmVEU0OUQvMWxGcGZzSUFoTE5BVTFD?=
 =?utf-8?B?cVNzVldPUlJSby82YVp5K2p0S1RFVGFVVVluMUhJK3owTjJJd3JJVE5yMEpB?=
 =?utf-8?B?RjF4eFhhejZRNEVBUm5uS0xOMyt6N2ZrVWlScGt5V2o3STNMZ05BU2prY0ZD?=
 =?utf-8?B?YTNvRzJOZ1VSNzBGVDQ2RmhLdS9XWkgyMlA1UnRjem5FUDVTYlFDZzlGM1Az?=
 =?utf-8?B?M01Oc1B5ZmRHTVhsME55ZGdOeEZCNEw2ejJzeHVxMit5OVgzdHNnMVE1ZU1s?=
 =?utf-8?B?UEZmbWtCaFNKK1liYnM0UStMVG1xdXU5SEZKNitIM1FUL1ErUFNrZXYyM0J2?=
 =?utf-8?B?dElNczNDanZQS1NyUVRGRDg0aVlvMHNjN0xQS3d1aFo4OGREZGZZQUhzSHk1?=
 =?utf-8?B?Q0RkMHE3TitkOTVOS29aYjRMd0VFLzlsWlVRdnlVUEhDU3MwYzBlU2lZaS8r?=
 =?utf-8?B?QUlMcjhjTSswUVg4STZKZ2l0TUM3OWMycXdGQlhMYThwR3pjQVBSTkx4eHNi?=
 =?utf-8?B?YUJwQVZPaWpZYWY2UUZFanBYWFhzRUdJM0twWlRicVZGQXJOZ3R1U0xlTTc3?=
 =?utf-8?B?eTBrL0V2eWtJNGdyTENIRTAwaHpXZHlkbGtTcEtmaGNGMjdsNEFsaDhqRUxi?=
 =?utf-8?B?N2YrdVd0NG1pN2ZYcVhhMUpaNUtXN0hOZ2FtVHVGT1FnbjhqK3lGRG5iWmJX?=
 =?utf-8?B?SXJvVE0vbUpsbmRTbURoLzFyd1ZtWE1FejZEQ1U5eTZCSmtUU2xGYkgzZlJs?=
 =?utf-8?B?TUpXZlhVVURFcjA2ZjBIdE9YSmZNT2JDNFoyNWtzbFk1K0ZoZXcyWGlpRnlq?=
 =?utf-8?B?VDJIMFdzckZUUituaVZaSDYwUElmcFlQaTQzSGNGSFRCa3hUU1NMa1pUbEl4?=
 =?utf-8?B?V1JoYkRSbHlLZHZSVE5UbW1EYXBlVjkySHcxenFZK09yQWdzdE5LdkYvcTlM?=
 =?utf-8?B?MU5jK2w5UkxxaW9xaVdwbmdQM3d4anJsMXRLOVRhTkhiWUcrVXVnNjhjRnU2?=
 =?utf-8?B?L2Y5MHMyQStoR3Rrd2RrTzZvM3Q1RUZCOERQRmhld0U4Ukt4bEdFYk9zc2Jw?=
 =?utf-8?B?TGFiSnBjT2h3bjBrYmM3NVJ0aWVCTjVLZVl6cWc1Y1JsUFJxRmZPaGRrWTdJ?=
 =?utf-8?B?Y2NWbkdPZFU5Yjlqc3hlMHVHNkoybXBMaG12Q1l1MzNwTk9zVVhQU3EvVXZ6?=
 =?utf-8?B?MW0wcXBlc0lTZ2ttTm1NUEkvZHZoY2xHTkZsVWY2U0c3SVhYNVZvZmpmWlJo?=
 =?utf-8?B?UXkzRFkzMzMvTm5QeHd0aUpOQ0RTOUZPNEdPWDdQZ0U0UVlNY2dwbWt1bGhY?=
 =?utf-8?B?ZDRtRHBNMFJOREtTZncvbVRTVFNjb2NtdjhmYW1lU0Z3SlNSZWhjeWpadDkx?=
 =?utf-8?B?N3lCODI3ODFaS20wWXd4OWZ6dVdDV1BYb2E2MldpQjVQc0p0TzM1WFlRM1N5?=
 =?utf-8?B?T0lScHdtVjh2RTZ2RllIRXBHeHc5VFJkbEdkd09ObkliQVllV0JucHQyYk03?=
 =?utf-8?B?K3R4REd2NjVwWjZLbThEd3NMVW43ZkpzMEIrZUE0UlIyM0RKL3crRHhhZEZR?=
 =?utf-8?B?MHdnRUFWOWxYRXdBdkh6bXNXcnhXWjdlVjJpT3VmNy9mejUwd2JOeUVxL0oy?=
 =?utf-8?B?R3ExSHFlcE02V3dGWjV3aEVuR1cvWXFRdXFTVDhJL0hRWWJ1bzJ3OWhmTzhm?=
 =?utf-8?B?TUxWNHpLVDdZR2lNcHlZTm5lekhBS0F1N2JhNkVmaitKaVkycW9uSWxwOXJ5?=
 =?utf-8?B?MzJMMUpScUZhR2cxUDZGcE8zNVpjNWFzd21yMEhTOWJaYzk4aEJkcnRsUFE5?=
 =?utf-8?B?ak1DNkpQRUJhUnVzY25KditFM2RtSDAxMjR4bEQzOHpZMG4zLzJsaGZmUTdw?=
 =?utf-8?B?UzErSkg3enJTSDBTdmNqMGg3NTRJREJaTEQ1emUwRFk4a3A5ZFpkMFY5ZlNt?=
 =?utf-8?B?M29BNi9STVp4dmNLWlZvWkhlZGNSdVMwTmZVQ3lKYitWeTVsdlhKYWY3S0lh?=
 =?utf-8?B?Z0wwRTJ2QVh4NXRkelB0KzNaVW9iWklLNUpBelFlTEh5cmh4eEkzZXpvTFdn?=
 =?utf-8?B?SzlNK24xeDZwWlVJazNBcHV6aHZERnprUHVQTjBDRWJNbzRCNWk3cytiSHlh?=
 =?utf-8?B?MHl4V29FWkxCQzVJVEcxa2pWeHlWaGZwMmgrbFpHR0lTblNhSHBJQUUvTUFq?=
 =?utf-8?B?Si91QUtlWjg0ZUcwTTYvYll3STFhR1ZkalZnQlUyVk9SSFRGeC82TVZXUzJV?=
 =?utf-8?Q?Pegq/fo6VKSZnNPpyh?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c09cebd-79f7-4f71-c4ba-08df59cfc490
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:48:20.2308 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fwyeWB3DwlRnPZ15j26EdH8epFi/qvFOrhU/T0sBVQQJZVVWKqSpCLWqXHEtKRTo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7272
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 22:48, Amir Shetaia wrote:
> Mappings removed with AMDGPU_VM_DELAY_UPDATE stay on vm->freed with
> valid PTEs until amdgpu_vm_clear_freed() runs. Command submission does
> that before every job, but KFD user queues don't go through CS and
> neither KFD restore path flushes vm->freed, so after an eviction the
> queues can come back with PTEs for ranges that are no longer mapped.
> 
> Clear freed mappings in validate_invalid_user_pages() and
> amdgpu_amdkfd_gpuvm_restore_process_bos() after the VMs are validated
> and before PTEs are updated, and in amdgpu_amdkfd_gpuvm_map_memory_to_gpu()
> before a new mapping is written, so a later clear can't wipe it.
> 
> Also keep a mapping on vm->freed when amdgpu_vm_clear_freed() fails to
> update its PTEs instead of freeing it, so a retry still clears them.
> 
> Fixes: a46a2cd103a8 ("drm/amdgpu: Add GPUVM memory management functions for KFD")
> Fixes: 5ae0283e831a ("drm/amdgpu: Add userptr support for KFD")
> Signed-off-by: Amir Shetaia <amir.shetaia@amd.com>

Good catch, a few comments below.

> 
> ---
>  .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 34 +++++++++++++++++++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |  4 ++-
>  2 files changed, 37 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index a5d1d83ee5d3..6519251cbcd1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1364,6 +1364,25 @@ static int process_validate_vms(struct amdkfd_process_info *process_info,
>  	return 0;
>  }
>  
> +/* Mappings removed with AMDGPU_VM_DELAY_UPDATE keep valid PTEs until cleared.
> + * CS clears them, KFD queues have no CS, so do it before they restart.
> + */
> +static int process_clear_freed(struct amdkfd_process_info *process_info)
> +{
> +	struct amdgpu_vm *peer_vm;
> +	int ret;
> +
> +	list_for_each_entry(peer_vm, &process_info->vm_list_head,
> +			    vm_list_node) {

That most likely doesn't need to be a separate loop.

> +		ret = amdgpu_vm_clear_freed(amdgpu_ttm_adev(peer_vm->root.bo->tbo.bdev),
> +					    peer_vm, &peer_vm->last_update);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +

...

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 47cde5459469..dc8476408e9a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1606,11 +1606,13 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
>  		r = amdgpu_vm_update_range(adev, vm, false, false, true, false,
>  					   &sync, mapping->start, mapping->last,
>  					   0, 0, 0, NULL, NULL, &f);
> -		amdgpu_vm_free_mapping(adev, vm, mapping, f);
>  		if (r) {
> +			/* PTEs may still be valid, keep the mapping for a retry */
> +			list_add(&mapping->list, &vm->freed);
>  			dma_fence_put(f);
>  			goto error_free;
>  		}
> +		amdgpu_vm_free_mapping(adev, vm, mapping, f);

I've rejected that change multiple times now, we seriously need a comment here and/or change the code to make that more clear.

amdgpu_vm_update_range() on a freed range can only fail with -ENODEV.

The only other possibility is that we failed to allocate IBs and that is such a hard failure that the VM is unusable after that.

In either way it doesn't make sense to keep the freed mapping around.

Regards,
Christian.


>  	}
>  
>  	if (fence && f) {

