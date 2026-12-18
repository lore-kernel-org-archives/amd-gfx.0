Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EBA606A33B
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 11:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RA5/4Vjn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B36310E41A;
	Fri, 18 Dec 2026 11:27:31 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013007.outbound.protection.outlook.com
 [40.93.196.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7B571135D3
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 11:27:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jdoMmZBIIcdydRXx6hTpJJ3OgsKUIe4g4IxFKCzfQAb+Yf2sDk2f//U17aQHzCnFtb3skndzaa8ZcmGSNHmUkYRktk7Fy9tAIH+y26jwuII5D53/rtJ2VKADmmUwJuaygi5LgkFBIykbXB8ef8L++aPPnjttERRyoaZpv/3Ozqrh7webC6BlWKZsUjHRRwkbFICkMIe6bc1iUiRTmq9ePqFQ4Bq+Bp4+pU3ZfMiItEZSgmCsWi2TFb6WBKX9JJXpFrqWn99mmqfc6wzrxWbOFTakcwf6Z9wTJZI/ZzOY9ByciamN8NGy9twoPfAPPKo/gY9VBFsc+ouuI2cYVfv4bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gAM+YYMYUBLK+3D6kaumoBq99X3z0R/NOWsiUyotHHg=;
 b=og1JCQR5/aICeSZkTlINGlTg4fV+q6Leh5wtIn7GIiqLj4mlFnWaNADde5WerYrDmcp/n0CD/Ocv2wsIz9DQ+7TAB3VOBLNwyGFuUW6dAy+zSfrmp4dBOznn18KLPwmbipjqyJ6taHAnNsDYD43p8sFDrNN/eJ81KU5Gan57qZhGCuOjBk5h9BegqVZe0KwyFy3LsFoR3CZCo43MIgZf6ks0a3yc+Vou/V1piDM51xQHT83Kb0uwKqPTGSU1uL9F8ki8OrOq0UIVqH+Ig3DL0yr71uiExxtqkPBbsmk6Mgs0HitUQk6WCrk425EKZficnVA0vjzHgqwqxpytn2xeog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gAM+YYMYUBLK+3D6kaumoBq99X3z0R/NOWsiUyotHHg=;
 b=RA5/4VjnUkRbsyRQi0zHjMmRE7JyG94bzpD2habP0+w2QTpucVKkEnBe/K19OejLEre0OXbwZU/5Hwnto/FS8QY1po+aVXlrsg4wcwTzAMlcGk6or6IDSF30A9FgEdTQyxHLDWUYWG4ZUsaIfimMhrcqRMkAqFcSl+fFHNR7dCo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by IA0PPF170E97DF1.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bc9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:27:21 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 11:27:21 +0000
Message-ID: <9c9a182a-4d93-4221-acb7-a93c1fbc205a@amd.com>
Date: Fri, 18 Dec 2026 16:57:13 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v15 1/9] drm/amd/pm: add NVE slice power control
To: Ruijing Dong <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Christian.Koenig@amd.com, alexander.deucher@amd.com, leo.liu@amd.com,
 Boyuan.Zhang@amd.com, David.Wu3@amd.com, benjamin.cheng@amd.com,
 yinjie.yao@amd.com, Pratik.Vishwakarma@amd.com,
 Suresh Guttula <suresh.guttula@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
 <20261218051609.2976483-2-ruijing.dong@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261218051609.2976483-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0116.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::18) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|IA0PPF170E97DF1:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e609844-c5fb-472c-4674-08df5cf9e156
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261022113327099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 9Ft/7RF3ybwu7l8XF6aNHa5mKUqveb7yrrpM+ImAwnDsoXwKprUQGP6B+mQ2Sv+qcolLogq7NC6Nig9/9q3fmAOdi70bFfLsc5ZNj6dX3jzsyPvB48hp07kmXZxr38Ou6bif9ZJtwgixMFTkplLUNp5LqOCeG4bCnKXEXFoMncVASMqfV16hSYgHGevVFDDycgpOBVcmyifsNHeku0DftSxNdP8CrBk5eaalRz/sF8BPWkKuZpkLw1G+cSPkRNtYon8or4WA9BLzkG0B1eDFZqlaW1tP6azjPRoRajrDGveuNMjwfw73TeETVyW3fu/jYOuTMw4DRTF68qsfqW8gRNr645EYXqS+bcRUlnVCs1xucs1LlY2bNjMjaDoAtmRcQP1ci9+zgJT+dl6xDXigIpjxuznItO6PXmrmYDoMDFoE3HFbeQymuLhKzT2dTMOVxqkEek+5aLt79ViF6N0PBSq0lWCootDxZEn/6teZazjbWWGJF9G/NFSfG30jNN/DMQvrhDbaxLi6VqoDsafi5RUDDMvr8v983NAHNTuB0QF9RfgOoS/aFweFTWvkDwyqb27R0dmQpZTSSswsGbwko8aQn0mFsJvbAgoBhOWdkcLtc9q+BKYFjfb7o5qiUdSpIAw2iyAdQeSV6/IWfFxDipjIR9Zal0h7iSzi2lQee5s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q0J6UFlsd0xMeTd5Y3YzeDhGWmsxQnpYdUFlTHAyRGU4VExGVm1tN2ZOUkZQ?=
 =?utf-8?B?VWxSVzdMckVOS1l3WU1ZTTg1TGVzTE5ZMlVHcmc4N0JGNCt2Qzh0RFJPYTgz?=
 =?utf-8?B?SmVQc2VlTGNZT0doMXEvY3RVUzVaa2oxTURhbDJEbEs1RGlOQ3NLZitBSHcr?=
 =?utf-8?B?V0t2YTlWSE1jQUpPdXA5djlaUGliVDdKa1RLZ1JCUGpCaEdmRUJpZWFyWStr?=
 =?utf-8?B?M0R1aFhOaFRCbVo0eDRPVDlBVXVIQytUemtJZUNRdVRJa3RGemUxL0F2M3pt?=
 =?utf-8?B?Q2RIWStyUnArcmNHdXI3aWk5REJnMXZNcGh3WW45b0RRaCsxWjRQUlVQQUJ0?=
 =?utf-8?B?bGpyVnR4clVMWHJKMWdoWkw4OWtINzdpQnIyZStsK3NEdFNuOGQwM01zOWxM?=
 =?utf-8?B?ZHR3ME9rMFQ1d0V2WkoxNm1idE9ZK0VFSkVlMkhoL2Z5TTdkVjUrWjJLTkdP?=
 =?utf-8?B?VFJ5dTdXOHhyV3MrSW11alhLRXhRZWk2OFpxT2hZVWR6WUVuK1VOUEdwRyt3?=
 =?utf-8?B?b3VyOVZWRjErVGkrdzU4NjdITnl3UjlJUXQwK0JwRFFvMEIvY0FuRjZJQ3I1?=
 =?utf-8?B?UWo1QjI5alB3dEp1TjVXQm4vRUN3dThMQk9JbjJNdmxzRkhhdDk2dUI5R2hz?=
 =?utf-8?B?c214UTMwSk1tZCtDWkxVWnhiQ3Q5Y1VMR3RhVVFkYUNyV2JGRlpjOTIrUUw3?=
 =?utf-8?B?TTRVQnlFNHV4WFRsRDArS05sZUJHVDlzdUhXSkRUeEo4aCt2ZXQ1U0FkVDVx?=
 =?utf-8?B?QW1GTnoyZkRJM1EzTmc4NjV6Y2NVT2s2UVRDakdML29XYnlabFFNd2UwN3pD?=
 =?utf-8?B?V3VuUUFwWlpyemQxdXA1NTg0RG1wdEtGNmN3djREcVFmWjlIaFpDUkl3clhW?=
 =?utf-8?B?RGU0OXZETVJvNnZ4R0JuaFpWZ0trL2w3eCs0ZFlPUFBlMnRCVVJ3SFg3YXBF?=
 =?utf-8?B?VTl1b3VJR2xWNzdVbGZ4eElKZWVOY3ZMOUd0K2ZTYVZuZkE3VUhJUVdDN0Qr?=
 =?utf-8?B?cEwzSk40UWd5SmVzZk94NUUrUXBvYUhEdmYzN2JFdS9wdmRQcjBSOGdVYm1m?=
 =?utf-8?B?UGZxRi9NUmtqL3BSZFFxWktyR2QzMjhtUVVqTlZaTWd6Yk1qcU1FbXlUdmZM?=
 =?utf-8?B?NllnS3JseHlvTkxwbUEzdUNvcGtZU01Ob2NjcGpKVnN0dWhDM0o1d0VsNmdM?=
 =?utf-8?B?T0lKak4wNllHeXlLQkNoYTNOSE83KzlWUG1xOFJkOVR0ZWMyRjk3eGExZWhW?=
 =?utf-8?B?cVJScVhuZjNsRm1Md2k5L0NvclBscFFTYzMxTGxCRjlzNUVuKzlVMG1vSHox?=
 =?utf-8?B?aG5ONnhqUlBDRDk1WnhPaWFpOGt5M2ZrVlQ5SWdZMXZGeDUrMlllWlR6UTd5?=
 =?utf-8?B?NDFTN2NLNEdBd2E5L3Z1eWxKNjd6V0lBcGhLOUFmVlE4a1hmdWx2NFF5cE0x?=
 =?utf-8?B?YjFGNHlFN2JRVmlrTjJWM2RPRFVSemtTdmxBOUF4M090UkJCcHNrRGdLUGN6?=
 =?utf-8?B?NUNKUlAxazdwODV6R0MrcVg3bUUzbWxSOHFwcTVlTkF5MWVRZ296Rk1zUVZI?=
 =?utf-8?B?VWtsMTRQY1JFTjI2OHlQc0owRGVBemZyYVdwU2ovek9aZXhGU1N0SC9aSUFu?=
 =?utf-8?B?Ty9LdFhIR2J4aUlIckZ3UTBVaUJuRU95YVZXTnZOajk3eXhTVU5oZWJxOW8v?=
 =?utf-8?B?aEUzc2VjTDRVWXhoRmcwbEE2djdjbllqdGdIbEt2NEgxeUkwNFI2OTV6a050?=
 =?utf-8?B?Y3NHM3h2WEplK25aazkwOHlaVE9NdXVrMGt6R3llaDRrYWx0aCtnTWo5MHZv?=
 =?utf-8?B?L3p3bkRNeVp0TmhOemp0c0N4WllJbE15anY4bVovZ3dqSXhmdklkcURUc0kx?=
 =?utf-8?B?TWNEbGJnUXhGTy9WVXEwYXF4U2gxenRwcUNnL2xhNnMyWE5TQ2RHZWtzS00w?=
 =?utf-8?B?bTlSelpxWEdBL014REpES0FjM2pBcmo3N29mQ3NuQlpiVExsYTdKVjdaeEI4?=
 =?utf-8?B?ZEJmOFBZQTZHZnY3akdzdXZtR3k4UndrZDI4VWFHdlIrekZndWJVQmxrTGRp?=
 =?utf-8?B?b3p5RVRBeGR1ZEw4V0VKRkxTdjRXZVRKZlM5Qjg1dUE5eGJHTFVJcnh0RjlP?=
 =?utf-8?B?eGpyOG5HUUlrRHkrbm11ZUNqNnpJNDhtY3V6NUxWN1dRcUx0QzJZc0xHb1NX?=
 =?utf-8?B?SE5vN014VW9mQXROcld6TlNxRUE5QldOZncyRG9QOE5LRmlTUEJsSGk5Zlc3?=
 =?utf-8?B?Q3gramVxOUJoTnAwUjhlTHgvdzIzb1JPTEx0R3dCcHVsSmpjU3U1WFpUbTYx?=
 =?utf-8?Q?ZkXhCcuexZlJKeWkai?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e609844-c5fb-472c-4674-08df5cf9e156
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:27:21.2476 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VDOuItYqGXSszi4aaxPVFAirrD2JO/vEp2yM2lKW2QB6fINRm+wijF9lSEzIHovO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF170E97DF1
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18-Dec-26 10:46 AM, Ruijing Dong wrote:
> Add amdgpu_dpm_set_nve_slices() to turn the NVE clock slices (base,
> ENC, DEC) on and off, and pp_dpm_nveclk1..3 to select their clock levels.
> Each SMU maps the logical slices to its own PMFW clocks.
> 
> Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
> Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
> ---
> v14:
> - from Pratik's review: positive check for the NVE clock files; no
>    slice mask clear in hw_init, sw_init and resume clear it;
>    dpm_enabled is cleared outside the NVE slice mutex again, as
>    before v13, and the two checks under the mutex are dropped; no
>    mutex for the clock level read; the helpers that need the mutex
>    say so, and smu_nve_apply_soft_freq() asserts it
> v13:
> - clear dpm_enabled under the NVE slice mutex in suspend and
>    hw_fini, and check it again under the mutex before a clock level
>    write or a limit reset, so no NVE clock message reaches the SMU
>    after its teardown starts
> v12:
> - a slice whose PMFW clock table has a 0 MHz level gets no clock
>    levels, and a slice with no levels gets no soft limit, so no
>    0 MHz soft limit reaches PMFW
> v11:
> - protect the NVE slice state with its own mutex: a GPU reset changes
>    it without pm.mutex
> - hw_fini and suspend turn off the slices that are still on, with no
>    undo; not on S0ix, where the NVE block keeps its slices
> - a failed clock level write restores the limits from before the write,
>    and warns when that also fails
> - refuse a 0 MHz level
> - drop the user limit, with one warning, when it fails at turn-on
> - warn when the unclamp fails at the exit from manual mode
> - no NVE clock levels when PMFW has NVE DPM off, so writes fail
> v3:
> - turn the slices back on when a split turn-off fails halfway


