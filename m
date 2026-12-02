Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D821606A337
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 19:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gD58mZd6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE05710EA99;
	Wed,  2 Dec 2026 19:21:01 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010047.outbound.protection.outlook.com [52.101.85.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C731210EA99;
 Wed,  2 Dec 2026 19:20:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KyTNWaNa3o38i9MAgbG6EILvj9xGHcUjh6hUhmhkqrU4NAeaf3cSRChDQx5amhqnEO3hNRF/3XHksdpAIMoGlR9jjwY9PeNW0Aq4ynGdNO8go7UdXuCiGHCFnlYEEBEO6uItWQBjoehRjJTnHGCa/y+Ii0uwFXMlDJIR9hDwjedqvIh9pgUova5Eurg8anuU+5iG3onpv+4rvRKv3ydSF4QmGP45u4pVN2VpYu3bbgpowVUb9ZXIxBDf0uRKIFTn9m4PmUOmntYxh+0qu8LUCEDJGkjdIF06uogFjGxjmh4y1JEuLJXPnLTn3NznoY/2/BPtCd0TLxj6piI4gXqJ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Z6XP5BhGfs+9kCtTm8XkmjdjRuEuvuyFWbwqqCUGRo=;
 b=QpL2vfQpvQn+f5Xy/4xyMb7D6FDBrgIGP4Lz1iYJXiZW7cAJ1oMW9iLejHF7Xsvl9e6swU+qQhk6bcej5I8bGbe/muRZ/id8MfAqv8FvLszsAmK5Qpm5FTgb+Wq6AIVUVdzIHxYttVkBpRnW5ofkf+DLbb/900SMXfXjwoQj6Qjz8+/oEzei0X7zjHhCHC7YFNkkRL42UI1+pFHbrdPu/2OKcYt3TfIGVOXBlgExW4ohtCHgDu/u3TSci7iaPSQI/mITtVOnvxNpruYnVUPUtwjDH/+UNnNZw3pxJ77Bjdj7ftK37nEqzl2m+Ur267WppkqzYNrFbTO3kQMIm+rb2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Z6XP5BhGfs+9kCtTm8XkmjdjRuEuvuyFWbwqqCUGRo=;
 b=gD58mZd6GFgSiW7HzBcW9uWaVq7tj0pAG/b9r3NTnq3y/F2eXiv6RZr6q3ffEexhV8vLjugT0vRnFcpIgMcFypFC218DoZhj8YIXJeetVt4bXyLc+KJM17aXKk7qB48wRBARxrIT8r2p0kHC+rW3I4fi+gFVpI4l7AsKInbMDuo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by DS7PR12MB9042.namprd12.prod.outlook.com (2603:10b6:8:ed::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:20:49 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 19:20:49 +0000
Message-ID: <4311f8c2-0802-4fdb-a3b0-de9925c90b16@amd.com>
Date: Wed, 2 Dec 2026 14:20:47 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: unlink destroyed event waiters from the wait
 queue
To: Yaohan Li <shunsheng1218@gmail.com>, alexander.deucher@amd.com,
 christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, oded.gabbay@gmail.com,
 kent.russell@amd.com, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261117145406.1092636-1-shunsheng1218@gmail.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261117145406.1092636-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0309.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10e::27) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|DS7PR12MB9042:EE_
X-MS-Office365-Filtering-Correlation-Id: 2db802fc-ad8f-4cec-4398-08df50a95fa2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|5023799004|56012099006|10067099003|261026140227099003|11063799006|261021121427099003|261009223327099003|261026121527099003|261009221727099003|261021123027099003|261009223027099003|261009221227099003|261102123227099003|261022075727099003|261009220027099003|261028144727099003|261022105027099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 2xCGleTrenQOu36p9LTvWXvQhxrYO4SZxlVnDSoo/XGDpAI7VBxHdk10Uqg1lv4z+5XSP33Fhr6lLHC3o3qsasfXkxHAm164YMb7J2Cn/RYcX95+RetWTEZR9AqgONeE81BLCFP85JXYCgf7hYQ+pYU75Ck3bUna301W0FsfMSX63UFUQtB7Z4oVF2vaHvhraUMH7nDk6uYXsxh0Sp/YXz095a1NtvLhNrc0b3IF4a1NrGaPo4iAdiIlGOay7gaT/vwRP/nH2Zic+6s8h/rEQ1h9tDz+VLdJilDGiedZG78axryEAptvRBGYSZUwkBfdUuKTrKu9wIYwVwQX0nKJtRUbycg9YFd+XhRW6mT5fMxYYVD3bF+lsV/anLcTonZD1k5C8Ah66Pfq9I5GCwIh82NQTastlOePKdKV0zzeAfoiwcLufMzt5Vb+WkyIXJ1Vu14fmRVxbdfzat8FuroCH2r5DHaimUUKUA9NXb+P2D+UF7Dicvly7iWPejJogUIVcxLpEFJ/R+D3z5mLl93Kt3YVPjY9m6Nstjepwpwz3T3CLzxaR2Yf04YELo1j4yg7ZSMWY5BGNwdHuDtqWVAaNZ67obGrViKYrWG4CJuoyc3pwlGEIF07NYQ7Gy3J++azRq18Eng1s0oStemsD5cMV9YLXQaRBUMEx95K1hm1/00=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(5023799004)(56012099006)(10067099003)(261026140227099003)(11063799006)(261021121427099003)(261009223327099003)(261026121527099003)(261009221727099003)(261021123027099003)(261009223027099003)(261009221227099003)(261102123227099003)(261022075727099003)(261009220027099003)(261028144727099003)(261022105027099003)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bjE3ck53MUVQdnpQaTFKdllkYXhJNHRmcmZvVzAzODlWYU5rZGFEbkFRZVJp?=
 =?utf-8?B?RGNRNE5ENnlBVVI3K0traG9hcFpIMEQwYXBwVHV4MzhsQ0dzdTNUd1FwRWVE?=
 =?utf-8?B?bE5HcmxKSlJsVWdBdkVvMXRlT2YvTU44MHRmMjFBVnluVWNiTlZSS2ZnS3c3?=
 =?utf-8?B?dDI5eGVwdlAxQklGM1dSOUk3ZFgwZ1VxaHNFc3hJMWN3bzFlWXZqbk5TaDZw?=
 =?utf-8?B?SldMVm9UYmFaQytXNndzNGJVbTE3M0lkdDF4bVV0S2V3QnJvcXNwUDl2UXNr?=
 =?utf-8?B?Q1lxT1F1TDMyR1NPSjdxbzBUcWxxV1dEbGNkZnovLzNJaUE2cTZ4UXUyUjNL?=
 =?utf-8?B?R3lVVS9yZksrS2hzMklPbjVtRlE2MHdtVElXRlhUNTNmV2loY0JvL2c1bWp5?=
 =?utf-8?B?VGJ3K010U08yUWk1Y1BtT1ZxVEhES0R2WXBqQWhZOWlseHFzOGRheDIwSDI0?=
 =?utf-8?B?M3hwRWY3cmxNeE9oS1NmcUJLUjNiSGZIb2V3ZGYwR0UrOWFrT1RySzNpNU9T?=
 =?utf-8?B?RGJicjZ1d3djalB4a2xwU3ZvVkdYM1ZUS2NNMHRwNzluVmdpc1JXZForK2xx?=
 =?utf-8?B?NGVkeXVPYkszMndVU09kY1BKN2VPWTJDdG9aQS9CVXFFTDFhTTdLUnRiSEJ0?=
 =?utf-8?B?WDJkQXppUktkZVZtc3doTzFpb3FjNExKVTNUT3gvMVJDL1JGQ0lsVkhCemtj?=
 =?utf-8?B?Vy9wRHFSUSs5N2ZES0dRTDFxTk5BVndqZVJXRDBHckFHU2ppSTJiU2c1aE9K?=
 =?utf-8?B?WXpIaFpVc1BOM0VYeGdOcm9SQ050d0h1ZlJ4MjhONEw0Q3V0MnVjNmVqQyth?=
 =?utf-8?B?eTNnOVBzd0Vlcit6TEdrdGJLN0tYUFQ3ZmVqNk5pWGhwdWtKcnRxSS9vUDhm?=
 =?utf-8?B?OHgzR29aeVh3dktQejg3ZG5meEpmZWpPbWhFRHFPU2h0R2U4SkNlWmtDejc5?=
 =?utf-8?B?T2w1R0lRdjMrS0l2dXYwdHhWTHI2TGZnN1BmckRIUis5aUFHUVFLdVlPTWg4?=
 =?utf-8?B?WVRqanF5eFNiMlhrVVdVK3V3bWtWbkFFT24ySlBJek1qeGcrTGRvcUhNMWpp?=
 =?utf-8?B?TDNVVWVSaWtHcGNqRit5azVMaFFDQWxzVFhIVmV4R2tCVVJSNTNnSG5CU2Mx?=
 =?utf-8?B?eUFTQStqdy92cTZzalV5Z1VBWmlGN2VrWUhmSWhCYld6Z2hYMVFkc25BSXNM?=
 =?utf-8?B?MGZvMXJHeGlJMDZiejNOQ0RQVU9NWmVEYTd6YTdPbjkxZjFoWW94b0dDVUdU?=
 =?utf-8?B?S1hJZlk2UkVyeFgwSTBxMjZFaEUvSExLQ1Vjb0J0cjFTMm5DanVaTTZwUnpX?=
 =?utf-8?B?Skw2MUhrVTYxVlIrV0p3cXd0S29JWWJSYzR5OUJ6NTJnZ2dsb2ZvMGxkTFYw?=
 =?utf-8?B?Q28yMnlKOE5Qc1JBQTRuS3F4U0t4YjA2VWZDaHUyaXdIK1J3VndVS3l2SWs1?=
 =?utf-8?B?Q2tTd1h0VTlDVXJCOCtlWS9mWUw1YTdvZlkzelpnMEZNbERET2hHT1lwQ3Zt?=
 =?utf-8?B?ZE1paXBuZWpCa2pDUVBxRTRvbXM5U2ZsY3ZLOFp6RDhSMlJ0ZEpVbTFaUFlE?=
 =?utf-8?B?SGl1M2draHp3QVcxWVhUR0hHSzVqNWJxM0Z2YW56a1BiZXpYaDMyeENINnJW?=
 =?utf-8?B?WXoxZmJIWGgrT1lpMG1aZ0o4QjZlVW85RFgrSzhmdXpDQUpDeXhDalBFd1dB?=
 =?utf-8?B?aHhLNkNTMkF1a2RCWExGajFwY0FQRTF1UnBSRFRKMThpM0R3UlJDVC9hUjBo?=
 =?utf-8?B?Z1VpTXdpM0RZd0FGTzVHUS9ZNDRPWDVsTWVsbGNKWUxSVSs2bW9WenBJRE5v?=
 =?utf-8?B?Tjh4bzBnRE5VWEN5UjI1ZU45TE5SQk1uYlNESjhBdDFjeXdxbHdlZlhBNHBT?=
 =?utf-8?B?c3RoWnJqRnJ2VHZUeE9iRXFLN1Zab2dhbXJIM3Y5NkRoRnZaQ3lrVUhQdmM3?=
 =?utf-8?B?VEpLUTlUWnJDd2JxZ3VXWG5PQXh2YVAzTmtsQjRNaGlOMjNCSnJnWWxjQ0tF?=
 =?utf-8?B?cE9lOEFZT0tJTkZ0ZkN0TWpIV3JqaCtJMWhDV0lZR2E4SHI4YVZ5ZDBRbE5M?=
 =?utf-8?B?TmgxTUNuRjRrakRWZjFSZzVHRGZycVNOM1NjVDdGQWZZR0s5UzVwRHVwQlRU?=
 =?utf-8?B?NVluaHhPMTE1QXI2S1E4Zlo5TEtBaE12eXFCajQxdUJnSFpFdG8xaGF4aUM5?=
 =?utf-8?B?RG5BZE9PQ1NrcTdlcHdKS0xDQzQwcUROajB3WUJGS2pQU01tRHlWOFZrbkRI?=
 =?utf-8?B?dDJ1UFZsTHAxSFgyNnB4bTJqci8zZ05sS0hNNWE4TTVTbEZ3SDRzTVJ5UEhK?=
 =?utf-8?B?Y2l6ejExY21VcnNYNWFxMVF5Y0F1aFBIZ0kyOU9YcTBLVDlJb1R5Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2db802fc-ad8f-4cec-4398-08df50a95fa2
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:20:49.6437 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: whmmMi0FglJaBmJoW3B/5hWzCxs1p1TQMrBfrXFhXV51kpGzkQtJx/2pB1XtMMDAbZMK3K3x1fgLG6sUpQPi2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9042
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

On 2026-11-17 09:54, Yaohan Li wrote:
> [You don't often get email from shunsheng1218@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> destroy_event() clears waiter->event and calls wake_up_all() before the
> event is removed from the IDR.  The waiters use init_wait(), so a
> successful wake-up already unlinks the wait_queue_entry through
> autoremove_wake_function().  A waiter that is already runnable, though,
> is not woken again and stays linked to ev->wq after destroy_event()
> returns.
>
> free_waiters() only calls remove_wait_queue() while waiter->event is
> still set.  destroy_event() has already cleared that field, so a waiter
> that is still linked there is freed without being unlinked.
>
> ev itself is released with kfree_rcu(), so a reader that reaches it
> through RCU -- kfd_set_event() or the GPU signal interrupt path -- can
> take ev->lock afterwards and walk ev->wq in set_event(), writing
> waiter->activated into memory that has already been kfreed.  The
> waitqueue_active() test at the top of set_event() reads the same list.
>
> destroy_event() used to unlink the waiters here.  That unlink was lost
> when the code was converted to wait_queue_entry_t by 74e4071665da,
> which moved the removal into free_waiters() and left the destroyed
> path without one.
>
> Unlink whatever is left on the wait queue after wake_up_all(), while
> still holding ev->lock, so the wake-up is delivered first and the
> remainder can no longer outlive its storage.

Hi Yaohan,

Thank you for the patch. The problem and explanation is pretty 
complicated and left me a bit worried that there may be a bigger problem 
hiding underneath. As I understand it, there is an issue where an event 
can be looked up from the IDR (partly due to RCU) after the event was 
torn down. At that time the wait queue is in an inconsistent state where 
there may be entries in the list that have already been freed.

Your description implies an assumption that the wake_up_all call was 
meant to clear that list. I'm not convinced that this was ever the 
intention.

That said, I think your patch fixed the very specific problem. But I'd 
be more comfortable with a more general solution that would completely 
avoid touching the internals of the struct kfd_event after it has been 
torn down and is only being kept alive due to the RCU grace period. I 
believe a more general solution would be to mark the struct kfd_event as 
"invalid" in destroy_event and check that state in all RCU reader code 
paths inside the event's spinlock before touching the internals of the 
struct.

These code paths already check ev->type through 
event_can_be_cpu_signaled and event_can_be_gpu_signaled. It would be 
easy to introduce a new ev->type KFD_EVENT_TYPE_INVALID that wouldn't be 
exposed through the uAPI. Use that to mark the event as invalid in 
destroy_event. That would prevent any of the event signaling functions 
from touching an event that's about to be freed and would also prevent 
the traversal of the wait queue in that case.

Regards,
   Felix


>
> Fixes: 74e4071665da ("drm/amdkfd: Use wait_queue_t to implement event waiting")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
> ---
> Prepared against v7.4-rc1-1969-g666539eecdf4.
>
> AI assistance: the analysis, the change and its review notes were
> prepared with Claude (Anthropic) as a coding assistant.  The author
> reviewed the reasoning and takes responsibility for the content.
>
> History: fe528c13acc7 unlinked the waiters here.  That unlink was lost
> when the code moved to wait_queue_entry_t (74e4071665da).
>
> Testing: compile tested only (x86_64, gcc 11.4).  No AMD GPU was
> available, so the race was not run.
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_events.c | 14 +++++++++++++-
>   1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> index 6e32a892d56f..adc27f25af4d 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> @@ -219,13 +219,25 @@ int kfd_event_init_process(struct kfd_process *p)
>
>   static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
>   {
> -       struct kfd_event_waiter *waiter;
> +       struct kfd_event_waiter *waiter, *tmp;
>
>          /* Wake up pending waiters. They will return failure */
>          spin_lock(&ev->lock);
>          list_for_each_entry(waiter, &ev->wq.head, wait.entry)
>                  WRITE_ONCE(waiter->event, NULL);
>          wake_up_all(&ev->wq);
> +
> +       /*
> +        * A wake-up that actually wakes a task detaches its entry through
> +        * autoremove_wake_function(), but a waiter that was already runnable
> +        * stays on the list.  free_waiters() only unlinks a waiter while
> +        * waiter->event is still set, so once that field has been cleared
> +        * above nothing else will detach the remainder.  Leaving them linked
> +        * would let a concurrent set_event(), which reaches ev through RCU,
> +        * walk a list pointing at already freed waiters.
> +        */
> +       list_for_each_entry_safe(waiter, tmp, &ev->wq.head, wait.entry)
> +               remove_wait_queue(&ev->wq, &waiter->wait);
>          spin_unlock(&ev->lock);
>
>          if (ev->type == KFD_EVENT_TYPE_SIGNAL ||
> --
> 2.34.1
