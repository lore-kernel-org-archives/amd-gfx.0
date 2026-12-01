Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DEC606A337
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kiyT0Oxd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95BDA10E306;
	Tue,  1 Dec 2026 14:09:36 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010009.outbound.protection.outlook.com [52.101.85.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F55510E306;
 Tue,  1 Dec 2026 14:09:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXo78s/8uJ7y/DYPGVmaaopO2pL9vD6rLThjVGUSMECFGrOeXJFrsMZdNcXEiiRcbWLbfY2BzbrYAYeq9uwELWqsCSv/LoMQFypW0ZOlMM0gkRq6zr06aIUvEuVboY2C1YYoDhgGqpB0LFZNCZALiUOA2JCoYqIiovcRJmEyX1EpQSMDE35JZNcUud6vQMLCii/mw2Fb15qKZhBZmATzE4WPZPWvyKCJEntc/r4gOF4DzhEbw6WFHOnOUdMBpZ0V14c5/n3DfXK5Gw7anPRKTTc++fWH9YS7MKH+GfY9GbiylnHxhHqa/BmK9hvMNqvbBe4RyVsxcuMdlTdK2ymZ5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TNSgW1ViRvFKLE/23SiqFiQz964x2FX9qmeXfcSEL0k=;
 b=r9mBUJspDls3wgZi4OOMIbbYa4xBhKCVZfFLsXR6z07pInFV0D5Kro/Jt033AJ+4qeZlzlqUJfSnpbARQsqk4YS9VxiWYuE7dfBCusaqG0h6l0gA+HPype3LMtWKcqZ/O/TrVv4lkM2lebjAmKRjjueL9gAlq7BKtHOWaxwtwgql7nkaV8oGdP7rhmeeRLm9/NR5dwfxhQ1nrCDExIMbW4LMhcLGXlbIRbxxlnTtAc7Xwr9Yy1e9BVIrObIHc4ynIFkyAucnTLXrUHdYziDx0KI82pcS/eL2SgjgCj+GY4deTM/A3EzJueptb3WL6Sn/ipGt09kGbfFHsiQAOgZmLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TNSgW1ViRvFKLE/23SiqFiQz964x2FX9qmeXfcSEL0k=;
 b=kiyT0OxdEdosuqClzsOtIaFBPWVxotOwnRv6r+N3gGE3exjGck10VrjnumNYliApiGjOUpM3RJK4J03nYeo/trxNmCSO3S/znf6WVQIRgIr6KLGOhwyFJNTPHl9cyS9cop55A4b1AUe9wEZwlREvf1TLDbBa/7GRDbCg7XKtLTQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH7PR12MB9221.namprd12.prod.outlook.com (2603:10b6:510:2e8::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:09:25 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 14:09:25 +0000
Message-ID: <10b66979-1e30-4e01-97fd-72b62fc23b0c@amd.com>
Date: Tue, 1 Dec 2026 15:09:18 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] drm/sched: Prevent overwrite of non-existing
 timestamp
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
 <20261201091712.716354-4-phasta@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261201091712.716354-4-phasta@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0255.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::18) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH7PR12MB9221:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f4b3bda-dc26-48b4-2d97-08df4fb4b42f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|921020|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|5023799004|11063799006|4143699003|18002099003;
