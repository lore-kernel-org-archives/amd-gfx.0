Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A360F606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 09:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qz2uEb22
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39E8210EAFF;
	Thu, 17 Dec 2026 09:42:48 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012024.outbound.protection.outlook.com [40.107.209.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97FF210EAFF
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 09:42:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vi7K1ftgx+kbyJH3MRKK70qrG2wc9QATFdgEwrnzvJRqizX4xpg0fRvNJYf4jpV9lZVUM39kpWO2vaVBIrJQPNFHOLmxZrpV9QhZEyL6QqDZVWnWub7lTn2mrEb0g7D0TT689qEaYAQdkKmG+M4S76OMEo62wtZwgAxFL7WVpMH76WPhs4xa/Xze8GcmVy8j2thbWM4cz/x3bgGFo6OV0q/QUpL8T45SJ48u8QkoU5xIKGbdZxyI1OiH98JD1JLCVDaMuEwWNkmrvsUrWUcSUCIo6egUZVGifev/TJ8j8BHlo5meCadGll6RHInBP0xwYBD3kOoTchLI6jYRjmMvDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6tNOGySTK8GzT4/kPRRHA9QYStA2m7QlrmNfrJ8yRCI=;
 b=WvgKm9XIMH1OyAv5Ks37RglbZGX867pKG4DB11E7DXvRj9kNXe/ZPWAigKk5/0u3JCPNls7FqSqMv7swTbpdGz1VWzA2k++NeBRrUTdEbDKIMlh+5dRbt/bO96lpTRB/E+BQ1EgErhQGgzx5uWytHhAL3s19EP+WVt0s32SUgvOQuXK0uKRRSseuUJtkVyusKUvbNK2SvqaY8etd314sOsxNzNuTtyGfTVJ3VX0hh7vigLjKCY8V8E5b5vhYy8MzyX8OdCP6vLQEDtkwqFm0MxZV+j9ZnVAee7Cu54ptIvIoMJ5WZMpXA4QlbJQ100aAiHwU7Fs4fSORaWxOeXOSgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6tNOGySTK8GzT4/kPRRHA9QYStA2m7QlrmNfrJ8yRCI=;
 b=Qz2uEb220p4kCivb5uzcLDlUzjt3ush6NGicc4RuMDI010qVuxtb16Hfxo1FFtnQMh4ba6gqdWLNaXts23u8k7DVuhLioeXZRFe1WTW2qwTM/t0ng54sxX6eYCYV4pXxw3ZYE/bmyRbFnO9PwMAG54UJ4Z4CFLJ2ZREh1aIZ5Yc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH7PR12MB6953.namprd12.prod.outlook.com (2603:10b6:510:1ac::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:42:38 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 09:42:38 +0000
Message-ID: <a79da1d9-6160-4cb6-943c-aec532723512@amd.com>
Date: Thu, 17 Dec 2026 10:42:34 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: Stop using the creator's mm in the userptr
 checks
To: Zakaria <zakaria.belkadi@inria.fr>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 amd-gfx@lists.freedesktop.org, florence.schadle@ssi.gouv.fr,
 frederic.tronel@centralesupelec.fr, louis.rilling@irisa.fr
References: <20261215102414.1615620-1-christian.koenig@amd.com>
 <20261216231430.75603-1-zakaria.belkadi@inria.fr>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216231430.75603-1-zakaria.belkadi@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BLAPR03CA0136.namprd03.prod.outlook.com
 (2603:10b6:208:32e::21) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH7PR12MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 956665b1-2e51-40b8-7dfc-08df5c2215ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|261102130727099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: XAQWEXmRkzeBLWATud2vBwrbVZ3MrwQlOIFfCLR26+1m69jcWjmXEA1qGdPQ7ENuGbNoW5+C87jWyrICN/dp3CyQwqdbIc8ev3UjZdcvOVxOPzpc8xu0ZuAqKANEX7Go6+ZF3+C7qwYZeanO+dEN1uMzQrQnnqz++GQKwlox8H1KBORgJsRZU/gohLtJaa16VcYbjdJVJmLnoS6OlRxT0mYHPyf3a2DQlZ3r+fMt2iuixIj1Tbt9FWimXFzPqVEZGa7t0pjS4/etAMWOVXDi5O8VXZO0SzqkeZ9XAK/EV71MI0fLjL0wifKYughta2erL67IFDGpytzSbLnif9NsjEsOM3l4cccnXegtcbGvifqRRO0eu9YeepyJAoFftThEEykDnfQqQBa2czVBIykjBm2X+j1FAY29zgSMYNAWyBTjRKl13Ts+yOxzN0doyrFNL6vqTZw/998rZwr7SMVNXAuzybSCxYZdwZf8B71ERX63JADwI/fwdeeGpRDFxVSvOjPf4sqzVaj7E0cFNuBXl84Oex89F1xH9jgB11MX5LPn7AVik+wbT6yu7tWSOAWtygLKH2pcRLgMcksEFV1Z8DhsCNa/VbKRXFKHf9oV3l5nOrUnRr6yCTBmvSM7LAPw
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(261102130727099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmtRWVk4akpkQjNueWl5UGVoajVLU2s3M2pnaU5IaGZXVXZrdWpDTzZPWmlm?=
 =?utf-8?B?M1kzVmI5dlk3NFBLa1ZkZlZEekd5ZFVZanRxRzhCR2hrRmJUOHNHZEtNcjI5?=
 =?utf-8?B?cTlaeWJobzZldmVnam5kdEU5eEx1R0NpZWoxclZUd29mcDRpNTIyRndESXpZ?=
 =?utf-8?B?TjU5ZVAzTEpMUDFVNGxLeFdhNzQ1dEcrdmcxbkVTSVJoV2ZiRTBuTXA5WFB2?=
 =?utf-8?B?NHJUZVNkWDV6U0ZKN0VqdzFDNWRXUm43T3VSYmMzbWw4NHg1aDNmMGVvbnJS?=
 =?utf-8?B?VmtISW9EUisrYWlEZHpZdVl5Nk9ySlVkWGRQWHpkRjl2QlhTSlZoTHV2UGdp?=
 =?utf-8?B?UjhQZ3B5SzlTVlYwWmJCUk1JZFk0UlJqV3dtbGYwZ3BlWmIwdjNXSHkvWE81?=
 =?utf-8?B?VlQ3L0JPbFphdmJ5VFQrL1BIVnc3M1lJay8vZXRWeXIxeUJydEM1TzVCQTNj?=
 =?utf-8?B?VVF5bmNJTkZjOWNISzdKSHU2TGtUNFBpOU9aQktOc2JsR1pkOGptMUFBQ2Jo?=
 =?utf-8?B?ZHZncXJsMk5XcEQwTm4xcTlFSk1ROVo5STdyS1dXNkxrZGVPalREeFFQSSt6?=
 =?utf-8?B?Rkg0WEU3OU1wMnFsMThPMTJ6aCtEbVRTL2IyUjhFOWk4UVdINWwrdFR3MFNG?=
 =?utf-8?B?YXBxdTZ5ZmJDcmJ4T3FyNm4zUC94OGlncGRiaFRpVDMreSt4WEZmWnRCb3ZQ?=
 =?utf-8?B?MkRjM3VjOUhYTGxGRXovWGI4SmdPTDdqQ2JlOE5DM0pkdzFFL1Iwd0lzbzlr?=
 =?utf-8?B?dzFzY1N4U01VUDZGUjJ3TFNxV1U0Z3ZETHBEY1FQdWF1eWlqREJweVMyQjV3?=
 =?utf-8?B?RXRyS0dyZkI3K2ZwTjJQVUtZcUFGS1cveHlJNU9ucDNyMU5maUozRG5mQktB?=
 =?utf-8?B?Z0F4elVwVm1jRWFaY3h1ZkNOZTVkMi80WlA2V0hPUklPRkxIOGIzbnM3OUt4?=
 =?utf-8?B?WGMxUnN2NUxScTB4emo5QkdLUXB0VlFGR1hORmlZdzZyUE9EZ2VNMFJxaWMv?=
 =?utf-8?B?eUIveHFicWlkYmZSWmZlc2VrQWc2YmpyYkRmMHBiTTVyTHdLOVlzeHlZVVY4?=
 =?utf-8?B?R3o0S2hHd2tXRnBMLzAvQzRPMFZwY3U4Y3hyRkZGWU9WWWNjd1haTGNZYzZP?=
 =?utf-8?B?QzFOcFdXODgvOEVzWkwzUDhaQ2FNSk9EVHUxTkJYVFR3bWhCZkt3UG5nT2R0?=
 =?utf-8?B?YVV5YUxWTU1XalR6RXVxSE9GTlVmZHc2cWp2K05VNDhTaFhZV0I4R2VBRk1X?=
 =?utf-8?B?bVlsMGNleWEvSFZvVU54aG16Zk9naUg1ZFA0Y1QrK2p5bTRQMUNGVEVnWGNW?=
 =?utf-8?B?SUxHTWZ6eU13clliOXpUT29nYnZDcW9EMGl4RGo5YnNzR3plRkFWa29wemhy?=
 =?utf-8?B?RUQ5b0hBVVJNTG9wUlFCWHRocG9IRjkxM0lyYVZ5a213bFhGK21PQlRYbWJu?=
 =?utf-8?B?cUNOcDBENUI4QmVlOXdTVmNyRy80VTJwR09WN2hocitWSTcya2NML0loNnQy?=
 =?utf-8?B?SkpEQ0hqRGJ0c2Q2MTBYeUs5MkdsVlV3M0ZaQTBWclB6SFRHU1oybWNpWjJ5?=
 =?utf-8?B?UGRNNFdML1l4ajVYcHdKS3BtendjYjhRNzRJdThpL3ZCdlNiNTJ5eXVoVFEw?=
 =?utf-8?B?QjVnQXB0Rkw5Q1k5UlZ0dk0xRHYwZTBKeGFjZ1JBbUpWK0g5NXNVL1hqL3NJ?=
 =?utf-8?B?aWswTlNZajZBRlVqRmI0RHRqYzllOXZiMFUva015Tkh6Sk5HRUdBS1lZbC9j?=
 =?utf-8?B?aFRaRVEweUcrc1NwVjJob2hGNlFTZmlSZC80dW40UUZDendmdE5hazJXcG5W?=
 =?utf-8?B?V0xtWERGdURyR0x4OXJxVFNWNS9XenJMTDhYV1hVRzhwcWVNNlQvYlJhVHZH?=
 =?utf-8?B?MVk5VmxhQ1NHVGtTNU1RSG1MRUEzZFQ0TXdzdHVNWGdYWlg4YVlwdE9xUUJh?=
 =?utf-8?B?VVYyeTFVeWxHSzVnSitSM3RGMXAwNiswNmNDUHUvaUp2ZGw3Q1FWNUIvYStx?=
 =?utf-8?B?NnY3S2VXdzZ3TkVJdFY0SXB1S284dU1xbUJtK3lXUjRoK21KcHBiSW5WcVll?=
 =?utf-8?B?N0R0SndoN0pDdzUwMUVmdExqazRCdVR3b0pwTXprVXIvT3J0OWpmVnFPS3NN?=
 =?utf-8?B?bVJodDNRdXg1Q0FQNGE0TTBXR29rRkRtdlBkYldqWCtnTGFHY2lMalZNQlRI?=
 =?utf-8?B?UEppWVpJdk5LL0VNWWxUZVhXWEJicnBWTG8wYXBWNjFXT1k4cWFqcVgrTWU0?=
 =?utf-8?B?TkNUNkYwa3I0NzNwVU1YaytjV1lVRVRyK0x3NmZtYW9veUs2MkRieTJyUFNw?=
 =?utf-8?Q?oZ1PiYuj6JNef3L76G?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 956665b1-2e51-40b8-7dfc-08df5c2215ff
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:42:37.9223 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uzJbv+L3iH6x69MxfE3M2xRfBRV5rPJ9OnneTIkGZ8kyH3x4s6tMwaJ0cMa9yypl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6953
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

On 12/17/26 00:14, Zakaria wrote:
> From: Zakaria Belkadi <zakaria.belkadi@inria.fr>
> 
> The checks which refuse mmap, export, pinning and a placement change of
> a userptr BO test for the creator's mm, which is NULL once the creating
> task's group leader has exited. The BO can then be mapped, and a write
> through the mapping's access handler lands in user pages which may be
> read-only.
> 
> Test whether the BO is a userptr instead.
> 
> The check in amdgpu_gem_object_open() compares the same mm with the
> current one, and is skipped as well once the group leader has exited.
> Compare with the mm the BO is registered for notifier updates instead,
> which stays valid as long as the BO is registered.
> 
> Fixes: 0919195f2b0d ("drm/amdgpu: Enable amdgpu_ttm_tt_get_user_pages in worker threads")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
> The mmap and placement checks in amdgpu_gem.c are the ones from
> Christian's patch [1]. Export and pin are added as Tvrtko suggested.
> 
> For amdgpu_gem_object_open() the patch does not take the change from
> [1], which refuses userptr creation from the remaining threads once the
> group leader has exited. It compares with the notifier's mm instead, as
> the Sashiko review of [1] suggested. The notifier is registered before
> the handle is created.
> 
> Compile-tested only on x86_64, with and without
> CONFIG_DRM_AMDGPU_USERPTR.
> 
> [1] https://lore.kernel.org/amd-gfx/20261215102414.1615620-1-christian.koenig@amd.com/
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> index 7b85152d6..3c574c82b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> @@ -426,7 +426,7 @@ struct dma_buf *amdgpu_gem_prime_export(struct drm_gem_object *gobj,
>  	};
>  	int ret;
>  
> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm) ||
> +	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) ||
>  	    bo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID)
>  		return ERR_PTR(-EPERM);
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> index 665175c35..d0cfb76a8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -239,12 +239,11 @@ static int amdgpu_gem_object_open(struct drm_gem_object *obj,
>  	struct amdgpu_fpriv *fpriv = file_priv->driver_priv;
>  	struct amdgpu_vm *vm = &fpriv->vm;
>  	struct amdgpu_bo_va *bo_va;
> -	struct mm_struct *mm;
>  	struct drm_exec exec;
>  	int r = 0;
>  
> -	mm = amdgpu_ttm_tt_get_usermm(abo->tbo.ttm);
> -	if (mm && mm != current->mm)
> +	if (amdgpu_ttm_tt_is_userptr(abo->tbo.ttm) &&
> +	    !amdgpu_hmm_is_current_mm(abo))
>  		return -EPERM;
>  
>  	if (abo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID &&
> @@ -389,7 +388,7 @@ static int amdgpu_gem_object_mmap(struct drm_gem_object *obj, struct vm_area_str
>  {
>  	struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
>  
> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm))
> +	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>  		return -EPERM;
>  	if (bo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)
>  		return -EPERM;
> @@ -667,7 +666,7 @@ int amdgpu_mode_dumb_mmap(struct drm_file *filp,
>  		return -ENOENT;
>  
>  	robj = gem_to_amdgpu_bo(gobj);
> -	if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm) ||
> +	if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm) ||
>  	    (robj->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)) {
>  		drm_gem_object_put(gobj);
>  		return -EPERM;
> @@ -1131,7 +1130,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
>  			r = -EINVAL;
>  			goto out_exec;
>  		}
> -		if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm)) {
> +		if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm)) {
>  			r = -EPERM;
>  			goto out_exec;
>  		}
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> index 7badbdf22..f3d495ed5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> @@ -165,6 +165,21 @@ void amdgpu_hmm_unregister(struct amdgpu_bo *bo)
>  	bo->notifier.mm = NULL;
>  }
>  
> +/**
> + * amdgpu_hmm_is_current_mm - check which mm a BO is registered for
> + *
> + * @bo: amdgpu buffer object
> + *
> + * Returns true if the BO is registered for notifier updates of the mm of the
> + * current task.
> + */
> +bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo)
> +{
> +	struct mm_struct *mm = bo->notifier.mm;
> +
> +	return mm && mm == current->mm;
> +}
> +
>  int amdgpu_hmm_range_get_pages(struct mmu_interval_notifier *notifier,
>  			       uint64_t start, uint64_t npages, bool readonly,
>  			       void *owner,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h
> index 140bc9cd5..a40761438 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h
> @@ -47,6 +47,7 @@ struct amdgpu_hmm_range *amdgpu_hmm_range_alloc(struct amdgpu_bo *bo);
>  void amdgpu_hmm_range_free(struct amdgpu_hmm_range *range);
>  int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr);
>  void amdgpu_hmm_unregister(struct amdgpu_bo *bo);
> +bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo);
>  #else
>  static inline int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr)
>  {
> @@ -57,6 +58,11 @@ static inline int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr)
>  
>  static inline void amdgpu_hmm_unregister(struct amdgpu_bo *bo) {}
>  
> +static inline bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo)
> +{
> +	return false;
> +}
> +
>  static inline bool amdgpu_hmm_range_valid(struct amdgpu_hmm_range *range)
>  {
>  	return false;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> index 6aa895f63..422953099 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> @@ -958,7 +958,7 @@ int amdgpu_bo_pin(struct amdgpu_bo *bo, u32 domain)
>  	struct ttm_operation_ctx ctx = { false, false };
>  	int r, i;
>  
> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm))
> +	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>  		return -EPERM;
>  
>  	/* Check domain to be pinned to against preferred domains */

