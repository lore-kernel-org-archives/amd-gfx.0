Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73939606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VO7Yqqxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C79010F22A;
	Mon, 30 Nov 2026 15:58:29 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011040.outbound.protection.outlook.com [52.101.52.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A86010F225
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 15:58:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fs6DlL67+pOdiwf8NPWuJwLWXYMY3o+u3+ext1NOwNEI8kLhnGGaTK9285eaohNV7kXq6rLDqya9awNoVbWG3M07CVBGjO3BxN7faMeyaZE8weR6sFuZZm+xRxpJlk2u3BzBvwHpNu+WrwFEWGanWDqGLX3JrOE5Jk9Uh8MswtNLaGTDkoVq+LsAPpc1Uml6pfMBBHds9u5enClSlN+hKYVcB0cQ0hiN5F86H3rkAcJG7q9VdKbZaeun6eMaKCk2ig1C9cFNx2LfTLXyTW2tu6wr98+DgZ0i3jvqCYbBmuYKU+gVPnPhFzgcy1iw9YifJvynz27BfR3tzHGXetNmiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4bP/FKysEuZJYxyrfTYNwpwVAgNmG/BzApNVHq8AQ1U=;
 b=YjFbMgmjL3u/vfbFuI9UDsJuqJPj+Rox7gnb5AdHWLS2yV1yLDN0T2CDgvzpvNu17cyFlBMH4tuu0QVh9mFYsIpe3zlxtk+NmkuI2cvoBXzYdZqs03i2vzU7d2OIiHtm62WLObEa7DGgUGNhBgBGJ+1pl/zobu5hM7IhPkJzDickRaPfvzcGbCYB0YxiFW8iw/wxmEoJU2Kv/qKJgKuCPUmdFdjhr0PgRoOnMmRWBJsSoyirJmRXejT+gUTI9upTOhA4z3eI1vk/FTGM4sElz+remlvAkmKMNR/BjZ+v8GQcD8e9mK7O7RrQINo4GilyuVjshA0I95U8RzuZN0NSUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4bP/FKysEuZJYxyrfTYNwpwVAgNmG/BzApNVHq8AQ1U=;
 b=VO7YqqxvHH5MvfrUGS6AH2oWEJr3LnxeFqzokPhs3lVWFmJN6lHWpkyiXnGVunZ+V+dk/S+xbky/MuUKy+Z6K63pHAgx6zD/LnKEMlt4imHABeXTwXpEJI29wnUrRiRm8qS59kTmY/uxUkpDgdB1Is5ZQUKn0e4i6SKmzz3c7qo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH0PR12MB7931.namprd12.prod.outlook.com (2603:10b6:510:289::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 15:58:16 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:58:16 +0000
Message-ID: <072b714f-251a-4e04-8071-61202310e9a8@amd.com>
Date: Mon, 30 Nov 2026 16:58:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/amdgpu: Don't free VRAM as cleared if its wipe
 predates a GPU reset
To: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, stable@vger.kernel.org
References: <20261130121049.26541-1-Arunpravin.PaneerSelvam@amd.com>
 <20261130121049.26541-3-Arunpravin.PaneerSelvam@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261130121049.26541-3-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0027.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::8) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH0PR12MB7931:EE_
X-MS-Office365-Filtering-Correlation-Id: ef2909ec-6cc4-488d-a656-08df4efabed0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|4143699003|261009223027099003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|56012099006|260925021311599003|11063799006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Dhg0RYw9IZxNLNqYIGtW/oEknbaETBFQPkJyFTIyuFFrA/qZBPES+9wtcVKldE8LdJygYl7VGjAgYxPGFF3RoWrK8kRihIZAMp9MAgSqtBqIeXQH3JaMz+Ta2md8Ib8yRVenC79hkqXDmCd1T9s5i3y+LEhpXCYxN3RRw99BB79uq6chlCMBl/qGKdiRXzAiegjF5WvujpfBJJjdJVAik4+P2r1zCrWFc+26yMldqHBcgvtvbSm9Rx3uGxg9siCNvgnISeFW1uDSvDeLAgqE09JE4QLcWbed+2XsjsMwsuET8t7DukhV9VEQsF+DvTfQ7yCudK0tCEFqOaviI6IPIhPCJLI0ksEpHYBZRCAMozOw5gUbP+r8T1F2JGfGKipVETK1SJfW5EvEBke/VySgErln4CHH+4opbjUDHa67zKBKhgjQ6ir15Mv6ncqZhf7jAuhy6r6GzoQIaU/qXrpMRNIW+efF0cxD+svtVjoiSTu/7TwCNN/c3McwzLvOeTeZrI+qNvycu8MpWvqG8IFzxtbHdWYXV2h7dw3/uZJYC9vXfSWGCLPLBR+8GsxIzc/GFLI6z5z36L+YsW3JLaJvfRX6PQstgVEF7RAEonbLDW+/6sPW9vUnu7fH4fax8kaIKoLgfpuswdGBWnCfqMXw6dDlkZIGNAR6J7vGwi5pAFw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(56012099006)(260925021311599003)(11063799006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QUlZTWxzYkNia2dacUhCYWpTYTFjVERMK0dwQThkTkZWNW1XQkF1THNXTDBp?=
 =?utf-8?B?YzltcUVseTFOek1BTWhkZENGL0F4bmpUWFdOaStsU2VXWGZHWjkyTkJCUHdv?=
 =?utf-8?B?Ni9VQVE3OFBPdTJJRjkvOW5GUEpXR3Z1NENuOVREOTBEY0NNMkYxaDRRT3g3?=
 =?utf-8?B?TzB1cSt1OWcyL0VpaG5sUU5nNHJSY3lYbTFXczBFak8wcU40N1VsREJwd3hU?=
 =?utf-8?B?anloSENtWHRyVm1SYThyYnNSZG96Y2s3QU90M3UxS1hvNnhyUmZxRXJsNTR5?=
 =?utf-8?B?aUduUUZISWx3QUtoQllvem96VU1vdUlDZ2ZsNUYwbHd5bFF3TXFJbmdNblBp?=
 =?utf-8?B?MEZCTUtpSENMVW8zcGxocHdDUXlkaVlDMWttR1hxKzE4WkFyejBlNWFvTkRt?=
 =?utf-8?B?Vzh5bUJtSGxtcU8ybEdsWTF6bkpaU0EyN0dzVU1CSVdhZE9MUFF0SjZobE9Z?=
 =?utf-8?B?TmxsYVJUQmJ1L2kwMHN0eitlMmxZbnIzckJHTnpJTU51b2JwVEVRVkJHcTBZ?=
 =?utf-8?B?RDVvME96T2dRUStnVHdCNk0vVC9STGx3dk90aFc1M0lQczgwWHlESXdiMjQ5?=
 =?utf-8?B?eEtCQ3NlNFZyNTBxRkRaSEgwRE16NlM0djJxTW5GQmRHa2JUVnZidTRweWxL?=
 =?utf-8?B?RlVTbjltUE1OTHNGbVRzN0NFWXBRNktkWlorTGQ2YWU0U3FDdWlvdTRGWW1Y?=
 =?utf-8?B?RDhxWEpEMUFUbUlYMm9iR0ZPakZsNm5neHVnZ2xpN1dIVVZjVGh4N21hc1hU?=
 =?utf-8?B?ODR3enJvbTFzRG9NUWM5aE81US9ZQVplRnAxQWJPN0NrTE9WSEpCRVIwbU1l?=
 =?utf-8?B?M1FOQ3RPY3E1U2k4RUpLRnRqZUlGTFc2WWY3Z3pjUzhsYnpva3NQM0d2UGRG?=
 =?utf-8?B?bkx5T1kwOEo2czltV2FuRk9VVnVncFRVOWp0akNDVit4by9CbHRlWHVLTlRa?=
 =?utf-8?B?TkRpVGNMNnFTdHRDanZlR0JEUWQxWERtTDlsQXJQQXE1UUtGeDlMcEp2Ylk0?=
 =?utf-8?B?RjNNRVlZY0llQlliQWo3SFl0d09OTGVsaVJNclVITnhqRlM4RGw2eFNwdVlS?=
 =?utf-8?B?ZnQ4S1RsYVR6aXFnOCtzUE9xOW1LZnJGdVdsZEt1MzFpTzJCL1BuV0xITnRM?=
 =?utf-8?B?dlpmWk9lWUY3MWc1V2Z5Sm9la0VxM0Q1dnRwYXFrbktBZnlZZzVpei9kck9M?=
 =?utf-8?B?Z0M3L2hPODdDc3FXeUJMeVRqM0UxVitFK0IyTjF1THJ3YWlaaDdPTWpHVldG?=
 =?utf-8?B?NmNRdE9jNWg4dk1Fd0JMZUkzekRBK3FKbER2cmJmS2VVR1RuTlg4UzJDMjlJ?=
 =?utf-8?B?aG9LZElUYlVHVlF0QVpRN2JzN1VGb0JUOENCTVYrWFkxT040cU0wK08zWW9t?=
 =?utf-8?B?ZmtjaVh2elZTOWZidlVLMjZJWTJ0QVRobDdCd25Eb1ZSVUV0OFJXUk5neFN2?=
 =?utf-8?B?QTRrbU5sMDA2MTVab0prMUpVYkR4UmJLQ1BQMG9pWnJDT0Nrb21CcHpraXYz?=
 =?utf-8?B?QkZ1YWRONFF4MHYvQXkzUXFQTGhJQVlSL3U3UVoyaXJWM2EvVVNnNThNQ016?=
 =?utf-8?B?LzJsd3dMUytmOE0xZFdXQ0lmMEQ3dzJmZVFtUURvRVZBdkZHSUZDSmNVS3pM?=
 =?utf-8?B?L1E5RDBqQmNFUy9Wa2FTejlicm5ZeVFkKzAvbTcyL2ZwS2dqTHkvZzlJZENj?=
 =?utf-8?B?dEs5WEdZTjlCZHZPM3d5YXZwcXdkS29hM0xsemxMS1MvbllWSENFb1hPWUta?=
 =?utf-8?B?ZktNWDJtbloyTUJqNGNvMk4rWFdNWG1yQ09YekFUdXIvakFMM1pSNjFncDhi?=
 =?utf-8?B?UDUyU2t5VFprWCtrREhPcy9YbnFGN2oxNXA1WjlVMGFLc0RhSjdRUSt3WXNZ?=
 =?utf-8?B?RmYyM3lFVzVId0xjTDUvc0pGMTRrTld6UHhvd1R6NVJIckcxVVNRNTlrbkN3?=
 =?utf-8?B?ZGpWWGE4ZXdGUTk2YmIrSHdDNnVJSWV5SENsWFd1RmN5YmpFVWdoWWVIVk81?=
 =?utf-8?B?Ym1XazJYaU9hMVE5bDBBZEgwWkxYMWNxZFNzaXBadVg5Q0s5U3c4QndZQVNS?=
 =?utf-8?B?MXFtUEZZeTJTdjZpMTV5U0Y2WDl3K2FUeHBiLytQdWI1V2xDRjRMTS9rMkdx?=
 =?utf-8?B?amYvKzhOcGE0RmN0aVRsaEh4TnJEZmhzTzhBa09OM0cvTnZvdkRyT0NLNGU3?=
 =?utf-8?B?enMrM0hDVkFEK1Y1K24zTmUwODBLNDZ0NCtLaVlUZ290ekVZSWF5bTR5Szlv?=
 =?utf-8?B?cWhYQ0UwMW8vTEE5RTFUcndnSnhWT24wTHJBV2dxSUFDa2tlbElBUXQ2ZEJ6?=
 =?utf-8?Q?rTTmZAEVqKNZEraNPV?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef2909ec-6cc4-488d-a656-08df4efabed0
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:58:16.2262 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xpd4Xeq6QltfeY22P7UjjsS+tJFZ/JZbOuDAhSKHzWYW/i42/FN0L8PxppYPlJTf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7931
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 13:10, Arunpravin Paneer Selvam wrote:
> Blocks whose wipe was queued before a GPU reset are freed as cleared, but
> the wipe may have been cancelled by the reset. Record the GPU reset
> counter when queueing the wipe and drop the cleared state on free if it
> changed.
> 
> v2:
> - Split into multiple patches (Christian)
> - Use gpu_reset_counter, set before job cancel and on any reset (Christian)
> 
> Fixes: a68c7eaa7a8f ("drm/amdgpu: Enable clear page functionality")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

Yeah Sashiko also pointed out that this approach has problems. I think we need to approach it the other way around.

Instead of adding the reset counter to struct amdgpu_vram_mgr_resource we should add it to struct amdgpu_vram_mgr.

And then every time amdgpu_vram_mgr_new() is called and has locked &mgr->lock it checks if mgr->reset_counter still matches adev->gpu_reset_counter.

If it doesn't match we save the new value and reset the whole VRAM to uncleared so that all allocations will be cleared again.

Regards,
Christian.

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_object.c   | 5 +++--
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c      | 4 +++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c | 3 +++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h | 5 ++++-
>  4 files changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> index d4651f2d437c..01d18e46aa1b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> @@ -1366,7 +1366,7 @@ void amdgpu_bo_release_notify(struct ttm_buffer_object *bo)
>  	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->bdev);
>  	struct dma_fence *fence = NULL;
>  	struct amdgpu_bo *abo;
> -	int r;
> +	int reset_counter, r;
>  
>  	if (!amdgpu_bo_is_amdgpu_bo(bo))
>  		return;
> @@ -1398,13 +1398,14 @@ void amdgpu_bo_release_notify(struct ttm_buffer_object *bo)
>  	if (r)
>  		goto out;
>  
> +	reset_counter = atomic_read(&adev->gpu_reset_counter);
>  	r = amdgpu_ttm_clear_buffer(amdgpu_ttm_next_clear_entity(adev),
>  				    abo, &bo->base._resv, &fence,
>  				    false, AMDGPU_KERNEL_JOB_ID_CLEAR_ON_RELEASE);
>  	if (WARN_ON(r))
>  		goto out;
>  
> -	amdgpu_vram_mgr_set_cleared(bo->resource);
> +	amdgpu_vram_mgr_set_cleared(bo->resource, reset_counter);
>  	dma_resv_add_fence(&bo->base._resv, fence, DMA_RESV_USAGE_KERNEL);
>  	dma_fence_put(fence);
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index 346e7be57fd8..fa21e2db545a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -435,13 +435,15 @@ static int amdgpu_move_blit(struct ttm_buffer_object *bo,
>  	/* clear the space being freed */
>  	if (old_mem->mem_type == TTM_PL_VRAM &&
>  	    (abo->flags & AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE)) {
> +		int reset_counter = atomic_read(&adev->gpu_reset_counter);
>  		struct dma_fence *wipe_fence = NULL;
> +
>  		r = amdgpu_ttm_clear_buffer(entity, abo, NULL, &wipe_fence,
>  					    false, AMDGPU_KERNEL_JOB_ID_MOVE_BLIT);
>  		if (r) {
>  			goto error;
>  		} else if (wipe_fence) {
> -			amdgpu_vram_mgr_set_cleared(bo->resource);
> +			amdgpu_vram_mgr_set_cleared(bo->resource, reset_counter);
>  			dma_fence_put(fence);
>  			fence = wipe_fence;
>  		}
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
> index d947e048952d..0706224583ce 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
> @@ -666,6 +666,9 @@ static void amdgpu_vram_mgr_del(struct ttm_resource_manager *man,
>  		vis_usage += amdgpu_vram_mgr_vis_size(adev, block);
>  
>  	amdgpu_vram_mgr_check_reset(adev, mgr);
> +	if ((vres->flags & GPU_BUDDY_CLEARED) &&
> +	    vres->clear_reset_counter != mgr->gpu_reset_counter)
> +		vres->flags &= ~GPU_BUDDY_CLEARED;
>  
>  	gpu_buddy_free_list(mm, &vres->blocks, vres->flags);
>  	amdgpu_vram_mgr_do_reserve(man);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
> index da1efd0e26a1..abd7bc1811fc 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
> @@ -59,6 +59,7 @@ struct amdgpu_vram_mgr_resource {
>  	unsigned long flags;
>  	struct list_head vres_node;
>  	struct amdgpu_vres_task task;
> +	int clear_reset_counter;
>  };
>  
>  static inline u64 amdgpu_vram_mgr_block_start(struct gpu_buddy_block *block)
> @@ -82,12 +83,14 @@ to_amdgpu_vram_mgr_resource(struct ttm_resource *res)
>  	return container_of(res, struct amdgpu_vram_mgr_resource, base);
>  }
>  
> -static inline void amdgpu_vram_mgr_set_cleared(struct ttm_resource *res)
> +static inline void amdgpu_vram_mgr_set_cleared(struct ttm_resource *res,
> +					       int reset_counter)
>  {
>  	struct amdgpu_vram_mgr_resource *ares = to_amdgpu_vram_mgr_resource(res);
>  
>  	WARN_ON(ares->flags & GPU_BUDDY_CLEARED);
>  	ares->flags |= GPU_BUDDY_CLEARED;
> +	ares->clear_reset_counter = reset_counter;
>  }
>  
>  int amdgpu_vram_mgr_query_address_block_info(struct amdgpu_vram_mgr *mgr,

