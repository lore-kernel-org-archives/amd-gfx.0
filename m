Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01115606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 12:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0TrQMEEN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CE3610E93C;
	Mon, 21 Dec 2026 12:25:08 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010005.outbound.protection.outlook.com [52.101.56.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7FC510E8F4
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 12:25:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RHOv1edWsN6qk9P9q5uDqssXu1pmFxak5losxwn5Y4IN58hroRQEaEY8FyJbg91ylZaUIbWsmxnVsuUroiraGLuNrGI9PbON4pzXrLyLiB3qhfND1Q1yTBokCpQ9VQoSsDfckL9zitM/Y2movCKlIk55Eey2sokQ+aVXuENo3ajm+0RWBI5tJc/JsAaXDHIdjlaBX190JczDc1v++oz0TJ+bddyWyTEgWCCqGSYgduxGoQtIk6SrGvOFuF282P9m6+TuN2BoV9yg9wTRHbNJgrmpXc8Q0sABBd+uLrQOE955L/GHDqknqpe9x1t2NkCfwdIKt0ux8MD8uHY5/9Yf4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eLe8cFGazForO7ykrcNrB+u/fzceMyOp7S3W+5687cc=;
 b=Z5JRHl1jry0ZW1eVjpJiMwRIvS+BeOvq4qeJ45UxpPnXajSRX5FkYljlw66leaFIOnzfLDsaF6C3djI0daZzeXqS+IerwfK7hEyw2QmimaYME0+3Zj6mSMH5YySm69q58np+4mW0nzeggPtHUaPIFxdMMDvzntFIph0PW0QZzlPfUR5b8w8Y/jYpGlIGnY9KbpKB5fuvxkvtm36JEd6wDqWqV9fkuEHyLAzidSiniZJj9B1M4+0fNqg4JdGPFZWWVX46xJanH0tFB6QGKkOBHUsYUgHinQm0NEZeeqpnTgHgloKE7j7Z2eC1vPOOe5CxRkCMxOXuXFQ+GjfVdbO98g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eLe8cFGazForO7ykrcNrB+u/fzceMyOp7S3W+5687cc=;
 b=0TrQMEEN+UlwhUerTeJbIeXp/lhTmMl/Qc0rAqzN2NJnq/fbXBKwzzGWOItCs49iizqCSY7V93HheFOUvYwApkkNxK6vPCKaU8VrpiD8OYTwmz/qk4TDWGJkpNcRTFpxG6nP7f9+naFf5Cmdos+TtBmJter1ECf3KU+jVVScHyo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH0PR12MB8530.namprd12.prod.outlook.com (2603:10b6:610:188::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:24:59 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:24:58 +0000
Message-ID: <a7446dd2-b237-41cc-9269-4a0f9a732214@amd.com>
Date: Mon, 21 Dec 2026 13:24:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] drm/amdgpu: give running jobs a second chance when
 blame is unclear
To: Craig Andrews <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
 <20261221060209.195066-4-candrews@integralblue.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261221060209.195066-4-candrews@integralblue.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0074.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::11) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH0PR12MB8530:EE_
