Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060CC606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 16:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=viycXtWr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D3C710E59A;
	Thu, 17 Dec 2026 16:44:06 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010015.outbound.protection.outlook.com
 [40.93.198.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0730E10E59A
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 16:44:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E14ExtHlwPZiUI7pVom7DofICDcm0llpJbfIIGiEOYW2dtPCJRqhnZwdmAttA8I/4zLjlenTQBHHU4/SGlEpu1ZEN1sEam29nS/TCj7sZsT6SFMvwYACrXg1uVefhy1NC7IHi4ho/sbNe5metIADfBAp4u67P2TXQMfPoa5ra+8lEvaZTl7uDd/sGxHpupycC9ZU0pkfTQMHgalEEmP1tJC3FOMqzgDhS39Bqg0XNo2LYb9ZSPqTV043Ci7cnCkBmH2zJL3VxTrHxDoJqba9HK/3bysTHIhN4HuONVheB9IxdnaEmxqkvPE7nkk44rYXQQ3k7NRNsS7NNq2vCgqIgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YywlKTtmwMa68O53yBgxZeobVj9szYzYEzGPfLB80q4=;
 b=pAqSsjMG7zxWm9X8aQWg2Np3cvp5b3rjz03ntY74BacsVJ178kCIzm9COylAzi0mBsrjgmWXMjIn7LTGnIFdaecU88YQgtQy7RqDJW4gGfMJ0AXQPerYw+w1V+Z69beF+/sLRu8bagst8j+1UTDLH78iePAW/OVz7o+O+kORynH3GajZbVI7WlC8uMDLAbkrH/FweAl6i8NBsZ+W/pQR68YipzTvJQIuIZFprFdwQA4wpgVafT8opfofSp/ygOoxLbogvV8TN3Vl9uruMq8pNCPgoyiRD2TCRTsvy1hBi/J4VyaCpjb+XMxrKi1ZpONi7OzmptwAmd82XLBcDdmugg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YywlKTtmwMa68O53yBgxZeobVj9szYzYEzGPfLB80q4=;
 b=viycXtWrobO48Fm/1ZYEOAGErhQH0Hfgjr5+rOEGzpHH/ge83gyJVrl5RFSA91RWrrtExSY/t3MwnVZG/pq8/puG6LYurmJLcfRszaehzC6/JW9p3ZFCPXvIcuhmPpQxZBHTDA5ozwbM1YJtkfCklLk9d2ZmHdhK+4UWojS2Afg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by IA0PR12MB8974.namprd12.prod.outlook.com (2603:10b6:208:488::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 16:43:54 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 16:43:52 +0000
Content-Type: multipart/alternative;
 boundary="------------jJbTCFfcGS9JZy8fSkBmAcKN"
Message-ID: <ea6f6186-5b7b-4c5f-92bb-fd826278b130@amd.com>
Date: Thu, 17 Dec 2026 11:43:50 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/3] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after
 resume
To: sashiko-reviews@lists.linux.dev, James Zhu <James.Zhu@amd.com>,
 amd-gfx@lists.freedesktop.org
References: <20261216152906.417388-1-James.Zhu@amd.com>
 <20261216152906.417388-2-James.Zhu@amd.com>
 <sashiko-outbox-273369@kernel.org>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <sashiko-outbox-273369@kernel.org>
X-ClientProxiedBy: YQZPR01CA0051.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:88::25) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|IA0PR12MB8974:EE_
X-MS-Office365-Filtering-Correlation-Id: 46bc62f9-c259-4d7b-a51b-08df5c5cee77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|56012099006|11063799006|5023799004|4143699003|6133799003|261009223027099003|8096899003|261022105027099003|18002099003|22082099003|261022115727099003|261102123227099003|261028144727099003|261022075727099003|261026135527099003|261021133027099003|261026121527099003|261021135927099003|261022113327099003|261021123027099003|261021121427099003|261021130227099003|261026130827099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: CGyGLMkT3LSZ//+LP/zycUgsddrdCWv/y7r4Bkq5AOicOt3gMGWAqLc7Ki1+deYA9GmGvqIyRY7zfMMcsdWBpR1xo9Xlew4iFWQBeXPg/Ml9tiaIGCxpDYkdyahOAGlNxE5QeahUyabyEBGpk85DpvS/pbJHF8vWiuWydnGa3LnC+zPOh1KMA3U3CrXUvSPEM9Ev7Y1ObvK0cB+P3gxArNhuEcGtYUd3NABGvedA3s5lwVKOKrbQ9RdJHdJ1L1piXPiPoQl3a6WBtVQXvuZqNTU+Bf95FC+zckIP/INm9hhpcpSnm8BkO8IXiggucmSc/ByjOFVpCqF450XYhq1Jk6y9vY3EU5ncoL/+xkisvt6fyn63om7c71HHfd8CgZltWKgZL+kbt1HYi/1B+b4zWkRp12a488nTWLFgZX1HQ9d1Dl6TzAhrSLxH46GybIwt0Jei2pc1Bn16ZpA4QnI9cumNmF0wj1VJlNT2SntzjJyGpl7GBmOz7wV64Vy343144yyN24OMZ8m6aQZU6FAEEZOvhJUp+jlnn63HSBhBB9IDw68eEU0Ojt1Ah6Ib7XOGxclNc8H8JzXOWaEnS6/KmV2bAlBoYOrGzzeAaj06YUmtT2hlrFFYnM8wkc6ed2VobgTffmt05nM7tN/AcImKKR2uA8BcOA2NH4EPbjULLv0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(8096899003)(261022105027099003)(18002099003)(22082099003)(261022115727099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026135527099003)(261021133027099003)(261026121527099003)(261021135927099003)(261022113327099003)(261021123027099003)(261021121427099003)(261021130227099003)(261026130827099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a0cweUJpeTAvN0N2cld1NmF5WDMvY2pHVFdVL214Zi8vTzM3NnM0TnNvdnRO?=
 =?utf-8?B?UUc2NTFVWWNRZXhQL2JJZ3JwUFdhQ29nQTliYjRFNThHMGM0cU5YUHhWWkla?=
 =?utf-8?B?VUR4czVLQkpzcDNtVWQxYjBZOWpIWS9NTklFMW5kYVkrT2l3bzlrUTU4cVZx?=
 =?utf-8?B?NXVwM2NRcEpvWkpLdG0ySy8rellmR01xV1c0SWRDNmw2YVZudWF3UjQrWlEr?=
 =?utf-8?B?L3hvdUdJeEZoQjJMNFIyOWY2MVI5WWFkNFFkTFhuRXhmb1VIOUNsY2E2aXpa?=
 =?utf-8?B?bkhERDhTVEJKb21RajJvMFpTVjdWelNpcy9YMkJWTllBbjl5ZTBrSVhmcGZ4?=
 =?utf-8?B?NldTdVU1QWN2eU91akZyYWdsYkhramxtbnFnazBLRDVlczZ3bm91MHRzV2xS?=
 =?utf-8?B?eTV6Nm94c0ZYWm5hTVRhV3VoWFhwOCt2WWowSHNFTmJRcFU1Z20zMENCNVNu?=
 =?utf-8?B?REpSbnpDRlNFRTB6ekZmemVwSUVJUUhlbEcyWWVvbzkwYXV3SWNYQ05oelVu?=
 =?utf-8?B?NEhITHhsbHFBRnpOWHNKNUs0WnRTUk1BUHJQeVJwcHQ5ZS9id2hyMkhiclUy?=
 =?utf-8?B?bmZZalRTSlJMTktxTG9iMFhHMHNaTE1mYVVXOUZnczJ5QmQ1SU8xN0xlbjNH?=
 =?utf-8?B?VGRaRWY1WkY1WDVWYWV1WGpCU0plVWFZbm5vdGZ6K3F5emgzbjRmZFliQS9H?=
 =?utf-8?B?UnhtZW1xOHdOY1dxTHhLV05ZU0lFMmtpVlgyQkJZdEx4VUNrRUhUOEFjVjli?=
 =?utf-8?B?eFVKSHhQSExXVExYYVpBai82VDZiSTlNSVMwTVI0cWMvdFJGN2hMWWFWeUxZ?=
 =?utf-8?B?NXhRVDJhK2xLbStER1czWm5mL04yOHBhQlYvT2tNcFV6RWxVTUg0c25KNzBD?=
 =?utf-8?B?Nm5xSjNoM0tGcmwxc085ckpXcnJJQjFuL2IxLzEvcG5SM2JiSnZ4VmpLSi9G?=
 =?utf-8?B?OGhoSGlUVXFXUG11RWRnUzdZN0xOZlMvUTllSTlRSXdiVTRGQU5xWjNMN3dw?=
 =?utf-8?B?SnJmdGFnQkhUbjFZa2pvWlVBSUsxakJFa3pZYXpsSzAvSFpObHZ2eElQK24y?=
 =?utf-8?B?b3FyMVN2YVpwZTdXVjhXUkxRWjBUa015K1IzMmMraEZlY2VOZVlPaXRadXIw?=
 =?utf-8?B?bGdZaTljWmtuUmNJZGtDakJmdE14ZXRYQ3pjMkxBeDJoQ1FFRkVYTGlUZGV2?=
 =?utf-8?B?c2hVMmtNUTFVMjV6Qmdsblh6bENuY1FwWlFwZ0pPRnJuY0IrdXRKU3NYQWwx?=
 =?utf-8?B?a2c1bFo3a0Jka2hTQklGbFRIVVR1NnNIbkY0bGM5Tm43Z21kRnlaWFZuYWFw?=
 =?utf-8?B?TTN3ZVVRK2lBRk1ENzlVMVc5RVVWTWdFMW5hamxDc3o3NE5UYVRpUWtLQ0U5?=
 =?utf-8?B?VkhYUEphM1dEbGw0LytnSVRqSmhGYUpGcUlJQ09Xa0ZSQm9oTndoQk56TXo2?=
 =?utf-8?B?WUFFRFJtQmxUZnF0cTNtQTUyakcrUEdrK1Nxb0R5QjBQbkFGVElsMFpTNkpW?=
 =?utf-8?B?UVBkdjhncVBWcVVLRmdIOHBFdHBXQm9wUmRUVmFPdVlBWHlWb0M1NEJ0UnV2?=
 =?utf-8?B?WEoybFFxUnVWbDJlVnYwbkMrT29hZGVVYnRCQ1Z2VUx2cVdLWnlRWXBGN0s5?=
 =?utf-8?B?N25SU1FmWmt3Y2hrNFRyeWdRS2g2WGpndEVTbFg5aUFXK1RBUjgvRVVFblRq?=
 =?utf-8?B?SDFVK0NLRjVRQ1BlU3Vra25kZXlZTVZCVmV2czdBYWI0Y0RjUGtEV2JESk9l?=
 =?utf-8?B?Lys1dFNUVXdlZmVrU05zVXpSeVByR0xWZzRNVU1pR3JZbGw5RTFjUkdybC91?=
 =?utf-8?B?K3VIejZZTUtxY2xOenpXcWxobkc3WTIycnlNVG5pNExiRkw5Wkk5eU9tTGZO?=
 =?utf-8?B?TmtDdnBJVDZOZ0xSOG02QmN1eThwVjdWd2dFODVwNVJUNjFYczBwOC9HdHpJ?=
 =?utf-8?B?VFpvOHhBSnVNK3Y5azI1NEgyc3JZVWkyYUJ1cXBUY08yWnEyZHdaYVJ1Tk00?=
 =?utf-8?B?aHBSbzlZN1BQKzBPSHJaK1pMcUh2dWFtcUwrL2lsRVVhSkVFa0Vsaiswcm51?=
 =?utf-8?B?d0JDcFdIK3N0RDdLVVpLcXZVNi9rVThFRWNSdmFUWHRrZ1pqSUpVaEJtbm5U?=
 =?utf-8?B?Y0Y3dSt3V2REMjRpSS83UmNqdHZrc29oM2hCSU9YWWl3VDg4dFo0ZzhLNHdP?=
 =?utf-8?B?OUFuOXluODJHWlNNcWZLTlNUYk80Z1d5bTdiVnF2ZVJHVVlvRXVWWFo4M2Q3?=
 =?utf-8?B?RWF6aEZFQ1RVdVRUMHJDWTd0UnZDeWFiV0ZMaHduZElFU2ZuYzNha1V5anBD?=
 =?utf-8?Q?pz/KIl49Dhk0TM08yY?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46bc62f9-c259-4d7b-a51b-08df5c5cee77
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:43:52.1536 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PPEKfXDYTZxjTVknwdFnQkhzbFqN8vBVEWwxe5tP95w3uCdVT1i8MoJx9C0OWRwx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8974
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------jJbTCFfcGS9JZy8fSkBmAcKN
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2026-12-16 10:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] drm/amdkfd: AB-BA deadlock from kfd_processes_mutex on runtime
>    resume
> - [High] drm/amdkfd: use-after-unmap and NULL deref in
>    kfd_process_restore_cwsr()
> - [High] drm/amdkfd: VRAM CWSR writes and HDP flush without runtime PM
>    ref
> - [Medium] drm/amdkfd: data race in kfd_process_restore_cwsr() clobbers
>    TMA/CWSR
> - [Medium] drm/amdkfd: kfd_process_flush_cwsr() skips HDP flush under
>    reset_domain->sem
> --
>
> commit 8a9f187d2775f05f7f28544d113eacbec9971a11
> Author: James Zhu<James.Zhu@amd.com>
>
> drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after resume
>
> This commit saves the first-level TMA fields and rebuilds pinned VRAM CWSR
> buffers in kgd2kfd_resume() on system and runtime resume, and flushes HDP
> after CPU writes to VRAM-resident CWSR buffers.
>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>> index 2200f5c7c38d6..282b2ae0afb4b 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>> @@ -1134,6 +1134,15 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
>>   	if (!kfd->init_complete)
>>   		return 0;
>>   
>> +	/*
>> +	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
>> +	 * it before any queue can be mapped. This runs on system and runtime
>> +	 * resume, and in the unwind of a failed suspend, where it is merely
>> +	 * redundant.
>> +	 */if
>> +	 (kfd->adev->in_suspend)
>> +		kfd_process_restore_cwsr(kfd);
>> +
We could limit CWSR restoration to system resume and avoid rebuilding it 
during runtime resume, assuming VRAM contents are preserved across 
runtime suspend.

