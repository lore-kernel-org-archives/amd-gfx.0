Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D287606A32A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 08:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aUYMDlaK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DE1F10FF18;
	Wed,  2 Dec 2026 08:35:08 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012007.outbound.protection.outlook.com [52.101.53.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4383410FF18
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 08:35:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ARRBZBLw2/fmCSNBipHZVsil+U0RLgelPEv7xUBHteQdUM0z3/MVmkppv+Rz3oiFAeMg1Sa2at09z86pBdKwTxDYse2OwZr3mOCQ2yPKz1lDr3RScmkxPjIV3DAUUPB/jwCuF+GBxp5vIzkZY6ytaOtapRLGd74Jlm82qpJp6KotNLnEMckgNak4rMKNUKmlChGq8PelpInV/ccgpPcb978h3F4pQ5fXpiR2sf9c+NBtt9xq74k0czJ+Ab/s/nsj59uNly1jZG0+bhle6XTRN3mjzzfXXnWAmmPTv3DTttjdXXu5CFPSWf797PYP2CkQ5k7gnb8+z7zmZIdVefnYeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FcVAsyzXutrTYFKq9bYevj1UG0CbNP8N2Kg9ZT1ITKY=;
 b=L8z52sHG+WCCpq4kci91FChyHfLcnwYzyRrrKWfofpGHLB+y9pCbUo3lKWTYBXY5Ok4/BFcsISGaOgK0g1Lu9TF5qrMNV3+mxbstJ5wH7z4oEymTWXRN2RCndNKNo1TRmU926dFHm1KBCZx6H5XrkTO69EtIRGSVERUuY4/dVi3girYCfRS5qQlOI4vp/uHzp8hzUGDtEP4cystT+5xNkc3BDp5URls1lJ+XEYjhGbFYz85is3kZD5cxmTCyhVV1iiVp2KmGBLZpJ4WnQ3S9vOSpkmwDGZsLadLsZZGaP149yFQFRoiKXyzBsbY4VEW7rVX9QymZZL2K5tCtw+W9KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FcVAsyzXutrTYFKq9bYevj1UG0CbNP8N2Kg9ZT1ITKY=;
 b=aUYMDlaKYkQV403JTjClrS4TDRxKNiYsZAD89Zav92y2eXfx1ub+ZfpsBKVbpapq9XqS99gRaj7SivXBvFL9i0A98ACKwGHvUWLk4EhwB3B8vx7ItrdC/UEY9db1SyIpCJbUwNJPzwfZa5Xj+3dNkm4qCp1qMP74yaYSV7WrzPk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH3PR12MB7666.namprd12.prod.outlook.com (2603:10b6:610:152::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:34:58 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 08:34:57 +0000
Message-ID: <293c2c33-ee09-451b-81d5-c69b4f808bcb@amd.com>
Date: Wed, 2 Dec 2026 09:34:54 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: Unbind SPM VMID before freeing VM page tables
To: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Sunil Khatri <sunil.khatri@amd.com>
References: <20261202064411.1777814-1-srinivasan.shanmugam@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261202064411.1777814-1-srinivasan.shanmugam@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0374.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f8::6) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH3PR12MB7666:EE_
X-MS-Office365-Filtering-Correlation-Id: df417df2-7ee7-439b-a69c-08df504f25a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|10067099003|261102123227099003|56012099006|261026140227099003|261021123027099003|261021121427099003|261022105027099003|11063799006|261026121527099003|261028144727099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 6dNJ/RwJq1bIWEx/M8fKX7sNPtKCIKCogElIhaQ+cCscgFOrttq3Et6dEC/IRY6RarRqTctIACvfJF9WzxDY9aystpB2gxjtKavKRf/0ylUD0tnOna6/DBsRFkYFXCIqxNscL0WZXmoPx/wBEe4lYU3116SfFx1Q/FqPIaqimyTaU7ZZ9T0RyRHDcHb6DYE3ckcfGt416zCeXLGr80LXVRNpEu6m+Gp8J2HSISTVo6bxWq4wynTn+9EPakY6EOQn8sLLhVZ8KcbMvctkGFptiWW+j7DGRij/WeazYOilLohWfRCKfQV/rPLFAMoiCAeRsjvWyd1DGNbGtdkJs70jsbWLLadquOsM1lS4HZ46SOuOdIhn/PEecH+dHVApDIHbzQkPKo0K/CjxO45Ca+1fkbPQUsnkx0M2GPyjTfW2MEhk6ic93LwJbFJ4xecw4PRsTQL9gPWvTmKun/qDIGMBuXar1AMSqpfyoUDs6jL29mGWUx2eINvvnGsOOFnjz0CJKFtU0a7hW2+QjfbUNKUKof1HNus0Ho+9BM7OC44m6mT+bPe5HZwaAmdsHdN7KjF9P8H057KlYuIUNFqEGs8Rn9kAIEoBjieBry7gtDjdnjzl6Ia7ZoGeRtrpAjn0seWOErjufQnDOzs0nDl5Moe8pv9HT1R+BihiSTp91bmPv4w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(11063799006)(261026121527099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VENneHBWVTdZenRhMmRBL2ZWUnArZURGZTRVcWRZT1MrZUxnR3MzbW90VTVO?=
 =?utf-8?B?ZGRjdW00WnpPZTg2dSsza0xCVFBKLzV0VG0rOWd5eWhRck1BYkRTYTNjaEVu?=
 =?utf-8?B?SDFYaWtMZ3YxSFNrdjJ4VDFvOWxZbXpGcy9td3RJempjTHUrbzRMd3E1eWRK?=
 =?utf-8?B?dEJRZEIxMGxXMmhCQ0xnNXVKOWRNaytFdCtKa0x0VVFBa25jRXg5TURyRDQy?=
 =?utf-8?B?WksyNFBzNjI1cU1PenhCSXY4Rlh4c1pJN3BKZnJKWGtMalB1Q2lyaTE0NFZB?=
 =?utf-8?B?VDFLcUkrMHc1UC9yRjRIUk5zMGp3eGNpaytmRVRSRmcwWTIxMVJsTWYvVG9N?=
 =?utf-8?B?cmZubTlMWTJoUm56ZWpma1dmcEZTQm5vVXBVb1RzZDhsdUh1ZDBRUmJjS1py?=
 =?utf-8?B?S1k5N01xaDRIcnQvekl2WDJvVHpBdm85L1VRcmdBSHZCVTZPWmFUcUJGNW1U?=
 =?utf-8?B?ZDVBNFBWd3I5bFp0QUFiZ1NEQUNkUUdGdVZuQVY2VnNxenVmNmtJWnIvOFEx?=
 =?utf-8?B?SmdLSXhPcVJwelZJWklBQ2NFZVdFdTJucnNtb2M0dGVYY05CM1kwcU0zbGla?=
 =?utf-8?B?QWdyNklEM2tBUk8rZ2hTRFdkU05pQzF5eGtnWjZTajRaellIbjlaNTJTRlcv?=
 =?utf-8?B?bTZaYUMvS0JlcUlLdXJmWTBTRHpqY0poblhGakNSZzJ5STRMaXZtcnpHVDVl?=
 =?utf-8?B?VngwNlJCUmRYdjI4VUNKSEs1TFdNZUtjWE5vSVNEV1dEWlNpSS9qUTJYSlVn?=
 =?utf-8?B?OHRURjlwN1FwQUs3RUdnUEh4UElHWHBTL3hGaHVmb1N0VEJCcHpmZEtHeXBv?=
 =?utf-8?B?M0F2RzFqRTR2U1hGbVBRQ0tWZEtoeUpaU2FEQTZlcm5HS0h3V2wwZExTdXk2?=
 =?utf-8?B?SU9GbWc3K2RzMHQ2NDRtdEdkYjVKR2l6VUs5TjlQeElldzdybnJaMEp1ZmF5?=
 =?utf-8?B?WWVMZkVhSy9yV2F4WDBHc2hIdHBtb201T0c2N3RNNmp4Q05Ya1pzTXRXMWZ3?=
 =?utf-8?B?TUxTUy9NV2EzRFNmS1JsTW9nMWNZOUE1eWlsRGlrN2MrekxTSGNjQ0Qxc3N2?=
 =?utf-8?B?OHVpT3VCL0o2cmlQQUJQY2NmdldtUk4vK3JaUlJKUFNSb2FPelFKQmNBdE1S?=
 =?utf-8?B?cUxiN0N2QUxLU2lhdTFucE9CRnN3MG9PQ1N1dzBqZTJvc25Ub0tBY0VHY21k?=
 =?utf-8?B?WlV6SkdZUDZJTlVVcGMvNmpsQkNlNGtTMEg0blNaYXJldFhaWWdlV1RCZ0Np?=
 =?utf-8?B?V0Era3ZzRlFRWVB2YmwwTzJHM2NCSEgzNEtsNCsyMWZNcEVqQ2JqRW5WQzlE?=
 =?utf-8?B?Zmk2M0NKNlVsbWtyVUdGTENseXkyYU94QTlQQ2JiV0ZOQjVhdU04b0QzdmJw?=
 =?utf-8?B?MnpwRmpPY3poS2k4MWdQOTF1RHlmQkpIbDhFR0xUbVZNcjk1WlFCejZJZjZ6?=
 =?utf-8?B?My9wRFp4M0xLbXd5ZVZwazhjcVE3eHJqdHNtaVA4aDVUamNpU1BwbkNjL05K?=
 =?utf-8?B?WUVnOFdJaUcvdkxkRFFhNVR0UmJ5TFV3dzU3TjBiM3VMVGRGYlRsZ1pQSE42?=
 =?utf-8?B?aDU3WVc0ODBMV1gyTUppMmxiak85enlhSE54RktXRXdaelp1MDVzWjRrVWZs?=
 =?utf-8?B?bzNaemNIS1hjUEdqd2tqVjhPZTQ5bkNtTmZBVHlxa24xVk1yREptc1Z3UWF3?=
 =?utf-8?B?bnAvbHFzUzJ0V2VZMU4wdDVHWHd2MmVMZ3FzKzVIcDBZam5NanUwOGtPRTFn?=
 =?utf-8?B?bFR1czg4cE51MzVXajVHS21zNFNqN0h4SHBOWXUxRWV3OVIwS0k1aGJTUE5M?=
 =?utf-8?B?TGxkcC8xc2lOS2VTUkNKa0ZHeEloV21GNUJVT3NQRXZYL2xRN1h3Y295ZWtD?=
 =?utf-8?B?TytwUHpmMU1RZzRURm5PTlV5d2tkcXpzSmFBSTE2WnRsZm52ZTdoa0FTNUVk?=
 =?utf-8?B?NnpCbVk5NU9GclNVeU9xRTQ5UjB6Z2FQK3RXSUlhZm8rV3V3U01GK1VBNE5I?=
 =?utf-8?B?MjRXclBKRmhsMTF5bUN3Z0daK3lqZ05wdEZmWWlYZVRhbHBsWHkwTDBvYjhp?=
 =?utf-8?B?b00zRnNyWkErTzRMK216aDh5UUViMnhSYzAybzBsWHByVjJQM0ozdzBhZ1VG?=
 =?utf-8?B?NGR4RU43RVRRZ1VZN1UwUmc2RUR1MUhUUnkydmd5ZFAwc1NtTmtqRmMxTWRm?=
 =?utf-8?B?cHVvYmNIMDZWaFd1OFozVkNaMzhZTXVLajJTVTFQdmJHQXFYTll2R0RDM05V?=
 =?utf-8?B?d2pIY2xuT3lpV01BNkZPUHQvQlFldXJZZm5qRFhpcVJ3WWx5YllnWnUvYTQ4?=
 =?utf-8?Q?JgJxeiYeumstwVb18E?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df417df2-7ee7-439b-a69c-08df504f25a2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:34:57.6679 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Eglq1IWfam63gwFjAIhwTnGPVCP+Sz74TL8tqau1ftgpPBU8Z21g/qdTOs2Qt8kx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7666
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

On 12/2/26 07:44, Srinivasan Shanmugam wrote:
> If a VM is closed while its SPM VMID is still reserved, amdgpu_vm_fini()
> frees the root page table before releasing that VMID. The SPM VMID can
> therefore remain bound to a page table that is being torn down.
> 
> Move the fallback VMID release after the existing waits and before
> page-table cleanup. Releasing it points the VMID at a faulting address
> and flushes its TLB.
> 
> Fixes: 7241de50e0cb ("drm/amdgpu: bind the SPM VMID's page table to the reserving VM")

Please adjust to the upstream hash. Sashiko pointed that out as problem.

> Cc: Sunil Khatri <sunil.khatri@amd.com>
> Cc: Christian König <christian.koenig@amd.com>
> Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

With that fixed Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 2f47a9c29c5f..19177ff37ac8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -2913,6 +2913,13 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
>  	dma_fence_put(vm->last_seq_flush);
>  	dma_fence_put(vm->last_tlb_inv);
>  
> +	/*
> +	 * Unbind the fixed SPM VMID before freeing the root page table.
> +	 * This also invalidates translations cached for that VMID.
> +	 */
> +	for (i = 0; i < AMDGPU_MAX_VMHUBS; i++)
> +		amdgpu_vmid_free_spm(adev, vm, i);
> +
>  	list_for_each_entry_safe(mapping, tmp, &vm->freed, list) {
>  		if (mapping->flags & AMDGPU_VM_PAGE_PRT && prt_fini_needed) {
>  			amdgpu_vm_prt_fini(adev, vm);
> @@ -2944,10 +2951,6 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
>  
>  	dma_fence_put(vm->last_update);
>  
> -	for (i = 0; i < AMDGPU_MAX_VMHUBS; i++) {
> -		amdgpu_vmid_free_spm(adev, vm, i);
> -	}
> -
>  	ttm_lru_bulk_move_fini(&adev->mman.bdev, &vm->lru_bulk_move);
>  
>  	if (!amdgpu_vm_stats_is_zero(vm)) {