X-MS-Office365-Filtering-Correlation-Id: 91e0aab8-daa5-4ae1-e4e4-08df5f5d6db2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261102123227099003|261021123027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|261021121427099003|6133799003|56012099006|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info: 8iWgIFQ6NGasf/CIZUMS7mN660w9FkeHNsKUIBiUpuU2zST6klki2UfbyHVtv7PN7cEPnhGU0C6BDTANAYLXRVCpHR8J2dvrSAIn4DdJ1AX3ClVosmt8nEsPx5UiRbvl8gQApYR4BYMNWSduXaN0TO3RXz+DRsPoDARUbw1Am/HtgKAX4dVOB3DW+znMlw5Za+qISki4WdLI6Csw9s1FBWrxGibavJR28JdN1I2nByu0uJNoenVGew6TjJ+JZYBgqMkrQya4L0RJRLEj4vbpZDF/Raj35CCuQ3RC/w5yDySkt/iqanF8m/4nvOMgqS3qJ3RkSc4o5uKcLRzDSR8sfm+vYcEw4JnU69ulMd4D11Pt3DdZ5BWybTnU8KDD5IEcUAjopKRMoJad8tUiWLmuUoZqzC/k9InsZL8xKtQaJhuBmi2XIoX624HbvMXC89rV3qjQgurrIRRj0zedUFoaAhTrEUpyf0aOnfwSbzAUcTYtPAEBuCkvwTjoMZS96UugneWUM3ro0bvQXUTb8spLhIAhJKv19VC1q5deO/p8uHnLfbcK3J5hBbVMkHSBxZPO5TdB/wxRncOerbSFEZ0MEYbBiK9n14DeWmVegyYjxxq/w29HvUZrQq01nthihww5MLQQeRtLFa3jR9C3vdaTpizCsoRVVvzCMG7W8/QAL+c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021121427099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a0FueHpDKzFvelk4T2FUc05TRzN5UnBYUDVlVVZaVkszVFlCcjFla2pzbXZG?=
 =?utf-8?B?OUUxUzJuclBCOWNCdEV4enZ3L3IwTFhRbnZhUXNjUUViN0pwUm1BUmJCdVpZ?=
 =?utf-8?B?dE1GcEhWZEhZUmkzNkNVUEk5cFRhVVJwY1lCaCtkaXVqazNIa2lWZ1lOK1dH?=
 =?utf-8?B?dzVJTUlvUlBCaWtwUStYL0toMThrb2g4TTlscy9ibFdjTGZrSmluY29zYlo5?=
 =?utf-8?B?cXJBUnVORWNtUitTdmViR2dvemdlNkpiOFVEQnluQXNUajRlQlFYVUJQZFRy?=
 =?utf-8?B?UFVBS3FDZHhmZW15TVZ1em5mSGF2S243bnJnY1h5QStZdVQ0bUxWQTFNUVo2?=
 =?utf-8?B?STJCY3ZvYnR3S3lTQ2VOVjBwb295clhndEdoQXpWc3JqQzNXaUMyVE5sU3Zk?=
 =?utf-8?B?V1RvSHBiR2NNOXB3UndBUjJzNmV0aWcyNDJRbmVRNTJIc2lQQ0FEZFd5TjNV?=
 =?utf-8?B?dUxiMjhqS3YzY0FlTy9nSHVZT29lVTdMbklESnNnUU83SXorLzRzZlhjUHhY?=
 =?utf-8?B?anQxYXdkSXRYWTdJOE5WdlFINUJEWlpWRWxLQkdFaWlWckozMEJyblltSkN4?=
 =?utf-8?B?YVNlb1dWSVpwbW5lSHRBMm5BeGQ3bllnbXp6UTBKK3pTU2pSbUUybmN1Y2FZ?=
 =?utf-8?B?QWN1Mk5QSEhMRHl4aWg2Y0JXZEoyZGJFSXBBZG1sUy95QzY1TUVXcEZLdGNL?=
 =?utf-8?B?R2lnMkRQUStCUFhuYzJUaFdqT0ZiUlZvU01PMnl2c3BqS2VEdEZSUlkramJ0?=
 =?utf-8?B?RXpTbUhpM2lTQWpEaXBSMkZHRXBNMjFoTGNLUmROemprZkgzR2xWdktsbXMv?=
 =?utf-8?B?aDBreEwwRER3Q0JoOWZXWlhKTlpkcEIvUnI3TFhZb0sveXF6L1V3SE9XSElD?=
 =?utf-8?B?T2h1eXd0WUM1WFVtTE5CVmlSeGJNK1BrdENxVVRwaENKTUE5Um9hbGxBK0E3?=
 =?utf-8?B?eWp1ZDVVbXp6RHM3ZG9uR1lqYkFoZU1XTGRicjY3RHczYmVUay9BdWZ3M2xM?=
 =?utf-8?B?OGtDUnJESE95clVKY0ZhaWhrNWducXEvSFVwcFNRbzdhUFd6L2NkSTVRdmth?=
 =?utf-8?B?RGxuVmM4L2xYK2NFTzZzcGpJdWdSK0FLazhaQW9nY0RwUlBpbExmekt2eFhW?=
 =?utf-8?B?UmQySkd2MzY0cXE5ckpLbGJZTys3OHdReFV6c2lsNFBKUHFpV1Z4bXNHWFV2?=
 =?utf-8?B?eWo5SHJqbW04V1p3NHlUQ2xBRW10Q2Y4eklTek1ORUlpc2dUcG1rbmtWQnRk?=
 =?utf-8?B?SDdmK2U0UGNjWm04SHhxem9sUGtBR0JqZGFabDZvWTQ2Slp5TWVNV3JnSHUv?=
 =?utf-8?B?Q3NpOEdsUTN3dXpsU1RyNVFqQ2w4QllYV1FhVHZIYmZybGdZenF5d0l3UW5z?=
 =?utf-8?B?N1RnY2tncVpTdFg2cWRxa2JrMVNKakhHZmRETUlLUFBMdkkyNUYyOTRxUjNp?=
 =?utf-8?B?bDNQK1ZCUW9FK3pCQzBMN1V2MjFUbUpKZ1NtMFloeFlpeE9KWlh1eUY2RzJw?=
 =?utf-8?B?REkxSDZpL0FidURTRmNta0hrTVdwUHBxZzNQU3k3WFR4WEZKTVo4cjB4VjBs?=
 =?utf-8?B?Wi9WajhpbEhhUkpRMFdKaWhhNDhZNlJ3dFpPU2Z6RDVQeXdEazYzeHJ3Mng0?=
 =?utf-8?B?TDd1SUNIUXpSWVA4YVp6cy9XODJHWlhQZm1OYUFGQXpjaHUxWXpNbUZkZGxj?=
 =?utf-8?B?TS9zdGEwUi9EL3c4TUlWM280RGh6N2Zad3VsTUZEQXFWbWVEaElIOWg2c2Fo?=
 =?utf-8?B?RFVKeFdLUHNaZ08rL1hjS1BXZ0lweldCMjc4M3lSY2xoQ1h4VGZHaTlEQTV3?=
 =?utf-8?B?T3pGMTFKQnB4dld5WjUzU2Z4ckxTREV1cFZQb1FGNVR3YXZ0ajh1U2FDUTN3?=
 =?utf-8?B?WUllMjdxaFJKYldRYktvRFFpZE5QR1ZseEtDMTh6eHlXRkorUW5RT0hlUndL?=
 =?utf-8?B?N0VQbWVab1dMMDN1NWpzZWVmS3BzakpuMWQ2ZURWUlh1bkkvSG9OZ1NoSGVT?=
 =?utf-8?B?OUhiUFZ5MWp5WDZVWHlBWldRbnN5TGQ0SFZHck9KL2dUajlPTDJ6WmRWSkQz?=
 =?utf-8?B?M0pBcTF0ZEZrTUZDUlZIUEtYb1ROT3BGK0dRQkk1MXVxRnVOTGkxb21CYmtY?=
 =?utf-8?B?cTEzRzYwYWxTeEUyQWJxYnh2dmp4WjlsQzhVQVBmZmtxWTV3NnhKUFJDYU1h?=
 =?utf-8?B?WVlZL080MzNlbEVBekJ1Q3pDdHg5bzJqNkpMeFYxb0tQWTh6U2taZFlHMFor?=
 =?utf-8?B?OWJlZDJnNVRxQXBZSXFuS2tFYXVDSFcraUdmY3pIdTJaTDB5NjRDOTZobFdV?=
 =?utf-8?Q?sxP+2N+aNfn3W34j/Q?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91e0aab8-daa5-4ae1-e4e4-08df5f5d6db2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:24:58.8120 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GKjCTxgWFnO8wdGVEPHkkw463wStqo+x/IG1RRvkMhf2RbNQMX0bERpTjoaccD1w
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
> Jobs on different rings of the same IP block share the shader engines.
> A compute dispatch that runs longer than lockup_timeout can keep a short
> job on another ring from finishing. If the short job's timeout fires
> first, the multi-ring reset fails its context although it did nothing
> wrong. Seen on Polaris (gfx8) with a long Vulkan compute dispatch and a
> VA-API transcode (radeonsi uses a compute ring): the transcode times out
> first and is killed with
> 
>   amdgpu: The CS has cancelled because the context is lost. This context is guilty of a hard recovery.
> 
> and the ring of the long dispatch times out right after it:
> 
>   ring comp_1.3.0 timeout, signaled seq=14067, emitted seq=14069
>   Process ffmpeg pid 12196 thread ffmpeg:cs0 pid 12198
>   Starting gfx_v8_0 IP block soft reset
>   Successful gfx_v8_0 IP block soft reset
>   ring comp_1.2.0 timeout, signaled seq=14215, emitted seq=14216
>   Process vkload pid 12299 thread vkload pid 12299
> 
> amdgpu_multi_ring_reset_helper_begin() already waits up to usec_timeout
> for the other rings to finish their work. When they are still busy
> after that, it is not known which job is responsible. In that case give
> every running job one more chance, as a full GPU reset does when it
> resubmits the jobs of innocent contexts: re-emit the timed out job too,
> without an error, and mark it and the job that runs on each busy ring as
> spared. All of them start over with a full timeout. A short job that was
> starved completes when it runs again; a job that hangs times out again,
> and a spared job that times out is guilty as before.
> 
> Only jobs that were running are marked. A job that has not started yet
> keeps its own second chance.
> 
> A job that got its second chance in an earlier reset keeps its timeout
> when a later reset, caused by another job, re-emits its ring. Otherwise a
> hung job that starves new jobs on other rings would get a full timeout
> again at each of their resets. This way it times out at most one timeout
> after it was spared, however many other jobs time out in between.