This would avoid acquiring kfd_processes_mutex during runtime resume and 
address several of the locking and concurrency concerns raised by Sashiko.

if (kfd->adev->in_suspend && !kfd->adev->in_runpm)
     kfd_process_restore_cwsr(kfd);

With this change, this patch is

Reviewed-by: Philip Yang <philip.yang@amd.com>

> [Severity: High]
> Can calling kfd_process_restore_cwsr() on runtime resume cause an ABBA
> deadlock on kfd_processes_mutex?
>
> Before this patch, amdgpu_device_resume() passed resume_proc = false on
> runtime resume (adev->in_runpm), so kgd2kfd_resume() never acquired
> kfd_processes_mutex.  Because adev->in_suspend is still true during
> runtime resume, pm_runtime_get_sync() now takes kfd_processes_mutex while
> callers such as svm_range_set_attr() hold process_info->lock and VM/BO
> dma_resv locks:
>
> CPU0                              CPU1
> ----                              ----
> lock(&process_info->lock)
>                                    lock(&kfd_processes_mutex)
> lock(&kfd_processes_mutex)
>                                    lock(&process_info->lock)
>
>   *** DEADLOCK ***
>
> CPU0: svm_range_set_attr() -> svm_range_map_to_gpus() ->
>        kfd_bind_process_to_device() -> pm_runtime_get_sync() ->
>        kgd2kfd_resume() -> kfd_process_restore_cwsr()
> CPU1: kgd2kfd_resume_process() -> kfd_resume_all_processes() ->
>        amdgpu_amdkfd_gpuvm_restore_process_bos()
>
> This also inverts kfd_processes_mutex against mm->mmap_lock, because
> kfd_create_process() holds kfd_processes_mutex across mmu_notifier_get()
> (mmap_write_lock), whereas svm_range_set_attr() and
> svm_range_restore_pages() hold mm->mmap_lock across pm_runtime_get_sync().
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> index a5ec822077b61..485b24b30526f 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> @@ -1582,6 +1582,74 @@ void kfd_cleanup_processes(void)
>>   	mmu_notifier_synchronize();
>>   }
>>   
>> +/*
>> + * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flushes
>> + * HDP anyway, so skip the flush while one is running.
>> + */
>> +static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
>> +{
>> +	if (!down_read_trylock(&adev->reset_domain->sem))
>> +		return;
>> +
>> +	amdgpu_device_flush_hdp(adev, NULL);
>> +	up_read(&adev->reset_domain->sem);
>> +}
> [Severity: Medium]
> Can kfd_process_flush_cwsr() silently drop the HDP flush when no later GPU
> reset or HDP flush will run?
>
> amdgpu_device_gpu_recover() keeps reset_domain->sem write-locked across
> amdgpu_device_gpu_resume() (and amdgpu_device_reset_sriov() on SR-IOV)
> after amdgpu_amdkfd_post_reset() restarts KFD, and also skips the hardware
> reset when the guilty job has already signaled.  A KFD process writing
> CWSR/TMA in VRAM during that window skips the HDP flush, leaving writes
> unseen by the GPU and risking a hang or missed trap on context switch.
>
> amdgpu_debugfs_test_ib_show() also write-locks reset_domain->sem while KFD
> queues remain active and unlocks without resetting the GPU or flushing HDP.
>
>> +
>> +/*
>> + * Write the CWSR trap handler and the TMA fields. Only the kernel writes this
>> + * buffer, so this also rebuilds it after VRAM lost its contents. For a buffer
>> + * in VRAM the caller flushes HDP.
>> + */
>> +static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
>> +{
>> +	struct qcm_process_device *qpd = &pdd->qpd;
>> +	struct kfd_dev *kfd = pdd->dev->kfd;
>> +
>> +	iosys_map_memset(&qpd->cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
>> +	iosys_map_memcpy_to(&qpd->cwsr_map, 0, kfd->cwsr_isa,
>> +			    kfd->cwsr_isa_size);
>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
>> +		     uint64_t, qpd->user_tba_addr);
>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
>> +		     uint64_t, qpd->user_tma_addr);
>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
>> +		     uint64_t, qpd->trap_debug_flag);
>> +}
> [Severity: Medium]
> Can kfd_process_device_fill_cwsr() race with
> kfd_process_set_trap_debug_flag() and clobber the TMA debug flag in VRAM?
>
> kfd_process_restore_cwsr() holds only kfd_processes_mutex, while
> kfd_dbg_trap_activate() holds only target->mutex and takes no runtime PM
> reference on unbound pdds.  Because kfd_ioctl_acquire_vm() leaves
> pdd->runtime_inuse false, runtime resume can overlap the debug trap
> update (and debugger teardown via mmput_async() ->
> kfd_process_notifier_release_internal() can even overlap system resume):
>
> CPU0                              CPU1
> kfd_process_restore_cwsr()        kfd_dbg_trap_activate()
>    lock(&kfd_processes_mutex)        lock(&target->mutex)
>    kfd_process_device_fill_cwsr()
>      read trap_debug_flag (false)
>                                      kfd_process_set_trap_debug_flag()
>                                        qpd->trap_debug_flag = true
>                                        iosys_map_wr(..., true)
>                                        kfd_process_flush_cwsr()
>      iosys_map_wr(..., false)  <-- clobbers TMA debug flag
>      kfd_process_flush_cwsr()
>
> In addition, kfd_process_device_init_cwsr_dgpu() publishes qpd->cwsr_map
> before setting qpd->trap_debug_flag and calling
> kfd_process_device_fill_cwsr(), so a concurrent restore can interleave its
> iosys_map_memset(0) with the initial ISA copy and leave a partially zeroed
> trap handler in VRAM.
>
>> +
>> +/*
>> + * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
>> + * VRAM. kfd_processes_mutex keeps the processes in the table from being torn
>> + * down. Nothing serializes this with the ioctls that write the buffers, user
>> + * space is not frozen on runtime resume.
>> + */
>> +void kfd_process_restore_cwsr(struct kfd_dev *kfd)
>> +{
>> +	struct kfd_process *p;
>> +	bool rebuilt = false;
>> +	unsigned int temp;
>> +	int i;
>> +
>> +	mutex_lock(&kfd_processes_mutex);
>> +	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
>> +		for (i = 0; i < p->n_pdds; i++) {
>> +			struct kfd_process_device *pdd = p->pdds[i];
>> +
>> +			if (pdd->dev->kfd != kfd)
>> +				continue;
>> +
>> +			if (pdd->qpd.cwsr_map.is_iomem) {
>> +				kfd_process_device_fill_cwsr(pdd);
>> +				rebuilt = true;
>> +			}
>> +		}
>> +	}
>> +	mutex_unlock(&kfd_processes_mutex);
>> +
>> +	/* The GPU must see the CPU writes to VRAM before queues are mapped */
>> +	if (rebuilt)
>> +		kfd_process_flush_cwsr(kfd->adev);
>> +}
> [Severity: High]
> Can kfd_process_restore_cwsr() write through an unmapped or freed
> qpd->cwsr_map, or dereference a NULL vaddr_iomem?
>
> kfd_ioctl_acquire_vm() holds only p->mutex without kfd_processes_mutex or
> a runtime PM reference.  Because amdgpu_driver_open_kms() leaves
> vm.pasid = 0 when PASID allocation is exhausted, kfd_process_device_init_vm()
> can hit err_get_pasid and tear down cwsr_map while p is live in
> kfd_processes_table.  kfd_process_free_gpuvm_map() unmaps and unpins the
> BO before clearing cwsr_map:
>
> CPU0                              CPU1
> kfd_ioctl_acquire_vm()            kgd2kfd_resume()
>    lock(&p->mutex)                   kfd_process_restore_cwsr()
>    kfd_process_device_init_vm()        lock(&kfd_processes_mutex)
>      ...init_cwsr_dgpu()
>        cwsr_map.is_iomem = true
>      !avm->pasid -> err_get_pasid      if (pdd->qpd.cwsr_map.is_iomem)
>      kfd_process_free_gpuvm_map()
>        unmap_bo_from_kernel(mem)
>        iosys_map_clear(map)
>        free BO
>                                          kfd_process_device_fill_cwsr()
>                                            iosys_map_memset()
>                                              <-- use-after-free
>
> The 8 KiB write either faults on an unmapped ioremap or corrupts
> reallocated VRAM pages through the persistent adev->mman.aper_base_kaddr
> mapping.  In addition, iosys_map_set_vaddr_iomem() stores vaddr_iomem and
> is_iomem without ordering or a shared lock, so kfd_process_restore_cwsr()
> can observe is_iomem == true with vaddr_iomem == NULL and panic in
> memset_io().
>
> Because ioctls hold p->mutex across pm_runtime_get_sync(),
> kfd_process_restore_cwsr() cannot take p->mutex; a leaf lock nested below
> both locks is needed to serialize cwsr_map setup, teardown, and writes.
>
> [ ... ]
>
>> @@ -1619,14 +1687,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>>   	else
>>   		iosys_map_set_vaddr(&qpd->cwsr_map, kaddr);
>>   
>> -	qpd->tba_addr = qpd->cwsr_base;
>> +	qpd->trap_debug_flag = pdd->process->debug_trap_enabled;
>> +	kfd_process_device_fill_cwsr(pdd);
>>   
>> -	/* Copy CWSR ISA to buffer using appropriate accessor */
>> -	iosys_map_memcpy_to(&qpd->cwsr_map, 0, dev->kfd->cwsr_isa,
>> -			    dev->kfd->cwsr_isa_size);
>> +	if (qpd->cwsr_map.is_iomem)
>> +		kfd_process_flush_cwsr(dev->adev);
>>   
>> -	kfd_process_set_trap_debug_flag(&pdd->qpd,
>> -					pdd->process->debug_trap_enabled);
>> +	qpd->tba_addr = qpd->cwsr_base;
> [Severity: High]
> Can kfd_process_device_init_cwsr_dgpu() and
> kfd_process_set_trap_debug_flag() write to VRAM and flush HDP while the
> GPU is runtime-suspended?
>
> Neither kfd_ioctl_acquire_vm() nor criu_restore_devices() (which calls
> kfd_process_device_init_vm() before kfd_bind_process_to_device()) holds a
> runtime PM reference, and amdgpu_driver_open_kms() drops its reference
> before returning.  If the GPU has autosuspended,
> kfd_process_device_fill_cwsr() writes to the VRAM BAR and
> kfd_process_flush_cwsr() issues an HDP flush against a powered-down
> device, which can trigger PCIe bus timeouts, AER errors, or dropped writes.
>
> Even when the GPU is awake during acquire, pdd->runtime_inuse remains
> false until bind, so kfd_dbg_trap_activate() and kfd_dbg_trap_deactivate()
> can later call kfd_process_set_trap_debug_flag() and flush HDP on a
> runtime-suspended GPU.
>