There are too many things in a single patch. Could you split this 
smaller patchs - ex: sysfs additions, generic smu functions and smu15 
specific ones?


> 
>   .../gpu/drm/amd/include/kgd_pp_interface.h    |   3 +
>   drivers/gpu/drm/amd/pm/amdgpu_dpm.c           |  15 ++
>   drivers/gpu/drm/amd/pm/amdgpu_pm.c            |  58 +++++
>   drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h       |  12 +
>   drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h        |   3 +
>   drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c     | 236 +++++++++++++++++-
>   drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h |  54 ++++
>   drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |  12 +-
>   drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h  |  12 +
>   .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c    |  95 +++++++
>   10 files changed, 493 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/include/kgd_pp_interface.h b/drivers/gpu/drm/amd/include/kgd_pp_interface.h
> index 75b2b52e21b4..df130c37166d 100644
> --- a/drivers/gpu/drm/amd/include/kgd_pp_interface.h
> +++ b/drivers/gpu/drm/amd/include/kgd_pp_interface.h
> @@ -119,6 +119,9 @@ enum pp_clock_type {
>   	PP_DCLK1,
>   	PP_ISPICLK,
>   	PP_ISPXCLK,
> +	PP_NVECLK1,
> +	PP_NVECLK2,
> +	PP_NVECLK3,
>   	OD_SCLK,
>   	OD_MCLK,
>   	OD_FCLK,
> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> index 081335f62699..2fe4bf57cc72 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> @@ -817,6 +817,21 @@ bool amdgpu_dpm_reset_vcn_is_supported(struct amdgpu_device *adev)
>   	return ret;
>   }
>   
> +int amdgpu_dpm_set_nve_slices(struct amdgpu_device *adev, uint32_t mask, bool on)
> +{
> +	struct smu_context *smu = adev->powerplay.pp_handle;
> +	int ret;
> +
> +	if (!is_support_sw_smu(adev))
> +		return -EOPNOTSUPP;
> +
> +	mutex_lock(&adev->pm.mutex);
> +	ret = smu_set_nve_slices(smu, mask, on);
> +	mutex_unlock(&adev->pm.mutex);
> +
> +	return ret;
> +}
> +
>   int amdgpu_dpm_get_dpm_freq_range(struct amdgpu_device *adev,
>   				  enum pp_clock_type type,
>   				  uint32_t *min,
> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> index 48c52ac0fc77..ac9416d04eb7 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> @@ -981,6 +981,7 @@ static ssize_t amdgpu_get_pp_features(struct device *dev,
>    * pp_dpm_socclk and pp_dpm_dcefclk interfaces are only available for
>    * Vega10 and later ASICs.
>    * pp_dpm_fclk interface is only available for Vega20 and later ASICs.
> + * pp_dpm_nveclk1..3 are only available for ASICs with NVE DPM support.
>    *
>    * Reading back the files will show you the available power levels within
>    * the power state and the clock information for those levels. If deep sleep is
> @@ -1224,6 +1225,51 @@ static ssize_t amdgpu_set_pp_dpm_dclk1(struct device *dev,
>   	return amdgpu_set_pp_dpm_clock(dev, PP_DCLK1, buf, count);
>   }
>   
> +static ssize_t amdgpu_get_pp_dpm_nveclk1(struct device *dev,
> +		struct device_attribute *attr,
> +		char *buf)
> +{
> +	return amdgpu_get_pp_dpm_clock(dev, PP_NVECLK1, buf);
> +}
> +
> +static ssize_t amdgpu_set_pp_dpm_nveclk1(struct device *dev,
> +		struct device_attribute *attr,
> +		const char *buf,
> +		size_t count)
> +{
> +	return amdgpu_set_pp_dpm_clock(dev, PP_NVECLK1, buf, count);
> +}
> +
> +static ssize_t amdgpu_get_pp_dpm_nveclk2(struct device *dev,
> +		struct device_attribute *attr,
> +		char *buf)
> +{
> +	return amdgpu_get_pp_dpm_clock(dev, PP_NVECLK2, buf);
> +}
> +
> +static ssize_t amdgpu_set_pp_dpm_nveclk2(struct device *dev,
> +		struct device_attribute *attr,
> +		const char *buf,
> +		size_t count)
> +{
> +	return amdgpu_set_pp_dpm_clock(dev, PP_NVECLK2, buf, count);
> +}
> +
> +static ssize_t amdgpu_get_pp_dpm_nveclk3(struct device *dev,
> +		struct device_attribute *attr,
> +		char *buf)
> +{
> +	return amdgpu_get_pp_dpm_clock(dev, PP_NVECLK3, buf);
> +}
> +
> +static ssize_t amdgpu_set_pp_dpm_nveclk3(struct device *dev,
> +		struct device_attribute *attr,
> +		const char *buf,
> +		size_t count)
> +{
> +	return amdgpu_set_pp_dpm_clock(dev, PP_NVECLK3, buf, count);
> +}
> +
>   static ssize_t amdgpu_get_pp_dpm_dcefclk(struct device *dev,
>   		struct device_attribute *attr,
>   		char *buf)
> @@ -2058,6 +2104,12 @@ static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev, struct amd
>   		       gc_ver == IP_VERSION(11, 0, 3) ||
>   		       gc_ver == IP_VERSION(11, 5, 1)) && adev->vcn.num_vcn_inst >= 2))
>   			*states = ATTR_STATE_UNSUPPORTED;
> +	} else if (DEVICE_ATTR_IS(pp_dpm_nveclk1) ||
> +		   DEVICE_ATTR_IS(pp_dpm_nveclk2) ||
> +		   DEVICE_ATTR_IS(pp_dpm_nveclk3)) {
> +		if (!(mp1_ver == IP_VERSION(15, 0, 3) ||
> +		      mp1_ver == IP_VERSION(15, 0, 5)))
> +			*states = ATTR_STATE_UNSUPPORTED;
>   	} else if (DEVICE_ATTR_IS(pp_dpm_pcie)) {
>   		if (amdgpu_is_multi_aid(adev))
>   			*states = ATTR_STATE_UNSUPPORTED;
> @@ -2625,6 +2677,12 @@ static struct amdgpu_device_attr amdgpu_device_attrs[] = {
>   			      .attr_update = pp_dpm_clk_default_attr_update),
>   	AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk1,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
>   			      .attr_update = pp_dpm_clk_default_attr_update),
> +	AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk1,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
> +			      .attr_update = pp_dpm_clk_default_attr_update),
> +	AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk2,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
> +			      .attr_update = pp_dpm_clk_default_attr_update),
> +	AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk3,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
> +			      .attr_update = pp_dpm_clk_default_attr_update),

