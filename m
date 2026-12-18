Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882AE606A688
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wz9Cpco8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FBB51137CD;
	Fri, 18 Dec 2026 15:11:28 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012031.outbound.protection.outlook.com [52.101.48.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE1911137BC
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:11:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jA/VkU86dey1d+LV4+5SF4wrUhnqpm9tPkPCE9c+B3iwzDzsdRcAe3/bVwvOiEcmUE8O5ufXih+Wa0W6Pm7P2DINJoQa644IT2mnVlSR8IICHSIUjmV4L48Wr+xQmCO0cRkIztJACZqrpswt2veAX7C7r8QSiLywMpWhckVi4Y/F1fu0O1FZ6de8hGJ3skQAYwXxAsEPXHwLmjITEdghbK242xuE1pz+MAgIf3LcdgLZ459yzxeVTI7YvN92e1sRPrZI6hXSG7kwWA96wGczQfhaw/zu7XDZRxWPgsh35CDVhrTLGtb2wVArMolnbPcqJQhexhj+NytdLAyKJR235A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rJKaRR5nW9rTf6X95XbRn3auHAR1Ujrgzt8rgb3dyCI=;
 b=o99S99KKHKbe1G7+72WcswoTt7RktrF3jgRn9/HzWAUOPYVyVA66gHEmzApz3YL8YATXDtGZTY3siM1DfPsdHR5S8ihYHDjEe2byiS6KQlbvrqdP1aSIRDGT8wiuZJ1REI8c70iEqJRwCI42jDXWaWXasVXLx1vSiLsC1TbENb7fobGBq3U1Rw6kwASIXEOjQAE2XW0WVBh7zn3Vo6+nzB1x4EKAa140ILrz4PSeJe3Vss8V/7C2hJlgdpjY+eR29X/q2/c1Jfn04j08u/jLyecCJ7/2c4rbPNL6ywe/XVcR15GfvousVwujNL19KSsv0Xa0VbsX3BHAP47kiAkdgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rJKaRR5nW9rTf6X95XbRn3auHAR1Ujrgzt8rgb3dyCI=;
 b=wz9Cpco85Q3n5BxDiBP+3mOyjzODjJB7mV5/qcLwy7NgWDf9bhWxa+qq20M6C49XRVDSM+mjPsMPHT74+VmA71BsoT+56HVzTVDnc0blKznYOILA4aZ6eFLG9YosMXgPXSKT4jztAFG96q+0YxKcqZHOZcTiP6WDFMBxlLoyUWU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by MW6PR12MB8915.namprd12.prod.outlook.com (2603:10b6:303:23e::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 15:11:18 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 15:11:17 +0000
Message-ID: <f0a0d948-a12b-4f52-80ff-3ceba16d0415@amd.com>
Date: Fri, 18 Dec 2026 16:11:12 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] drm/amdgpu: Add immutable bo is userptr flag
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Zakaria <zakaria.belkadi@inria.fr>
References: <20261218142442.53824-1-tvrtko.ursulin@igalia.com>
 <20261218142442.53824-4-tvrtko.ursulin@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218142442.53824-4-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0432.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::18) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|MW6PR12MB8915:EE_