--------------jJbTCFfcGS9JZy8fSkBmAcKN
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-16 10:52,
      <a class="moz-txt-link-abbreviated" href="mailto:sashiko-bot@kernel.org">sashiko-bot@kernel.org</a> wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:sashiko-outbox-273369@kernel.org">
      <pre wrap="" class="moz-quote-pre">Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdkfd: AB-BA deadlock from kfd_processes_mutex on runtime
  resume
- [High] drm/amdkfd: use-after-unmap and NULL deref in
  kfd_process_restore_cwsr()
- [High] drm/amdkfd: VRAM CWSR writes and HDP flush without runtime PM
  ref
- [Medium] drm/amdkfd: data race in kfd_process_restore_cwsr() clobbers
  TMA/CWSR
- [Medium] drm/amdkfd: kfd_process_flush_cwsr() skips HDP flush under
  reset_domain-&gt;sem
--

commit 8a9f187d2775f05f7f28544d113eacbec9971a11
Author: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com">&lt;James.Zhu@amd.com&gt;</a>

drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after resume

This commit saves the first-level TMA fields and rebuilds pinned VRAM CWSR
buffers in kgd2kfd_resume() on system and runtime resume, and flushes HDP
after CPU writes to VRAM-resident CWSR buffers.

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 2200f5c7c38d6..282b2ae0afb4b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1134,6 +1134,15 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
 	if (!kfd-&gt;init_complete)
 		return 0;
 
