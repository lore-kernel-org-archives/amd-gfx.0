Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A975E606A332
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 12:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z9uDsIms
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47CF410E093;
	Mon, 21 Dec 2026 12:24:43 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010012.outbound.protection.outlook.com [52.101.56.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8417310E093
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 12:24:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mA8wsbVhpOr1twx5tIJ6x1MXRBRVw+Syekz7u7AXu9EDyc/O3GZ3dE7ZIO2Y0VsfaaxBHzMVFHEEjV1vW4/0Q92ZfQXgIwtpFGs8+oLV2p65BB+TUZ83jyD8ommEzE3PIj3Xk6mcZAkYDMeVSRhLaCUMi22H3cYeplMSfyKZicbHTJ4egCXHrmsqCc0+rWAIrBjGyVhLg0L0J6yd2BrBbA7d+wCfDjP86czdHh8yBtdhYXSv3yXGyLg5Uapov58duHkMCrZnnPMojxsCB7K+uWf2azNiXX8/daCdqaMF0SSOpITEBst6ylbtuSA2WLl5WhH7TffGJKBdUKMzDCAD4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gJPK5zwaVOnuVJI4TuOVCk43sP1G3jLzK2lwE2Fjfwg=;
 b=izvTrjicl+1Agr7MPWKQbun0Kw7rqG92+eiCklOJB1wAiTsJlHYVpYyBdSmuKTh4NY5IR4GkJl5R7tLuWVQxIDjUXvpPrk7TfvN5DhvwY+LbJrjN6IM5ebR3JY4k2qxYV5F9oWeeKN4P7sAGnZDnTiBiJA0F58fi7RimpgfPF19s7cieHpBFCSKSut/Nf6UQ466wTzbtY3RJltVNUi90U2xY6f3SJrHSqbfEM65d7jETG35q2oKkrwzRH3xfytCSOrR408MPeyF+VlbtaepfjBTiQt/yi1W+t//c208VaAk4y9aDUFYS8kGMm7XTHIyYf1BYKoP0mNVVGqYzWqFTnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gJPK5zwaVOnuVJI4TuOVCk43sP1G3jLzK2lwE2Fjfwg=;
 b=Z9uDsImsr1bn4ktCGaLGHa2f99ZGSKoKcNyAUVBHFcHyElv+tF4AGRhsYsGQdv5TvVpV+tRH0vsaSzFcBxUUQ1ZbvPPfDkNS7UifOhesqlRTlpTPPY38cP13Aq7lM4psEJQQE/dhwnDH3OdstNzm807jwip5+IO/kw+24Uef/mQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH0PR12MB8530.namprd12.prod.outlook.com (2603:10b6:610:188::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:24:34 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:24:34 +0000
Message-ID: <728cfaf4-e93c-4d3a-9446-2d1694478d25@amd.com>
Date: Mon, 21 Dec 2026 13:24:30 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] drm/amdgpu: re-run the jobs of collateral rings in a
 multi-ring reset
To: Craig Andrews <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
 <20261221060209.195066-3-candrews@integralblue.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261221060209.195066-3-candrews@integralblue.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0422.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH0PR12MB8530:EE_
X-MS-Office365-Filtering-Correlation-Id: f082b3cd-7add-49b9-5f8c-08df5f5d5edd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261022105027099003|261009223327099003|261009221227099003|261009223027099003|261009221727099003|261009220027099003|261102123227099003|261021123027099003|261026140227099003|261022075727099003|261028144727099003|261021121427099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: OJYN8y7CKp42boDXviBEPh1uVFu1t9dtGbKzkhW6z/6EcGYks2fO879z9qjF1/+4NSuFd702CcmO9CQXsWhxCbihB5r9s/DAXXa5EZCcaVHZYsghPgxFkWXYIZ3XknmR1+4cEs40Lk4L9CkigIFmaIlZjnGUEg6Eyip3tUAdV1sROKtDMuHgtgkZvucCGIs2jOrDx/UJwLoh/Aice763/xDGqdN1ZRF0ebQBltco4TWGqDQQtdby6M3/omHs5vpxCJjkytS2RAmlj3uqJVq4I3incI+0eXf3pokDHkj3pr7fV9RPquPdXdyrZGNGdVd0DUNbU9JP4VTqICJqdTrjhVgKF5Qb/ysl67YUVvHLEl1nGpyMQitnpcof4abT4vlyFihJX9R3KRfUuT1A5vv2WEyPJKHVUFnq7VmFCP6OP7cdnFgy+DMDrm/n7coJcNvuya9Z3ISO+YctMnWJfj1MavI59S27bIy0xRJh50sEd4BzJ11ipYg41ViI2YcMG66nczQKBZYSRDhFeRuuSCvZR1vn1PT8MMezqUTbCH66k+fWfW/srbmjX6Kg9syCLruEzrjQiN648y4W4AwopAQDRLiLE+UQgdfula5UstHNiASZVJy78yiJLXtDynovN6YRUaVsdiqxJmS2UqFfGYb7tEPh1QCMJK3XeFKKGFkdxuA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223327099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021121427099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b3g5MDNDemJMMFJjWnd3MlV5NEs3VTdYMzBWWTJ4OWhVSmZWK3V1dFJkbS8y?=
 =?utf-8?B?Z0RveDJNYWoyblQ0a3VxWFBMWFY2bDZBdVNUZ1NvQ2RoMDNnbm9DNjU1ZURO?=
 =?utf-8?B?allJVWozYlRCQ21GV0ZuSUNhUkxqZGg1UzEzbGJGY0NQeEJwUit0NFpmVVRp?=
 =?utf-8?B?TzhHTVZvY2prZ0k3ZmlIenZwN2tOSFJzKzhuT3VDYld2d25yTDNlS0tuQm43?=
 =?utf-8?B?Sk5KZ1BpS2FsbnorRncxbDlPN2ZUTzIzam04RlREcEExeS9uNjB1dXRWeFhn?=
 =?utf-8?B?LzNBejEwa1lXZDc2V1dLVVhubFJtQUNZN2wveWJ4QVNad1BqcmpOYUYxdW9l?=
 =?utf-8?B?cW53ZWxoSk9qOWxRZnVhU0Z5aVpyNjlmRFF1bXBHbWU0YndaZWNpaW1iRWlZ?=
 =?utf-8?B?aTAvYUI1U1lZUG9TSnJQcVVRQVlWL2xtMDZUbHFscnhVWCtKOE1MWlNFeFZE?=
 =?utf-8?B?SFB6dnRlc1NGQm9ZR1VGcEFYVkc4QW9NY0JtMmpCb0RVaDllY3ZFMmxnZFdW?=
 =?utf-8?B?N1E5dExFWkJhZXVpOWd6UFFhb1g1K1ordm4wYUk0bUVYM05lR0lCNzlMK2hs?=
 =?utf-8?B?NTU1UWorL3o4ZU43dnpTOFBlSUMwVE1yMncrbGcwWjg1WUIvRi9ZbkhkczN0?=
 =?utf-8?B?T3ExVmpXZFZPWllTMUppdDh4eUc3Y3Z4cStMYWhWZ1owaGMxMTVUNzljclJG?=
 =?utf-8?B?a0dFbGQxUTJhTDJ4VGRKb2RTYkNsVFVocU41UjhPQzVXakhPQThCVjUxSExv?=
 =?utf-8?B?Q240cERiUHZvK21RM0paOE55NVlDNWRTb1RKWVB1Z0lCVHNMM2VKaWdvNXRq?=
 =?utf-8?B?UHEyYmZEdFFmQnowRjVRQysyTlBXdTk1Z0ZUd1hrUWxIdDJCVzkwTmtqcldW?=
 =?utf-8?B?REdYZG5sSEhXd2w2MVQ0Ujd5YUthTWJWbWI4TkcxdTIwdmtPajIvd25hTTNT?=
 =?utf-8?B?VUVpcnNpTGRLOXRFems5K1RuM1ZvamxUam4zY0dXMEcvSlhUbjUvVHJyUGk1?=
 =?utf-8?B?VCtxNUlVRGRobDdDdy9CU1Brc3FUbTVqVGVxTjhwSktOekdkOHhzUWZRcVoy?=
 =?utf-8?B?ZDc1YnJiV29PZVczNkhBQ2xubzRaeGNJTm91WFJMdVdmL0kxVXlSbWNOcTJm?=
 =?utf-8?B?T2tOaWlGa2ZTRlZrLzhJQ1E0UHJqR09RT2Y3cktWTjhUcEdNNE5hZ3pZYnF2?=
 =?utf-8?B?aWNCWVdNUlY4K1E3MUxndlJ6emF4eEtMSTdNK2N3R1lVZ0pxQU1yWHRBMlBk?=
 =?utf-8?B?ZUowcGlpejdOczAxRFhVNUVKVjRHSmhWdVhKUzVzd29WUGNBVmhMS2V5RXZF?=
 =?utf-8?B?ZFBnbXdreXdBRWF0NFZoWHp6K0tUSXgxRzZDUVJrK2Q1bEM1K0hDaWdyL3k3?=
 =?utf-8?B?SUorc213dU1wdEl0MW5lR3VZNHUyZ004bnZkY2hCcTRCMWRvVDdzVnRnWHRa?=
 =?utf-8?B?Z1MzbUxnYmZ1R1h3NkRIeWtsbHBHVENMSmlDaHFoUmFOZ24xM3RMMmlJUW00?=
 =?utf-8?B?aXZGbTU1SS9veG5rcElhQWVHMm0xaXVZOHNncnRBbnR4Tmo1bU9FR0ZpeDdz?=
 =?utf-8?B?QUtCRlpvNHUyQnNsK24zVE9ERnZtekJtQjIzbENNN3NuTzZtWXF5ZXVEZU1t?=
 =?utf-8?B?NWVxNjExN2t4empjb3duWDFXb1JYd0JzbmlEaUJxN1dvK3VEVnlEOG1IUmxl?=
 =?utf-8?B?YUtLWUR4NkJlRHhhMHAwdjhtdG5nb1laSHR1WG5lNUJibHlRd3VxYzF1L0t6?=
 =?utf-8?B?WE5wOHVUT2RwbGJjT3gzNVdNdGh5VFhUSWdJb1VDaUhvQ243YjNQbG1tR1VY?=
 =?utf-8?B?MDBMeko2OUpwU0ZOcmVRekVxZUNWaE0xbjllcVNjYWkxMHMyaFR1eG9oT3Fh?=
 =?utf-8?B?UHE1SG5xQ25XNnp3QkdIUE9wTWE0N0wvZmFxTFV6UEpMc3FzT1BTckVGUVR4?=
 =?utf-8?B?WUI1M2VoUEV6UXV5SEhlbnQ2UVROdXlleU9saE9WMis0VlUvSEdZcVN1dUx5?=
 =?utf-8?B?MktYQnBuUWdXQ3lvajhBSUhyRVNzeVQvMXNub21GalRFckhYQzU3UTU0Z1V4?=
 =?utf-8?B?eXY0bGhRSHJpWktTbTVmYlpMVFN5eGpZSmQ4d21yOWRMbXZzZ1BnQTdvYThV?=
 =?utf-8?B?NFErdmtMWGplZU1VYXFKK2w2SFAxNjMyT0p0U3FDQnpFcnhkSUFwZlI3MkJX?=
 =?utf-8?B?U1hMdEc0bkdINHBDY2dwYVhFeWhoYmE4WXlRWWZSY0hNYmZFcWRDSEZaSXZQ?=
 =?utf-8?B?MzZHZXZpbk9rS1NqYTNKYzJ0SVdSYkFrRlExeFZ0SU5VRTUrRDExbnZRc3ZC?=
 =?utf-8?Q?Wu9FBXTA8s4kxGouuQ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f082b3cd-7add-49b9-5f8c-08df5f5d5edd
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:24:33.9946 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7x2aHOD4zk/OBigOCeAP/yuOp0PSnmhzn4x4+O5BrvQTGwh8THMsdIPboNKSS0j0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8530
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 07:02, Craig Andrews wrote:
> amdgpu_multi_ring_reset_helper_begin() treats the first unsignaled job
> of every affected ring as guilty, not only the job that timed out.

Yeah and that is completely intentional because that is a must have from the HW design.

So absolutely clear NAK to any of such hacks of running collateral jobs, this is a pretty big NO-GO.

Regards,
Christian.

> After
> the reset, that job gets -ETIME, the other jobs of its context get
> -ECANCELED and their IBs are skipped. The next submission of each of
> those contexts fails, and userspace sees a lost context.
> 
> On gfx8 the IP block soft reset covers the gfx ring and all compute
> rings. When one process runs a compute dispatch longer than
> lockup_timeout, every other process that has work on any GFX or compute
> ring at that moment loses its context. Reproduced on an RX 580 with a
> VA-API transcode (radeonsi uses a compute ring for it) and a long Vulkan
> compute dispatch from another process: the transcode is killed with
> 
>   amdgpu: The CS has cancelled because the context is lost. This context is innocent.
> 
> The helpers already support a collateral ring: with a NULL guilty fence,
> amdgpu_ring_backup_unprocessed_commands() backs up all unsignaled jobs
> and amdgpu_ring_set_fence_errors_and_reemit() re-emits them without an
> error. Use that for every ring except the one that timed out. This
> matches a full GPU reset, which resubmits the innocent jobs. A job that
> was running is restarted from its beginning; if it was the real cause of
> the hang, it times out again and is then the guilty job.
> 
> Because the job that was running on a collateral ring now runs again
> instead of being skipped, its ring's timeout must start over too.
> Before, the skipped job signaled at once and the scheduler re-armed the
> timeout for the next job. Now the re-emitted job would be judged by the
> time it spent before the reset, and its timeout could fire right after
> it. Give the other rings a full timeout when their scheduler is started
> again; the scheduler re-arms the timeout of the guilty ring itself.
> 
> Signed-off-by: Craig Andrews <candrews@integralblue.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 23 ++++++++++++++++-------
>  1 file changed, 16 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> index e5ecf0c0d538..538c6a7f4159 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -1023,14 +1023,13 @@ void amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
>  			continue;
>  
>  		/*
> -		 * Find guilty fences, ie. the fences that didn't signal
> -		 * on each ring. At this point there is no way to know
> -		 * which one is really responsible for the hang, and no
> -		 * way to save any of them, so we treat all of them as guilty.
> +		 * Only the job that timed out is guilty. The other rings
> +		 * are collateral: their unfinished jobs are backed up and
> +		 * re-emitted from the start, like a full GPU reset
> +		 * resubmits innocent jobs. If one of them was the real
> +		 * cause, it hangs again and is caught by its own timeout.
>  		 */
> -		ring_guilty_fence =
> -			ring == guilty_ring ? guilty_fence :
> -			amdgpu_ring_find_guilty_fence(ring);
> +		ring_guilty_fence = ring == guilty_ring ? guilty_fence : NULL;
>  
>  		/*
>  		 * Backup current contents of the ring.
> @@ -1109,6 +1108,16 @@ int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
>  			continue;
>  
>  		drm_sched_wqueue_start(&ring->sched);
> +
> +		/*
> +		 * The jobs of the other rings were re-emitted and start over,
> +		 * so give them a full timeout. Otherwise a job that was running
> +		 * before the reset is judged by the time it already spent, and
> +		 * its timeout can fire right after this reset. The scheduler
> +		 * re-arms the timeout of the guilty ring itself.
> +		 */
> +		if (ring != guilty_ring)
> +			drm_sched_resume_timeout(&ring->sched, ring->sched.timeout);
>  	}
>  
>  	return 0;

