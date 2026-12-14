Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42EE606A68F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 11:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Cb9d80L3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E21A10E52C;
	Mon, 14 Dec 2026 11:10:58 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010033.outbound.protection.outlook.com
 [40.93.198.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5286510E68C;
 Mon, 14 Dec 2026 11:10:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QrdZo4ZDDix67b/pszB5JScXUT8Y8URzNlfWtqHUYYHti2NfhjRI2dc1FEBqOYaD5lCTIltCc1bAprp37DZ2ZZNuUNJqfgHDjkOTHE/PPO4w2MBYhd4fuMShaQaeFd/TrWbykiGETJTkECJqP6JMbzTZ+x02q5MNAW9H/g8jtZ7aZ+2YmVpsenwXlwKjZP3hTqCFae6y/291QrceBt07zObwuzmKtyXMY6XYIiYYLBWgCEBInXmUhomzale/8VSOyUNpXE3kGOxqdpINXC9/Y4PEkBMg+FhlWxcKHDKzAubGJMjeI0/pfSpI3GPq4jCbXqwxJUhC7b0M/4tyVXiKqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/2/MYxx7AHyq9ySx+L/YbsK/qI7ZjKWDSvsQJ6k+auA=;
 b=OVFyC0SXh/FnKhnYh+rwasNn9w0j9g7oxnUsh4HJ8+9MiPh99S6bGhtiVrd0xEsRNmAThNWnmvAR6kugyyxSEJtWAy0UpsYkUCW6pykKVuxakQmqLzkECAqLs1KlXzPPY13A06za07QSh7lg3E27IrO4TFKS9EdBg85ooQk2KeOI9PbUDOelRXykT4CtDiQZX8rM7/+HoeGgtzJbRW6R6/7uaXZgKjft5fw9IY44PXw3xQ1wFdmhqhexVYvCnWbz2UAhUV5bWGwqfRK0Gvn1rQJfoOXgpitxFE2c2BzYkZJiTVHsN+GPHQRN6dkagk6QnRCMTwSARMNwYM/uifh9Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/2/MYxx7AHyq9ySx+L/YbsK/qI7ZjKWDSvsQJ6k+auA=;
 b=Cb9d80L34V2GTfY8u6bskzQD3PGHRaofOq4jkUVhZD+0HA+owWm8/2fnpyRAfiZVbiwlAWgiA5K6/AeTUco5JVOhWInHj08fxNMbe4z/CagDE89PFaN4GsZvWjXNXMpbJx80o8EQ5zwURc5lIvZcRUtPX4GnaCqjTAbqjG0UBVY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB8786.namprd12.prod.outlook.com (2603:10b6:8:149::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:10:45 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Mon, 14 Dec 2026
 11:10:45 +0000
Message-ID: <171d6572-1b25-4f20-b46f-014580e56b83@amd.com>
Date: Mon, 14 Dec 2026 12:10:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: don't miss job errors hidden behind later
 queued jobs
To: Craig Andrews <candrews@integralblue.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>
References: <20261213193223.66958-1-candrews@integralblue.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261213193223.66958-1-candrews@integralblue.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0180.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB8786:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b271166-b7a2-41b4-a55f-08df59d2e634
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261022075727099003|3023799007|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: tiiBgwshu8JUzzFxBeIWGW0mIPjg5FCGfMbI+7HvcERvyCnEKzJjUoh+vyuJa+qVJ1mZ2QgBsfjdAl36d+9SXMby10AGep8xJCrm1Tj0+gYVfTu5XuRGCR7N+FOxTReDKc+j1T4LXEjFwtxLfJev+LtKbT4SAP7yPGzIg9f/SL/Mc73qiucQZp1RKJyYIPwfeuT3AIzfZ4doUxvvCw+brOpCPqMUAsIMPx4iBEP7fTDBH/26S9fvZn0RzoPvStmdzDXvuV9g73dAWq0oRuVGao3/2OgNxtIDDjqQXplPp1pRFZfAksxNTTRYkqmlcTzn+zYfqj7sWwVQqIcmUwJFYO+j90az7yOQhQd0UgQWYaTgC2H83zejsGIrmcnxzU2JymY0e3A3tcS7EpolWV7zAqk7pSUyjU3pLoGbiAKKXoLfIddDgRPiDOXB/j6U+0teaZy3tUPbaXCmlT3oLsBQGpqatkyll9SxtNDsPJ7YWlFkhsduSWFKFbgc1c5JioKoqrWfHPXTRhHvIoNfaPKHHFn8F/NpLP4/McFJTb8Po8tVVrHrSQnH7ar+Wsc49XdOjSJte89TpqqsuzLjpd1MBvWEYiEOU5gJfT6Sa7dG48CpK4f3ccM8vkIVFsaxYULT
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022075727099003)(3023799007)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RUlBZVlkdElZREo0WDE0QzdTL0drUVZGZTdDNk53ODRHNmR0TlplK1NBd0RR?=
 =?utf-8?B?RkdXNFlaWGdVK21FVmxJTlZvQ2l0aFJMVkEvd0ZIOCs0WVZZN1pWN3ZJd0Zv?=
 =?utf-8?B?TmtIVEREMU9MZXFFVXNMeVBvL3Fuem1XeEVLRzRFNkJjNE5BSXcycWdiRW9a?=
 =?utf-8?B?RFZsYithR2c0VDdKYTlrQ3R1OHBRbndsVEk1bW1aeGhqaFplRVBrcEVkVzZ4?=
 =?utf-8?B?c3JIK3EreklIOU5TM3l2S2w3WEIzZGhra3RhRnN1aGxMZE5GQ3NEWDNXL0xm?=
 =?utf-8?B?STZrbjkyRXEwK3gxb2FBbzU1dXFnM0J2Wk1DdmczWEJwejk4QlExNlZ5MWhz?=
 =?utf-8?B?RHBSb2xtWUVRelBySWRYclZqd0thK21lMFg5YzZqWHNncHdGbTFoeXJjaDk3?=
 =?utf-8?B?aFU4TkIveWtpMWxncG1sdEEzWkJmTURZRlBMTk8zMElFM0V0Z09aUjZhYlBa?=
 =?utf-8?B?TGtjeUdQRDNQK0hYb05ZZXQ2WWh1R0VPbXhEME4wek1GSEdVOHNiS0REN3F1?=
 =?utf-8?B?OG81QUh6MkFNK2I2dFlZZEZGTFE1cHJkakFLb3NjclcwSVlHd2swYjFnM3pa?=
 =?utf-8?B?Z0RBTFRHZXp4SC9ZaktYb2NUYlBFTDVYbkozZUx1RFZDdzVQVTA1bDNlYXBl?=
 =?utf-8?B?MmVCaXRQVkRmN0JkOXgvWkE4RUpzays4NjRaQlJzTFRvejVEeDJkR2h1aXlO?=
 =?utf-8?B?bmwwa0R1TTlHK1pMZXhuYmw4NFlGSzZXQkVQRmhpd3h0MnM2YTQwUlJ6ZTlQ?=
 =?utf-8?B?ZjNSMVd0T1JMdy8yVVdSQ0hzeEdDOUJxaDVYUWRKOGg1TVppdHZieU1SN2VD?=
 =?utf-8?B?UHZuWnNuNTk3SGg2L2pwZHo3Wng5YkQ0UVlSazRxb3lmTWxmU3R0UjNnYzh1?=
 =?utf-8?B?T0dKcStLeGtCUjBSNFpEVldsZ2QxdmI2WCtCMWxMclp4UU82alhJcEpwZCtR?=
 =?utf-8?B?VEt2Z2VWSU5PekljY0hwQTVmNGdOVkptU2JoNFdkbzA5TVFWQkd4dUJkcjA0?=
 =?utf-8?B?K2JETytmK1k3UHZHNGZoeWNpN3lDS3BoVjdGZU5KR0gzeTN3eFlRTlcvaGV0?=
 =?utf-8?B?ZE84bjVISUtNNUNBMkV0VEJoWlp3RndQTHA3TFdHTkx6bjhGK2dpWTlzVnE0?=
 =?utf-8?B?bk8zalpad3Q1MTl2bTkrMlhXNVZxZk1XUTc0eHVRa09NeHBsNVhVRFRaNFRE?=
 =?utf-8?B?QjMrN1FFUHJsWXkzUzEwWVRNM1dBSC8reXhaVVk3ZXFrQm5icmozYWdHUUwx?=
 =?utf-8?B?d3RQWHJyWFRIWUtXYzFxR0MycTZ2VUpnMHlwd3d5eFpCQzZpVUZpUWViV1p6?=
 =?utf-8?B?U1FkRTVLQ2pvSmFNcDVKcTdNMWdaeitlNWgrSDZqUkJ2N3o1a1R2Z1RzdWR0?=
 =?utf-8?B?cE1ubVlIMDYyWldIUUVmMnZEU25sSkVMZm1uQ3REQUNNUDU5STk5aG8xdE52?=
 =?utf-8?B?TjNXTjRzYTJmb2diSG1MTUJqcm1aQS9FbDdUOHc4Um1CQjl2aW9PRmtzbDBQ?=
 =?utf-8?B?SWs1T0Njd0MwM2hOalppRmFCUWpDOXc1MXFMU3NoNUloa3VUQmdycmhHSkhG?=
 =?utf-8?B?eXBtdmg5alBDd0M1RU5kckR0a09NOENJRmNhQUxUOW92QXptam9YaDBTUVhQ?=
 =?utf-8?B?VGpDUSt1T25YVjJqamZIUlFxQy9kcTNVSFArV2N0c3FyakVGbXhPNkw1M2x3?=
 =?utf-8?B?Z1BvQjJJM0J3R21pTy9DcTZnNTBBVGJSRXlEY210KzNLY3dWVHVTNitRMi9s?=
 =?utf-8?B?NlpVb2F4OTNaaVYvRWJld05Yc0kvSmxwMG80TGFTR2dlY1pjdDc2ODJRR2g1?=
 =?utf-8?B?eFd1cGtXN0lTVU5zd1ZPbkhCTzNvY2xkblNQUjZFYmlFYStpQkxmbzRMaDVC?=
 =?utf-8?B?NkNyclU4ZUVodzN0ZzVRWnJKL1lyQW5IWEpTQXBIWU4wOUdpQVlyMHYvMFZu?=
 =?utf-8?B?Mmd4a25JLzRLREQwM2hTWW1vQTdQVVpVVEliOUdzSXNvQkRLVVR2TXRKcllP?=
 =?utf-8?B?Zitqb3FnREpOL1JOWERUMUViZ1BpZEJOb056a3hQRDV1d05Cc1JJbGVxUkpG?=
 =?utf-8?B?YkZCY3dFdWpsU0lWcTJZdTJwcG9KaU92WEZudGw2UVBBWUlMcUp2UTNhaFdI?=
 =?utf-8?B?QW9XOXFLdkRGUGpnbjRBNzR5LzZyMmtYV0FVbS9MYTIwNWhzbnRFS25sVDVw?=
 =?utf-8?B?UzdJcGdadld2bWIrOXFMUm8xSlErT1FrQWhEOTQ4Qno3SjUvQXRsN2YvYys5?=
 =?utf-8?B?blJJbFJuR3h2OThaOTFUYUxpZUluOU0wNDVwdmNqeXlJOWlNSlcwMENFVlVm?=
 =?utf-8?Q?BT6Vit1yyp9zwXqAf2?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b271166-b7a2-41b4-a55f-08df59d2e634
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:10:45.3712 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TJDGAeJ+2O/+u/gcCcJxxV8o7MZukd+k5hlAJTrxWAyKpi/c10gjoHCsiA8Zuq5/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8786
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

On 12/13/26 20:32, Craig Andrews wrote:
> amdgpu_ctx_get_entity() fails with the error of the entity's last
> scheduled job, so that userspace learns that its context is lost after
> a soft recovery (-ENODATA) or a ring reset (-ETIME). Mesa RADV, for
> example, turns -ENODATA on a CS into VK_ERROR_DEVICE_LOST.
> 
> But entity->last_scheduled is the newest job handed to the hardware,
> not the one that failed. When userspace has already queued more jobs
> behind the failed one, last_scheduled points to a later job without an
> error, and the error is never reported.

Yeah and that is completely intentional.

And error on a previous submission bubbles up to all following submissions and results in a clean tear down sequence.

So that patch here should be completely unnecessary and is an clear NAK from my side.

Regards,
Christian.

> The application keeps using the
> incomplete results of the killed job. Applications that keep the queue
> full, like compute workloads, hit this every time.
> 
> Reproduced on Polaris10 with a Vulkan compute dispatch that runs longer
> than lockup_timeout, with one more submission queued behind it:
> 
>   amdgpu 0000:08:00.0: ring comp_1.1.0 timeout, but soft recovered
> 
> About two thirds of the dispatch results are never written, but every
> later vkQueueSubmit() returns VK_SUCCESS. Without the extra queued
> submission, the next vkQueueSubmit() returns VK_ERROR_DEVICE_LOST as
> expected.
> 
> Also check the fences of the entity's recent jobs, which the context
> already keeps in amdgpu_ctx_entity::fences[]. A submission that fails
> this check adds no fence, so once an error is seen it is returned for
> every later submission on that entity. The other users of
> amdgpu_ctx_get_entity() (CS dependencies, AMDGPU_WAIT_CS and
> AMDGPU_FENCE_TO_HANDLE) already returned the error of the last
> scheduled job and now return it in the same cases as the CS ioctl.
> 
> Fixes: 71eaac368dcc ("drm/amdgpu: add entity error check in amdgpu_ctx_get_entity")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6294
> Signed-off-by: Craig Andrews <candrews@integralblue.com>
> ---
> Notes, not for the changelog:
> 
> Tested on an RX 580 (Polaris10) with kernel 7.3.8 (gentoo-sources;
> amdgpu_ctx.c has the same code as amd-staging-drm-next here), Mesa
> 26.3.1 RADV and the default lockup_timeout, using the reproducer
> attached to the issue above:
> 
> - "repro 5 queued" (one job queued behind the long dispatch): the next
>   vkQueueSubmit() returned VK_SUCCESS before, VK_ERROR_DEVICE_LOST after.
> - "repro 5 probe" (nothing queued behind it): VK_ERROR_DEVICE_LOST
>   before and after.
> - "repro 1" (no timeout): all results correct and no error, before and
>   after.
> - The llama.cpp Vulkan workload where I first saw this: before, wrong
>   output with no error; after, the request fails with ErrorDeviceLost.
> 
> Built with W=1, no new warnings.
> 
> Not tested: other GPU generations, the ring reset (-ETIME) path (this
> GPU only uses soft recovery), gang submits, and lockdep, KASAN or
> sparse. In a gang submit only the leader's fence goes into fences[], so
> an error on another gang member is still only seen while that job is
> the last one scheduled on its entity.
> 
> The scan adds up to amdgpu_sched_jobs (32 by default) pointer reads
> under ring_lock to each amdgpu_ctx_get_entity() call.
> 
> Tool use: the investigation, the reproducer, this patch and the
> changelog were made with an AI coding assistant (Claude Code with
> Claude Opus 5.5) in a session I directed. The tests ran on my machine.
> I reviewed the change and can answer questions about it.
> 
> 
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 27 ++++++++++++++++++++++++-
>  1 file changed, 26 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> index 2f03492..ba87a78 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -439,6 +439,31 @@ void amdgpu_ctx_fini(struct kref *ref)
>         kfree(ctx);
>  }
> 
> +/*
> + * Return the error of a recent job on this entity. Checking only the last
> + * scheduled job is not enough: when more jobs were queued behind the failed
> + * one, last_scheduled no longer has the error. A submission rejected here
> + * adds no fence, so the error stays in the ring.
> + */
> +static int amdgpu_ctx_entity_error(struct amdgpu_ctx *ctx,
> +                                  struct amdgpu_ctx_entity *centity)
> +{
> +       int i, r;
> +
> +       r = drm_sched_entity_error(&centity->entity);
> +       if (r)
> +               return r;
> +
> +       spin_lock(&ctx->ring_lock);
> +       for (i = 0; i < amdgpu_sched_jobs && !r; ++i) {
> +               if (centity->fences[i])
> +                       r = READ_ONCE(centity->fences[i]->error);
> +       }
> +       spin_unlock(&ctx->ring_lock);
> +
> +       return r;
> +}
> +
>  int amdgpu_ctx_get_entity(struct amdgpu_ctx *ctx, u32 hw_ip, u32 instance,
>                           u32 ring, struct drm_sched_entity **entity)
>  {
> @@ -471,7 +496,7 @@ int amdgpu_ctx_get_entity(struct amdgpu_ctx *ctx, u32 hw_ip, u32 instance,
>         }
> 
>         ctx_entity = &ctx->entities[hw_ip][ring]->entity;
> -       r = drm_sched_entity_error(ctx_entity);
> +       r = amdgpu_ctx_entity_error(ctx, ctx->entities[hw_ip][ring]);
>         if (r) {
>                 DRM_DEBUG("error entity %p\n", ctx_entity);
>                 return r;
> 
> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
> --
> 2.56.1
> 