+	/*
+	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
+	 * it before any queue can be mapped. This runs on system and runtime
+	 * resume, and in the unwind of a failed suspend, where it is merely
+	 * redundant.
+	 */if
+	 (kfd-&gt;adev-&gt;in_suspend)
+		kfd_process_restore_cwsr(kfd);
+
</pre>
      </blockquote>
    </blockquote>
    We could limit CWSR restoration to system resume and avoid
    rebuilding it during runtime resume, assuming VRAM contents are
    preserved across runtime suspend.<br>
    <br>
    This would avoid acquiring kfd_processes_mutex during runtime resume
    and address several of the locking and concurrency concerns raised
    by Sashiko.<br>
    <br>
    if (kfd-&gt;adev-&gt;in_suspend &amp;&amp;
    !kfd-&gt;adev-&gt;in_runpm)<br>
    &nbsp; &nbsp; kfd_process_restore_cwsr(kfd);<br>
    <br>
    With this change, this patch is<br>
    <br>
    Reviewed-by: Philip Yang <a class="moz-txt-link-rfc2396E" href="mailto:philip.yang@amd.com">&lt;philip.yang@amd.com&gt;</a><br>
    <br>
    <blockquote type="cite" cite="mid:sashiko-outbox-273369@kernel.org">
      <pre wrap="" class="moz-quote-pre">