X-MS-Office365-Filtering-Correlation-Id: 215dc700-41d1-4532-825d-08df5d1929f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261102123227099003|10067099003|56012099006|261102130727099003|261009223027099003|261028144727099003|261009220027099003|261009221727099003|261009223327099003|261009221227099003|261026140227099003|261021121427099003|261021123027099003|261026121527099003|4143699003|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info: qvI17WbwMU8RLjp5yZjMdWRxhCbY4NTe7K7mCrcfJaCNnOQ3wQQ9/V/itE460zjRG2pVxvBN+XbOznXt/4GFleojYIm4yX7jZVRHuQPpJDp37kkG9+4L1FnGgAMLaAhf822YNLs4OHoPFc0tKmls6ipPzZ8GUt8DEdEg12bg1Chp1EfNqoD8pJcJjqZClVs0ws4JT41oWZSnTDkdc0Xc/aPjXgJcFGCaGHqtegYNrrLSxq9o78UwngJAeX24hVE/HmvRRWliDSY21eO8+nn6PlPFS5lM4vz/gR07goL6Vt1FECu7J6Kb0R82KEm1kmFnMbLLbb8OKc4xNXd8DyIWtLKwXS1Ewgry7wvfprR6EGHlJcsFStfv4RNytJQSKC/xFjPFVKFfVud3i8Q2xBcOFNVmAA/zdcCdyYpP+4A3PH3pRDQK+UZ7U84f6CaCznuymhkXJx/bEOKCBs1+vBier1Zxi+YcZwsRXZQw3eka9/++O4/EvFz6SpEMMqX1gG7uNsolzdo+CKxvxanzOWyxLYojjS51nCmeXxLag74yInKrhEFGGumB9ilu/jryu6XdrM8Z1mG961dtKl+8ti9cOXR5wgxsP/yjBYROC16JiK+PHvKIgZs9VVw2KL7kMFyVTme0uznky8FCQTqOUOirtv2j7/+18y6M8k0rzk4wb+w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261102130727099003)(261009223027099003)(261028144727099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261026121527099003)(4143699003)(11063799006)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cUxTUU1XeG53Vmk5TEQ4dW96MjVZS29iVWJmWHlzWDdhVDRLRWlFbndkNm1a?=
 =?utf-8?B?R3R6ZFRPWjRYOU9zZW5HTXJOa29xQjVDUStwbGZxWjdyQTh3VFgwVmJGYjdh?=
 =?utf-8?B?YjlCWG5CQlNUdDkrNGhGQVEvYzJKUVZiYjRTL0p2MWI1WDMvWk0vMm5rdXFr?=
 =?utf-8?B?Tm1vNFRha0tRRXppRG5RS1I5ZDFjVEtOckFZRUhZZWh3R0E3OHRXWG5wZExS?=
 =?utf-8?B?VTExZ1dHQ2hBM0wrQ1lRTEIybDdCTW9JN0kxdlVvTTIrMGJiTWxVR2oxMXF3?=
 =?utf-8?B?UFlkL3RUV2xkMy8zdE5xWnN1ODIyMlJ4UlJxSjNXQXhIdFVqSUpUQ281OThT?=
 =?utf-8?B?YjZES04wWTZUOUQ0emhqZzhIaWZuYlZhMmxUN24xNmJ4TVNCVHdhcEZ3cHNM?=
 =?utf-8?B?Z3p1LzU4dE9Gc3pvUllZMjYvQ1lYWDYrekF1ZUVjMEJYOWJFV0RUZjlud3Nj?=
 =?utf-8?B?Um9JbEhvWmpqTU9lNjArMkRrZUlteWF2ejk4cUtmMWZMSGl4eXE5YlFHNlVi?=
 =?utf-8?B?M2NkSkpONGJaSE0wUGhSYXVMaHZQbFpwV2FaTWhGZnFlWnFFenhoakhiRGNh?=
 =?utf-8?B?ZEg5QUtkbXpMWkM1LzdVVE9zcnZJczNHd0sxb1lyZEN0YXU1a1l0U2VHcTRo?=
 =?utf-8?B?ZUJnbHd1UWlNRU15SE5XZjcxdDZTS0pzNHJ6dk1GcCtDcVN1U2YxbmZUcGFz?=
 =?utf-8?B?YjdqR0UxK0ExWDNBR2ZhWXE1NEVJNGRqcHpTYWlabzRrTFUvTzFVamZlNyty?=
 =?utf-8?B?OW4wbng4bElxWCtVTS9NYU1RVUljMmtabTVtUHFCdDdLVzBKNS9VYUl6YWNB?=
 =?utf-8?B?K0krbTM5aDFaaHllWGFTR2NYODU4MTlXelNFVW5obCtXNmorem1SVHF5N0dO?=
 =?utf-8?B?N1o2RXRQcmdKS3JVSGM4OHRYdVg4TW11ei80dEQrbTA4ZEdpM0UyQnBKL0lG?=
 =?utf-8?B?aDQ5Q2FiMEl3RlFrVHFmTTEydU9XYUhjM3h6b0JKL2M3ZGdyV0RiNmlma2Rr?=
 =?utf-8?B?aXpYWXJrVnlNMUhTblNYT1prcnFxR2Q5T0VwMjBBaWpHeVQ0dVM1RjA1d3Vy?=
 =?utf-8?B?LzU5ZUJqV0p3cVpycUl1bWJrZzJLd2JUVlVWSmpTaXZwMW85Z2RhU3MveDRa?=
 =?utf-8?B?aDhabjhONjZOMVQxdWRMRGVsVVNodE5VQW0rOFVBQUVVTzNwYVNsemJQWkJW?=
 =?utf-8?B?TVlHeVVUeDVranBJci9JL3o1WVZjc2dtd2l0VCtNb1lLUk5PSVFmUWpFMU9N?=
 =?utf-8?B?bFQ2Y1d5ZnRWSHBwQTd4ZkkwN0xKbFRocVZzcFRBaG85M3kxcEx3NE1OdDlj?=
 =?utf-8?B?dzNuVXZueStNZlkrVWUxdUdubkt6Zng4OVJlNlQ4VVVVS1RTZ3p5SU5Xa3h5?=
 =?utf-8?B?WW5UL1lGWWphQzdocXlRUHhRN1dITmtIbEFyZEpTeThEeWxyanEyZS9TaXNs?=
 =?utf-8?B?Zk95WENSYW1QM0dSeTc0ZlhUbktnQzVIeldwNGNiRThQZkVOTjRUVWZvTGcy?=
 =?utf-8?B?K2VPdUVQVEhzT1FtaFN1M0hGNngycUxSZzhCQ2pRZVRwMkY2M09wOWsyWWta?=
 =?utf-8?B?dkd1Y00vVUpDODJmNTB3bEtMN1hRU0dURnBMZ3ErSHoyQnlyMTZhNm5aY2FU?=
 =?utf-8?B?QmxENU9ZU0ZyWTlpdFI0bU5FQkZVSklHdE1LV1VyK1FOdnBkM3FPT0xPTlkr?=
 =?utf-8?B?dXZpVUEyQ3NGL3JKeGl6a3VkUTExcVNIQjJnbHNDN0tZSFc4czBjWHpYZWo1?=
 =?utf-8?B?ZGNZUzRrbUhFcXFUcjZtWll1YzBQYmlWYWZjTTE1WFZoTXJiMVlEdExrQzIz?=
 =?utf-8?B?aUNJdjhGSVRNS0t2RVc0UTBEWDFnNzZtZXVGOTEvRmhDVXhuRi9VbXJFSmJq?=
 =?utf-8?B?YUxxck5vYlJGa3ZvSmY1Y0xBUlBxUThvbXNFVWJoMFBNYzVlUFBxbjlxaHp5?=
 =?utf-8?B?Z01vbWkvR0dXTUM0NEt5YkUxU3Z3M0VDdmFtSFI4MEJRYmxJVnJ2SFI3Qlcz?=
 =?utf-8?B?ZlJrc3VuaGdDSGpTWDdzenZWd0NxQ2svaXMxL0k2THF4NGcrbUJpK0FEWjc0?=
 =?utf-8?B?eXJzcGhpZm9zYWUwMXkyRGwzMEZrRi9VRW1YcUlKdnI3YzlCRzBlb0JQc0lI?=
 =?utf-8?B?T3djUW44ME82c3FlQ1BjU21qYi91Z2hVcXRRTTV2RGE2Q29GWThMM2YyajEy?=
 =?utf-8?B?YWRUWkh1RzMrZms4OXdsU2lnbXA5MC9yUzFLN2hiZnBwdWdyS2VSd2tBSitF?=
 =?utf-8?B?cW9jUVUxVG1wWHNUMERCdmRZVDF6cWxaY0R3Wmt5Rlp6VlpOeDVZRlhBQjdx?=
 =?utf-8?Q?n0DaHLmuSAqoiMCaMh?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 215dc700-41d1-4532-825d-08df5d1929f1
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:11:17.0390 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AJbGbCWq/N+zuYy6Gq2jGAFQmkaR6FnfSP7Yy2S472fYOLHyGEeWGQRTULS0rirI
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 15:24, Tvrtko Ursulin wrote:
> Track whether a buffer object has been created as userptr in an immutable
> flag set at object creation and convert many current checks to use the
> newly added amdgpu_bo_is_userptr() helper. This is immutable and therefore
> better than inferring the type from the TTM layer.

