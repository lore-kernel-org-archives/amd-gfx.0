Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4939606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 10:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HlECXNsl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5496F10E0CD;
	Tue, 15 Dec 2026 10:02:37 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012038.outbound.protection.outlook.com [52.101.48.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73AD210E0CD;
 Tue, 15 Dec 2026 10:02:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E5x/jSmJkX8h4I75BK9b1fk4JMxZwqDeWUxmOxaHHndL7IGHeFEOJ4124c1k3y3CAq/z1/uFEFBQGHCN8DQYAK4/HqpJIUDgIV+71hrZqc2daxLAjp2lazqTtJCY8T15Qjo1u0fqTqFAjHjyglCe5RvLFb3jEvUtW4sTx43QEiId7tgUJs3XJpjj78V0iXKC9NKrIyb5M5AFikTX790ani++gnPDgis/MnNoRfaEdJ2G7x0Z+upQNxnOvh01944sRPzOTJyZD4FPpbTomhyy7m85bkb3R1HzSpirho8Sy1ume0/USS/eKWESgUdx/kT8mNGh+jB34dogfJnOounYEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6xw01aLIW/Dxu8jD+GKsdRPalOu3AGgtmFQrvZH7vsM=;
 b=nnB48N079xeQR6Otcc5HDpArEwF3K5/stJsYo1H8XdyCIcvxZ4PVhn0b6KZ17vQd/JzLe92o5QVrmK/k9FOLEXRvt5w9qCB0FhY0PQbfWwlLkikX1CY9G8ZppoCpYIHoV6ZjzsuiUFvjkg+oQxuwgACwUA5kRr1mUTlmyV4olHjc0fqg/TqY6hhHqI6dgQuqZGj1JYuUn/Y6yhXtVCKVw7RCb6/TM7ldBvUr3CDJb9mwilXP8fmypTXDK03quS7ORuk5Hc6qiTqMWeOjwMl1+836yQmqknDMFwNRrIF28bryh1dqxC5ODLwuqfvIapeiK/4TAubYxp01AiPGHgC8aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6xw01aLIW/Dxu8jD+GKsdRPalOu3AGgtmFQrvZH7vsM=;
 b=HlECXNsln8JFKRRFVpFdxJEond8+rrpPvcGh64zZQkGmPrw2UUe1i0pgGiHAfMSFkBZHgTI+IHmaVGDshUX4zMuYnmZL7PHkDowrvyaApofOWytIV9vF07Qe9xACJYAo3dpugDMJcaxs3JMTwQkp6jXrJQFk9BqQiqq3ha4rHIA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by BL1PR12MB5948.namprd12.prod.outlook.com (2603:10b6:208:39b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:02:27 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 10:02:26 +0000
Message-ID: <bc507ca7-c9ac-437e-a568-ae9ca7215026@amd.com>
Date: Tue, 15 Dec 2026 11:02:23 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
To: Craig Andrews <candrews@integralblue.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>
References: <ed850bcc-6bde-4849-b6c5-148f1ace2fbe@amd.com>
 <20261214212544.37708-1-candrews@integralblue.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261214212544.37708-1-candrews@integralblue.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0370.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f8::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|BL1PR12MB5948:EE_
X-MS-Office365-Filtering-Correlation-Id: caa6c082-6ab8-4b30-b3ac-08df5a9285b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|261026140227099003|261021121427099003|10067099003|261026121527099003|261022113327099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261009223027099003|6133799003|11063799006|5023799004|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Gq/6G29ArdItPGmlmCLN8JFWYXrp5Uuxd6Uo8FTKO1ZLFke1Y0FtvWlHsvbay0QhRnXMr1RsSWdBmhxjwE1ERJsOg/AKHBXcZY+Zx/lXldtntmd+DJaALqA7gvZq50qMROcfB5oKPKAkve4bMvkoPUl7BqOp64EQBlB6t8ZXjZ3TRU9V2mnRIadxLG4HjJeLTlm9hkOh+31i3op4hqvvBXalBz6cpeVEQCwO4IrTxHvipOz3ME+NaGVDTT5BaMxbpamhNnPlEHdtRbi9HONSy1s5vnh9vke5ZJL/r/c5WphSG9W/BzAgIs6ygddtqG1Cioq0wIgRoETLjIsrPkBNWmDLOTsih9V+p/ZjuzZQEgiDMTqef3CpoQLaLOPGgSFb0qMW4bPPepCglNBPZeYq73y3HNeigA6IGnCuYo9wjMo+cd2C33ca/T2nXiOsuzzFj4sON2POHinLmQcmUVVcfSHqxzcfd4apI1XwDpTICcWKYOFpnUDoUDYd8LAAiF6G6S+sptDTp3Tmh2Vp0iTaLrGvV0I74bQhsfBBKP3TGKhJJYPs2OKWYZY3VHjrlM6OC13EkLZV5xpbyaU86Toi2p/i019GKVCgmtP3ASkm+zq6L3dIv4hpXNMQ7Sclt3Oa
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(261026140227099003)(261021121427099003)(10067099003)(261026121527099003)(261022113327099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UFhudVovNnBGMklvOWhxcXdGM2dFUWkxdWdZRmNINmIwV0pRVDg1ODVrZ2t4?=
 =?utf-8?B?aU9TYVVWNDdOMVVPM3d4aE9aYit6UDAwMnpzak1wazMvZUczdGlIVTNlVXBs?=
 =?utf-8?B?OTZiY2xRS3Z3ZUIyN1pUL1QwUVEzQjIzaFg3L1JVV3dZYWJIYmZsRCt6cEZG?=
 =?utf-8?B?a2dISFcva3hhcGJNRzB0RWNGM0t3ZVYyV2kzRE83N0psUlVuNDhJM1JaRkRm?=
 =?utf-8?B?WEZ2ZXdkOGp5VmtzdW5JZmZLZnB0eVBkdGpGUkQ0cWtjYnhOUnpZVWVBSm5q?=
 =?utf-8?B?Sm04VnVkT1MyUkZqWmJGbUJ5ZWZmV2Q0SlNCN25GdlpRMFlGZnpWc0pHcGE1?=
 =?utf-8?B?OU5qQkw3NlNQRGZjWUozemRHNjdxR0ppNFZVNGQ2dlpVZjFoNkx6RjBxQjhW?=
 =?utf-8?B?VW1lTmFPNHRUa2dZSmI1dVQ0Z2d3QVRVTklmMW81UHZhOVJhWmZ3L1BHTzJJ?=
 =?utf-8?B?VDhJUDdBQXNTbWh3Q1BiMjZkbzlERnF6Q1M4ZEtQeFRLQ3JnVEpFTVdBaHRx?=
 =?utf-8?B?dSt6azZTYkJUdmpYbm5aR1hMNitCL1NGNXRIdVZTOFpwOU5VMkFiazNXMENQ?=
 =?utf-8?B?THN0enU4TTlBWFZuelpDSWEyZkpxK2JiMnd4S0dFdTROSlZSaGFqakpiWVdT?=
 =?utf-8?B?ekppeGJLTFJLU2hPY25OQWtwT1l3TExlMm5QcDFjRlZpaTVsTmtpV2t3aURN?=
 =?utf-8?B?Slo0Q2pNS3orcFMxQStSUERyN1pZTldpWkE1RUlNYzJyRW5MNmdSWmpZdk9G?=
 =?utf-8?B?VHZ5T040OUZpVHB5M2wrdEVYYUVhdWorNXhEVnNiZEhERDA5a29NeVBjdFlv?=
 =?utf-8?B?ZmR4L3IrKzl5RTFqNjJQWDRjaTBoN3NzKzFJQ2Z3SDBUR3hrOTduMkU2eW4z?=
 =?utf-8?B?MUl0K3pzMVE0eVQ1WFdyUlAwVkgrYllFb3IxSEFvRmpld1VRcWpUSWtoSEJX?=
 =?utf-8?B?dGYxbUFUcWZycGJUbnB2djN0MmNNSUdJN00wU3FQSmVKRUFTemlna2NYUGRl?=
 =?utf-8?B?K0VoRnJ5T1Vhb0h5V0RVdmhGYXpOVlJhdVBmUmR6WGNLY3BST2hJZHJ5ZEJi?=
 =?utf-8?B?Mm1mNGxyU2JrbVc3TE1ZWnQwaVp1bDM4TzErQWdmNFZLOXBQd29xcUtsd3pj?=
 =?utf-8?B?ald3NzgzQTh4aU40a0daRGZickdPais5Wlh2MnJhd1I4TFZKVTNHeDFzM1BF?=
 =?utf-8?B?V2l4QVEyaFcxLyszRzh6ZmF0VW9GNG9FRlFQTlZYbXBCWmI2RDN2NUw1Wjcr?=
 =?utf-8?B?TnVMTE53ZGJ4UXA5MkZHeWEvSFpPSWZOVGhWTTZZYkl5ZXVRTkYyOEw0Zy9k?=
 =?utf-8?B?ZGQ5MGJTM3ZLOXNxWmFPeXRCYmRGMGZ1a2hDZ0xsRmdyUlVvL1czUU5kaG1N?=
 =?utf-8?B?b1h3WGxTZzZ4NElzeitmcTlRSXdJblF4Z1RGRFhjZHM2ZmZlZTMvRmxZUTdR?=
 =?utf-8?B?VFZ6TXNNUTVRbVM4NEwyRFNRNFd2RytkaWpCR210a1hpNVBidFArTFIySGZ1?=
 =?utf-8?B?djdTaXM0TmJQTGpwT2FaYzMwK3dRZ1hhSG0wWXBTMjUzYUVhZzdVcTFFUVI3?=
 =?utf-8?B?R1l0NDF0aEU2dVVFU0x0LzNBZ042aEhQUlRNNDl1RERkMjJhVUdBWVJJbExF?=
 =?utf-8?B?YTN4MlB4cmdZdVlBRWVVVGhIRFVoVmpRRWNXc0lNY2UvSWozZFZ6U2ovcXor?=
 =?utf-8?B?enF1RHVXdGdMc2xGOFdNL1NTMEZJdEQ0VUJvWk5sT1NvWkM4SnpYSVo4YVFX?=
 =?utf-8?B?ZDMwU1VFc1lGTy9WSzZXTG5sMlZ1MCtKWGNITEc3NlNLRW9nTGU3T3J1bGZU?=
 =?utf-8?B?d2JTQXRCdkxlQVFiVUdLcUdjZFI1NEpPVURUbGx6S2lsOU9VNUI0NXRXWDBU?=
 =?utf-8?B?eGI2UlJVSlI0c25KR0RXcDBuNVRCaXFBUTRRd0RoY1pNdmZMSFV3dzZhTGps?=
 =?utf-8?B?b2JDVFJiL2t4SkkxZGF2L3V1Ukl1YTZEblB0a2g5Um5tTUdnSUl6NGdTZUVy?=
 =?utf-8?B?a3VtMXU1UkZHWWhENEZuUTJqSWxteGhibVFBTHBRdzhtUGI4bm1kczJ5Ukhv?=
 =?utf-8?B?SHlGSkRGUHd1VFYwcmZXZ2dRdjBBWmwzTDU4ZjJ0T2tRdlJTVkhzY3FDRVYw?=
 =?utf-8?B?SkNjaDlqQm94Q1FGeVEzY0hOeGZsTnVxeWk1UzNZYkdYUVFIajRSN0JXL01G?=
 =?utf-8?B?NXBjTEJ6NHFpakFORlJwNGZla3FpNTZKdFkvNzdjeG0rUjVIdkpOdUVBaVc1?=
 =?utf-8?B?dkFrcFRwNzYvVkhacUg5OXFLVEMrVTZ2YmZJajhmRmswaUtVRWd6dDZ0U2JY?=
 =?utf-8?Q?if3lu8b7oyTkFpByLo?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: caa6c082-6ab8-4b30-b3ac-08df5a9285b6
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:02:26.6766 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2LSyIZ/SIf12mupSnBp4GuCBpazZ3DIV6oP97WSf3yYgLqyPVuTTt0T9L6KVcgoX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5948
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

On 12/14/26 22:25, Craig Andrews wrote:
> Soft recovery sets -ENODATA only on the fence of the timed out job. The
> jobs of the same context that are already on the ring then run normally
> and signal without an error.
> 
> The error is meant to be passed on to later jobs of the context:
> amdgpu_job_prepare_job() fails a job when the job popped before it
> has an error, and the CS ioctl fails when the last scheduled job has
> one. But the job after the timed out one is usually already on the
> ring, and the job after that is popped as soon as the timed out job
> signals, while the one before it still runs without an error. So the
> error is lost, and userspace keeps using the incomplete results of the
> killed job.

AH! Sorry, I was confused and overlooked that you are working on soft recovery.

I though you had a problem with queue recovery.

Soft recovery indeed only kills the wave of the current submission and eventually also only partially.

> Reproduced on Polaris10 with a Vulkan compute dispatch that runs longer
> than lockup_timeout, with more submissions queued behind it:
> 
>   amdgpu 0000:08:00.0: ring comp_1.1.0 timeout, but soft recovered
> 
> About two thirds of the dispatch results are never written, but every
> later vkQueueSubmit() returns VK_SUCCESS. Without the extra queued
> submissions, the next vkQueueSubmit() returns VK_ERROR_DEVICE_LOST as
> expected.

No, with soft recovery VK_ERROR_DEVICE_LOST is not expected behavior.

Vulkan doesn't have a concept for killing only parts of a submission chain, so the current behavior of only setting -ENODATA on the fence which has killed waves is already correct.

We also wanted to drop soft recovery and use queue recovery instead exactly because of such issues.

Regards,
Christian.

> 
> Before the soft recovery, also set the error on the scheduler fences of
> the unfinished jobs of the same context on this ring. Do it before the
> recovery, so that none of them can signal without the error in between.
> The next job then gets the error from amdgpu_job_prepare_job(), and so
> does every job after it.
> 
> Fixes: 71eaac368dcc ("drm/amdgpu: add entity error check in amdgpu_ctx_get_entity")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6294
> Signed-off-by: Craig Andrews <candrews@integralblue.com>
> ---
> v2: rework as suggested by Christian König: instead of also checking
> older fences in amdgpu_ctx_get_entity(), fail the guilty context's jobs
> on the ring when the soft recovery happens.
> 
> The error is set on the scheduler (finished) fences, not on the
> hardware fences. A hardware fence error reaches the finished fence only
> when the job signals, but the job after it is popped as soon as the
> timed out job signals, so amdgpu_job_prepare_job() would still see no
> error there.
> 
> This also changes what happens when the soft recovery fails: the
> context's jobs on the ring keep -ENODATA, so after a full GPU reset
> they are skipped instead of run again. That context is marked guilty in
> that case anyway.
> 
> v1: https://lore.kernel.org/amd-gfx/20261213193223.66958-1-candrews@integralblue.com/
> 
> Tested on an RX 580 (Polaris10) with kernel 7.3.8 (gentoo-sources;
> amdgpu_ring.c has the same soft recovery code as amd-staging-drm-next),
> Mesa RADV and the default lockup_timeout, using the reproducer attached
> to the issue. Each mode runs one dispatch for about 5 s and is soft
> recovered after 2 s; the "probe" step is one more vkQueueSubmit() after
> the dispatch:
> 
> - 1 short job queued behind the dispatch: the probe returned
>   VK_SUCCESS before, VK_ERROR_DEVICE_LOST after.
> - 4 short jobs queued behind it: VK_ERROR_DEVICE_LOST after (not run
>   before the patch).
> - nothing queued behind it: VK_ERROR_DEVICE_LOST before and after.
> - llama.cpp (Vulkan) under VRAM pressure, the workload where I first
>   saw this: before, wrong output with no error (26k token prompt);
>   after, the request fails with ErrorDeviceLost (50k token prompt; at
>   26k this run had no soft recovery).
> 
> No new warnings in the kernel log. Built with W=1, no warnings in
> amdgpu_ring.c.
> 
> Not tested: other GPU generations, gang submits, and lockdep, KASAN or
> sparse.
> 
> Tool use: the investigation, the reproducer, this patch and the
> changelog were made with an AI coding assistant (Claude Code with
> Claude Opus 5.5) in a session I directed. The tests ran on my machine.
> I reviewed the change and can answer questions about it.
> 
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 28 ++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> index 411c748..306fcb2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -428,6 +428,33 @@ void amdgpu_ring_emit_reg_write_reg_wait_helper(struct amdgpu_ring *ring,
>  	amdgpu_ring_emit_reg_wait(ring, reg1, mask, mask);
>  }
>  
> +/*
> + * Fail the jobs of the guilty context that are already on the ring, so that
> + * none of them signals without an error. Jobs not yet on the ring get the
> + * error from amdgpu_job_prepare_job().
> + */
> +static void amdgpu_ring_set_context_error(struct amdgpu_ring *ring,
> +					  struct dma_fence *guilty, int error)
> +{
> +	u64 context = container_of(guilty, struct amdgpu_fence, base)->context;
> +	struct drm_sched_job *s_job;
> +	struct dma_fence *f;
> +	unsigned long flags;
> +
> +	spin_lock(&ring->sched.job_list_lock);
> +	list_for_each_entry(s_job, &ring->sched.pending_list, list) {
> +		f = &s_job->s_fence->finished;
> +		if (f->context != context)
> +			continue;
> +
> +		dma_fence_lock_irqsave(f, flags);
> +		if (!dma_fence_is_signaled_locked(f))
> +			dma_fence_set_error(f, error);
> +		dma_fence_unlock_irqrestore(f, flags);
> +	}
> +	spin_unlock(&ring->sched.job_list_lock);
> +}
> +
>  /**
>   * amdgpu_ring_soft_recovery - try to soft recover a ring lockup
>   *
> @@ -453,6 +480,7 @@ bool amdgpu_ring_soft_recovery(struct amdgpu_ring *ring, unsigned int vmid,
>  	if (!dma_fence_is_signaled_locked(fence))
>  		dma_fence_set_error(fence, -ENODATA);
>  	dma_fence_unlock_irqrestore(fence, flags);
> +	amdgpu_ring_set_context_error(ring, fence, -ENODATA);
>  
>  	while (!dma_fence_is_signaled(fence) &&
>  	       ktime_to_ns(ktime_sub(deadline, ktime_get())) > 0)
> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9