[Severity: High]
Can calling kfd_process_restore_cwsr() on runtime resume cause an ABBA
deadlock on kfd_processes_mutex?

Before this patch, amdgpu_device_resume() passed resume_proc = false on
runtime resume (adev-&gt;in_runpm), so kgd2kfd_resume() never acquired
kfd_processes_mutex.  Because adev-&gt;in_suspend is still true during
runtime resume, pm_runtime_get_sync() now takes kfd_processes_mutex while
callers such as svm_range_set_attr() hold process_info-&gt;lock and VM/BO
dma_resv locks:

CPU0                              CPU1
----                              ----
lock(&amp;process_info-&gt;lock)
                                  lock(&amp;kfd_processes_mutex)
lock(&amp;kfd_processes_mutex)
                                  lock(&amp;process_info-&gt;lock)

 *** DEADLOCK ***

CPU0: svm_range_set_attr() -&gt; svm_range_map_to_gpus() -&gt;
      kfd_bind_process_to_device() -&gt; pm_runtime_get_sync() -&gt;
      kgd2kfd_resume() -&gt; kfd_process_restore_cwsr()
CPU1: kgd2kfd_resume_process() -&gt; kfd_resume_all_processes() -&gt;
      amdgpu_amdkfd_gpuvm_restore_process_bos()

