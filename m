Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF02606A33B
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 13:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lDXBOTyZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4404710F8BE;
	Tue,  1 Dec 2026 13:44:02 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013045.outbound.protection.outlook.com
 [40.93.196.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9F6510F8BE;
 Tue,  1 Dec 2026 13:43:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V5m0O4UzU6/T+VV6e/nqDUe7erRL2oBBKh4nm/BQZ1hfzStQTtJspOmvUDU40bdn2WQXH7pAs/GjHCgIq7UxjtmJeeZaxoH7Kqu5VVOSWEWJXO2jSOCNo3AyPMd8pA2c7Ub19wxqy6JQYw7Avbrg2UFAsh3sMf9PTk+gaNURXMsHbMCeXMgrELEWQ8Ir7glbIzJfK6ZyiGupjYNVr921tswHBOrnrpZoh5oqTpr1LXcRLnKdm3wF2gr+NvjVk3pxeR2UIAjx3niQKcz9P6JhLHjDbT0/fEjSY0WHWGEN7wERqYJyedG04BbczJmOvDWdBj3jrY9ZP4EP5oqkxeIxxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p8p9nPJMQ19ZgCNiy5n1R4hjuG2gdpx7RvL6UxrKqDY=;
 b=JFBpJUVgbHYujRKWuY/B7L3kPIDNnVo4wB5efCH9sO+MWd8c+UzFtuieJn6E8e9Qkft66tcdEM0/SManHv4ZIfxDA6v8sG5OyyUM3TilhOGY+/lbXT3Bc6H3APvnJs7LggqY7F7UoRL0hXBmbLHqlLRExka3nsALhvsvhlh08J7g0LpMyicTdLTeHByo8vm3qm7q8GioXSRtn+avD7kFA4ZyqHaeQ6rvx93phdebIkkA7yrui03cXWq/YvGsPLMoglerfTJJ6RJg04sDEHJ0NbAhgYonB/N+EB1lPYOJRNGT7O3xSGjXmH2g9sj2OR2Nxj3gMpH7S8uAvclCh5YmMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p8p9nPJMQ19ZgCNiy5n1R4hjuG2gdpx7RvL6UxrKqDY=;
 b=lDXBOTyZ1vksK4jhkeDokaZvSa44h3+b6LTUH575JD5FfktZjZpFccXwb0ulmBlTTdJHPOwMacYRStBzROC+rg28r/TMI7YHnJlHMFqD98i1Uu0IEfKMSERSolS4nGUBuAuHJ1lNIGE0Gd4oULREuJiWdHF97Ed72AE+3HZVIUA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by LV1PR12MB123218.namprd12.prod.outlook.com (2603:10b6:408:516::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:43:52 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:43:52 +0000
Message-ID: <1970f922-e15d-4982-acc4-2b3f09cf0ecb@amd.com>
Date: Tue, 1 Dec 2026 14:43:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] dma-buf: dma-fence: Fix timestamp misordering
To: Philipp Stanner <phasta@kernel.org>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Shahyan Soltani <shahyan.soltani@amd.com>,
 Ruslan Vagner <rusya92266@gmail.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 Gustavo Padovan <gustavo.padovan@collabora.com>,
 Chris Wilson <chris@chris-wilson.co.uk>
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261201091712.716354-2-phasta@kernel.org>
 <20261201091712.716354-3-phasta@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261201091712.716354-3-phasta@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0062.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::19) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|LV1PR12MB123218:EE_
