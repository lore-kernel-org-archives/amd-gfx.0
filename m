Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7715C606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 09:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5gAncpif
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED06E112E6B;
	Fri,  4 Dec 2026 09:53:57 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010006.outbound.protection.outlook.com [52.101.85.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E45B10E500;
 Fri,  4 Dec 2026 09:53:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yFKs743CeEf5sS2ek7Z6IXNpRkX5j0/IrE386n/it/7R3+rVrNQYDTZoA1yQ0Z1k4AzBVuwZUJtipe1PgI/FlWYSEBoJcZkcTsi9s4MKOBpW3TdR/9OxycaFRhkd4aWxt3XYVl7ebKW6ZsBi75tKeDAUSx1qLVldkrF5Zi9cvSKIB/OVrr512FSC20GLZ1ue1DTvSgZLkNoswdBH4yRAkncPejjaa2eG9CtChTTexT7KlsEAFtBNUcaho+V4nbgULa2yw1H41bfimzYWkjzQrw6L9tA2V1kqEaacw2EDUvVkuy6dlamnW/jobOIRY2FDTkM8wjWGS9ixlMNiV51TzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zoAqkoBzOta7l9n7RvMOQicz/J4Jwtw2wV1qDnlOh0w=;
 b=B5VsGi+9fuRxR042H2MI13pcJz/ObtGMYvp5SEiLSC9jgkSaiOQjC19QzRDOIacTR6kykQK4sJrIm8HmWSPiF28ZnZD4CaGPFCj/wSmN+vZNW0ZTa1+1JinrHRP63xb6SvZACrP91FBR0UuepdZvir/pAs8zw1UN5AJPcTvvkhflBxQ4BZwnMJ++5aXmgP3Sjw6MsfEaDcvlCb8LQL2hL7G6MALDWJL9IS8BU84ux59K7W6o7WqvxndUF6osdMR/cGwbpsw3s/5VplrWr0KUKmvMawfXzo9Sx+wSXwVU1rd97I2fQOtxSvRpT9mnjHtm2V5qAqR+dKb2KcgnddBo6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zoAqkoBzOta7l9n7RvMOQicz/J4Jwtw2wV1qDnlOh0w=;
 b=5gAncpiffAPW1+0hUbu1siDg51ZFXz5/+vLDtvVMFM+4IJN+yOrod3PLyQoFpolxHD3Vnc9owIrXHG3408e/Lp690CkdZZwdDJBwbOw7e8QkuTdzbgbKduuHstSpK59gJnljsyNAz2wR8YXuY4vOnsA/+DQfJq1IxZhrROeSUEA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ1PR12MB6364.namprd12.prod.outlook.com (2603:10b6:a03:452::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:53:47 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:53:47 +0000
Message-ID: <6dc8925e-48b5-44d7-820a-c73e2a027167@amd.com>
Date: Fri, 4 Dec 2026 10:53:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/amdgpu: pass job id as part of
 amdgpu_vm_update_params
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>,
 Zihao Mu <zmu@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 kernel-dev@igalia.com
References: <20261203-amdgpu_vm_update_funcs_cleanup-v1-0-bc9e80055e41@igalia.com>
 <20261203-amdgpu_vm_update_funcs_cleanup-v1-2-bc9e80055e41@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261203-amdgpu_vm_update_funcs_cleanup-v1-2-bc9e80055e41@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0292.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10e::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ1PR12MB6364:EE_
X-MS-Office365-Filtering-Correlation-Id: bd9cdb24-9850-42ef-4052-08df51ec7db2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|11063799006|261009223027099003|3023799007|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: +iwCLSYf21P//aEeYWO/VCARy/S1WTsN7uqRI6jSbeCq+x2FxuRzwedi3K5T1NVdTyTnDr4LLueW9rDvpdeJx45vsUPn7B24wMpYoGzR972c0cw5h5tBPcjVWJxKie2c6ivS5s6g88T8HBtOJc9Bs7AGLxnGf7HlGequy08o/b2xLTaX8PXoLtcTGsv66OaX0k5aVlILQ7winH3O8sVPC1loFTQyB8cHVhsDe+rqevvzC1vbuMlfKe0h4iBb8JsPFhiKZjyDHzNTH1XdZpyEXvFbcODqC14ZaOi9ShJ8EE5E5l7dWzOpaSLlswxM2W2j4ygAuZTVt7hvMXPsJ6ES/dg1NT/KliGPg1XK36HUp4io72v6SxVRNsHB8GUxLAA9WLz9HZ5PFxK9oIkh0+FCyzxmhLEx+UYCbwsAJT5X2tY1M/J/3dq43u0EIFiW9Ic7G45ubqcbK7PrgxviNvzvcVX+ufeEenLYzMuPStSusPbARf6ykhr1ZwKzRwrzSFl0+PEl18brELRP6G642A3+V5nu4mjjvaLx3Jn3Hs49QaM0UOL9JE34lyOVcPRznhX6x02Gj/+DnU5myK/mmMwGo6DVJiphpKNecJe7iXnpHg11C+SxA8BsciilbCXyqJyd
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2VKRXEydWRUcXNVY0NyVVU4dzQ2OGNRaVJTeVNmaEViYTNXZ0pJL1ViSlRl?=
 =?utf-8?B?djltdWpRZlJVUkpScExKbHRRb0M5TW53SFhGOHcreGd5aHhzb1dsYjFUWHNp?=
 =?utf-8?B?YUhpUlRKMytyWGZyN1FhMWYxSnNSUDE5MXJ3a083VjNRUmhOUU03VHgxTisx?=
 =?utf-8?B?Sk1QY2lkclg1SFZQaGJjYXVLcHNScW93NjVMQy9senFtelN1ZnlrLzkyaWlY?=
 =?utf-8?B?NERsVkpGWXFFVWpuMmpyaHNBbWJoYStsN0x5cEJ0eWNSSkxnNEZTc1dqVTE2?=
 =?utf-8?B?TTJKMDhCQ3lvdHFqb1JDaGFHWFlUMUx5ZEFaQ1lxVEpzdytPbTBoRHBST01P?=
 =?utf-8?B?VWtxT21uLzFrcXhzTFlSWXkwMDhsQnMyVXpzZjBQUm5vOUlaak01TTVuOUJJ?=
 =?utf-8?B?NHdVTHFsK3pkNTlOZzkyMU1oZVRnZEUvOHo0TmNNa0w5VUhnekpXVU1NR3JD?=
 =?utf-8?B?eUlFUGdCUXlzcmpIbXBuQWt4S3dqN2FhWi9yUlYyODZqckVPT01vamJYVlRn?=
 =?utf-8?B?eWMvTjlYZ2t2NC9naXcxbVRTRDZKVHk0NE5vQzBlTGZVdFR1OU9QN3QwVlF0?=
 =?utf-8?B?cENSMkFUd2VXcEFKaXEyRzNLVnAyYUs4eWJremVlN2MzK0lOcmRRYWdCVVRD?=
 =?utf-8?B?TnltVHFOeU9nWFVxQ0R5bXFFZzFUbFJDOG4wNmNadWFMaGxkdVRkSUwvU3c2?=
 =?utf-8?B?SjVYK05qVGcyV3BuVXY0ZHRUd0M4QmZ0eXY3a3FISm9tVFlmOHg0bUhudWhC?=
 =?utf-8?B?elYzV0E3TDFLRkFDenVFOGhLaU5qL1NkK1g0QVN5d05NU3BkejBiRFVESllv?=
 =?utf-8?B?M0p6aWx0ZTl2RDFDMnc1MXp4T1A3M0RlZzFuYVVtaG5DR0cyLzJmc2NkbWUv?=
 =?utf-8?B?VldrZVZhOG4vRzU5Y0swTmtHa3lHSkxjbExQaVB5MG1ZVFNFWVZSRW5GS1Rr?=
 =?utf-8?B?ZXFrNjRBWDBTWEVJNVpuSngxRVRZWDNDNW4zSC96c1cyd0pmOVFBT1JzY0dy?=
 =?utf-8?B?YTRVVE8vaTBHUWp1d3JCWk9KWndPTWkra1ZCaytyTnNlZEVPbGgrekZKWEZX?=
 =?utf-8?B?eFdkTGxHbXBKQTA3c1gzK2dzQ0F1MHExZUxBdnl1RzlPUHI4bm1hdW0vQVVQ?=
 =?utf-8?B?RFIrN1h2TW1BR1dRTGNPNzh0YVZXTnh4QkVsc0Y2eHhyWTFuVU1MUmVZMEkx?=
 =?utf-8?B?bnFBNzZtaXY1V2xlTEs0eEx1TUNML29wVUpuVmZuN2FTbW5KRjlSc0ZOVXFT?=
 =?utf-8?B?VWVHeGYvSW5QMWZDbkR1ZGgxUWdxS1dsaFZkTzlnaDN0QmxSSU4rRlZmUVk0?=
 =?utf-8?B?cWhqTUVsNnJnaS9EcGgzMVo5RXY4emtsS3k5NGZ3bERnVkR3TFk5L0pHcDQ2?=
 =?utf-8?B?NitjR2RDMVp0NTk4cVE4UnRzdSt3bkJNS1ZlTXgwTmxSMHdCU0pvWTBGTjhM?=
 =?utf-8?B?ZWpadW5wNDA5Y25HdTFqaVVFYWNYa1pldVZiZkhUTnZVazN1TjVNS2RUSEVm?=
 =?utf-8?B?RndLMVUzaGl4eFpLVDU0RzFMUW12VGRlQk9uTHE3WHhHbldIQ2VzdkdMZHVH?=
 =?utf-8?B?Z1dEY2VpNWJTQVpTRlp4aklyUFo0MzZmRVY1ZkJuSmhjNDdxZE9jVHo2T1Uy?=
 =?utf-8?B?aVcvL0hXY21qdXJ6enVXWnFJK3V0WEhjTnhGM2Y0Z2RBTVI0K29LeXRxN2VI?=
 =?utf-8?B?cExJOGJvb0VPaktIbmpKaElNc0pHMFJzQ1pMUDd0eTdjRnEwQVlZZ0ltSkpB?=
 =?utf-8?B?dUNDM3ZiY0tUd0dXWm9ZK3dLQXNYQ0ZkM1grZS9HbXlFT1NGOHlscVJzMWFx?=
 =?utf-8?B?MUl6LzBKRjloQ2RSUW9vb2ZlMlljMXpKcElVVFVpVVFIMTdjSkZxVWJFa1ZN?=
 =?utf-8?B?SWw2VXkyc0h0ZmhMVGxtRWY0WWI3RVVKUytOZnJaVlBCS1ZRMEpaekNOMktY?=
 =?utf-8?B?N096VnlsYmJMN0tXSG15UlZCSjVrRFFLOHpIUytnTFZORlNHNnIrMXZRc3JB?=
 =?utf-8?B?SzdZWFpHeEQvTlVFUk5WV3M2dkxQalhTTzlhcm9KWGFLNjVEdEpOKzVNL3RP?=
 =?utf-8?B?MzVoR0puR1owQmpIYytNUXZZQmxLaGtLNkpPWDlOSXUrNXRLL1JEdGZIbTZM?=
 =?utf-8?B?V1N2VytreURuMkpvRzVwQ3kvMi9ETmhnbUtkRHU1QTJadmFkNUFaTDk2NWFr?=
 =?utf-8?B?RjVBS0I1ZStGN2RNTml5VGFodzBBY0tZNW1CMkJQQ1c2ay9FOElYZi9jZG9S?=
 =?utf-8?B?MWNUb1ZsNjhFdjQ1ZTV4dlhMd25nOHlxdFhSTVA3VVdqcEZtandSbXNGWnN3?=
 =?utf-8?Q?w0KuYhmWrqOHOIq01z?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd9cdb24-9850-42ef-4052-08df51ec7db2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:53:47.5094 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fmTrx5lIl1GnmKpkdpN6/fZIsiKayohesLRvz+TjNi3Kp5+ACmMJvT8o8OYLmZlJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6364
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 22:41, Thadeu Lima de Souza Cascardo wrote:
> Keep the original identifier in the update context so replacement jobs
> and phases restarted around allocation use the same tracing identity.
> 
> Initialize the ID for range, PDE and table-clear contexts. Use it in
> SDMA's initial and rollover allocations, and remove prepare's separate
> job-ID argument from both backends and the callback type.
> 
> v2:
> Setting params.k_job_id is group with setting other params fields.
> 
> [zmu: Complete the SDMA prepare/alloc_job/rollover changes omitted from
> the inline proposal, and adapt to the current context layout.]
> Link: https://lore.kernel.org/amd-gfx/avRl4ajLaCSa8AeG@quatroqueijos.cascardo.eti.br/
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> Signed-off-by: Zihao Mu <zmu@amd.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

@Alex are you going to pick those up or should I?

Regards,
Christian.

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c          |  8 ++++----
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c      |  4 +---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h |  7 ++++++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c       |  4 ++--
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c     | 12 +++++-------
>  5 files changed, 18 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index f8f28cd99e15..54dbf7d63447 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1058,9 +1058,9 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
>  	params.adev = adev;
>  	params.vm = vm;
>  	params.immediate = immediate;
> +	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES;
>  
> -	r = vm->update_funcs->prepare(&params, NULL,
> -				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES);
> +	r = vm->update_funcs->prepare(&params, NULL);
>  	if (r)
>  		goto error;
>  
> @@ -1208,6 +1208,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  	params.unlocked = unlocked;
>  	params.needs_flush = flush_tlb;
>  	params.override_pte = allow_override && adev->gmc.override_pte;
> +	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE;
>  	INIT_LIST_HEAD(&params.tlb_flush_waitlist);
>  
>  	r = amdgpu_vm_begin_critical(&params);
> @@ -1223,8 +1224,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  		dma_fence_put(tmp);
>  	}
>  
> -	r = vm->update_funcs->prepare(&params, sync,
> -				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE);
> +	r = vm->update_funcs->prepare(&params, sync);
>  	if (r)
>  		goto error_free;
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> index ec715bcaa0f2..ad645cbafbde 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> @@ -43,14 +43,12 @@ static int amdgpu_vm_cpu_map_table(struct amdgpu_bo_vm *table)
>   *
>   * @p: see amdgpu_vm_update_params definition
>   * @sync: sync obj with fences to wait on
> - * @k_job_id: the id for tracing/debug purposes
>   *
>   * Returns:
>   * Negativ errno, 0 for success.
>   */
>  static int amdgpu_vm_cpu_prepare(struct amdgpu_vm_update_params *p,
> -				 struct amdgpu_sync *sync,
> -				 u64 k_job_id)
> +				 struct amdgpu_sync *sync)
>  {
>  	if (!sync)
>  		return 0;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index 0b7cc3a1701e..ea52be053d8b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -77,6 +77,11 @@ struct amdgpu_vm_update_params {
>  	 */
>  	struct amdgpu_job *job;
>  
> +	/**
> +	 * @k_job_id: original job identifier for every submission in this context
> +	 */
> +	u64 k_job_id;
> +
>  	/**
>  	 * @num_dw_left: number of dw left for the IB
>  	 */
> @@ -107,7 +112,7 @@ struct amdgpu_vm_update_params {
>  struct amdgpu_vm_update_funcs {
>  	int (*map_table)(struct amdgpu_bo_vm *bo);
>  	int (*prepare)(struct amdgpu_vm_update_params *p,
> -		       struct amdgpu_sync *sync, u64 k_job_id);
> +		       struct amdgpu_sync *sync);
>  	int (*update)(struct amdgpu_vm_update_params *p,
>  		      struct amdgpu_bo_vm *bo, uint64_t pe, uint64_t addr,
>  		      unsigned count, uint32_t incr, uint64_t flags);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 0eed53863604..3e6f6d7f6434 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -419,9 +419,9 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  	params.adev = adev;
>  	params.vm = vm;
>  	params.immediate = immediate;
> +	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_PT_CLEAR;
>  
> -	r = vm->update_funcs->prepare(&params, NULL,
> -				      AMDGPU_KERNEL_JOB_ID_VM_PT_CLEAR);
> +	r = vm->update_funcs->prepare(&params, NULL);
>  	if (r)
>  		goto exit;
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> index 9b417bf3ea88..6b76349cf433 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> @@ -41,7 +41,7 @@ static int amdgpu_vm_sdma_map_table(struct amdgpu_bo_vm *table)
>  
>  /* Allocate a new job for @count PTE updates */
>  static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
> -				    unsigned int count, u64 k_job_id)
> +				    unsigned int count)
>  {
>  	enum amdgpu_ib_pool_type pool = p->immediate ? AMDGPU_IB_POOL_IMMEDIATE
>  		: AMDGPU_IB_POOL_DELAYED;
> @@ -57,7 +57,7 @@ static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
>  	ndw = min(ndw, AMDGPU_VM_SDMA_MAX_NUM_DW);
>  
>  	r = amdgpu_job_alloc_with_ib(p->adev, entity, AMDGPU_FENCE_OWNER_VM,
> -				     ndw * 4, pool, k_job_id, &p->job);
> +				     ndw * 4, pool, p->k_job_id, &p->job);
>  	if (r)
>  		return r;
>  
> @@ -70,17 +70,16 @@ static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
>   *
>   * @p: see amdgpu_vm_update_params definition
>   * @sync: amdgpu_sync object with fences to wait for
> - * @k_job_id: identifier of the job, for tracing purpose
>   *
>   * Returns:
>   * Negativ errno, 0 for success.
>   */
>  static int amdgpu_vm_sdma_prepare(struct amdgpu_vm_update_params *p,
> -				  struct amdgpu_sync *sync, u64 k_job_id)
> +				  struct amdgpu_sync *sync)
>  {
>  	int r;
>  
> -	r = amdgpu_vm_sdma_alloc_job(p, 0, k_job_id);
> +	r = amdgpu_vm_sdma_alloc_job(p, 0);
>  	if (r)
>  		return r;
>  
> @@ -245,8 +244,7 @@ static int amdgpu_vm_sdma_update(struct amdgpu_vm_update_params *p,
>  		if (ndw < 32) {
>  			amdgpu_vm_sdma_commit(p, NULL);
>  
> -			r = amdgpu_vm_sdma_alloc_job(p, count,
> -						     AMDGPU_KERNEL_JOB_ID_VM_UPDATE);
> +			r = amdgpu_vm_sdma_alloc_job(p, count);
>  			if (r)
>  				return r;
>  
> 