FYI - recently, we found a bug related to this static array, now this 
has been changed.

>   	AMDGPU_DEVICE_ATTR_RW(pp_dpm_dcefclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
>   			      .attr_update = pp_dpm_dcefclk_attr_update),
>   	AMDGPU_DEVICE_ATTR_RW(pp_dpm_pcie,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
> diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
> index 8ae3fcc016f8..145b57bbe909 100644
> --- a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
> +++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
> @@ -294,6 +294,17 @@ enum ip_power_state {
>   #define SMU_DEBUG_HALT_ON_ERROR		BIT(0)
>   #define SMU_DEBUG_POOL_USE_VRAM		BIT(1)
>   
> +/* Logical NVE slices; each ASIC maps them to PMFW clocks in smu_nve_slices.slot[]. */
> +enum amd_nve_slice {
> +	AMD_NVE_SLICE_IDX_BASE,
> +	AMD_NVE_SLICE_IDX_ENC,
> +	AMD_NVE_SLICE_IDX_DEC,
> +};
> +#define AMD_NVE_SLICE_BASE		BIT(AMD_NVE_SLICE_IDX_BASE)
> +#define AMD_NVE_SLICE_ENC		BIT(AMD_NVE_SLICE_IDX_ENC)
> +#define AMD_NVE_SLICE_DEC		BIT(AMD_NVE_SLICE_IDX_DEC)
> +#define AMD_NVE_SLICE_ALL		GENMASK(2, 0)
> +
>   #define MAX_SMU_I2C_BUSES       2
>   
>   struct amdgpu_smu_i2c_bus {
> @@ -615,6 +626,7 @@ int amdgpu_dpm_reset_sdma(struct amdgpu_device *adev, uint32_t inst_mask);
>   bool amdgpu_dpm_reset_sdma_is_supported(struct amdgpu_device *adev);
>   int amdgpu_dpm_reset_vcn(struct amdgpu_device *adev, uint32_t inst_mask);
>   bool amdgpu_dpm_reset_vcn_is_supported(struct amdgpu_device *adev);
> +int amdgpu_dpm_set_nve_slices(struct amdgpu_device *adev, uint32_t mask, bool on);
>   bool amdgpu_dpm_is_temp_metrics_supported(struct amdgpu_device *adev,
>   					  enum smu_temp_metric_type type);
>   u64 amdgpu_dpm_get_npm_cap(struct amdgpu_device *adev);
> diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
> index c12ced32f780..1fdb60ac91b1 100644
> --- a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
> +++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
> @@ -59,6 +59,9 @@ enum amdgpu_device_attr_id {
>   	device_attr_id__pp_dpm_vclk1,
>   	device_attr_id__pp_dpm_dclk,
>   	device_attr_id__pp_dpm_dclk1,
> +	device_attr_id__pp_dpm_nveclk1,
> +	device_attr_id__pp_dpm_nveclk2,
> +	device_attr_id__pp_dpm_nveclk3,
>   	device_attr_id__pp_dpm_dcefclk,
>   	device_attr_id__pp_dpm_pcie,
>   	device_attr_id__pp_sclk_od,
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf3..1c91bfabf161 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> @@ -84,6 +84,8 @@ static enum smu_clk_type smu_convert_to_smuclk(enum pp_clock_type type);
>   static int smu_od_edit_dpm_table(void *handle,
>   				 enum PP_OD_DPM_TABLE_COMMAND type,
>   				 long *input, uint32_t size);
> +static int smu_set_nve_slices_internal(struct smu_context *smu, uint32_t mask,
> +				       bool on, bool undo);
>   
>   static int smu_sys_get_pp_feature_mask(void *handle,
>   				       char *buf)
> @@ -1503,6 +1505,9 @@ static int smu_sw_init(struct amdgpu_ip_block *ip_block)
>   	if (!smu->ppt_funcs->get_fan_control_mode)
>   		smu->adev->pm.no_fan = true;
>   
> +	memset(&smu->nve_slices, 0, sizeof(smu->nve_slices));
> +	mutex_init(&smu->nve_slices.lock);
> +
>   	smu_set_power_dep(smu, true);
>   
>   	return 0;
> @@ -1514,6 +1519,8 @@ static int smu_sw_fini(struct amdgpu_ip_block *ip_block)
>   	struct smu_context *smu = adev->powerplay.pp_handle;
>   	int ret;
>   
> +	mutex_destroy(&smu->nve_slices.lock);
> +
>   	ret = smu_smc_table_sw_fini(smu);
>   	if (ret) {
>   		dev_err(adev->dev, "Failed to sw fini smc table!\n");
> @@ -2229,6 +2236,7 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_block)
>   {
>   	struct amdgpu_device *adev = ip_block->adev;
>   	struct smu_context *smu = adev->powerplay.pp_handle;
> +	struct smu_nve_slices *nve = &smu->nve_slices;
>   	int i, ret;
>   
>   	if (amdgpu_sriov_multi_vf_mode(adev))
> @@ -2245,6 +2253,14 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_block)
>   	if (!smu->pm_enabled)
>   		return 0;
>   
> +	scoped_guard(mutex, &nve->lock) {
> +		if (nve->on) {
> +			dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
> +				 nve->on);
> +			smu_set_nve_slices_internal(smu, nve->on, false, false);
> +		}
> +	}
> +
>   	adev->pm.dpm_enabled = false;
>   
>   	ret = smu_smc_hw_cleanup(smu);
> @@ -2295,6 +2311,7 @@ static int smu_suspend(struct amdgpu_ip_block *ip_block)
>   {
>   	struct amdgpu_device *adev = ip_block->adev;
>   	struct smu_context *smu = adev->powerplay.pp_handle;
> +	struct smu_nve_slices *nve = &smu->nve_slices;
>   	int ret;
>   	uint64_t count;
>   
> @@ -2304,6 +2321,17 @@ static int smu_suspend(struct amdgpu_ip_block *ip_block)
>   	if (!smu->pm_enabled)
>   		return 0;
>   
> +	scoped_guard(mutex, &nve->lock) {
> +		if (nve->on) {
> +			dev_warn(adev->dev, "NVE slices 0x%x on at suspend\n",
> +				 nve->on);
> +			/* Not on S0ix: the NVE block keeps its slice mask over S0ix. */
> +			if (!adev->in_s0ix)
> +				smu_set_nve_slices_internal(smu, nve->on,
> +							    false, false);
> +		}
> +	}
> +
>   	adev->pm.dpm_enabled = false;
>   
>   	ret = smu_smc_hw_cleanup(smu);
> @@ -2342,6 +2370,11 @@ static int smu_resume(struct amdgpu_ip_block *ip_block)
>   
>   	dev_info(adev->dev, "SMU is resuming...\n");
>   
> +	if (!adev->in_s0ix) {
> +		scoped_guard(mutex, &smu->nve_slices.lock)
> +			smu->nve_slices.on = 0;
> +	}
> +
>   	ret = smu_start_smc_engine(smu);
>   	if (ret) {
>   		dev_err(adev->dev, "SMC engine is not correctly up!\n");
> @@ -2660,6 +2693,110 @@ static enum amd_dpm_forced_level smu_get_performance_level(void *handle)
>   	return smu_dpm_ctx->dpm_level;
>   }
>   
> +/* PMFW rejects a max below the current min. Caller holds nve_slices.lock. */
> +static int smu_nve_set_soft_freq(struct smu_context *smu, int slice,
> +				 uint32_t min_mhz, uint32_t max_mhz)
> +{
> +	const struct pptable_funcs *funcs = smu->ppt_funcs;
> +	uint32_t lowest;
> +	int ret;
> +
> +	lockdep_assert_held(&smu->nve_slices.lock);
> +
> +	lowest = smu->nve_slices.table[slice].dpm_levels[0].value;
> +	ret = funcs->set_nve_soft_min(smu, slice, lowest);
> +	if (ret)
> +		return ret;
> +
> +	ret = funcs->set_nve_soft_max(smu, slice, max_mhz);
> +	if (ret || min_mhz == lowest)
> +		return ret;
> +
> +	return funcs->set_nve_soft_min(smu, slice, min_mhz);
> +}
> +
> +/*
> + * Send the cached limits of @slice, or its full range when it has none.
> + * Caller holds nve_slices.lock.
> + */
> +static int smu_nve_apply_soft_freq(struct smu_context *smu, int slice)
> +{
> +	struct smu_nve_slices *nve = &smu->nve_slices;
> +	struct smu_dpm_table *table = &nve->table[slice];
> +
> +	lockdep_assert_held(&nve->lock);
> +
> +	if (!table->count)
> +		return 0;
> +	if (nve->soft_max_mhz[slice])
> +		return smu_nve_set_soft_freq(smu, slice, nve->soft_min_mhz[slice],
> +					     nve->soft_max_mhz[slice]);
> +
> +	return smu_nve_set_soft_freq(smu, slice, table->dpm_levels[0].value,
> +				     table->dpm_levels[table->count - 1].value);
> +}
> +
> +static int smu_nve_force_clk_levels(struct smu_context *smu,
> +				    enum smu_clk_type clk_type, uint32_t mask)
> +{
> +	struct smu_nve_slices *nve = &smu->nve_slices;
> +	struct smu_dpm_table *dpm_table;
> +	uint32_t min_level = mask ? (ffs(mask) - 1) : 0;
> +	uint32_t max_level = mask ? (fls(mask) - 1) : 0;
> +	uint32_t min_mhz, max_mhz;
> +	int slice, ret;
> +
> +	if (!smu->ppt_funcs || !smu->ppt_funcs->set_nve_soft_min ||
> +	    !smu->ppt_funcs->set_nve_soft_max)
> +		return -EOPNOTSUPP;
> +
> +	guard(mutex)(&nve->lock);
> +	slice = smu_nve_clk_to_slice(nve, clk_type);
> +	if (slice < 0)
> +		return -EINVAL;
> +	dpm_table = &nve->table[slice];
> +	if (!dpm_table->count)
> +		return -EOPNOTSUPP;
> +	if (max_level >= dpm_table->count)
> +		return -EINVAL;
> +
> +	min_mhz = dpm_table->dpm_levels[min_level].value;
> +	max_mhz = dpm_table->dpm_levels[max_level].value;
> +
> +	if (nve->on & BIT(slice)) {
> +		ret = smu_nve_set_soft_freq(smu, slice, min_mhz, max_mhz);
> +		if (ret) {
> +			/* Back to the limits from before this write. */
> +			if (smu_nve_apply_soft_freq(smu, slice))
> +				dev_warn(smu->adev->dev,
> +					 "NVE slice %d: clock limits not restored\n", slice);
> +			return ret;
> +		}
> +	}
> +
> +	nve->soft_min_mhz[slice] = min_mhz;
> +	nve->soft_max_mhz[slice] = max_mhz;
> +
> +	return 0;
> +}
> +
> +static void smu_reset_nve_clk_limits(struct smu_context *smu)
> +{
> +	struct smu_nve_slices *nve = &smu->nve_slices;
> +	int i;
> +
> +	guard(mutex)(&nve->lock);
> +	for (i = 0; i < SMU_NVE_NUM_SLICES; i++) {
> +		if (!nve->soft_max_mhz[i])
> +			continue;
> +		nve->soft_min_mhz[i] = 0;
> +		nve->soft_max_mhz[i] = 0;
> +		if ((nve->on & BIT(i)) && smu_nve_apply_soft_freq(smu, i))
> +			dev_warn(smu->adev->dev,
> +				 "NVE slice %d: user clock limit not cleared\n", i);
> +	}
> +}
> +
>   static int smu_force_performance_level(void *handle,
>   				       enum amd_dpm_forced_level level)
>   {
> @@ -2684,6 +2821,7 @@ static int smu_force_performance_level(void *handle,
>   	if (!ret && smu_dpm_ctx->dpm_level != AMD_DPM_FORCED_LEVEL_MANUAL) {
>   		memset(smu->user_dpm_profile.clk_mask, 0, sizeof(smu->user_dpm_profile.clk_mask));
>   		smu->user_dpm_profile.clk_dependency = 0;
> +		smu_reset_nve_clk_limits(smu);
>   	}
>   
>   	return ret;
> @@ -2744,12 +2882,16 @@ static int smu_force_smuclk_levels(struct smu_context *smu,
>   		return -EINVAL;
>   	}
>   
> -	if (smu->ppt_funcs && smu->ppt_funcs->force_clk_levels) {
> +	if (clk_type >= SMU_NVECLK1 && clk_type <= SMU_NVECLK3)
> +		ret = smu_nve_force_clk_levels(smu, clk_type, mask);
> +	else if (smu->ppt_funcs && smu->ppt_funcs->force_clk_levels)
>   		ret = smu->ppt_funcs->force_clk_levels(smu, clk_type, mask);
> -		if (!ret && !(smu->user_dpm_profile.flags & SMU_DPM_USER_PROFILE_RESTORE)) {
> -			smu->user_dpm_profile.clk_mask[clk_type] = mask;
> -			smu_set_user_clk_dependencies(smu, clk_type);
> -		}
> +	else
> +		return 0;
> +
> +	if (!ret && !(smu->user_dpm_profile.flags & SMU_DPM_USER_PROFILE_RESTORE)) {
> +		smu->user_dpm_profile.clk_mask[clk_type] = mask;
> +		smu_set_user_clk_dependencies(smu, clk_type);
>   	}
>   
>   	return ret;
> @@ -2783,6 +2925,12 @@ static int smu_force_ppclk_levels(void *handle,
>   		clk_type = SMU_DCLK; break;
>   	case PP_DCLK1:
>   		clk_type = SMU_DCLK1; break;
> +	case PP_NVECLK1:
> +		clk_type = SMU_NVECLK1; break;
> +	case PP_NVECLK2:
> +		clk_type = SMU_NVECLK2; break;
> +	case PP_NVECLK3:
> +		clk_type = SMU_NVECLK3; break;
>   	case OD_SCLK:
>   		clk_type = SMU_OD_SCLK; break;
>   	case OD_MCLK:
> @@ -3187,6 +3335,15 @@ static enum smu_clk_type smu_convert_to_smuclk(enum pp_clock_type type)
>   	case PP_ISPXCLK:
>   		clk_type = SMU_ISPXCLK;
>   		break;
> +	case PP_NVECLK1:
> +		clk_type = SMU_NVECLK1;
> +		break;
> +	case PP_NVECLK2:
> +		clk_type = SMU_NVECLK2;
> +		break;
> +	case PP_NVECLK3:
> +		clk_type = SMU_NVECLK3;
> +		break;
>   	case OD_SCLK:
>   		clk_type = SMU_OD_SCLK; break;
>   	case OD_MCLK:
> @@ -4356,3 +4513,72 @@ int smu_reset_vcn(struct smu_context *smu, uint32_t inst_mask)
>   
>   	return 0;
>   }
> +
> +/* Caller holds nve_slices.lock. */
> +static int smu_set_nve_slices_internal(struct smu_context *smu, uint32_t mask,
> +				       bool on, bool undo)
> +{
> +	struct smu_nve_slices *nve = &smu->nve_slices;
> +	uint32_t mhz[SMU_NVE_NUM_SLICES] = {};
> +	uint32_t send, next;
> +	int i, ret;
> +
> +	lockdep_assert_held(&nve->lock);
> +
> +	if (!smu->pm_enabled || !smu->adev->pm.dpm_enabled ||
> +	    !smu->ppt_funcs || !smu->ppt_funcs->dpm_set_nve_slices ||
> +	    !memchr_inv(nve->start_mhz, 0, sizeof(nve->start_mhz)))
> +		return -EOPNOTSUPP;
> +	if (!mask || (mask & ~AMD_NVE_SLICE_ALL))
> +		return -EINVAL;
> +
> +	send = on ? mask & ~nve->on : mask & nve->on;
> +	if (!send)
> +		return 0;
> +
> +	for (i = 0; on && i < SMU_NVE_NUM_SLICES; i++) {
> +		if (!(send & BIT(i)))
> +			continue;
> +		if (!nve->start_mhz[i])
> +			return -EINVAL;
> +		mhz[i] = nve->start_mhz[i];
> +	}
> +
> +	ret = smu->ppt_funcs->dpm_set_nve_slices(smu, send, on, mhz);
> +	if (ret) {
> +		dev_err(smu->adev->dev, "NVE slices %s 0x%x failed\n",
> +			on ? "on" : "off", send);
> +		/* Undo a partial split turn-off. */
> +		if (undo && !on && (send & ~nve->on))
> +			smu_set_nve_slices_internal(smu, send & ~nve->on,
> +						    true, false);
> +		return ret;
> +	}
> +
> +	next = on ? nve->on | send : nve->on & ~send;
> +	dev_dbg(smu->adev->dev, "NVE slices %s req 0x%x sent 0x%x: 0x%x -> 0x%x\n",
> +		on ? "on" : "off", mask, send, nve->on, next);
> +	nve->on = next;
> +
> +	/* PMFW resets the slice clocks at turn-on. */
> +	for (i = 0; on && i < SMU_NVE_NUM_SLICES; i++) {
> +		if (!(send & BIT(i)) || !nve->soft_max_mhz[i])
> +			continue;
> +		if (smu_nve_apply_soft_freq(smu, i)) {
> +			dev_warn(smu->adev->dev,
> +				 "NVE slice %d: user clock limit dropped\n", i);
> +			nve->soft_min_mhz[i] = 0;
> +			nve->soft_max_mhz[i] = 0;
> +			smu->user_dpm_profile.clk_mask[SMU_NVECLK1 + nve->slot[i]] = 0;
> +			smu_nve_apply_soft_freq(smu, i);
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +int smu_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on)
> +{
> +	guard(mutex)(&smu->nve_slices.lock);
> +	return smu_set_nve_slices_internal(smu, mask, on, true);
> +}
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> index 4e6dc9d41256..f2cdedcbf925 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
> @@ -489,6 +489,41 @@ struct smu_power_gate {
>   	atomic_t umsch_mm_gated;
>   };
>   
> +#define SMU_NVE_NUM_SLICES	3

Do you mean a MAX here?

> +
> +struct smu_nve_slices {
> +	struct mutex lock;	/* protects the members below */
> +	uint32_t on;
> +	uint8_t slot[SMU_NVE_NUM_SLICES];	/* logical slice -> PMFW clock index */
> +	uint32_t start_mhz[SMU_NVE_NUM_SLICES];
> +	struct smu_dpm_table table[SMU_NVE_NUM_SLICES];
> +	uint32_t soft_min_mhz[SMU_NVE_NUM_SLICES];	/* 0 = no limit */
> +	uint32_t soft_max_mhz[SMU_NVE_NUM_SLICES];	/* 0 = no limit */

If you foresee these slices varying across programs, you may keep a 
variable for the number of slices.

> +};
> +
> +static inline int smu_nve_clk_to_slice(const struct smu_nve_slices *nve,
> +				       enum smu_clk_type clk_type)
> +{
> +	int i;
> +
> +	if (clk_type < SMU_NVECLK1 || clk_type >= SMU_NVECLK1 + SMU_NVE_NUM_SLICES)
> +		return -EINVAL;
> +
> +	for (i = 0; i < SMU_NVE_NUM_SLICES; i++)
> +		if (nve->slot[i] == clk_type - SMU_NVECLK1)
> +			return i;
> +
> +	return -EINVAL;
> +}
> +
> +static inline struct smu_dpm_table *smu_nve_clk_table(struct smu_nve_slices *nve,
> +						      enum smu_clk_type clk_type)
> +{
> +	int slice = smu_nve_clk_to_slice(nve, clk_type);
> +
> +	return slice < 0 ? NULL : &nve->table[slice];
> +}
> +
>   struct smu_power_context {
>   	void *power_context;
>   	struct smu_power_gate power_gate;
> @@ -728,6 +763,7 @@ struct smu_context {
>   	struct smu_table_context	smu_table;
>   	struct smu_dpm_context		smu_dpm;
>   	struct smu_power_context	smu_power;
> +	struct smu_nve_slices		nve_slices;

As this looks specific to smu15, you may keep this in smu_15_0_dpm_context


>   	struct smu_temp_context		smu_temp;
>   	struct smu_feature		smu_feature;
>   	struct amd_pp_display_configuration  *display_config;
> @@ -1593,6 +1629,23 @@ struct pptable_funcs {
>   	 */
>   	int (*dpm_set_umsch_mm_enable)(struct smu_context *smu, bool enable);
>   
> +	/**
> +	 * @dpm_set_nve_slices: Turn NVE slices on/off. A split turn-off must
> +	 *                      clear nve_slices.on for each part it turned off.
> +	 */
> +	int (*dpm_set_nve_slices)(struct smu_context *smu, uint32_t mask, bool on,
> +				  const uint32_t *mhz);
> +
> +	/**
> +	 * @set_nve_soft_min: Set the soft min clock of an NVE slice.
> +	 */
> +	int (*set_nve_soft_min)(struct smu_context *smu, int slice, uint32_t mhz);
> +
> +	/**
> +	 * @set_nve_soft_max: Set the soft max clock of an NVE slice.
> +	 */
> +	int (*set_nve_soft_max)(struct smu_context *smu, int slice, uint32_t mhz);
> +

We have too many ppt_funcs now. Instead of keeping everything inside 
this big one, we don't want to add new ones if functionality can be 
contained is specific controls.

For ex: you already have standalone entity to manage nve slices, it's 
better to keep these as callback functions that can be plugged into the 
same. You may add specific callbacks to fetch the number of slices also 
if that is not going to be the same across programs.

>   	/**
>   	 * @set_mall_enable: Init MALL power gating control.
>   	 */
> @@ -2008,6 +2061,7 @@ int smu_reset_sdma(struct smu_context *smu, uint32_t inst_mask);
>   bool smu_reset_sdma_is_supported(struct smu_context *smu);
>   int smu_reset_vcn(struct smu_context *smu, uint32_t inst_mask);
>   bool smu_reset_vcn_is_supported(struct smu_context *smu);
> +int smu_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on);
>   int smu_set_pm_policy(struct smu_context *smu, enum pp_pm_policy p_type,
>   		      int level);
>   ssize_t smu_get_pm_policy_info(struct smu_context *smu,
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
> index 31b4ef025351..9e3edd8c5862 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
> @@ -307,7 +307,11 @@
>   	__SMU_DUMMY_MAP(SetSoftMinGl2clk), \
>   	__SMU_DUMMY_MAP(GetSystemMetricsVersion), \
>   	__SMU_DUMMY_MAP(SetNpmLimit), \
> -	__SMU_DUMMY_MAP(PrepareNodeForUnload),
> +	__SMU_DUMMY_MAP(PrepareNodeForUnload), \
> +	__SMU_DUMMY_MAP(TurnOnNve), \
> +	__SMU_DUMMY_MAP(TurnOffNve), \
> +	__SMU_DUMMY_MAP(SetSoftMinNve), \
> +	__SMU_DUMMY_MAP(SetSoftMaxNve),
>   
>   #undef __SMU_DUMMY_MAP
>   #define __SMU_DUMMY_MAP(type)	SMU_MSG_##type
> @@ -336,6 +340,9 @@ enum smu_clk_type {
>   	SMU_LCLK,
>   	SMU_ISPICLK,
>   	SMU_ISPXCLK,
> +	SMU_NVECLK1,
> +	SMU_NVECLK2,
> +	SMU_NVECLK3,
>   	SMU_OD_CCLK,
>   	SMU_OD_SCLK,
>   	SMU_OD_MCLK,
> @@ -497,7 +504,8 @@ enum smu_clk_type {
>          __SMU_DUMMY_MAP(DS_DXIOCLK),				\
>          __SMU_DUMMY_MAP(DS_GL2CLK),				\
>          __SMU_DUMMY_MAP(DPM_GL2CLK),				\
> -       __SMU_DUMMY_MAP(HROM_EN),
> +       __SMU_DUMMY_MAP(HROM_EN),				\
> +       __SMU_DUMMY_MAP(DPM_NVE),
>   
>   #undef __SMU_DUMMY_MAP
>   #define __SMU_DUMMY_MAP(feature)	SMU_FEATURE_##feature##_BIT
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
> index f443000ba657..6711aec50f76 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
> @@ -216,5 +216,17 @@ int smu_v15_0_enable_thermal_alert(struct smu_context *smu);
>   
>   int smu_v15_0_disable_thermal_alert(struct smu_context *smu);
>   
> +void smu_v15_0_init_nve_slices(struct smu_context *smu,
> +			       const uint32_t * const clk[SMU_NVE_NUM_SLICES],
> +			       const uint8_t lvl[SMU_NVE_NUM_SLICES],
> +			       uint8_t max_lvl,
> +			       const uint8_t slot[SMU_NVE_NUM_SLICES]);
> +
> +int smu_v15_0_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on,
> +			     const uint32_t *mhz);
> +
> +int smu_v15_0_set_nve_soft_min(struct smu_context *smu, int slice, uint32_t mhz);
> +int smu_v15_0_set_nve_soft_max(struct smu_context *smu, int slice, uint32_t mhz);
> +
>   #endif
>   #endif
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> index e7a74b732639..6b1bff539f11 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> @@ -1508,3 +1508,98 @@ int smu_v15_0_disable_thermal_alert(struct smu_context *smu)
>   
>   	return amdgpu_irq_put(smu->adev, &smu->irq_source, 0);
>   }
> +
> +/* @clk and @lvl are in PMFW clock order. */
> +void smu_v15_0_init_nve_slices(struct smu_context *smu,
> +			       const uint32_t * const clk[SMU_NVE_NUM_SLICES],
> +			       const uint8_t lvl[SMU_NVE_NUM_SLICES],
> +			       uint8_t max_lvl,
> +			       const uint8_t slot[SMU_NVE_NUM_SLICES])
> +{
> +	struct smu_nve_slices *nve = &smu->nve_slices;
> +	bool nve_dpm = smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT);
> +	int i, j;
> +
> +	guard(mutex)(&nve->lock);
> +	for (i = 0; i < SMU_NVE_NUM_SLICES; i++) {
> +		struct smu_dpm_table *table = &nve->table[i];
> +		uint8_t s = slot[i];
> +
> +		nve->slot[i] = s;
> +		nve->start_mhz[i] = 0;
> +		memset(table, 0, sizeof(*table));
> +		if (!lvl[s] || lvl[s] > max_lvl || lvl[s] > SMU_MAX_DPM_LEVELS)
> +			continue;
> +
> +		nve->start_mhz[i] = clk[s][lvl[s] - 1];

Do you need to keep this separately or is this just the value at 0th 
slot for each slice?

Thanks,
Lijo

> +		if (!nve_dpm)
> +			continue;
> +		table->clk_type = SMU_NVECLK1 + s;
> +		table->count = lvl[s];
> +		for (j = 0; j < lvl[s]; j++) {
> +			/* A 0 MHz level would reach PMFW as a soft limit. */
> +			if (!clk[s][j]) {
> +				memset(table, 0, sizeof(*table));
> +				break;
> +			}
> +			table->dpm_levels[j].value = clk[s][j];
> +			table->dpm_levels[j].enabled = true;
> +		}
> +	}
> +}
> +
> +int smu_v15_0_set_nve_soft_min(struct smu_context *smu, int slice, uint32_t mhz)
> +{
> +	uint32_t clk = smu->nve_slices.slot[slice];
> +	int ret;
> +
> +	if (!smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT))
> +		return -EOPNOTSUPP;
> +
> +	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_SetSoftMinNve,
> +					      (clk << 16) | (mhz & 0xffff), NULL);
> +	dev_dbg(smu->adev->dev, "NVE slice %d soft min %u MHz: %d\n", slice, mhz, ret);
> +
> +	return ret;
> +}
> +
> +int smu_v15_0_set_nve_soft_max(struct smu_context *smu, int slice, uint32_t mhz)
> +{
> +	uint32_t clk = smu->nve_slices.slot[slice];
> +	int ret;
> +
> +	if (!smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT))
> +		return -EOPNOTSUPP;
> +
> +	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_SetSoftMaxNve,
> +					      (clk << 16) | (mhz & 0xffff), NULL);
> +	dev_dbg(smu->adev->dev, "NVE slice %d soft max %u MHz: %d\n", slice, mhz, ret);
> +
> +	return ret;
> +}
> +
> +int smu_v15_0_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on,
> +			     const uint32_t *mhz)
> +{
> +	struct smu_nve_slices *nve = &smu->nve_slices;
> +	uint32_t pmfw_mask = 0, arg[SMU_NVE_NUM_SLICES] = {};
> +	int i;
> +
> +	for (i = 0; i < SMU_NVE_NUM_SLICES; i++) {
> +		if (mask & BIT(i))
> +			pmfw_mask |= BIT(nve->slot[i]);
> +		arg[nve->slot[i]] = mhz[i];
> +	}
> +
> +	if (!on) {
> +		dev_dbg(smu->adev->dev, "TurnOffNve slices 0x%x PMFW mask 0x%x\n",
> +			mask, pmfw_mask);
> +		return smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_TurnOffNve,
> +						       pmfw_mask, NULL);
> +	}
> +
> +	dev_dbg(smu->adev->dev, "TurnOnNve slices 0x%x PMFW clocks %u/%u/%u MHz\n",
> +		mask, arg[0], arg[1], arg[2]);
> +	return smu_cmn_send_smc_msg_with_params(smu, SMU_MSG_TurnOnNve, arg,
> +						SMU_NVE_NUM_SLICES, NULL, 0);
> +}