X-Microsoft-Antispam-Message-Info: SWMZbBYRWgWciPj54OfYgbi396Y8f6ZRU83xiQB7mzkcghtnZov/SCKeuTKD9AiUtPZyOYBs0JtJaN1DbZ/BgPg6jaVNMlN8i6/tKmkRxCaJTYxzm/zueHUdeW9at5QdnWpdAL0UyJ8UuI4+ZE7nNj93YwAjXJVkKEvQoDQfElpcshNLNVvd3lehFPlr927mAhcb3GTYt487R/ZQhDGVWoAmKMTtBlO1m5HfI3AtmbwngiGJIYRlWCylfamcENID2qnR3b+K6njgLG77j7FCLcl/7jvpXDE3FnMzE4mJQnYYtbF8a+muM7W82bsvMQf8aPTDbtnm3Rl2QIZouYKp2Xdf8fu+YPP/Lu5zboUYPd/6uETuw8WZ1HXIilcBOt+nsHC7tOuUV3nLlpx28pS9eW/sif9Afs7lAnctHe5dB10xi2N9MNKeT6HKxLG03RpUPZ0r5fHG/4Z9eL5/dzHIWmBtA8cXTJYgJ+9QmJX7WYsWOMdMzyNxnkc9ukqk/sN7xmCl5lC6mDGxsH9TiczNWcLqxobUPcHLWbUxwaeyNxaLVMwbI09dizVUrvw7+I8YiQui885t2PKTpFzFjSwSO+RGoFYajHa4PCa1ZFj1bZOQgt/0IPdO+XGo+1+TKSx6+ugXwZx+eTP51VyS2PiYGeCT3QQZs/zqM2DuD49W0zZH1CZnjdGS2TPrbl+UDE+CcC7Ab70u6FM/QU7euR2W+w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SDEvaEk0ZldjMDFGMWlIVnZjOE5jclRnMi9jQlNpaHZJUU9GTFg5SDVHUW05?=
 =?utf-8?B?Y2M2OE5PeWtYWGFqYVpsOEt5ZEd0S0l5U21aZGFVczBIZEY3VXpvUkc3cXBa?=
 =?utf-8?B?Y2cwWFlreWhyNGlpTWZ4eHpIaWZvSTRQWGZMM1pwM1NUOXlFdGROMTRnRHBC?=
 =?utf-8?B?SHo5aHRDWFNkQnJxVWRsWmhLZ29QSUVlQWVKWFZheU9sQ2xhT1pHcllmanAr?=
 =?utf-8?B?Zktoa1JvaUc2djhiTXZiZ1V1Y3lPNlhHbEZ2TW5TWFg0V1U5SCtneUpLMEFa?=
 =?utf-8?B?S1NDb2pkcUFMWVh6dnVWNkFvNk4vMzAzanlhVjhhY2t0cFJET2RBaHdzUlhj?=
 =?utf-8?B?ZGtwN0VSOXNnMG0ralNJdXZRMmR3b1FUMXh4TWZlTXkwbnlTaGFmc1FBb3lj?=
 =?utf-8?B?VGJ4U3BveDRWdU5pNFd1N1VieUNiNUlYVXpibGJJbG80b3FRU2lwditJQUlY?=
 =?utf-8?B?K3NhQzhxOStmTXdPcC9vcEtyZjUxQ29ZWGZMUmQ2eHVDbUIxenZFa1RVRmtM?=
 =?utf-8?B?cXVFczE2MDhxTjREN3Q0d1JNaWFRcjdVMFBhaVRkWGRxWURFVzRHblZWd0Fr?=
 =?utf-8?B?Y2lTbThXaktVUTUyQ2o0YUlkWTUwazVpU2hJR2tzYVdSUjdWY2wzS0Qxd24r?=
 =?utf-8?B?TFRodDQ4eGw5SnF0UzM3bmN3U2h4dzFzczlkajVWdUVDQVN0OURlRzRIcXFF?=
 =?utf-8?B?amJyMDZmU2RMYWovdDZLV1lwYXhEQThvZzFSbFB4d1pUOENHY2M1ZERyRngy?=
 =?utf-8?B?QUpRUkpuYXF3ME9sRTBYamV6WmkwTGo5UVdvVURvUE1WeUFWczJVSkNiOUlK?=
 =?utf-8?B?elFBMW53SEpJWXYzZlRTcFlubVg2WjBaWmR2UkRXRkRRK0dseFdIV3FKS3Rt?=
 =?utf-8?B?RVdrcElLZUJoN0JxYXlQSm5vdk5ROTBsd0J2MWpCZEN3eG04VjR5VlRHbERn?=
 =?utf-8?B?V1ljV0V3VXNQSjFra1BrWG1ObTVIUnlNUXRKSDFXTTdtdXQ0M1JOaHh4VHNQ?=
 =?utf-8?B?R2JPeW1rdlFxajhoNzVYT1hyYXA1bDl2VkRROVBTa2JEZi9aOTB6cVZlbUNa?=
 =?utf-8?B?K1ora1EwVDhaRUhIc0FhYWh0ZWJnWFBudWk2M3RQdk8xMitkZ1BYMHUyWWJT?=
 =?utf-8?B?NlQ2VVU0bjJ0MUpwR1pWUlhHMXk1Mi94bGE2Z2JDY1E0eTVjc0pnMS9IWC90?=
 =?utf-8?B?RXlMeXpCaDFDVktwL2lCSWQ0L1Q1cjFseHBzRE1hMDQ4c25HaFQ5MHM4WDhh?=
 =?utf-8?B?dHVScXo5SVFhS1FITVY4SGd5NGNudE9PZ3QrQy8xeW5PV3BRYitteXJkZVFL?=
 =?utf-8?B?UFczMGJvbkdQTThOVkswQlhoSzV3UUZ5UXFYK3owMTQyazlTRTVtVE1ERHVW?=
 =?utf-8?B?dU5XWHhoN2dnQS9kMFpnSW12MGlZUGlLMHN3RTRvVzdOZ0RlYU9JY0RHVUpr?=
 =?utf-8?B?dnhRS2xxVyszV3FmK1JvRzU3L0RvdEY4SXBqNjR3K0lkcnBqWnNCa0o0OGYr?=
 =?utf-8?B?aGJSUTZMcnJVZU1FOHNWdk5XTDd6OHMvVzYwclB5RGpaZEJLTVhoNWo2NW1S?=
 =?utf-8?B?UlNRbTgxVkVjYWxqekJDQVU0VXRvS0tFemNvajJkRTR1aGFjTmtWd0lqakNW?=
 =?utf-8?B?TUpwZmtLc21HNVNsS2JIOGZrU1pZN2pRajlFWUQ1d3VFeS9GRjJOTTJLVEUv?=
 =?utf-8?B?bytCdFpIb2QrZ0JPanR1SldOYnkyZXdYZjlmRi9xNkVKRndBenlwd3RIYjZG?=
 =?utf-8?B?NDd2c0d3SEJZWXFab2dGV3RTQzlpWlp6QXBWcCszZHNiNis2Zm9mYmlaSVpS?=
 =?utf-8?B?MlZGbENLRmxwUmF6WXdtNGI0Z1drS3pMUWRxUDBDNHVqWjRvKzRuZjZjcWVl?=
 =?utf-8?B?ZlFtdkZIRmMrSXA5aVkzK0xFQk03MWxjaUZjdmZzRk9IUXZ1cVcyUHloMi9V?=
 =?utf-8?B?SUczRWtva0tvR3kvM1ZWNWJpZzNhajBWb3EvZXAyRjByQlRiNWw1WEE3RjZX?=
 =?utf-8?B?ODdLREdZcCtwWVBWMVhoeHJaRjl0QnNJOGUydlM4cXZ4RjFrV2tKcjV2ZXJi?=
 =?utf-8?B?eWtOcklEWk4zaVU5R0NNS0ZFeTNFTmlBMVFZWFd3Vm9XVXhBYUF4bDc0TEo3?=
 =?utf-8?B?WUVzdmdJMkV2U0pwL05hU1RKNnhpSmphek55Yk14K2U0UzIrcHQydFYwMVJz?=
 =?utf-8?B?REZCa3ZlWEFhKzFWb2JMdzlXZDNVZlNXMElQejdjVXdYQkVTNUwvZFJlZ1VQ?=
 =?utf-8?B?RWpIemFEcmdNUWcrd25IUGtuWTRqbEszWFVMWUZvRTQ2YTJhWk9LVzNsUVFx?=
 =?utf-8?Q?iSMRoE00Kld4TbdNwW?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f4b3bda-dc26-48b4-2d97-08df4fb4b42f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:09:24.8151 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4ZZR0IamgFS36E0f0f0FBz4JxqS64lMnYzDeiyHVNPoEm5tebDbKYtp9tHJu/WpE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9221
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
> dma_fence timestamps could so far be written and read without any memory
> ordering, a bug that presumably got overlooked because x86 is strongly
> ordered. On more weakly ordered architectures, however, bugs could arise
> at any moment since this is UB.
> 
> The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
> to be read as true before the union containing the timestamp actually
> has the timestamp set.

