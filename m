Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F7E606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 22:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=l9aqm18T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FF7F10EC54;
	Mon, 14 Dec 2026 22:14:42 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010000.outbound.protection.outlook.com [52.101.85.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB52110EC54
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 22:14:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d6yetLIdhBlnUWBOb+M8uju8EnmJyJ2T4esZjUm53vSsK4kFf6fLrgjgVV49q01XoIQrpbHvHd62dnUWjwfG12JbUwqtD0F/+1AT/Q+W+0C//IwbWt3jBhrQpIC+0BG44zxfP752Ji7URaGbnweGPtOLD58DS1DEyx/s2D6sCRfmhd8bwrq0lYFLvvaWn234R/7GImWJc1okvebdqn3LiayVGDpP3rSkxf4J8hq4heYUq91yGb/iMds9Y4G6/l082bUf0GO/Pb/OQZ0S3tlVXPCA5htx29RKE6zk35qAB6wyrWUMRnAw9Wph2lLUcme8pYkYtTUmALrFJgajwpGooA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K0VnErkdl+1EmEqQdqW1kbYj/w/KwMeccF3zoaIGlbg=;
 b=bG67q32JPh675vgwMisr8AgnFSL2CnL7eSWN9R2J0PFmPyIbanuGK0xCIG/GJWxnTHtFoGBA19/Kb+MtApkQNIbEOczFj+2hj+hryOr43CPoXcJU+WIzJ+ZJekcYIMbucydv38e0zNPYiPGTfXfhQswl0EYSrqyzEYsFlKL12+3MI5P8LaDwvestjG5IQjLYBDg05mXSx6CPjgoHeG5xOVFU6i/Q4He158qHkecSWiUfL1kNp6GsFIOEqE6EUEsR2FJdqyrPuqUf8e+qQIuZDC1q/QH2b5ahFompJYUKy+/R7M8B/y/LAVmAhVRpMiqIqvv2yKg0+r0+NEFsxkjlhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K0VnErkdl+1EmEqQdqW1kbYj/w/KwMeccF3zoaIGlbg=;
 b=l9aqm18Tua9wNAT35QUWnetm6+H9yPtPl9Jn6LC0lTxokM+Bcg8BNOJUL1l7SwyFaNJzzsGgTUxJi5F7czrYdn+jpkUANPox3jo7JUreBsJdvGLJlNwnBCMjVeIFTHcpy0kyIhJaWrtNpFjr+7M/IWEAhAHarlbab1W6Vhnad4Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15) by DS6PR12MB317717.namprd12.prod.outlook.com
 (2603:10b6:8:414::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 22:14:33 +0000
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4]) by PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 22:14:33 +0000
Message-ID: <2643ac26-f821-43a4-b722-d15c3b80316d@amd.com>
Date: Mon, 14 Dec 2026 17:14:30 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: add SDMA activity counter for GC 12.1
To: Alex Sierra <alex.sierra@amd.com>, amd-gfx@lists.freedesktop.org,
 Harish.Kasiviswanathan@amd.com
