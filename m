Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B96606A33B
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZMBiHKCT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8F3310E09D;
	Tue, 15 Dec 2026 14:39:18 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011045.outbound.protection.outlook.com
 [40.93.194.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3969710E09D
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:39:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jyZOg7l/DHJZcxQ5ZvZP/zhH/ovfuTwItvsPlUgXINqri+OvDSlOh1RHnoBVCx2K4S3gFfU0Nj5NLmhz8/v/1w+sQpaVHi9Qm17QLc7tH78KBE9LtxFna5byiAeOmE39X5TJExspjhpE1FlC88gqkmVpdrygf1UZUvb/oqEDqMpwxBAW17mlN9Xjq8f9NxVI9qSHrtIclgwem4e1rch7BpMc+ifCbGCwgMWsyWfLaGibaQr9jyc/9TPAW4tsnKzgMZe2kqHWMZiD0P8Omn05QldeZ465tetFW6bgFoJsk3LVtpT2D0O7OZzGWXXQYZC7t2+YafKi59Kw06fBPeFgtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=thOtsoAw1aTbTzfHFY8D3FMqXboMAMojvDldyFAZs0w=;
 b=pXKCw85PbAS0nSMWTxQ3FqHUmIlPqDJw7mfjKutHxSvM/yxChO3C0BeRCanKjP5xIK+++IAzgXqEn1bl0VzZIaFR5LY9TV5VUAoqlIVgJwvlwlcKLaxAmNAKkayXA8yQlPlCaq7agkOYQPzozYEPiczs95RX0ltrxe//nMi3Jc9sEVMTMaYLvxnOd2qLARG2rMzdsfLVXqAvEzs+gM9nRDqUekNoFNtAtydcFtuRD06Va2GfYxZjjvLQiV/YifEKasCOJwNRijl7h6nNeFkat2o9Hr2sbF9ciI6viLfpq++M/zUq8YRi/bRsc8/6V/XdOnpvQCjTLQPxidgNWqoJbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=thOtsoAw1aTbTzfHFY8D3FMqXboMAMojvDldyFAZs0w=;
 b=ZMBiHKCT7xQw2rX+t4YvVl5Sj1iT6q7K8Q48ZaMMhuufB3I3rs+XnT4fJzodYM+sc3zQWozr6DxufE43TiPuiNrVNU9TFxfZpztBn42vmNNQGBsOw+RB5riZZHIF5ELMkYHa0ENL+Vn2hjwW0GQV6XYbmQnFF3DgiF2FMHSYe6A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA3PR12MB095375.namprd12.prod.outlook.com (2603:10b6:806:514::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 14:39:09 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 14:39:09 +0000
Message-ID: <db8855d3-7eb6-4a14-90f9-9a9b4861fd22@amd.com>
Date: Tue, 15 Dec 2026 15:39:05 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: add a reschedule point to the HMM range walk
To: YuanShang <YuanShang.Mao@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, Milan.Milicevic@amd.com, Nikola.Prica@amd.com, 
 yuansmao@amd.com
References: <20261215141054.1117685-1-YuanShang.Mao@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261215141054.1117685-1-YuanShang.Mao@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0080.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9a::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA3PR12MB095375:EE_
X-MS-Office365-Filtering-Correlation-Id: 9474c39c-0038-44f8-e3d1-08df5ab92d5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|261028144727099003|261102123227099003|56012099006|261009223027099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|6133799003|5023799004|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info: jlyKCFFRb4LjJR7kWm8eMDd5Za5gw6tyqQcTnXufMkEM74NOPFVdGgLv/o5/bHpfXtljCDAxjk2ieYpLM3h5NRQpur2a1IBYAISXZ2TFdK96/sbsaHEJshjNyTSF0hG6XU3niNrKhxUefVbJev3kK64BIOOJrCCSQgHwcvBbnZWx3HWXdUbyyTjy13f1t+JC52J1tCM/3VBjS3gxn5N3wQqvLmqAQNIUHbphYgFR28oF+cHP/O6xSxRzNUFobfVC3oI0EQUGC1TtbT3S0TUjyYPNQk/nJGlW9jDjYUDmrPuZRo5ahdn7LPpH2Og6e59ljGLcR4azAGmGca1oL0bZm4yP1Pu5BOZkC7mKli7Ll5dhvULPC/MYx55SJ6FFpg7tYMfr/nK6zhT60Y7cljSqj1YmsNdTvjoL8ilPc9YBjzMtj0Ua+YJlt6sVr08YWadPaWIOtabkaqbqczLo73L0DWoB6Ey7DV4QoHOG2lIn84jI9fJKuxm5jCDmOYp0UqfLbcxp8W5HxXuG/YsmzpoteOAvxHaRzJPpp+X60gY0GfDZNIjdF8hnFFFzaiNdofquHPYv43q7gz8e55G2hSvrItLX4BRG2RWDmOq4CL0xjMhrKYGU6Z8rQqY7XIU8eQ92tqnGZS2ssOvnE1Anr98H0NFNShT/5Th5+DhcmY518OQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261102123227099003)(56012099006)(261009223027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(6133799003)(5023799004)(11063799006)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OUhGU3I1TkgwV2V3bExpNlVmOTlzc2pxd2FPdTlkMmMzaDRnekFBK0J0bnJU?=
 =?utf-8?B?V1JabU5pSTNUMVluekV2dkxJdk9xSGxPOGZROE5XbjdsZkxUN0pPVWtrNVJs?=
 =?utf-8?B?Zm1CcDlMMmRUWEt3MEVFbWtHYkxBdUI2UGVDejFnNlhncFlzcFg0ZDBXMFpD?=
 =?utf-8?B?OWFmdElncEdPYXEvUjA3aHg1QXUySDhXUDdDVDA4V1ExaEptZUNpL21mYVht?=
 =?utf-8?B?Tk1EYVRjSTRNSWlaTmQ2c1gxbHlaN2c4MkZ3WWprakhFTzd0di9tUlhxM2tR?=
 =?utf-8?B?bXBQd21Oak1sMzRmSG4yN3g4K3Vhbm9xUm11MU1JWEJvbVR5N2FzNk1VTUJD?=
 =?utf-8?B?TVRrelZ0RkphY0tEZHhHNWVjQ0FUQ25GcUJHSjBjaCt6bHlKK1Q0TWEwK056?=
 =?utf-8?B?NkJqanl2M3V6Nis0QTVnayt6QXFnRkd0WGJjajFMNW9lNnpsL1ZmNHgrc0Ev?=
 =?utf-8?B?WGN1SGJYTzI1b3FucTF3RjBwNWFsWDVkcURoMm5DeVIreVlTNkgzbFN4YkMy?=
 =?utf-8?B?K05lZStOSVJHWFpaZ2FyWXZjamtnL1ZyRUtEZjdndzAyQ1A2NFN6eldJd0xw?=
 =?utf-8?B?MlhqclBZSnIrdlloRUFLZ3hYRGtiQVNLeDIveWRxOXRvaklhdE8zQzdNOHdi?=
 =?utf-8?B?MHJKTlBSc0l1WW1UcytFY05zWGFDeDh2ZkZ2RnR2dXFGbjBGWmZVSVQ4aUUx?=
 =?utf-8?B?K0dEeXd1eCtRRTBIM2ZOOXRWeFZRUHNMU1YvQmhxRDkzWllieU9NMDRmMWlp?=
 =?utf-8?B?WkJ0TW9YMHhnU0hhRHlTbXRoUVlpYU9LUjBxV2lIaGJFdFhqUFd6WEg2NnVQ?=
 =?utf-8?B?aU1JaE9hTmZNaXFJNEdnYmZsS2l3dWFSZUY0b25FaW82VWt2ZE5VVXJqdXlS?=
 =?utf-8?B?ait6WEJVdnE2cmlGcFRiZ3kzWEFXMTFLL2sxWkFNZzN2ZW1BdGhJM1YrMXVV?=
 =?utf-8?B?Q1FuVlVqWTlpSmNmeDA0WE1PRjJpeFpod2FSRWRlMFNtbUZpaFdFQXgwR0J4?=
 =?utf-8?B?KzRCMmdESExvUmdNMHVOZlJVc3lzQ1Z6ZDUxK3RmdFlTdzRHMmhiZm40S3g4?=
 =?utf-8?B?OU1kRDErUjhmazlhY2hHV09Ma0Q3R2lMMWxWWDhhc3JyTERyNUNRRlVBc01w?=
 =?utf-8?B?MUhUWHphTlVpaGdWSlVrTjdwYzZJY1VLQXYxSi9hckVKTXlscUVqMVFYNlJo?=
 =?utf-8?B?bkpRamxvU2pxWkNIUFBBdGYycHh4UkZvSzRXRW01a0tqcG0yUFJUcDJ1djFi?=
 =?utf-8?B?dGVUS0xkNDlJMjF0elVsQ2xEbzJjRUUrVzRlVXdlTFdKWVhMdzdKRUFNclFE?=
 =?utf-8?B?SVBudVhkUHFoNGI5ME1xdTBwZVZaY1VaZ1VhUVI2WDUyR0VyWXE2dFQ5YVFU?=
 =?utf-8?B?cHdwQ2ZRNDl5eGh6NzAzN2EzWmVvd2hFRWdQWXlieHMzQXZud2lmY1k0UlFB?=
 =?utf-8?B?dDRWdHJHMDdsZXRCV29tZW90R2JCeGc5MENZTVk5a0FDVDVMZ1h0bUtBTnUy?=
 =?utf-8?B?RHhvaEtkRUpjVC9RZW1oQ3VyQnJ3eHM4a0dEVWhMUlUveUdPRFBKaW9GVWFC?=
 =?utf-8?B?WUxrMVNJRFRLd05pMGJKbnlBT29kb1RnUUNuWUpZVCt6WjZRd2hNRnRYT0pD?=
 =?utf-8?B?MDRPSzV0MUNwNHJZTWlwME03WnRZamRtejBrT0pONkdJU1JwZkxPMHdPOWM3?=
 =?utf-8?B?WmdLT2FpTzlEdmFHVlpJa25RenhZTkEzZUJZNlVCQWtGQWZ2a0pBRFFtQ2V1?=
 =?utf-8?B?NTU3Y1lZWTlpamFNa3VidW16aXBucGhPR2JyUFRWYUpVY2t0enZOeUZnR3N6?=
 =?utf-8?B?aTZUWmFLbkVEYnlsbTVCM2ZZemZvWEtSZ1dGMTc1K0c0L2FGK1d3YlBpcVFQ?=
 =?utf-8?B?VFU5QndZR29zRTRJZUVFeVd4eXBvWnBnRU1xT2d5VGE1Ykxqc29wUTNob05a?=
 =?utf-8?B?UUNpQnEvamxVeGdic2NkaFJEUUp4TEVSTTZRU0JneTh4VEdjK2lUeWZsakFT?=
 =?utf-8?B?SmV5b1dRNnFKMWhodnFZeVhrVUQ1MTdoZXZ2VEd5WTFIbURoTVJ0RFBzVjBp?=
 =?utf-8?B?a3pkUHB2eGVra0FmL2liUThIOVk2Qm1jRWp2R1BObmJ3UmN1enp6UkpaRGIz?=
 =?utf-8?B?bzZ3aTFFYkN1NUhjQXh3RWRaV2k1eWxXNnJHWXlRVE9xNWpTdUpvVUh3Q2lN?=
 =?utf-8?B?OWU4U3U0ZDZIS3ZNdnYrelhFY2lydFNKQU5jWTJ4Smo3TFpDTHJaZzZjcFBn?=
 =?utf-8?B?Q3hVRVplMyswS1h2Q3pBbGJJTm9MdGlWQXBZbms4YUYrbGo1N0UySHVGS0FS?=
 =?utf-8?Q?dsbiGHKpfl5B9938xT?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9474c39c-0038-44f8-e3d1-08df5ab92d5a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:39:08.8336 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Onbv6gxGXuOHgaozyI/USnxsCGjcI2NT3UE8nLEEHABiK2OJ3uMMenpkb3D2bpuc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB095375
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 15:10, YuanShang wrote:
> amdgpu_hmm_range_get_pages() faults a userptr range in SZ_2G chunks
> with no reschedule point between iterations. KFD does not bound the
> size of a USERPTR allocation, so a 119.5 GiB userptr (95% of a 128 GB
> guest) takes about 60 chunks and close to a minute in one ioctl.

Again clear NAK, I have rejected that multiple times now!

KFD needs an upper limit on the userptr size, working around the issues like this here is illegal and can crash badly.

Who is pushing for this change now?

Regards,
Christian.

> 
> On PREEMPT_NONE nothing breaks that up and the soft lockup watchdog
> fires:
> 
>   watchdog: BUG: soft lockup - CPU#15 stuck for 26s! [kfdtest:2072]
>    kfd_ioctl_alloc_memory_of_gpu
>    amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu
>    amdgpu_ttm_tt_get_user_pages
>    amdgpu_hmm_range_get_pages
>    hmm_range_fault
> 
> The allocation completes normally; only the reschedule point is
> missing. PREEMPT_VOLUNTARY kernels do not warn because might_resched()
> yields on the page allocation path there.
> 
> The loop holds only mmap_read_lock() and hmm_range_fault() may sleep,
> so rescheduling between chunks is safe.
> 
> Signed-off-by: YuanShang <YuanShang.Mao@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> index a7d13e337d84..3bf189e73cd7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
> @@ -207,6 +207,7 @@ int amdgpu_hmm_range_get_pages(struct mmu_interval_notifier *notifier,
>  			break;
>  		hmm_range->hmm_pfns += max_bytes >> PAGE_SHIFT;
>  		hmm_range->start = hmm_range->end;
> +		cond_resched();
>  	} while (hmm_range->end < end);
>  
>  	hmm_range->start = start;