That is unproblematic as far as I can see.

> 
> drm_sched currently (sort of illegally) overwrites a fence's timestamp.
> To do that somewhat safely, you have to wait for the timestamp to be
> present, otherwise you overwrite another member of the union whose
> memory the timestamp shares.

That here is the real problem, but is that actually possible?

> 
> Ensure correct ordering in the scheduler's timestamp evaluation through
> test_bit_acquire().
> 
> Cc: stable@vger.kernel.org
> Fixes: f7fe64ad0f22 ("drm/sched: Split free_job into own work item")
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  drivers/gpu/drm/scheduler/sched_main.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
> index 99252674e266..1a40a3549d7a 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c
> @@ -928,8 +928,19 @@ drm_sched_get_finished_job(struct drm_gpu_scheduler *sched)
>  		next = list_first_entry_or_null(&sched->pending_list,
>  						typeof(*next), list);
>  		if (next) {
> -			/* make the scheduled timestamp more accurate */
> -			if (test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT,
> +			/* Make the scheduled timestamp more accurate.
> +			 *
> +			 * TODO:
> +			 * Stop overwriting a fence's timestamp.
> +			 *
> +			 * test_bit_acquire() ensures ordering so that only
> +			 * timestamps that are actually present already get
> +			 * overwritten (timestamp is a union).
> +			 *
> +			 * The counter-part of the barrier is located in
> +			 * dma_fence_signal_timestamp_locked().
> +			 */
> +			if (test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT,
>  				     &next->s_fence->scheduled.flags))
>  				next->s_fence->scheduled.timestamp =
>  					dma_fence_timestamp(&job->s_fence->finished);