Cc: Felix.Kuehling@amd.com, Lijo.Lazar@amd.com
References: <20261214202348.765503-1-alex.sierra@amd.com>
Content-Language: en-CA
From: Mukul Joshi <mukul.joshi@amd.com>
In-Reply-To: <20261214202348.765503-1-alex.sierra@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT1PR01CA0083.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2d::22) To PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PHXPR12MB999256:EE_|DS6PR12MB317717:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f7759a6-e4e5-4f01-e30d-08df5a2fa1d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: byWDrry7iv3XH9EuAoIbJlKb3zKMxB2fP+D/a9yC729dRWKqE5Fx3QqOoR4jyODXaKWBfkypMP9xxHZhgXlZYW8dU7zatoxiVrIndlYLXhvrdkt5yWGPaCyvwe+5Mjza3rsOo0K06tWELfHw8pahwNsMkJhezekyqXGUBfLoxrtzv9yUaCsIy2cQT4duUtumkjF8qpMRO3NLn3ycWh6cMM6prGe95UMm2Qs038cm/cl8qVjku5I5/OewyXExq48geefDmXnmLi1u9zQjzvDetHLclalr5HJBckMDLwyMoXW/94OFNeXlajJsKS+2ZFjp0USNaIUsOgAr9vl4hNPllbsxq3FJJ/Ui3LJH0n/36/o0+zrbBx4gaTWtdMm2tgl14wf8wqOZ7/ZiTWcP8W3Xe7mW89tM1eO2iPj6LI7/8102IFYI3M1pAIj8ISqc6uqO7UB7aNUdOlSQFdT+w4c/467C6MqW5snMi8H73kbcFMKtDUipwsRzRL4rqKkTjWPEi0BE6AOWKUz7vT+b3KIKmmgGtpJXQ0Zhogx6dteHy+0ENaaToMzvLeS8nsmP8cK6y/V/NEahVaX2Vu9s5ffdVp+wKUx+vGh10hDFKd1LmooIJyljknkxkR1UKSC4l90SC4W85xTuRy1f3oHQpY5eM9kTGjR+9T3Kgf39OGr7L+o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PHXPR12MB999256.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NTNmUHJwcGNGbkdHeXoyM2VMWHJlaFExejRvNE9DZ0E1KzFDTFdZOUNpS0dX?=
 =?utf-8?B?OGpRSXVFaVY1RVV0L1YyNlhaSER0KzdOZlpSZDlDM21pWVFnZ1RIVUhjOXZI?=
 =?utf-8?B?MHhqMENDSVh4V1NtekNqaEpjN0JNTldwalZxa3AzUlJqTmtISGhKb0FtMWUr?=
 =?utf-8?B?ZWcwek9HdlVMaVNHa0s1Ny9saEVlRzd3VHhLMTFiMFIwUDQ4eE9VZWo1VVFs?=
 =?utf-8?B?bDhGeDlaMmV0a1pKekZUYUxtblFIMTZ1dmxESEJ4WkZIU2dTdEhYbGNnT2hs?=
 =?utf-8?B?V3pTRkNOaVJHVGpZUkpkdEJHSm5UN0hMS0IvUEplRGp2Y2p2UVRIRS9xT2pT?=
 =?utf-8?B?bTIrakR0M3dXYjZPOXBzMm5kRHloc3o1L1VaaWE1bWgzUDcvTjJYR3ZpUFlN?=
 =?utf-8?B?QzI5Y3FvK0FYSU9sNG5NanAzUHJyMk83dHJpeVlqMkdkREs2L1RUeVB4L1ZX?=
 =?utf-8?B?amVOSmRRTVJ6MXU3T2c0c2h5NTViazFXVGhDWnZNUzRsYXJRcjRVa2xZdWpl?=
 =?utf-8?B?WGVhdHRCZDR4Rm0zZ0ZhNTZpenh6NFBCbW4xMjl3ZVUzWVJWU2ptTm00R3JX?=
 =?utf-8?B?eXJ3K20zakZHNmtXUlk5d3I0S0FyYmZVYUJQYjRZZWZSSzUvRHRySjhJREJx?=
 =?utf-8?B?RDF3N3ZueTZoeU5zQmYrU0xCQWZEV0E4TURNQ1Z0eWFDLzdCQnFMZGd6a3R2?=
 =?utf-8?B?YVNoTWNoeEU1ZGg3VExaQzZoMi9KQlJiTStNYjRDLzZWaW8wVUd0VWVCeDVC?=
 =?utf-8?B?TWUyOE1wME83aWplOHpGZmlzOTBkeXU0Z3llajdBbUFkd1dhM0k5RWNCWHBE?=
 =?utf-8?B?TW4vakdHa0hjSm5WQ0sxZHVwZ3R6OHpJb3VwK3NzRHpuVjR2WUpoQjZEMWxx?=
 =?utf-8?B?NytYZTNxOGdNN1NiNDlmWldSWWFPWDIxQnAzQVRZYXQrTTYvTm43djcydkxx?=
 =?utf-8?B?dEJhdFBYOHRVZ0U5REtld1d5Z2NBNUZIWUJFZXdQVWZZTEpaMjdUSU1RV1VM?=
 =?utf-8?B?WDlyS3FLS3JmaDFwajBUZEJ4Si9Tb1ByVHdhUmcwRkFhYzI2MVlIUFNlNTB6?=
 =?utf-8?B?aEQ2WE5BbGZRdUJwVXgyL21qaUplWTZlZzh0ekJZcTZDL2hSL2E1Nm5CTElD?=
 =?utf-8?B?VU51VXpVd0pReGhhajg1UEM0QzEwM21RKzQrWEl4djVwNzhUU0ZMTDc0M2pD?=
 =?utf-8?B?L2lKcXJSSlFmL1hTbkxOa0tJZ1E3dDUzbXNZdEkzNklJYWxxbWtzTVFZTVNE?=
 =?utf-8?B?Y3VDTWx1QUtrUTM4SkNvZ0xuaXp3SzE0OGRRUzdMZjlDbXYzcGp4Sm5DL0JO?=
 =?utf-8?B?L1NaVWsyRG1Lb0VRWERWb0QvV1FSYW1pSC85ZVd5eDZ1Z0Y4eEpoRFhPcWhv?=
 =?utf-8?B?aWxxYVgzczNBV2RRWTIvUUE4Z1A0TXRYTmxvZ3pib3JDMnoxUm5MYnhvR0hI?=
 =?utf-8?B?TzFGRmp5V0cwZDBNVFBCTzFwVFoveHBrSXlnTDhGSEUzRnhDOExZNVhlK0FZ?=
 =?utf-8?B?cU9wTTRTNkhocSs3aEJ0M2hYNk9YMndhbTdDL2lNeTg2dEFydG5sYmJHeW1v?=
 =?utf-8?B?UUlNM1grWlgwYnlYclZKZWpQZHZtL000aFRXT0xhOVBvaTRIbW9ka0ZxVytl?=
 =?utf-8?B?SGNxd2wrblFGdVpkTzBlTEV6Qzhmd2l6c0QyUVk4RElFMEE1VldPZ3FSamFK?=
 =?utf-8?B?S1ZUUWpZK1R0NXFUSnBoYnZGYWFka205aDVJQTlWOUpZK3UzSFdOdmc0aFAv?=
 =?utf-8?B?WXc0dWxSYWhyd1NjTFplYkIxMXM2VDB1aHQxaTd6TlVwdlI5ME00cW5NajRX?=
 =?utf-8?B?Qk1Cemh2U0lEZ0VlQ1ByVHlYR29XTzRtdUltRXR5MmdudTloc0ZDRGtGalJI?=
 =?utf-8?B?aVlWRzVhZ3JsckVrNDNaVlR5ZUQ5U1pRZ2tCSXFiZzdmYnk0cXRJNEduSHA2?=
 =?utf-8?B?dzlsOXFhejU5MXVkVENlKzFTVkluMHRBRjdJcDRzMUtzU01qUHM2WkJsQVky?=
 =?utf-8?B?M3NQZkJKT0lQbGJESE1NdllCcGdaa2tkSXVUbmw3ckdLUGloeEcrc1lZTUUx?=
 =?utf-8?B?dStqc25ydnQrek9GRS9OSGJ0U3NUaTQ3T2pJbEo5cTVob3RoU3JqTUJ0VERm?=
 =?utf-8?B?VTZCWnY1NDFRdTEzdStTMk0wcVJrSEgzZlFqbjRFZVhLMkpUUlAwT2c2d015?=
 =?utf-8?B?TEZzUVpJRTFuOUdtWmxPUXpSQVlhMGtJMW01R2cxWFlVV0JiamZRbHpiL2RC?=
 =?utf-8?B?SU5xM2gzN1FUR1RKZlVBZ3hRZHpRRWRsOVpFZnZvKzVVdENRWE5XOFd5TllM?=
 =?utf-8?B?cHYxKy9RK1JlSnN1ZDE5bXozalVLRkJQay9oSEdLNEl2dlNHNWVwZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f7759a6-e4e5-4f01-e30d-08df5a2fa1d4