This also inverts kfd_processes_mutex against mm-&gt;mmap_lock, because
kfd_create_process() holds kfd_processes_mutex across mmu_notifier_get()
(mmap_write_lock), whereas svm_range_set_attr() and
svm_range_restore_pages() hold mm-&gt;mmap_lock across pm_runtime_get_sync().

[ ... ]

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index a5ec822077b61..485b24b30526f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1582,6 +1582,74 @@ void kfd_cleanup_processes(void)
 	mmu_notifier_synchronize();
 }
 
+/*
+ * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flushes
+ * HDP anyway, so skip the flush while one is running.
+ */
+static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
+{
+	if (!down_read_trylock(&amp;adev-&gt;reset_domain-&gt;sem))
+		return;
+
+	amdgpu_device_flush_hdp(adev, NULL);
+	up_read(&amp;adev-&gt;reset_domain-&gt;sem);
+}
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: Medium]
Can kfd_process_flush_cwsr() silently drop the HDP flush when no later GPU
reset or HDP flush will run?

amdgpu_device_gpu_recover() keeps reset_domain-&gt;sem write-locked across
amdgpu_device_gpu_resume() (and amdgpu_device_reset_sriov() on SR-IOV)
after amdgpu_amdkfd_post_reset() restarts KFD, and also skips the hardware
reset when the guilty job has already signaled.  A KFD process writing
CWSR/TMA in VRAM during that window skips the HDP flush, leaving writes
unseen by the GPU and risking a hang or missed trap on context switch.

