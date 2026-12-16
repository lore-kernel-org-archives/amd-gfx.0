Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8364B606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0ro0N+pB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 135AE10E16D;
	Wed, 16 Dec 2026 12:28:57 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012046.outbound.protection.outlook.com
 [40.93.195.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90D6E10E16D
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:28:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ss2vwcKJzIsT77025m0OURYZI0yOv+MhDVJnmPRZtRtF74Udgvb2N/NRpuyoSsQ9T6nSWG40RJ0HXHVi+Ll69053ViralVeJWfhiJwxv36eINVplz8L+kwLWpwltFSRptGEf2HC6ejuInxZVtlgbiootsd/kImPNyrWTkLDR8jsfG8QAnnRpz9/kwVArLE9O4t1dLIIA6QjFMmRhrR0iRBNybHXmwpIQSC9LFKTMM8wiE2IOTWlXnmvmaPh9nEdwEhtLuu2stsIwsYiIycrbn1ys8yRj3GWZkAojFwD8HbAZq3oBade9tfwsMyuzga6RCySBIpyEhJYLTp0FKH1akw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yNT1BNCIljwjxxbX5vAJhvYzgpQEUuZ2r7BAoRKXMEI=;
 b=Hn1z3XaDUhs3K76i9dgvcUZ5dHiyUYqoMdOv9Pz49D/b8sV6m5cFqyRsaJijN6LhodPd5kAAuEDDlqF+5s5Z22Dw77yWiAGecyZIUbbHYiYUyYSUGkruzc9mDbWeyxU4FjZsQCC4Z9wioF7gLi45C4ulm98uzwGK6YRXua2Y75FoJiLGfZ19JUmYxeq33sqY2kvU1MSuZKDROWOKj8RHBMTN9IwK1NjpM5ZWFz1b0v9aH3ymczs/8vSsMGeUyVQAIgbmmeoONass/K3L2a568Wrk/h7p991NdpZImw+7age2YD9wam+Yjvc1on95+yH5DV1I3+QnfIbT1vlUwDUxpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yNT1BNCIljwjxxbX5vAJhvYzgpQEUuZ2r7BAoRKXMEI=;
 b=0ro0N+pBuENOyroBhaYCKX8fCdaiiCZZQUoQ1k2HXq6hxINQB/DCQbuNsTVDHGtUM6aPnAK1WnBEYoO7A/sH2wjg2smVafcAlSNOiEnqbO5lR25/QkBRjEaIrecuBfeeozWVTpz/tYMj2mYOYbWv0Xj47RkKjoY777a5F8niEMM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB999311.namprd12.prod.outlook.com (2603:10b6:8:42c::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:28:46 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:28:45 +0000
Message-ID: <dcde1fd5-8439-4d1e-9ba0-8586af18cf94@amd.com>
Date: Wed, 16 Dec 2026 13:28:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: Reject read-only userptr IBs on the second
 UVD 7 decode ring
To: Zakaria <zakaria.belkadi@inria.fr>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, frederic.tronel@centralesupelec.fr,
 louis.rilling@irisa.fr, florence.schadle@ssi.gouv.fr
References: <20261216095042.253728-1-zakaria.belkadi@inria.fr>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216095042.253728-1-zakaria.belkadi@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN2PR12CA0018.namprd12.prod.outlook.com
 (2603:10b6:208:a8::49) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB999311:EE_
X-MS-Office365-Filtering-Correlation-Id: a25752ee-21e3-4d0e-5c39-08df5b7020d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|11063799006|261009223027099003|3023799007|22082099003|18002099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: B3JiOP1PV31uU91iOaP/Z0EnBNm/3h5i6gUtgVpX278Tu9AiYqaO7JHOHz+heO0TiA00ajqjeRYetg7cChFH5blPBCWwPt+Xw7FCT00Sj0Pdrr7uUv+Zar32khMyqJj9gL7YuIKQ0JyFsATOhlft9e43XaDd5udyVn6l1poP0X2l1xU6wWcVpTvCouJ379Fb5PJ2BipfOMNEbsyOeZ3rEjkX7Gp2eNCe5BAAH3fXUtlRkraPS3jnPPbP3pCdzrO5mYkixqpW00cqO7ijh9KsHvxLYvVeVBQVT8vMeyvlqC9OfzUHGAVD9cDJPtt4yV/H3PtCzDBbdNv8eTG9zhJWGzzG+UG23ziqcj3vQ5U8V44eQRBv0OCqIJ8FMVmoAerq9wMKzYdt9JdxlXddJWHlfHoBvTr3h6O62ZfE5y27I0ANfeMZwctZgGTWVstOE9l4R3KeMGIemeTV6nnbhmDj0w+gfifQGG0BNOUmSuzg9RS3xxDz1Ald1NThdtVdUmJt+S8MKSpM/MGZavKFnFtymykJPaPJQ0YXZk0Bvl80v0q+neKGuaZ3jMxeKrzqzLvveyAcP/kBH8+syQGBuTQdpVk4n6fQhLwPtBl8fkNkqLgL2VsttvWb8KhuRw20zT+D/a//5e5XFAwTD+//QfBI5XSrrBXor1NJetL04P8xrw8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWMzc0ovRm04NXN5N252eE4xcUZDMkZOclRodGE4akliV1FUKzd4RGR0QUtQ?=
 =?utf-8?B?cHZjeFFWbTJwVzdIbjZINUJSTTRTTU1UMkdWWXFvb1FyZ1FKd2ZGK282RGRB?=
 =?utf-8?B?aVhqaW01QWFHSE4xbHRvUEJYWVh1b0xhWlBQbGhGVFcwK0RPekdMQy9YbERr?=
 =?utf-8?B?Vm00YXZwWG00QW00dC9YejllNTQwYXNSK3IrZjViUnhzUEdpaTZ1dzduRkZu?=
 =?utf-8?B?dmhOcDZaZjI0SzhMc0NHMFdVQnZ6eXlHTG8xRkR0WjEwMEJxbGV6WU1DRFRj?=
 =?utf-8?B?aElSaTZoRi9CUXFiRDVwUjcvMFRSNFo5WEV3eGlhWkVkL2wzL2pTb2M1SGxj?=
 =?utf-8?B?R2F3L2pKV3VYeUlCSXd0dEJrK1BLVUxhSXdUSXdmT2s2NTRXMGhhYUpObWNP?=
 =?utf-8?B?amUxVlhCNFpVU2JXY3BOSll3WVJkY0wwQ3d5UkR6U1lsYUpYLzdtRjlTbVgv?=
 =?utf-8?B?T1Y4RHRxamR4bGJhQlBUTkVFbXdzWE1JV3A3aUJqa2xGN2lzKzRnL0FKeEFH?=
 =?utf-8?B?NjkvcTBUM0d5MVhBcmFVL1pqY3hUY3FZYzJvZndTZzJvMngxZlVJd21jb2Iv?=
 =?utf-8?B?MkM0QUl4RCtQMTB4ZGJnTmxtV0RSWDZVYWhZQVh0YzdRRHYvT0xLTzhIODRr?=
 =?utf-8?B?NllUc1ZjUjFiT0YrY2xVY2R5V21lUEJyNk05VGsyNzR1WUZVWXdidjFyZHUw?=
 =?utf-8?B?NVRKQkNEMElOZU5ua0YrV1dqQmhwbm1HMWhOQlFMb3d2dFNxK0VDSC9hK3B6?=
 =?utf-8?B?cEdKMnNCNnROUkg2RVY4S1FZdmkwQXB0YzBPUE96WUdHdnZ6N3RxRXdZT0ph?=
 =?utf-8?B?VGtDazltRC9zZitWWU1VbUUzQjRmZ1dkditQZHVyaXowUGR2eFBHZ1k4Nm0r?=
 =?utf-8?B?KzR4dmF1Mmd4SXFmZUVxQWh5UWt6bWQxSGx4cW41OGVmKzlXd0dMVnlUMUpv?=
 =?utf-8?B?ZmpaN0ZjblJ3UEJ2UllRamt2UGc0c1NVWXdLWk9YeHZRZHFtRmNPTWdSY1N6?=
 =?utf-8?B?bXZDbXI5ZURUYnNjY3ZNbFZkQUo4MWcrOVRhdTYzSXBPUFJLVHd2dXlpcTZh?=
 =?utf-8?B?NlNZUzYrMXUwcExWTnZ1Y1QxeU0wdHN0RVk0d1BQODJQa3N3VElxaUxLZEND?=
 =?utf-8?B?SzgyQVV2bndNOU1kbFpYTC9sdHRoc2w1NzRyZGp5eThQV3pucmlFUGVWMGR6?=
 =?utf-8?B?N29GRWY0c3dJME4wbkFqUi9UMk9rOEJDem96Q1RLdXM1OXQ0dzdjNWo1TjBo?=
 =?utf-8?B?eGh2cGd4cGc0RjlkYzNQRVZkNS8ycFpxWXN3WjVIOFBUcTZKNjJ5L0tLdXpo?=
 =?utf-8?B?OXgwR3lEdkJab0ZBeVNSMTBLZlBXMFJrL0ZyMDFZcE85c2Y2dzlhTzZLY3o4?=
 =?utf-8?B?RTdnZGk0TStvOE52Wm5BTDJlRjlKRjBPTTExa21YUlZGSnpQamJMRlVUWnZz?=
 =?utf-8?B?Sk85ZFd2RDg2Si9NeTlncWJlYytLcDNuMURxcy9rQW1rNDdxMFBiTzVJc2FZ?=
 =?utf-8?B?VmR6bmFNaHNnbUZjNitCRVhhdGg4QWZDbGRNVHZBV2ttNlJpVGtSWHYyY3NK?=
 =?utf-8?B?WnJucUV4RVEyblFFbnBubHJqMzVxUzNWVUd1NkJnbUIwZ3lyaElMMWMzOCsx?=
 =?utf-8?B?aWEzSkJuVkZWRFI0ckhlU1lnWTNpV1RqRFl6TTQwamVmVTZaRWhFTGhqK29U?=
 =?utf-8?B?OXpMUEpvL0tuai9BV0FOblc1OTFWdlpSbnBoT21LZUtPcGpwTkt1WWNGU1My?=
 =?utf-8?B?d1RLVjZ0T3pWN1FDMU5ja2lNNjFSZGMxQS9scHc3THVzSnhNMjFHM3lNWWNL?=
 =?utf-8?B?SGdJVk8xZ1JpNzhjUW9iM24zL2FjRjBsL0x6dUVEakxRQ2V5Nm1hOGlPRmR0?=
 =?utf-8?B?Sis2UjlESDR1THNYT2RnWFJmQ3RaUk1jSC9JOVJtbnVEWjViK1R0WW5pTHM3?=
 =?utf-8?B?YUFRb0ZETndIS0RDa29OeUZUVkdvOGNpazgrc1VIdWtTMEJBSDFGTUZJOTFP?=
 =?utf-8?B?OG96UEZaTDlGM1U0L0dOMWdpWDFOUmFUUi9OdC91MjF0RDcvQWY1YjgzcElo?=
 =?utf-8?B?SHdGQUdtNnkwdS8zdGdUZ3N3Zy9zcG5kbDhpeCtpUnRjdVFSdXBpWFF4dmxE?=
 =?utf-8?B?SnNMb1FHaGt6U3krMWJ4Z0hpYllzcEVINGVnM3hIQTJaUHpCT2ZEMkhvbEts?=
 =?utf-8?B?Q0l6QzcyOURyMUtSM1B5Z3BYM2VwQk9wL0svZUJCdFdGMHBhcGpWM0J4Y3pG?=
 =?utf-8?B?MWt6RlBiU1ZBaitlQ0tld2NrNW1jZUhUVkJEb1RpNTl6dGpYYkNrTklVNFl1?=
 =?utf-8?Q?fu3LkraIR+Igo7KXZN?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a25752ee-21e3-4d0e-5c39-08df5b7020d6
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:28:45.8706 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: piXernA9ui0ff34ULq27wSrlAMVNY7Av3TrhWNr/+chdehDoIxDW+VLUl+023JQK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999311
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 10:50, Zakaria wrote:
> From: Zakaria Belkadi <zakaria.belkadi@inria.fr>
> 
> The kernel must not write to a read-only userptr BO: its backing pages
> were obtained without requesting write access. On the second UVD 7
> instance (Vega20 only), the decode ring patches the IB in place, and
> nothing prevents the IB from being such a BO.
> 
> Reject a read-only userptr IB there. IBs that are only read, as on the
> first instance, are still accepted.

Good catch but that is the completely wrong place for this.

Userptr BOs in generally doesn't work at all with any UVD, VCE or VCN HW instance which needs IB patching or parsing.

Please add an amdgpu_ttm_tt_is_userptr() check to amdgpu_cs_find_mapping() instead.

Regards,
Christian.

> 
> Fixes: 66c28d6df2d8 ("drm/amdgpu: patch the IBs for the second UVD instance v2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
> ---
> Hi,
> 
> Tested on v7.4-rc7 on a Radeon Instinct MI50 (Vega20), as a non-root
> user with access to the render node.
> 
> Without the patch, the driver accepts as IB a read-only userptr BO
> over a page the user mapped read-only, and each submission that runs
> on the second instance adds 0x1200 to every second 32-bit word of
> that page.
> 
> With the patch, the submission fails with -EINVAL on the second
> instance and the page is unchanged. It is still accepted on the first
> instance, and hardware decode keeps running on both.
> 
> The bug was found as part of research on a bug pattern, assisted by
> AI. A test program is available on request.
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/uvd_v7_0.c b/drivers/gpu/drm/amd/amdgpu/uvd_v7_0.c
> index 48eac56..81a7510 100644
> --- a/drivers/gpu/drm/amd/amdgpu/uvd_v7_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/uvd_v7_0.c
> @@ -1295,12 +1295,27 @@ static int uvd_v7_0_ring_patch_cs_in_place(struct amdgpu_cs_parser *p,
>  					   struct amdgpu_ib *ib)
>  {
>  	struct amdgpu_ring *ring = amdgpu_job_ring(job);
> +	struct amdgpu_device *adev = ring->adev;
> +	struct amdgpu_bo_va_mapping *map;
> +	struct amdgpu_bo *bo;
> +	uint64_t addr;
>  	unsigned i;
> +	int r;
>  
>  	/* No patching necessary for the first instance */
>  	if (!ring->me)
>  		return 0;
>  
> +	addr = ib->gpu_addr & AMDGPU_GMC_HOLE_MASK;
> +	r = amdgpu_cs_find_mapping(p, addr, &bo, &map);
> +	if (r) {
> +		DRM_ERROR("Can't find BO for addr 0x%08llx\n", addr);
> +		return r;
> +	}
> +
> +	if (amdgpu_ttm_tt_is_readonly(bo->tbo.ttm))
> +		return -EINVAL;
> +
>  	for (i = 0; i < ib->length_dw; i += 2) {
>  		uint32_t reg = amdgpu_ib_get_value(ib, i);
>  