Yeah clear NAK, that is intentionally not done this way.

If a BO is an userptr or not is a property of the tt object backing it and not the BO itself.

Regards,
Christian.

> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Christian König <christian.koenig@amd.com>
> Cc: Timur Kristóf <timur.kristof@gmail.com>
> Cc: Zakaria <zakaria.belkadi@inria.fr>
> ---
>  .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 13 ++++++------
>  drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c        | 21 +++++++++----------
>  drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c   |  2 +-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c       |  9 ++++----
>  drivers/gpu/drm/amd/amdgpu/amdgpu_object.c    |  2 +-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_object.h    | 17 +++++++++++++++
>  6 files changed, 40 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index 5555b44f8c20..4458c053b199 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -440,8 +440,7 @@ static int amdgpu_amdkfd_bo_validate(struct amdgpu_bo *bo, uint32_t domain,
>  	struct ttm_operation_ctx ctx = { false, false };
>  	int ret;
>  
> -	if (WARN(amdgpu_ttm_tt_get_usermm(bo->tbo.ttm),
> -		 "Called with userptr BO"))
> +	if (WARN(amdgpu_bo_is_userptr(bo), "Called with userptr BO"))
>  		return -EINVAL;
>  
>  	/* bo has been pinned, not need validate it */
> @@ -935,7 +934,7 @@ static int kfd_mem_attach(struct amdgpu_device *adev, struct kgd_mem *mem,
>  			 va + bo_size, vm);
>  
>  		if ((adev == bo_adev && !(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP)) ||
> -		    (amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm) && reuse_dmamap(adev, bo_adev)) ||
> +		    (amdgpu_bo_is_userptr(mem->bo) && reuse_dmamap(adev, bo_adev)) ||
>  		    (mem->domain == AMDGPU_GEM_DOMAIN_GTT && reuse_dmamap(adev, bo_adev)) ||
>  		    same_hive) {
>  			/* Mappings on the local GPU, or VRAM mappings in the
> @@ -950,7 +949,7 @@ static int kfd_mem_attach(struct amdgpu_device *adev, struct kgd_mem *mem,
>  			attachment[i]->type = KFD_MEM_ATT_SHARED;
>  			bo[i] = bo[0];
>  			drm_gem_object_get(&bo[i]->tbo.base);
> -		} else if (amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm)) {
> +		} else if (amdgpu_bo_is_userptr(mem->bo)) {
>  			/* Create an SG BO to DMA-map userptrs on other GPUs */
>  			attachment[i]->type = KFD_MEM_ATT_USERPTR;
>  			ret = create_dmamap_sg_bo(adev, mem, &bo[i]);
> @@ -2100,7 +2099,7 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
>  	 * sure that the MMU notifier is no longer running
>  	 * concurrently and the queues are actually stopped
>  	 */
> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm)) {
> +	if (amdgpu_bo_is_userptr(bo)) {
>  		mutex_lock(&mem->process_info->notifier_lock);
>  		is_invalid_userptr = !!mem->invalid;
>  		mutex_unlock(&mem->process_info->notifier_lock);
> @@ -2131,7 +2130,7 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
>  	 * the queues are still stopped and we can leave mapping for
>  	 * the next restore worker
>  	 */
> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm) &&
> +	if (amdgpu_bo_is_userptr(bo) &&
>  	    bo->tbo.resource->mem_type == TTM_PL_SYSTEM)
>  		is_invalid_userptr = true;
>  
> @@ -2351,7 +2350,7 @@ int amdgpu_amdkfd_gpuvm_map_bo_to_kernel(struct kgd_mem *mem, void **kptr,
>  	int ret;
>  	struct amdgpu_bo *bo = mem->bo;
>  
> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm)) {
> +	if (amdgpu_bo_is_userptr(bo)) {
>  		pr_err("userptr can't be mapped to kernel\n");
>  		return -EINVAL;
>  	}
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> index 71e2b83faa12..f1c5565a062c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -967,24 +967,23 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
>  	amdgpu_bo_list_for_each_userptr_entry(e, list) {
>  		struct mm_struct *usermm;
>  
> +		if (WARN_ON_ONCE(!amdgpu_bo_is_userptr(e->bo)))
> +			continue;
> +		else if (!e->user_invalidated)
> +			continue;
> +
>  		usermm = amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
>  		if (usermm && usermm != current->mm) {
>  			r = -EPERM;
>  			goto out_free_user_pages;
>  		}
>  
> -		if (amdgpu_ttm_tt_is_userptr(e->bo->tbo.ttm) &&
> -		    e->user_invalidated) {
> -			amdgpu_bo_placement_from_domain(e->bo,
> -							AMDGPU_GEM_DOMAIN_CPU);
> -			r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement,
> -					    &ctx);
> -			if (r)
> -				goto out_free_user_pages;
> +		amdgpu_bo_placement_from_domain(e->bo, AMDGPU_GEM_DOMAIN_CPU);
> +		r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement, &ctx);
> +		if (r)
> +			goto out_free_user_pages;
>  
> -			amdgpu_ttm_tt_set_user_pages(e->bo->tbo.ttm,
> -						     e->range);
> -		}
> +		amdgpu_ttm_tt_set_user_pages(e->bo->tbo.ttm, e->range);
>  	}
>  
>  	amdgpu_cs_get_threshold_for_moves(p->adev, &p->bytes_moved_threshold,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> index 3c574c82bbbe..c63f2dd34f63 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> @@ -426,7 +426,7 @@ struct dma_buf *amdgpu_gem_prime_export(struct drm_gem_object *gobj,
>  	};
>  	int ret;
>  
> -	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) ||
> +	if (amdgpu_bo_is_userptr(bo) ||
>  	    bo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID)
>  		return ERR_PTR(-EPERM);
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> index 0032ab6898ab..54b3ef59cc0d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -388,7 +388,7 @@ static int amdgpu_gem_object_mmap(struct drm_gem_object *obj, struct vm_area_str
>  {
>  	struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
>  
> -	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
> +	if (amdgpu_bo_is_userptr(bo))
>  		return -EPERM;
>  	if (bo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)
>  		return -EPERM;
> @@ -609,6 +609,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_device *dev, void *data,
>  	bo->preferred_domains = AMDGPU_GEM_DOMAIN_GTT;
>  	bo->allowed_domains = AMDGPU_GEM_DOMAIN_GTT;
>  	bo->parent = amdgpu_bo_ref(fpriv->vm.root.bo);
> +	bo->flags |= AMDGPU_BO_FLAG_USERPTR;
>  	r = amdgpu_ttm_tt_set_userptr(&bo->tbo, args->addr, args->flags);
>  	if (r)
>  		goto release_object;
> @@ -679,7 +680,7 @@ int amdgpu_gem_mmap_ioctl(struct drm_device *dev, void *data,
>  		return -ENOENT;
>  
>  	robj = gem_to_amdgpu_bo(gobj);
> -	if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm) ||
> +	if (amdgpu_bo_is_userptr(robj) ||
>  	    (robj->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)) {
>  		drm_gem_object_put(gobj);
>  		return -EPERM;
> @@ -1129,7 +1130,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
>  		info.bo_size = robj->tbo.base.size;
>  		info.alignment = robj->tbo.page_alignment << PAGE_SHIFT;
>  		info.domains = robj->preferred_domains;
> -		info.domain_flags = robj->flags;
> +		info.domain_flags = robj->flags & ~AMDGPU_BO_INTERNAL_FLAGS;
>  		drm_exec_fini(&exec);
>  		if (copy_to_user(out, &info, sizeof(info)))
>  			r = -EFAULT;
> @@ -1141,7 +1142,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
>  			r = -EINVAL;
>  			goto out_exec;
>  		}
> -		if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm)) {
> +		if (amdgpu_bo_is_userptr(robj)) {
>  			r = -EPERM;
>  			goto out_exec;
>  		}
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> index 1c728f2a73fd..278784f69abf 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> @@ -980,7 +980,7 @@ int amdgpu_bo_pin(struct amdgpu_bo *bo, u32 domain)
>  	struct ttm_operation_ctx ctx = { false, false };
>  	int r, i;
>  
> -	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
> +	if (amdgpu_bo_is_userptr(bo))
>  		return -EPERM;
>  
>  	/* Check domain to be pinned to against preferred domains */
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> index 94c9d1f0f089..137cd4e12f6e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> @@ -39,6 +39,12 @@
>  #define AMDGPU_BO_INVALID_OFFSET	LONG_MAX
>  #define AMDGPU_BO_MAX_PLACEMENTS	3
>  
> +/* Internal BO flag to indicate an amdgpu userptr BO. */
> +#define AMDGPU_BO_FLAG_USERPTR		(1ULL << 63)
> +
> +/* Update when adding new flags above */
> +#define AMDGPU_BO_INTERNAL_FLAGS AMDGPU_BO_FLAG_USERPTR
> +
>  #define to_amdgpu_bo_user(abo) container_of((abo), struct amdgpu_bo_user, bo)
>  #define to_amdgpu_bo_vm(abo) container_of((abo), struct amdgpu_bo_vm, bo)
>  
> @@ -250,6 +256,17 @@ static inline bool amdgpu_bo_encrypted(struct amdgpu_bo *bo)
>  	return bo->flags & AMDGPU_GEM_CREATE_ENCRYPTED;
>  }
>  
> +/**
> + * amdgpu_bo_is_userptr - test if the BO is userptr
> + * @bo: pointer to a buffer object
> + *
> + * Return true if the buffer object is userptr, false otherwise.
> + */
> +static inline bool amdgpu_bo_is_userptr(struct amdgpu_bo *bo)
> +{
> +	return bo->flags & AMDGPU_BO_FLAG_USERPTR;
> +}
> +
>  bool amdgpu_bo_is_amdgpu_bo(struct ttm_buffer_object *bo);
>  bool amdgpu_bo_is_vm_bo(struct amdgpu_bo *bo);
>  void amdgpu_bo_placement_from_domain(struct amdgpu_bo *abo, u32 domain);