amdgpu_debugfs_test_ib_show() also write-locks reset_domain-&gt;sem while KFD
queues remain active and unlocks without resetting the GPU or flushing HDP.

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">+
+/*
+ * Write the CWSR trap handler and the TMA fields. Only the kernel writes this
+ * buffer, so this also rebuilds it after VRAM lost its contents. For a buffer
+ * in VRAM the caller flushes HDP.
+ */
+static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
+{
+	struct qcm_process_device *qpd = &amp;pdd-&gt;qpd;
+	struct kfd_dev *kfd = pdd-&gt;dev-&gt;kfd;
+
+	iosys_map_memset(&amp;qpd-&gt;cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
+	iosys_map_memcpy_to(&amp;qpd-&gt;cwsr_map, 0, kfd-&gt;cwsr_isa,
+			    kfd-&gt;cwsr_isa_size);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET,
+		     uint64_t, qpd-&gt;user_tba_addr);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
+		     uint64_t, qpd-&gt;user_tma_addr);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
+		     uint64_t, qpd-&gt;trap_debug_flag);
+}
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: Medium]
Can kfd_process_device_fill_cwsr() race with
kfd_process_set_trap_debug_flag() and clobber the TMA debug flag in VRAM?

kfd_process_restore_cwsr() holds only kfd_processes_mutex, while
kfd_dbg_trap_activate() holds only target-&gt;mutex and takes no runtime PM
reference on unbound pdds.  Because kfd_ioctl_acquire_vm() leaves
pdd-&gt;runtime_inuse false, runtime resume can overlap the debug trap
update (and debugger teardown via mmput_async() -&gt;
kfd_process_notifier_release_internal() can even overlap system resume):

CPU0                              CPU1
kfd_process_restore_cwsr()        kfd_dbg_trap_activate()
  lock(&amp;kfd_processes_mutex)        lock(&amp;target-&gt;mutex)
  kfd_process_device_fill_cwsr()
    read trap_debug_flag (false)
                                    kfd_process_set_trap_debug_flag()
                                      qpd-&gt;trap_debug_flag = true
                                      iosys_map_wr(..., true)
                                      kfd_process_flush_cwsr()
    iosys_map_wr(..., false)  &lt;-- clobbers TMA debug flag
    kfd_process_flush_cwsr()