X-MS-Office365-Filtering-Correlation-Id: c1a4afab-7613-4823-ff34-08df4fb122dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|921020|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021123027099003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info: AH5AgSNetlssXuerAItU1QpTRqqZNfdlz68X/ttZyvCm4iL4YQAPvxaqpCEtGU91l/DhMilAKg/fygZCSR6NpmYgGOGwqnEAn3C8FpUHVaGmxZwR2QbxBI0nF7CYPJFu3tkgloOhgfBnzMGfWJtg1OlbI/NSvrrkbDNtVQEr/Yr1aoluLzj5G53kmNUEBYygpq/ZzzPncU2HA24enh9vKrwsclqm/Blz10IbxyBdHOA2Vr0LGJBJYBp/ZeFu4i71L1NDSytHNfkWrz3GKM82KBmB6XsqUd82vtPvJO4OaCGU0Gv/L3BsXwMn0tmJG3udaQEubejV99PuI5bYb96h4MmiO+zWwSEo13ESk2jQSiFp7QY1O99OF7TuKkHJGzbEo0Oy1/yE3AJHNcfEo8VovYNAGxzz9YyQDUwm2/4wWlO2HZAdZ/bKTJyLjLCpvPxipGp32/yyGSPSgfqo+OE8o7o21psN7xSigLueN1YN/NG+iiVnPIXJLJnF/ac3TLYfHeVI5Z4bCGNu1GiUAvM/KlI9wvlUyXZHOEkB3Y7HYpasrrYkNQhhxFG0o+iGMJhRHFZQ4w2CE6BS/q1TzOe3NuK8iHsM1AgC6nel2r3TOTcI6SEiB9EDyEqUcxvyuSvQuAzMRA5zsJPB680P3P7DV2FbvyADalIflokwBlfxpPm0E7KjVrUtrP67PS2vr+iP1qbuXbVY+BimofQvH4A3dQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(921020)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006)(5023799004)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TjlWWmdHa1Y2bEluazdhVTRHOE40TUs3RXZSYUlJZlNXVCtYNlZ1RzQyeEZZ?=
 =?utf-8?B?ZitWdGtvcSt3KzlWYkgrckRIbFJ4U1V0R0xFdGpadUx6VEVwU3pzMzltaVZu?=
 =?utf-8?B?L2d4Q21qcFBqdTRLQ3llUjFmMjF2VFdOanprcnVWTHE3aWpPL2o5a1A3OWQ2?=
 =?utf-8?B?S0xoRHBjV1YyMjlINWZLSjRUbXpZS05wbmRBSDlZOTBUV3hGemVxYVhLeC9a?=
 =?utf-8?B?bmlHWFFiQytoelgwcVUwaWx5RnRlcDJqdlZnOHpoWi9pSWYxSHNSZEFsRTZK?=
 =?utf-8?B?NXNsb1h3bGNXcjdoamVmZURqait5aytCYXc1SGJ2dlFGWkFNSnY3bnhnbkhP?=
 =?utf-8?B?YTE5MFE3ZW5OdzNyZVZ0TG9QUGt0Nld4TVJCVGd2WkhpdE5UUks5S1dsTzhr?=
 =?utf-8?B?NEVCRlQrb3RtbFFTUXB1WE85S1NHTzZycVdzZjVsTXdFZHlQT01zSDRMdTNV?=
 =?utf-8?B?R2d3MGFJY0g1a1NCRzBmU21DeEl3ZTdGSFliZmZhZXFVaGl5Vk1NYy83cGVR?=
 =?utf-8?B?WXRZK0xRV2VEYnJkdUNleXFveEUyV09ENHVxeHRkdUk5VWwvYTdNVUI2aitl?=
 =?utf-8?B?V1d6NUJTMkp6UkVpa2VITmJtbnAwSklPU2dCMHU3Mm0wT1RaMnVhbG9JNUly?=
 =?utf-8?B?RTZ3VGVRVTFHWXp6QWt0V09WSWxzVnJCVlU2bTFHTjFKM0NLYU9QbExQRXda?=
 =?utf-8?B?ZUNrNjcxaWN3bEtkL1VRNVhWNlE4YzdySU9seThqS2NVR0krMVk5VkN1UE5I?=
 =?utf-8?B?UFBJalhOZWJlelJjVVR3WVRHcXFvWlY5RDVudEpjcTVBQXY2bWFQak5sazVW?=
 =?utf-8?B?ZURiaTNMZ0NRSDI2MnRUbTZUZ0creVZzMWtJejc5YVVINFU4MGliWHp2ZUY0?=
 =?utf-8?B?KzJrZ2JycU5ZSGszNXlOTkxHQ25tL3ZReGQ5OWVoNUQyUmxQS3ZORFlVS0NX?=
 =?utf-8?B?SzVVelI1a0h4N2xuRUJVSEhtR3pvQmJ5U29xNjEwa0x2WDBnMk96SnYwNjk0?=
 =?utf-8?B?VFdvbmlxQkpPM21SbUN4Qk40NzhrR3ZmVnQ5R2k5YUxCY0lROHZEZE53YzB5?=
 =?utf-8?B?TXNqNWxqKy8yZGNIT0JYakVNZ1Nqcm5yQ3g2SHRNOTNGeWYvU2xyZC9OWVQz?=
 =?utf-8?B?Z055OU1jRzRrT0VyR1BRZDMyS1luQk44U1laaDJhMnJ0RERKUTJuUUNUM3cz?=
 =?utf-8?B?dGVaMmtGZ3UzU0hMZ1ZnTHN5cjNNYWpsQitaVWM3ZlpwbzhGVWFER0ZpQXVE?=
 =?utf-8?B?d3d2aEdPS3VLK2lGZ3FnYzZmdHoxL1pYcXd6c21ZVEVmV0d4akpxYlUzZGZP?=
 =?utf-8?B?azdFQzB1ZDc1MWUydlY5c1hmRXI4T040cFY4QWdwYlZMVDJFUEhlT0Zjajl6?=
 =?utf-8?B?RG96Nm1FejJTNEhxeGg5b2FYQlNQeCt1ZUU4MTZvdS9Pb1REVDFLeXhOcHdr?=
 =?utf-8?B?MXlvbzBweklkNGVsbkk2QzRmOUx4TVYwd3BPem9sTG9wUWJReFhqd1ZBUTIy?=
 =?utf-8?B?ZENoaTBYcG5yYURjSTV3L2RkVmFYR1ZySWZmWXo4ajFTMVpSUWRQaGJSZWhv?=
 =?utf-8?B?ZjNQeHZBSlpnV1dValIrTk1JZ0V1VHAzb2hmNld0N3lvd3RIZXNUdENWSnJ4?=
 =?utf-8?B?cE9YeS9KYkdGT29nSVBZN2FtVWE0d1ZnakRWMkR2NUZHSEZsZ0JQVG8yOVkx?=
 =?utf-8?B?VjNSQ1ppbEJOWlBuYURFME83RkIvUDVJMlNoaEJncEpMdDZqUTJtcGNEcElq?=
 =?utf-8?B?QzlTVTJPbGpKeG5zUGRGU1MzUDRiSHZCTnJNbGR5VXY3K2Q4bDUxYVdteVNP?=
 =?utf-8?B?RWZsRWIzMnFCMWhmaVY1bkdpc2Y2WUdoR1hUUy9acG5qUnJuRjRaZ0cyNTls?=
 =?utf-8?B?T2l4MnM5M0ltL1NVaXdyU0pVNXFhbHJwYndWdmJSSm0rZFNubENsNHkzbU5s?=
 =?utf-8?B?STJBcWsxTytRcnBCQXNHZlpmVDZoaWo3eEFSTUFCTjRFQ1RkMUtaejkweTZ6?=
 =?utf-8?B?dEtsTmd0SlRDMXlaYS9xTHpsRWN6em5STDh3a1BJd0dqN0V1dUJBUXM2cmdq?=
 =?utf-8?B?djBDTHJEanQzVFRRRit1QWlLemJhallLSHVvK3ZxNmF0R2JyMmNVS2FzMmZz?=
 =?utf-8?B?c3M4d0I2N2RBZmk4OXhrZ0U0R3dvRXQvdmIxQ0pHMlAySkhIUjBwalowN2tT?=
 =?utf-8?B?UkJqSi9SYXM2VEhTT3ZkMzhHcmxqcm1MUWU2OFVNY05oU2ZISHBkK0tCSk1F?=
 =?utf-8?B?aGM1bmJsR1NJK21QR29lSG9VOFYrMHUyUGZ1WHppcysxS0xQVkU1YTdtQTBK?=
 =?utf-8?Q?WTl7e/2KFDJUDtxtYR?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1a4afab-7613-4823-ff34-08df4fb122dc
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:43:52.4914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mZuUJdtd1ASWm/FYfAoe8y9r9IN4OhzMx8ZUcxHV28HYUbaQV17K7hUCS0AERns3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB123218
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