X-MS-Exchange-CrossTenant-AuthSource: PHXPR12MB999256.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:14:33.5932 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o6i/I6MVe4MceDZmPcVtJVXdvfAyFOfPdfJaX/hJlCySfa3LQxso0g6UXuLLhwrcoTvuVIKtxii90FtOoKiKGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB317717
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


On 12/14/2026 3:23 PM, Alex Sierra wrote:
> KFD reports per-process SDMA usage in
> /sys/class/kfd/kfd/proc/<pid>/sdma_<gpuid>. Without a kfd2kgd
> hqd_sdma_get_counter callback, KFD falls back to reading the counter
> from the queue's user-space RPTR + 8, which SDMA v7.1 firmware does not
> populate, so the value always reads 0 on GC 12.1 and amd-smi reports
> SDMA_USAGE as 0.
>
> Implement hqd_sdma_get_counter for GC 12.1. Locate the HQD slot holding
> the MQD by matching RB_BASE and DOORBELL_OFFSET of enabled queues, and
> read SDMA_QUEUEn_UTILIZATION_LO/HI. If the queue is not resident, use
> the utilization value saved in the MQD.
>
> Signed-off-by: Alex Sierra <alex.sierra@amd.com>

Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>

> ---
>  .../drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c  | 51 +++++++++++++++++++
>  1 file changed, 51 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
> index 4a56b949195b..9f3a6898ac52 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
> @@ -27,6 +27,7 @@
>  #include "gc/gc_12_1_0_sh_mask.h"
>  #include "soc_v1_0.h"
>  #include "navi10_enum.h"
> +#include "v12_structs.h"
>  #include <uapi/linux/kfd_ioctl.h>
>  
>  static void lock_srbm(struct amdgpu_device *adev, uint32_t mec, uint32_t pipe,
> @@ -379,6 +380,55 @@ static uint32_t kgd_gfx_v12_1_hqd_sdma_get_doorbell(struct amdgpu_device *adev,
>  	return 0;
>  }
>  
> +static int kgd_gfx_v12_1_hqd_sdma_get_counter(struct amdgpu_device *adev,
> +					void *mqd, uint32_t num_sdma_queues_per_eng,
> +					uint64_t *val)
> +{
> +	struct v12_1_sdma_mqd *m = (struct v12_1_sdma_mqd *)mqd;
> +	uint32_t sdma_rlc_reg_offset;
> +	uint32_t engine_id, queue_id;
> +
> +	if (!m)
> +		return -EINVAL;
> +
> +	/* The HQD slot is picked by the scheduler, not by KFD, so search
> +	 * for it. RB_BASE is a per-process VA; also match the doorbell.
> +	 * Read the live counter as soon as the queue is found mapped, to
> +	 * keep the gap between the match and the read as small as possible.
> +	 */
> +	for (engine_id = 0; engine_id < adev->sdma.num_instances; engine_id++) {
> +		for (queue_id = 0; queue_id < num_sdma_queues_per_eng; queue_id++) {
> +			sdma_rlc_reg_offset = get_sdma_rlc_reg_offset(adev,
> +						engine_id, queue_id);
> +
> +			if (m->sdmax_queuen_rb_base !=
> +				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_BASE) ||
> +			    m->sdmax_queuen_rb_base_hi !=
> +				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_BASE_HI) ||
> +			    m->sdmax_queuen_doorbell_offset !=
> +				RREG32(sdma_rlc_reg_offset +
> +				       regSDMA0_SDMA_QUEUE0_DOORBELL_OFFSET) ||
> +			    !(RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_CNTL) &
> +			      SDMA0_SDMA_QUEUE0_RB_CNTL__RB_ENABLE_MASK))
> +				continue;
> +
> +			*val = (uint64_t)RREG32(sdma_rlc_reg_offset +
> +					regSDMA0_SDMA_QUEUE0_UTILIZATION_HI) << 32 |
> +				RREG32(sdma_rlc_reg_offset +
> +					regSDMA0_SDMA_QUEUE0_UTILIZATION_LO);
> +			return 0;
> +		}
> +	}
> +
> +	/* The queue is not resident on an HQD (or no longer matches), so use
> +	 * the value saved to the MQD on unmap.
> +	 */
> +	*val = (uint64_t)m->sdmax_queuen_utilization_hi << 32 |
> +		m->sdmax_queuen_utilization_lo;
> +
> +	return 0;
> +}
> +
>  static uint32_t kgd_gfx_v12_1_get_hosttrap_status(struct amdgpu_device *adev,
>  		uint32_t inst)
>  {
> @@ -665,6 +715,7 @@ const struct kfd2kgd_calls gfx_v12_1_kfd2kgd = {
>  	.set_address_watch = kgd_gfx_v12_1_set_address_watch,
>  	.clear_address_watch = kgd_gfx_v12_1_clear_address_watch,
>  	.hqd_sdma_get_doorbell = kgd_gfx_v12_1_hqd_sdma_get_doorbell,
> +	.hqd_sdma_get_counter = kgd_gfx_v12_1_hqd_sdma_get_counter,
>  	.trigger_pc_sample_trap = kgd_v12_1_trigger_pc_sample_trap,
>  	.setup_stoch_sampling = kgd_v12_setup_stoch_sampling,
>  	.get_cu_occupancy = kgd_gfx_v12_1_get_cu_occupancy,
