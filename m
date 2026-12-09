Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B93606A330
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5tRe12gS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC1931120C3;
	Wed,  9 Dec 2026 09:07:46 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011048.outbound.protection.outlook.com [40.107.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B76B21120B9
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:07:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VIy6le/I3HACVkF247JHYmks1sr86/eIYA9UKV0sYI4UYUSkW8Q0anraOxMxqZuytp3pULYvqSry3QY5bc3nYCb+Rq6D0c8/9/IMLIkGQvxeOyuUmFScCGIdd8qnw0FeKoUDbcTzkiwOVIG6gYKQldxYlX6egOOGi9AZ/vwF1w/W668AY1vmtYj/8hxC+8B3iN9m1yetzv0pnbNlqBg52A4noLKjgmKCoPH4Rak1xd577YV3e8Kk8acXgLxzySEd96HkzI2F1jZxe7YI8SL9KCohKBHF86m7SRPie/5cueow9vGAJ/9jsuvlafOORsoTcXEG36thF0eo/Ux2YUu6Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p4U4OWImSwfR6wiK7XNd9dtedwtduJr+RP2g/SihR18=;
 b=t4/JuvzJXpzjOPN5JWMT+8IyTCA8C5fm6aGEWsTjeJfGQyhLb1VAoY/JdBGcqSZdkwKM8xBFsBXRsQeaJhgKPjPo7+DcHs/DVGSmbM+2c+jzVNpBsSVQAWw7482niBWlr8w2vDyeQYMo3wWqL7vgIzhPKgFPZXLojCvWnt1FYEiqw1cUwzMPplhF9dW5ifjHP5cRA9OsTMWGV4Yu2MAYNNfDdo7dNrVP4Wd24YArxsHEWoHSaIg3klLdKwSoCqzCzLkb3Qiy71//IEa5hntW8RYn/LkrEfMJs4LusylYYypxhLt+LqbhvVqQomz0VPaS+1lDaUE23urk6K8qQzURmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p4U4OWImSwfR6wiK7XNd9dtedwtduJr+RP2g/SihR18=;
 b=5tRe12gSiNOGQaBMpelVsLHarGnqNZ+7wO4gGascF2M/tt3MOg/CFIhKFsmv/GHNJp3bk9m64OjBsO0jPDb0ywJagSSS/EldpUnkoNptAHTUFzFQ3li7Nm3XZmssiC15xARBNCzplZJhx4zxK+Ew4Q0nAq2jZqVbFIZetF5JM0Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SN7PR12MB8435.namprd12.prod.outlook.com (2603:10b6:806:2e2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:07:37 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:07:37 +0000
Message-ID: <beb2906f-d247-4f77-a0c3-3f40b5e6a4e7@amd.com>
Date: Wed, 9 Dec 2026 10:07:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/7] drm/amdgpu: Extend amdgpu_ttm_tt_get_userptr() to
 return flags
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-4-tvrtko.ursulin@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261208150920.40443-4-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0059.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SN7PR12MB8435:EE_
X-MS-Office365-Filtering-Correlation-Id: be68fc29-4b39-4957-42c1-08df55d3ded8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|261021121427099003|261021123027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 9+t/T79S/hvEaG+31T1fTn7Z+2uSdM6fbl+Q7H71M8oSrIBZnJw3un7xgnfglamDtTTwOpnSiNDNM6D+oXOHvoqtDpKsrcOQSIbGnV2ZNIe8nnOx+u7Kgg49h5LXkoDedAft+ZWsSmEq0C9wJy9LyUmU9hPQxCkvknHNyxqphdr6WyGV/6lf/afMmBMGthxVrsh9Bg+VLCr+PA7QqZBYHSTzFlAqzZl9Ji4ZEk36f/BZjUtL2NotdYgdAiFyEJb+62O3E3d5eEacllL7sddseRAtFTxGI2ZneYZ+ddNrUVzJ0l2HnXALN9PjRxQBuFZgcNQbba+PmlwAHyvpizxWEr4r1KWQXnoknMoUp/90ibg/zh41jW+u1jK3hmSGoLNCCEtOz3bYd5gytmWOPDoE40/WVFkCWMPEfnP1vF1faO5qJAE1Ppn3kt309LqN/d1FOOsYsP2KjEr2byNnNPsUI8fDXV9KVS1M33fLufsFC4qiW1hrloJTlRFLMseNn4xSx+AkPOusfu6I5ZxTfXgrRcnKX2DMH4T7uX5fhhp/JH9/I8nZrSoNaCyy/rRpbsCVEeXe4XBVYfndAzIlNzwX3bDq2nuIy/nZiJbAl/gJNgrGDWXoD0UWFyNDJrHt03fkpkxw4V4naMgjY1AotpCX1Lm/S+6oPOx4eU40p1/e6dM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OVVuYThCbXJkRVhqTEZYcis0Q0JlTW9haFBpMnBXQ2tNVk8zZllHVGgrd0hN?=
 =?utf-8?B?Z0dCdThsM25GbDZ5UFJtWUJPdW9yOW0zaGFoQVpHYXc0MVlEbVpaeU81SjZk?=
 =?utf-8?B?bHE4UEdJTUcrSDVZVmg5RTZSWDc4Sno0K2FUNGozTzRsd0VwbGpFd2ZOeVNC?=
 =?utf-8?B?R25pL2ZHMFdDQTNkOWhTRVJmTWZZaUl5TkhZOGtPSmlHMDFhZEpiMGVVWkRK?=
 =?utf-8?B?ei85OE9rMUdTcWpvUGxBQ0JScmllTS82cnZJa2hHSnRaODk2L29oRGlPbVdP?=
 =?utf-8?B?MTRVZjZRcmxhQlp2RWMycEhFa2x5ZXpzQjl6KzdjQk5WWERmcDJFSURhVzRU?=
 =?utf-8?B?V09DbngyZzhpUUliZHRzaWFkeGNkNXAyYTlzenFmVkwzM3VhaWIwWEIwNDJk?=
 =?utf-8?B?QUpkejlxbUl6ZWVwV2tONnA4YzJpZWIrbnllT2hJemZ1N1FOVEZ3OVpLS3Nh?=
 =?utf-8?B?a0pZcTlaVEw5NUE5eHVlbGFHbGVzQytzRzhUK1F6OXNVUlVwMFZKWGRBY0Ix?=
 =?utf-8?B?K1ZsQjg5c3c3TXRESUdPOW5EcDVtWnlyK1Eyam5oRnFQcE00UHdNdzh3Um5s?=
 =?utf-8?B?eldZRllvajFaZE5Hb2ZnVVVMSzZ2U2F4SkxEZzNGbFZEOEpmLzB3RDA0NmJq?=
 =?utf-8?B?T2FqM09EOHU3RENQT3JxdTQvVVU1WFN2SCt1ZWpVaE5wNnVSUmhSS0MzdnM5?=
 =?utf-8?B?N1dTUTExYVVlVHgwTXNvcGUxUmxqeXBTd3RNcXkyTmRIZ2M4dE5kQVBlVHE4?=
 =?utf-8?B?MzBlR2VMakE2N1hFN0t2dVdGSTFmNDlYRFlOS2E0LzVPY0dJY0R0S0hiclIy?=
 =?utf-8?B?cm5mUU1FbE1xV0YrYzZsaExHLzdiVzdvOE1idGpPTEdGQ256WTZqK1hXUC9U?=
 =?utf-8?B?d2FFa1F2dmRnaFFReVlIYjdIT3gwM3NOZ3Y2NmV6V1RialUxQ0lSbTcweFk1?=
 =?utf-8?B?aWd2OU8wVFhnVVk5a05qK25tYWVFY21ERTJuZk1JRTNXSm1rampYKytDMk05?=
 =?utf-8?B?VEpZTHFGSlZUWDBsV2d3R0tpZDhQSXBNaUU5bkRLZ08zQ2lZNGF0L0pySHRt?=
 =?utf-8?B?UXJXckp6d2dXMGF3eVo4TUc0S2JuODJaeVhZNGdHbldLMG1HMHRSSXJSQTV0?=
 =?utf-8?B?S20wZjJNam50SmdseENUWDEwRXB2aTBqeFdYYncweDFjZmd5Z2swVldGREtU?=
 =?utf-8?B?ZEViUGI4Q1ZGc0gxOGd3VUJGbXZMQXJPSWxiTGZDVzY3a0FVV3U0WUEyYUNu?=
 =?utf-8?B?RUlWaWJvT2xzd1pOcW5FV3JOdytqWW9TYVgxK1h6RWpnVHFkMFZXYXVWZTRW?=
 =?utf-8?B?eERzbENqVmpSQkJ1eWdFclBvbm1tTE9yVEZiVzdVRWpEVU85Ly9qTEd1SXM3?=
 =?utf-8?B?d3hLWjQ2SXlrQnMrZk5pSmNudnQ4c0swVndJN0JwSHErMk5SdGx2Q0wzVThG?=
 =?utf-8?B?anQvMFJaRktXd0NLdEpwOFVTYmtpRWRpaGlQeCtleFAzcnNuRVpSVnVDYi9L?=
 =?utf-8?B?QUFvdUl6ZW5sK3dFbmRJRHlWazg3dVZ2aWFYWjdzdVFOYjRmU3BtZ2tTRGFB?=
 =?utf-8?B?MngreHhEQXY2cFJ1NitmZlBSdS8zSHNTOEhQUlBNeW1aRm5SODJkZ3JJamxF?=
 =?utf-8?B?OUhudi9IUTRnUE1ndzZHK2o2VW5HRWRtUVlNRnVIQTRIZnYxKzhXVHl5SVpN?=
 =?utf-8?B?a2FCd21WSDdaalZjbUhFYWdCbFVHYUNReUdvUlNXZnpmOHp2YnFoRkNyMzZL?=
 =?utf-8?B?ZE93WkZWTHhuV3NuU3FLYWFmMGdJdzlwMXp6bmJacmdsWUxrWWdRYS9HUENH?=
 =?utf-8?B?Z1JhRjhmTEVvV2dnRUFqRWlwamg5Q0VsUGxvUFYrZ1p0WHUwaS9mbmVXOTZH?=
 =?utf-8?B?b3BNYXpYckVLVHZsTUpRdHZ1aVlaMjdsMk9ZakU2L2hsdG8vRzYzZEw3eWY0?=
 =?utf-8?B?Y0xEMXhab0ZBenplaW4rWW5TQzhmOXFZdVhvTlIreHBhMGl1U05qSzFFemU3?=
 =?utf-8?B?QlJFTHJrazZ2Z3VzUWNpd0ZxTzVNUTk4b0Z3Q1I0elBEblVBZTRzcUtQUkR3?=
 =?utf-8?B?TEgvbzlxTTRWTFN0MHd1NkpSWmg2UzFqTld4NFI5WW5EajgvT0ZFUkdZcG9H?=
 =?utf-8?B?ZG1hRWRkdlhxOUFrSURQclI0emFKVXpZZllIWWtoZnhkaXNSTC9GRUo3eGd0?=
 =?utf-8?B?d3pUZ1M5SVYzSSs1cTBIWCtVempvOTUySmJMdkpldGErN3FpREoxbW9oUzE4?=
 =?utf-8?B?RE5IcTdXMUp6aTFkck53RGVWYnVpbUxzTllnN3VQNUFZbExHQWoyaTN3K0Vm?=
 =?utf-8?Q?h/ZDmNW2KG1R8mCqof?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be68fc29-4b39-4957-42c1-08df55d3ded8
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:07:37.6362 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SH0PE8uC/6KLz334Dv11nJNBPtjK6obNMSkHSAiRmXURtRnfAFwoH7rE+fAlKh7b
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8435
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
> Extend amdgpu_ttm_tt_get_userptr() to also return userptr creation flags
> so those can be queried from a subsequent patch.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Suggested-by: Christian König <christian.koenig@amd.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c  | 6 ++++--
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h  | 2 +-
>  drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 4 +++-
>  3 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index dadb3b35100f..bedd6596dce4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -1328,10 +1328,11 @@ static void amdgpu_ttm_tt_unpopulate(struct ttm_device *bdev,
>   * task
>   *
>   * @tbo: The ttm_buffer_object that contains the userptr
> - * @user_addr:  The returned value
> + * @user_addr: Returned userptr address
> + * @user_flags: Returned userptr flags
>   */
>  int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
> -			      uint64_t *user_addr)
> +			      uint64_t *user_addr, uint32_t *user_flags)
>  {
>  	struct amdgpu_ttm_tt *gtt;
>  
> @@ -1340,6 +1341,7 @@ int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
>  
>  	gtt = (void *)tbo->ttm;
>  	*user_addr = gtt->userptr;
> +	*user_flags = gtt->userflags;
>  	return 0;
>  }
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> index 9e5addc9ca99..7ef5825c1a0f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> @@ -251,7 +251,7 @@ static inline u64 amdgpu_gtt_node_to_byte_offset(const struct drm_mm_node *gtt_n
>  
>  void amdgpu_ttm_tt_set_user_pages(struct ttm_tt *ttm, struct amdgpu_hmm_range *range);
>  int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
> -			      uint64_t *user_addr);
> +			      uint64_t *user_addr, uint32_t *user_flags);
>  int amdgpu_ttm_tt_set_userptr(struct ttm_buffer_object *bo,
>  			      uint64_t addr, uint32_t flags);
>  bool amdgpu_ttm_tt_has_userptr(struct ttm_tt *ttm);
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> index 0548834cebab..6adbd6c5c19c 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -2126,6 +2126,7 @@ static int criu_checkpoint_bos(struct kfd_process *p,
>  			struct kfd_criu_bo_bucket *bo_bucket;
>  			struct kfd_criu_bo_priv_data *bo_priv;
>  			int i, dev_idx = 0;
> +			u32 user_flags;
>  
>  			kgd_mem = (struct kgd_mem *)mem;
>  			dumper_bo = kgd_mem->bo;
> @@ -2148,7 +2149,8 @@ static int criu_checkpoint_bos(struct kfd_process *p,
>  
>  			if (bo_bucket->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_USERPTR) {
>  				ret = amdgpu_ttm_tt_get_userptr(&dumper_bo->tbo,
> -								&bo_priv->user_addr);
> +								&bo_priv->user_addr,
> +								&user_flags);
>  				if (ret) {
>  					pr_err("Failed to obtain user address for user-pointer bo\n");
>  					goto exit;