On 12/1/26 10:17, Philipp Stanner wrote:
> fence timestamps can be written and read without any memory ordering
> since, presumably, forever. This can cause real bugs for parties whose
> algorithms depend on valid timestamp values.
> 
> The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
> to be read as true before the union containing the timestamp actually
> gets the timestamp set. Thus, a reader could interpret the list-head in
> the union as a timestamp value by accident.
> 
> So currently, both direct users of dma_fence_timestamp() and parties
> that check the flag DMA_FENCE_FLAG_TIMESTAMP_BIT manually rely on UB,
> which is especially likely to produce bugs on weakly ordered
> architectures.
> 
> Fix the problem for now by adding appropriate memory barriers to ensure
> ordering.
> 
> Cc: stable@vger.kernel.org
> Fixes: 76250f2b743b ("dma-buf/fence: Avoid use of uninitialised timestamp")
> Signed-off-by: Philipp Stanner <phasta@kernel.org>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  drivers/dma-buf/dma-fence.c | 9 +++++++++
>  include/linux/dma-fence.h   | 6 +++++-
>  2 files changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dma-buf/dma-fence.c b/drivers/dma-buf/dma-fence.c
> index bd58688b81a7..ccb8258690f7 100644
> --- a/drivers/dma-buf/dma-fence.c
> +++ b/drivers/dma-buf/dma-fence.c
> @@ -378,6 +378,15 @@ void dma_fence_signal_timestamp_locked(struct dma_fence *fence,
>  	list_replace(&fence->cb_list, &cb_list);
>  
>  	fence->timestamp = timestamp;
> +	/*
> +	 * TODO:
> +	 * This is a (temporary?) fix to prevent misordering until we can
> +	 * completely remove the TIMESTAMP bit.
> +	 *
> +	 * The counterpart of this barrier is the test_bit_acquire() in
> +	 * dma_fence_timestamp().
> +	 */
> +	smp_mb__before_atomic();
>  	set_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &fence->flags);
>  
>  	list_for_each_entry_safe(cur, tmp, &cb_list, node) {
> diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
> index 64330bf52561..fcfdf302f1d9 100644
> --- a/include/linux/dma-fence.h
> +++ b/include/linux/dma-fence.h
> @@ -718,7 +718,11 @@ static inline ktime_t dma_fence_timestamp(struct dma_fence *fence)
>  	if (WARN_ON(!test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)))
>  		return ktime_get();
>  
> -	while (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &fence->flags))
> +	/*
> +	 * The test_bit_acquire() calls order against the
> +	 * smp_mb__before_atomic() in dma_fence_signal_timestamp_locked().
> +	 */
> +	while (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &fence->flags))
>  		cpu_relax();
>  
>  	return fence->timestamp;

