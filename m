Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BBA606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 09:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B/+W1aa+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49FF710E258;
	Wed,  9 Dec 2026 09:14:53 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012002.outbound.protection.outlook.com [52.101.43.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DADE210E258
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:14:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ewm/cJjh02P9WNGNAAWlu174SvZ/sT7cGoG5zHxWrE9SebASRePwumF9Kj7OHj5fkpqdka7B45ToADXpHOWuUA/MR3bEMuJJK5UnwLs/LBOUW1ijkpzWP1W5s8eA7pVaznTX7ctr90CqTKjqLl6haePUW0SRqmFsRYi+SXuRE5TaV9PAd3gFgW5YuPC9hCr5C5ywbMHwSek7XPMv1ryPeny6TOIW6QpWES2tCM+SM4ddvEjNOYw9nXqZECJ/ZWtrXzw+Ab+evu+vGF5KwJgOIXUWUNY38sGCFZJL9ADymnVTMWqbuDiq0W2KJHH+mRbBmpuThE99pJActIL3wHiheA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3pPyF5gNpmkNuqpFTkLfKY/D4x3nKzzCklzA5fMQucA=;
 b=gS1SUljDot8OuakqLsgta30NexjoXpIBYW0O3I8xhspktHJAxMBJW2Mtksos8aVzrgX7wIgPjmPummYCpNaPNlJE4HMMzqEpGzqR/4i+GEpyCdmXaqtaiOQjmWazikWUtqLZCVCzTPUxm/WYdP7lZK/fNreBWiwuoo/UOEFmT2n1jgTa+JjeGT2f3TsEFOj+aUf4YKzv4edi1Dk6uSN0Oo32AYeU/vLpBk4EyRFx1FmWXPcDAu4snPnMEX/2fbT1U3EZOHknthvyJ2GufUFcOBX+PbFOu7JaMcmD7h1qslNuUvwPWQC8eT9iI3sXUgF7vSCXzGo8Vu95u++pqMB2ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3pPyF5gNpmkNuqpFTkLfKY/D4x3nKzzCklzA5fMQucA=;
 b=B/+W1aa+0O9xVebeRUgWrJa4LumHyIMjzsZjlY54TPjSQZv/Gwgm7P3UewcnS5TuC1YLsMIa7R0kGQ/FwkmFbtXaG0U044yiEdgrbOm0p437/K0wJO3h9hcrLYbDdZKjLNw74B6AUQYpq1vmaT1jQRPPLq2b28kb5be7WV3Ziow=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS2PR12MB413088.namprd12.prod.outlook.com (2603:10b6:8:400::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:14:44 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:14:44 +0000
Message-ID: <f6295765-95b5-4780-98a1-85412acf97e6@amd.com>
Date: Wed, 9 Dec 2026 10:14:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/7] drm/amdgpu: Extend listing of buffer handles with
 the userptr object flag
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-5-tvrtko.ursulin@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261208150920.40443-5-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0058.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::9) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS2PR12MB413088:EE_
X-MS-Office365-Filtering-Correlation-Id: 43c1be5f-d4e0-4a61-3af1-08df55d4dcef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|261021123027099003|261021121427099003|10063799003|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: BUFNhj7xj8InqDYkQdpqTXOfJagBkiBUO3zx9x66zWxwsRvD3jJzS/TAYwuXSJVD4VRLHmFOdtCVfL6YDbPpX8JEtNcZfgkzIqMPEtqGpSj7NfGA1jkPADW3gUeQk6EZ24sozJ+XieYQBYYcdSQILChY+QnHwg3kztwqh8X6bvxUMdS5YWZd/bX9TE/bcnJ4mjXZQihymShGCwWuG4UDmGMSmS/i+f4/YTxrM/jhzFRgnQZu+vkGsE4valohTRojBdJ5731BQMx4+n4dCCX9xXbEaKiMEcq6XSgEZDPsWRWf3ST65C4PqyvZoERxFaaLwtdaA1rR7afqJdSkJnGOnLC+8aNhGVKcpS4v8DWj37DOFvpjUZ3vgUb+OsrFwkw9xhTaAN0P75gg2N+ibdLNJMsyn2s0rtmBP3sy4d6H436wU+QyUI5D7An0wyFCzTWpda0/4wzEuC7/qmVrO9xNbdGKFAvRRSQcoWB40taKi28ZG9UfJL1bw83vAHD2+GurpBY1dhqlWiX1yuxPpsdq47qH0DGIHyoPQXdAbgusMKADoeKWRa+j7MDMRpH8gxTsFhqcRjnHJlVt6L3KAKqLtv9zfhCgi7cOlybPY8h0mFlgSNLsMDNUQX8W0GVtaH9DhpGpuCsXbllUQPPfxP6P7HeFdxJOyhkrBc5VEYF5GjY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(10063799003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZkNUd09aMFRiNStuYnlJM2NCRHpoOE5teit1YWxzN2dHdWV2dmE1ZE9TREIv?=
 =?utf-8?B?RkxGSUhhZXZ6V1J4SC81TUN0K2x3NkZaeldGUTQyakswbHR2MEVtRTV2eUY1?=
 =?utf-8?B?Z29jYTJGLzRRN2Q5N24vUW5WR3dqOVpqNi9UdlRWL0FONnREakgxUGwwMlB0?=
 =?utf-8?B?NWtSSVBzdWNBTG5kbzB0OWp6TXBrMUNnd2dUU0hodTkzY0k2ZGE0aGgwY0p3?=
 =?utf-8?B?cW5CbWpLM3dMVy9HR3VPL0daR0JnZ01LUVA2MEEzL1MrdUFuMmJkMXBGcDk3?=
 =?utf-8?B?ejN4ZkFKMmF0d1plTHg1Z0p3eTR1bWFUUkhNRmdWODZlWlUxRzAyQ3FvN0gx?=
 =?utf-8?B?cXFuRVBuVXpYVEQ3R2J2eGNuYXl6QkhGZjRzdG1QSzh5Q0RwaEhEbUdjclJr?=
 =?utf-8?B?anBza1FObElzNDl4UmprQTBmNXhVMGpkNTBMTUVKeTRnNXhnUG8zQ0M1QXZm?=
 =?utf-8?B?SGRIdmRNaHFqSUw2bmt3UTBMU1ZnenQ1dm5TNko4aThWbUtxUEJodXFsMHBT?=
 =?utf-8?B?L0E0T2hhTy9uSlJpcmZDRFNaYjUzSS91TFdoVkhkZWxqQkxLK1UwRTdpdVdT?=
 =?utf-8?B?bnU0M0dkN2JsMWF4NGNhUVVwdlk2OTFBWDhvdmpNRXRFdEdISS9mRUF4am1O?=
 =?utf-8?B?djkvTGk2bktlQjRWK3FQUy9WU3BiRm1jQnJCY3JxMzZxWXd6M3JXZ1BNQnF0?=
 =?utf-8?B?azRrRGdoUHduRFNUQ1V0RzUxV1FNa0Z2M1hXcFIzeHpGRlcxWFNsWUV2cTBG?=
 =?utf-8?B?cWg2QkdUN1krS1lrTktkby93by9UVlJoUXo3T0cxeWkzdGFOVUZ0S215WEdX?=
 =?utf-8?B?OHg2UEF4OUhMbVd0bnNhTm5rVGUybWlnRGRPQlNMNzRFakxZWWxwOWc2MU5l?=
 =?utf-8?B?aFdhSlQ0bVBJNnVlNVo1T2I2NEhLVGRNc2Izdk9XOTAza3Y1T0w0eDVYdi9a?=
 =?utf-8?B?ZDRPR1B1OE02NmQxbW55TGh3U25tODFvbjJ6dnlLQzZQbVBlSHZTYlMzOGds?=
 =?utf-8?B?TXZXQmpDWUhTNkhhV2FzL1A1ZkFJTmw0S09FUXJwcWYzRytxbG9rYm1kQjgv?=
 =?utf-8?B?U2k3QUYrbUtoR1F5ZGh1THhLYTdQN0w2am82OUM0RFVpY0NLREpQSXBEdFdS?=
 =?utf-8?B?NWZRcWtMenhNaXZZN1RrU1NNaU8xY2c0TUtNOXl5L3oraTE5Wks1clBoampy?=
 =?utf-8?B?d2M3TkZLbzNyNk9FU1dyRUtranZwM0FCVTNmM2c3Tll4dXdXS1FNTmZSZFY3?=
 =?utf-8?B?S3NDZFlGekNJbTNZbWFSbDJGcm9KMFBuZFh2dDNST2QyL3lFcUo3ZDlOSDRy?=
 =?utf-8?B?bGZYZHZKbW1kTWdhNGJKZHFFTmZXaUpCTVJ4T2xXeFZ3d3hJb0xYdExsMjVv?=
 =?utf-8?B?LzBuZC9wZlFwcXYrNWlLcER5NTVvTUc1SFhuNnVIMmJwZFV0czlOZ1hMOGJr?=
 =?utf-8?B?WlBUTEVOcXh1WjZMSWFhV0x4aUl4NjlVWWN5RHFHZklXQnJQTVgwNkRYQ0xn?=
 =?utf-8?B?ZDFrYWFKWkV3WlhpVUoxMVhpT08zaVBvZm9jdUl3TmVCa2EwS3VCVklUOFcv?=
 =?utf-8?B?SUZpWkREa2U2L2x6Z01HdnVpbHphQkdXWDlTZHhqK0pIVEhEMzlOaXlBWVpG?=
 =?utf-8?B?VzZsZDltbUE0N3ZVMzNLWW91NFkyTDh4ZDVPcjlTVGFJYnRRZkhQamE2clVk?=
 =?utf-8?B?b0YwSnNUUGphclhJcGdJdDRmNFY5Vy9nL2Jib0ZQS3BBaHFCSWIrUy9BRDV0?=
 =?utf-8?B?NzQyMFdiVklEa3hEQkFFWlREVVlYUjBaVTQzaXh4anJBUHFOUlRqQVJlV0J5?=
 =?utf-8?B?ZGtmb1NLZGhsRTRjaUlRa3BhVHRKc3E1b0ROOSsydk42cEhYSnZ5clBaTWZJ?=
 =?utf-8?B?WW81VlVOWWVKUGJ3ZE4rWlNEZ2F1em9FZDI2UzdTa0RuM1J0TGdhMjFTU3pR?=
 =?utf-8?B?aGR1T3BVVDFseTBVNVlpc2JwRVNXZ3FlbU5VRzdMb2tBUloxcVYyVVEyR01s?=
 =?utf-8?B?Y0ZnY21mY2FYTGVsbmk0NjZIbnZqbFhkYlg0bmgyTllXQXdoRktjOWlDbmc3?=
 =?utf-8?B?Si9wUGlaRDBEY1dZVktJdEwzbDhyQ2xZWHBBd2lXZlo1WDMrTGVVUnZSZXpD?=
 =?utf-8?B?OEI1RGxiZTdCbDNXUFhkTW0vR0pyaWFlVUpwTzJTRy9WQ1hzMmVhcGMwQTFT?=
 =?utf-8?B?SnkrTWtzcVQ2NU5BSTExR0dnemhKOXFjRlVEN1BrWGo4aThRNDRnSDRHQ3pD?=
 =?utf-8?B?MlkvS0c3c3NMUEsrazZMU2c4d2xaNXpsc0dHVFpHRlg2ci9hT3Z4MitaR3J1?=
 =?utf-8?Q?Q0SxZfun3+kM3+FBhu?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43c1be5f-d4e0-4a61-3af1-08df55d4dcef
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:14:44.1573 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WTbbegrDoDJcozY2EzOjC0lHYFLFtbOPBh2y5NOCB6No2S+ykBUwT0rHJ/bbh4+X
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB413088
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 16:09, Tvrtko Ursulin wrote:
> Add a new flag (AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR) to the
> DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS ioctl.
> 
> This is required to allow for checkpoint and restore of userptr objects.
> 
> The existing struct drm_amdgpu_gem_list_handles_entry is used with the
> userptr creation flags places in alloc_flags, while the alignment field
> contains the userspace address.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Reviewed-by: David Francis <David.Francis@amd.com>

Looks good to me, but I think we still need the userspace code to merge that into amd-staging-drm-next.

Reviewed-by: Christian König <christian.koenig@amd.com>

Regards,
Christian.

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 21 +++++++++++++++------
>  include/uapi/drm/amdgpu_drm.h           | 14 ++++++++++----
>  2 files changed, 25 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> index 65e7dd4aa14f..deaffdf66e5a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -1295,14 +1295,23 @@ int amdgpu_gem_list_handles_ioctl(struct drm_device *dev, void *data,
>  
>  		bo_entry = &bo_entries[bo_index];
>  
> -		bo_entry->size = amdgpu_bo_size(bo);
> -		bo_entry->alloc_flags = bo->flags & AMDGPU_GEM_CREATE_SETTABLE_MASK;
> -		bo_entry->preferred_domains = bo->preferred_domains;
>  		bo_entry->gem_handle = id;
> -		bo_entry->alignment = (u64)bo->tbo.page_alignment << PAGE_SHIFT;
> +		bo_entry->size = amdgpu_bo_size(bo);
> +		if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm)) {
> +			u32 flags;
>  
> -		if (bo->tbo.base.import_attach)
> -			bo_entry->flags |= AMDGPU_GEM_LIST_HANDLES_FLAG_IS_IMPORT;
> +			bo_entry->flags = AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR;
> +			amdgpu_ttm_tt_get_userptr(&bo->tbo, &bo_entry->userptr,
> +						  &flags);
> +			bo_entry->alloc_flags = flags;
> +		} else {
> +			bo_entry->alloc_flags = bo->flags & AMDGPU_GEM_CREATE_SETTABLE_MASK;
> +			bo_entry->preferred_domains = bo->preferred_domains;
> +			bo_entry->alignment = (u64)bo->tbo.page_alignment << PAGE_SHIFT;
> +
> +			if (bo->tbo.base.import_attach)
> +				bo_entry->flags = AMDGPU_GEM_LIST_HANDLES_FLAG_IS_IMPORT;
> +		}
>  
>  		bo_index += 1;
>  	}
> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
> index 894fca0a79cc..cf2f78f3878d 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -851,6 +851,7 @@ struct drm_amdgpu_gem_op {
>  };
>  
>  #define AMDGPU_GEM_LIST_HANDLES_FLAG_IS_IMPORT	(1 << 0)
> +#define AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR	(1 << 1)
>  
>  struct drm_amdgpu_gem_list_handles {
>  	/* User pointer to array of drm_amdgpu_gem_bo_info_entry */
> @@ -866,7 +867,7 @@ struct drm_amdgpu_gem_list_handles_entry {
>  	/* gem handle of buffer object */
>  	__u32 gem_handle;
>  
> -	/* Currently just one flag: IS_IMPORT */
> +	/* AMDGPU_GEM_LIST_HANDLES_FLAG_* */
>  	__u32 flags;
>  
>  	/* Size of bo */
> @@ -875,11 +876,16 @@ struct drm_amdgpu_gem_list_handles_entry {
>  	/* Preferred domains for GEM_CREATE */
>  	__u64 preferred_domains;
>  
> -	/* GEM_CREATE flags for re-creation of buffer */
> +	/* GEM_CREATE flags for re-creation of buffer or drm_amdgpu_gem_userptr.flags */
>  	__u64 alloc_flags;
>  
> -	/* physical start_addr alignment in bytes for some HW requirements */
> -	__u64 alignment;
> +	union {
> +		/* physical start_addr alignment in bytes for some HW requirements - AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR not in flags */
> +		__u64 alignment;
> +
> +		/* drm_amdgpu_gem_userptr.addr for userptr objects - AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR in flags */
> +		__u64 userptr;
> +	};
>  };
>  
>  #define AMDGPU_VA_OP_MAP			1