Absolutely clear NAK to that!

Regards,
Christian.

> 
> Signed-off-by: Craig Andrews <candrews@integralblue.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 70 +++++++++++++++++++++++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h |  5 ++
>  2 files changed, 73 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> index 538c6a7f4159..130b30d5bb6b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -926,6 +926,41 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
>  	return 0;
>  }
>  
> +/* Value stored in amdgpu_fence.spared_reset by the reset in progress */
> +static unsigned int amdgpu_ring_spare_mark(struct amdgpu_device *adev)
> +{
> +	return atomic_read(&adev->gpu_reset_counter) + 1;
> +}
> +
> +/*
> + * Give the running job of the ring, its oldest unfinished job, its second
> + * chance, unless it already had it. Returns the mark of the reset that spared
> + * it, 0 if the ring has no job.
> + */
> +static unsigned int amdgpu_ring_spare_running_job(struct amdgpu_ring *ring,
> +						  unsigned int mark)
> +{
> +	struct drm_sched_job *s_job;
> +	struct amdgpu_fence *af;
> +	unsigned int spared = 0;
> +
> +	if (!amdgpu_ring_sched_ready(ring))
> +		return 0;
> +
> +	spin_lock(&ring->sched.job_list_lock);
> +	s_job = list_first_entry_or_null(&ring->sched.pending_list,
> +					 struct drm_sched_job, list);
> +	if (s_job) {
> +		af = to_amdgpu_job(s_job)->hw_fence;
> +		if (mark && !af->spared_reset)
> +			af->spared_reset = mark;
> +		spared = af->spared_reset;
> +	}
> +	spin_unlock(&ring->sched.job_list_lock);
> +
> +	return spared;
> +}
> +
>  /**
>   * amdgpu_multi_ring_reset_helper_begin() - Prepare multiple rings for a reset.
>   *
> @@ -955,7 +990,7 @@ void amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
>  	struct amdgpu_device *adev = guilty_ring->adev;
>  	struct amdgpu_fence *ring_guilty_fence;
>  	struct amdgpu_ring *ring;
> -	bool rings_busy;
> +	bool rings_busy, unclear;
>  	int i;
>  	u32 t;
>  
> @@ -1016,6 +1051,24 @@ void amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
>  		mdelay(10);
>  	}
>  
> +	/*
> +	 * If other rings are still busy, the timed out job may only be
> +	 * starved by one of their jobs, for example by a long compute
> +	 * dispatch that holds all CUs. Then give every running job one more
> +	 * chance: re-emit the timed out job too, without an error, and mark
> +	 * it and the running job of each busy ring as spared. A spared job
> +	 * that times out again is guilty, as a short job that was starved
> +	 * completes when it runs again.
> +	 */
> +	unclear = rings_busy && guilty_fence && !guilty_fence->spared_reset;
> +	if (unclear) {
> +		dev_warn(adev->dev,
> +			 "ring %s timeout while other rings are busy, re-running the running jobs once\n",
> +			 guilty_ring->name);
> +		guilty_fence->spared_reset = amdgpu_ring_spare_mark(adev);
> +		guilty_fence = NULL;
> +	}
> +
>  	for (i = 0; i < adev->num_rings; ++i) {
>  		ring = adev->rings[i];
>  
> @@ -1031,6 +1084,10 @@ void amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
>  		 */
>  		ring_guilty_fence = ring == guilty_ring ? guilty_fence : NULL;
>  
> +		if (unclear && ring != guilty_ring)
> +			amdgpu_ring_spare_running_job(ring,
> +						      amdgpu_ring_spare_mark(adev));
> +
>  		/*
>  		 * Backup current contents of the ring.
>  		 * The helper takes care to only reemit unsignalled fences
> @@ -1059,7 +1116,9 @@ int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
>  				       struct amdgpu_ring *guilty_ring, int ret)
>  {
>  	struct amdgpu_device *adev = guilty_ring->adev;
> +	unsigned int mark = amdgpu_ring_spare_mark(adev);
>  	struct amdgpu_ring *ring;
> +	unsigned int spared;
>  	int i, r;
>  
>  	/* Set preempt condition, rings are now allowed to execute submissions */
> @@ -1107,6 +1166,9 @@ int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
>  		if (!amdgpu_ring_sched_ready(ring))
>  			continue;
>  
> +		/* The scheduler is still stopped, so the job cannot be freed. */
> +		spared = amdgpu_ring_spare_running_job(ring, 0);
> +
>  		drm_sched_wqueue_start(&ring->sched);
>  
>  		/*
> @@ -1115,8 +1177,12 @@ int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
>  		 * before the reset is judged by the time it already spent, and
>  		 * its timeout can fire right after this reset. The scheduler
>  		 * re-arms the timeout of the guilty ring itself.
> +		 *
> +		 * A running job that got its second chance in an earlier reset
> +		 * keeps its timeout, so that resets caused by other jobs cannot
> +		 * keep extending it.
>  		 */
> -		if (ring != guilty_ring)
> +		if (ring != guilty_ring && (!spared || spared == mark))
>  			drm_sched_resume_timeout(&ring->sched, ring->sched.timeout);
>  	}
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> index 6224a9f94826..6dd2d21fc558 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> @@ -152,6 +152,11 @@ struct amdgpu_fence {
>  	u64				context;
>  	/* idx for ring backups */
>  	unsigned int			backup_idx;
> +	/*
> +	 * gpu_reset_counter + 1 at the multi-ring reset that gave the job its
> +	 * second chance, 0 if it did not get one yet
> +	 */
> +	unsigned int			spared_reset;
>  };
>  
>  extern const struct drm_sched_backend_ops amdgpu_sched_ops;