In addition, kfd_process_device_init_cwsr_dgpu() publishes qpd-&gt;cwsr_map
before setting qpd-&gt;trap_debug_flag and calling
kfd_process_device_fill_cwsr(), so a concurrent restore can interleave its
iosys_map_memset(0) with the initial ISA copy and leave a partially zeroed
trap handler in VRAM.

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">+
+/*
+ * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
+ * VRAM. kfd_processes_mutex keeps the processes in the table from being torn
+ * down. Nothing serializes this with the ioctls that write the buffers, user
+ * space is not frozen on runtime resume.
+ */
+void kfd_process_restore_cwsr(struct kfd_dev *kfd)
+{
+	struct kfd_process *p;
+	bool rebuilt = false;
+	unsigned int temp;
+	int i;
+
+	mutex_lock(&amp;kfd_processes_mutex);
+	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
+		for (i = 0; i &lt; p-&gt;n_pdds; i++) {
+			struct kfd_process_device *pdd = p-&gt;pdds[i];
+
+			if (pdd-&gt;dev-&gt;kfd != kfd)
+				continue;
+
+			if (pdd-&gt;qpd.cwsr_map.is_iomem) {
+				kfd_process_device_fill_cwsr(pdd);
+				rebuilt = true;
+			}
+		}
+	}
+	mutex_unlock(&amp;kfd_processes_mutex);
+
+	/* The GPU must see the CPU writes to VRAM before queues are mapped */
+	if (rebuilt)
+		kfd_process_flush_cwsr(kfd-&gt;adev);
+}
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: High]
Can kfd_process_restore_cwsr() write through an unmapped or freed
qpd-&gt;cwsr_map, or dereference a NULL vaddr_iomem?

kfd_ioctl_acquire_vm() holds only p-&gt;mutex without kfd_processes_mutex or
a runtime PM reference.  Because amdgpu_driver_open_kms() leaves
vm.pasid = 0 when PASID allocation is exhausted, kfd_process_device_init_vm()
can hit err_get_pasid and tear down cwsr_map while p is live in
kfd_processes_table.  kfd_process_free_gpuvm_map() unmaps and unpins the
BO before clearing cwsr_map:

CPU0                              CPU1
kfd_ioctl_acquire_vm()            kgd2kfd_resume()
  lock(&amp;p-&gt;mutex)                   kfd_process_restore_cwsr()
  kfd_process_device_init_vm()        lock(&amp;kfd_processes_mutex)
    ...init_cwsr_dgpu()
      cwsr_map.is_iomem = true
    !avm-&gt;pasid -&gt; err_get_pasid      if (pdd-&gt;qpd.cwsr_map.is_iomem)
    kfd_process_free_gpuvm_map()
      unmap_bo_from_kernel(mem)
      iosys_map_clear(map)
      free BO
                                        kfd_process_device_fill_cwsr()
                                          iosys_map_memset()
                                            &lt;-- use-after-free

The 8 KiB write either faults on an unmapped ioremap or corrupts
reallocated VRAM pages through the persistent adev-&gt;mman.aper_base_kaddr
mapping.  In addition, iosys_map_set_vaddr_iomem() stores vaddr_iomem and
is_iomem without ordering or a shared lock, so kfd_process_restore_cwsr()
can observe is_iomem == true with vaddr_iomem == NULL and panic in
memset_io().

Because ioctls hold p-&gt;mutex across pm_runtime_get_sync(),
kfd_process_restore_cwsr() cannot take p-&gt;mutex; a leaf lock nested below
both locks is needed to serialize cwsr_map setup, teardown, and writes.

[ ... ]

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">@@ -1619,14 +1687,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	else
 		iosys_map_set_vaddr(&amp;qpd-&gt;cwsr_map, kaddr);
 
-	qpd-&gt;tba_addr = qpd-&gt;cwsr_base;
+	qpd-&gt;trap_debug_flag = pdd-&gt;process-&gt;debug_trap_enabled;
+	kfd_process_device_fill_cwsr(pdd);
 
-	/* Copy CWSR ISA to buffer using appropriate accessor */
-	iosys_map_memcpy_to(&amp;qpd-&gt;cwsr_map, 0, dev-&gt;kfd-&gt;cwsr_isa,
-			    dev-&gt;kfd-&gt;cwsr_isa_size);
+	if (qpd-&gt;cwsr_map.is_iomem)
+		kfd_process_flush_cwsr(dev-&gt;adev);
 
-	kfd_process_set_trap_debug_flag(&amp;pdd-&gt;qpd,
-					pdd-&gt;process-&gt;debug_trap_enabled);
+	qpd-&gt;tba_addr = qpd-&gt;cwsr_base;
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: High]
Can kfd_process_device_init_cwsr_dgpu() and
kfd_process_set_trap_debug_flag() write to VRAM and flush HDP while the
GPU is runtime-suspended?

Neither kfd_ioctl_acquire_vm() nor criu_restore_devices() (which calls
kfd_process_device_init_vm() before kfd_bind_process_to_device()) holds a
runtime PM reference, and amdgpu_driver_open_kms() drops its reference
before returning.  If the GPU has autosuspended,
kfd_process_device_fill_cwsr() writes to the VRAM BAR and
kfd_process_flush_cwsr() issues an HDP flush against a powered-down
device, which can trigger PCIe bus timeouts, AER errors, or dropped writes.

Even when the GPU is awake during acquire, pdd-&gt;runtime_inuse remains
false until bind, so kfd_dbg_trap_activate() and kfd_dbg_trap_deactivate()
can later call kfd_process_set_trap_debug_flag() and flush HDP on a
runtime-suspended GPU.

</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------jJbTCFfcGS9JZy8fSkBmAcKN--
