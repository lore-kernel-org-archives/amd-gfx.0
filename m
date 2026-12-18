Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2883860A2608
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 12:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eIsNUesi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD4A9113681;
	Fri, 18 Dec 2026 12:46:16 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012039.outbound.protection.outlook.com [52.101.43.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1094C11367D;
 Fri, 18 Dec 2026 12:46:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T6WwDzJm5nZu6WvSvoDGa/+5PhpBeFDXZ4ATuICSSLdpO6gKhyWbACZzdERveNk/ZRLHrr4+tNBwtYgNDnip0HDB9Ymx8mYSYsVPodm5KiftH4ch6xzPqdU2o58xdILgCP12/7zT8Ia7SfRR33x0mG1HqGARhQIZm6k8KDbN9AMeQUAxFd0MtCtEpGH9k7OyTrnOf23Qmev47wngGecEEFny27yw5WFPvwj20ADZh/+4mBBG4l9gsM9p9/1eG81Sz8tBErFIks+E+QgsgkvP77ZTjCv2QAHCFpiOElEeFI3RHqIMS9g/Trf6PfdTNLkiic3wjuhIdqY5XQgIjn3TwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lGMiA1qUjT4qdd/ZFgtkWi0m4TdzRDjlU3sU0n2KIJ4=;
 b=DMltCv1IXiBtG2T715drauwuMV3IqZnqOlswhZfxRM83j5kE3g/WgPm3GRvglkbwLHrKer9Vh2hC7dhRyNVSP5U/bMTMBE/NYaCXqwz3+J2mzXj4nhgiVEs3L++lwbNLAGOYnm2WlRI8sK3/BAWjCdYJ74agYObolt7NK0/qcxjuCcQXaDFm6tXp4iqpjvxzF0h6S+1H+x59bdGwhUsodqcge5eRuV+XIzp/ajdIJcSCgOpdF0m3sHzMGjY/GT3ATcy9hznLXQkinKNQQsGvOLNB1+grzxkKzkKmpNZNMh1yX9ZSNqKvxuChuqKY1WU4RFjmIlJuOCphB83afSmN1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lGMiA1qUjT4qdd/ZFgtkWi0m4TdzRDjlU3sU0n2KIJ4=;
 b=eIsNUesiI+XGKtT9+/+CPtQhtvWCBNlzRG3bbKm3hi9mWmUsdov50CBZ9UxByZRYn2pNBxRwSzbkhi0Zzq2/osKmmmQVh7mCJ9l26IeLBYcUMoASHISG3Mc7xcvttxkRvVqj8Carc+kD8R8gCOsuRiQfheSCdvyeLU1KrL/ONDw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH3PR12MB8210.namprd12.prod.outlook.com (2603:10b6:610:129::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 12:46:07 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 12:46:07 +0000
Message-ID: <657fd9a3-bcff-421f-a08d-725e09124855@amd.com>
Date: Fri, 18 Dec 2026 13:46:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] drm/sa: Stop reclaiming once the allocation fits
To: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>,
 dri-devel@lists.freedesktop.org, thomas.hellstrom@linux.intel.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 amd-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
References: <20261218123037.170216-1-mikhail.v.gavrilov@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218123037.170216-1-mikhail.v.gavrilov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR5P281CA0024.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f1::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH3PR12MB8210:EE_
X-MS-Office365-Filtering-Correlation-Id: dfc5f39b-833a-4c1d-e28f-08df5d04e1ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|7416014|376014|18002099003|22082099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|10067099003|260925022911599003|260925021311599003|261009223027099003|261021135927099003|261026121527099003|261021123027099003|261028144727099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: TMAaRxXE0+5VaF/sCr2PHmwsvi4jkgnUZ4cA2AAIArPuelcwBvEPDcKYxTUYSg+baxurjhjLv8yRj0o/8SHUVtjBQMuiaHe2lkCGCbFFkylByANSrlbnmbLuK1Q9MlBZKdV/BvP/3yp6CLiZLwxzG90KCZbPnp4LXn6gwstDRrRlpJdaX313w2pHsXOTSLCrfLmMYZvfweF0WxXUwY7AvFwZEaCckdoU1JLVZuyhfYuuP79LNY9j/EcVjRA1yBQZL0m3WbGac5e5K1eYADk3eSDMdeET4ALGCwjZGkpd3Ab6QMeMN29WutInCEy9gnymPPxXVW+FPLeoogHC59T8mBmAT69Qd09RVFjJlJT+nXgC4ry/B8OVdaYeQLt1fLnCUygo1Ee5/Qfmni3IEiaDl/ftrysHmUWugLUkmrlMiY3sI6JxWk/h8nMwbkRaSELdp2jGIxFupVvlH2AiG5SvNI5OSehstY0hReqNy3N3ARdtAhCG6FGj4aCumo8m5TFnalxnqDVhbIcwD74fRVSny4Tg4+NpnDBj4Nt9oviBGPczvWWyO1ioedYBO3UlwXSk8WJc2kMkkQJxeJJwGTWhdl1aEbta295086Kx4ICYIkxtC+8Q66SePE8tcLwNEDgGb/9+w+FDYttr4BSkJ1Q7Ovnw0NW2Mhad7KtdG3i9DcY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003)(260925022911599003)(260925021311599003)(261009223027099003)(261021135927099003)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K0tvUlhjUDN6NEZIWVJwSjhTV0tZdnhxdnJ1YzNmR3RaaXdkS0RhaVRWZ0JB?=
 =?utf-8?B?WWN3REJQSU9vMUpaVytwNkltbC9nbjZzZnBYM3p1Y2tFMG8ybEk1WTUzQ3JJ?=
 =?utf-8?B?N3hPMTBwNGlNTU1DSVY4U1hLVWFsMExUTTZINDVXQjNYWXR1MXNHcGs5WkRM?=
 =?utf-8?B?QkpMTk05VHp5Mk9MenVXbWtmcWtjK2RJKzBna1VpMW05UGlQL0hsSGVvODdh?=
 =?utf-8?B?Rzh4RHNJSU8wWnU3UlkwOE9oS255cXVGOGRxcmVTdGRPOTlmYURkV0xPVDA1?=
 =?utf-8?B?YVRIVG9nS1lPK3lCRndGdFl3S1JYZTY3dDE2czUvcmlyZXNIT095Z2kwSko1?=
 =?utf-8?B?WFE0YnhhcnNWL3pPNlVoVkJVMk5iZjhqZEFlNm1WMkxYUWxXU0hTZGpPZHpp?=
 =?utf-8?B?dzVrNnVmUDNkZFRKb1dSTlBpQ1IxOEVCMXQxdTJBTmpORzJoYzBad2c4ZENL?=
 =?utf-8?B?elVkSVNDSTB0S3VEM01melhtWVV1NTNBYjE4N3pNMmlTR1ZGY0xTK2VxN3VF?=
 =?utf-8?B?N1Y3c3pQMDJLODdBdnJVUmlMTUc4eHFjcnRzQ3JudGdqL1lNYnYwS0l4VUU2?=
 =?utf-8?B?aXEvK0pRa2NPUXZNdy81RHRhdHdqVkFhVXJzSFEyTnNpbjZCeXZ6WkVCamh3?=
 =?utf-8?B?WW5SMnlVcldJOFkyTFM3UTVlb21KRkd2K0M5Sjh0YnFPLy9nQlZXOEZITlFr?=
 =?utf-8?B?ZzEwL0wxcS9XMmZ2bDZXL2VuNmxQREpTVFhZYnlXK0RSVm5XOHE0ZnJKZlJi?=
 =?utf-8?B?eWUwbzlxaERRRE1zZ25nVUR0K3JsMUp1a2JYWEZuL2RCSlZQR2dHTms5NWNt?=
 =?utf-8?B?QXhCYnY1U2pSZWxpRW54MzdMS2Q2TGVPdEdSTVpVVTVPOGZtK01tRklDajVh?=
 =?utf-8?B?bkx5TUV3SmN5Y0RYNlMweHo5UC9BK0xYRCtCbEJDMm1xUDliSnN1akpKOXda?=
 =?utf-8?B?NHl3Q0dnOXptN2E4eDNvYlh2dEJGeTZmczRiWmEycDZsVlk0dFJSaitKbVlL?=
 =?utf-8?B?NTJvUStuMVROQlpRNzJpSGJDcm5TeTQ3akhVMFMvdys2L2ZydmlOZk9lcGJl?=
 =?utf-8?B?MzRIMGZISjZOOW5XVUg2MWJJRWZwcTlmQXBmZ0w1WkdGMnpmMVBROTUzczJ0?=
 =?utf-8?B?VjFMVE5jc1daT0ZRaVlIMG1xWmJJVHZhbG5vVTNKbGIrMWthZXE0UHEwUVJ4?=
 =?utf-8?B?NzNlMEdRMWVDOTMxNmVYaHVyNjVLN0VnME5yUVBNbVNHUkxDMExrMHJKT3h1?=
 =?utf-8?B?TW9ZQU1HbkpTVmlybG43YnVvL0gySFI0RlNNZjZTNkJ3RXJLYjFQMXRiMm1G?=
 =?utf-8?B?aG9EaGx5a0tOTXNpbzV5K3lwTHgrS0M0NVI1UnZIY1E3cjE2WmlUemd0Tm8x?=
 =?utf-8?B?bGdZTFE0ZG5qTHFSN001ZWNyU0hCTmVPKzJ1bDB4VU5RU1hrbUx6MU5SeTh3?=
 =?utf-8?B?dUZ0NnR0Nk9QS21TNmF3ZXJkYUZYa3JGa2pUMjEvSHJUQ0VBM3Nud2RLc3JD?=
 =?utf-8?B?VEJQN0htOGFXd0NZYjhJOWVwb3FJM2NEZGhBbXNwNmJqYkNVRGtCbUh0RFdD?=
 =?utf-8?B?d21zb1ZNUWEzM3JncHFwdDRleXpwY3NlK3R6RVNwMmFzSmlTWG5wRFdObkFI?=
 =?utf-8?B?Zi9iamVnSVdlc0E5UHhNS0lGd2ZFR3NlNUFSTFdZWjhKMC9Nb1ZTL2V1WmdH?=
 =?utf-8?B?Ri9BRzc2cFpVbmNFUnNtem1XSURGMHNrWVIxdnBURm1LZTNINHFRMkdFK3Jy?=
 =?utf-8?B?WTI1NWdBYWs1VmdkTnV6TVV4WkhzQUgvaUs5MkhJdTZwNWVtRTJFNjJoT0NE?=
 =?utf-8?B?c0lpRGJvM1lNYkpqSUFDWmRjSzN6MUNzalVEWU51UVlyL3Z6a0xpMmtaRUpY?=
 =?utf-8?B?THFwQTR6WUN5Z2dFOXpTRTVNdEJ2bHBzWm9Hd3BlUElSRC9FQmRrSlVRWFdU?=
 =?utf-8?B?SlhzcE5lc0ZPWTRkcFEvWkh4UUtTWUplQUFOSWg5RHc2WGNNcjVjamlmbVhR?=
 =?utf-8?B?dVlPTFhNZ2lja2dxSGttS3lQZ202WUR1Z25KS0xVR1NKa2s1cnRkd3NhQ2tw?=
 =?utf-8?B?SDh6RmljdWQ4OEhzakF3Rkt6MVJEK2Z5WnFFa3BpcHppNjc3OGhabitZMGhP?=
 =?utf-8?B?NlI2YUhnZXYwTDUrZlZyQ3J1RjdQMVA3Rm4rOHZzMDhFM05ZV0ZUdEF3d2NU?=
 =?utf-8?B?eGJZNWdYT3VheWFDZFZvaFF0SlU2cnhJY0t3ZUk2OXAvSVNPcXZmdjYxSm9j?=
 =?utf-8?B?Q0dvUnhqenpqajBJUUdtUi9qRTNNeVVvWGk1ZXJMWTh0dnMxaEJRL3lMMXlX?=
 =?utf-8?Q?ZjX2x9ugsg2rPEJwnz?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfc5f39b-833a-4c1d-e28f-08df5d04e1ff
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:46:06.7641 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cq9O4oZ5/uH7wACv+Z9XGeFuOFPljwPnZaxQZrAYNMDXnVMLu37i3AQtzCwSQBBv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8210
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 13:30, Mikhail Gavrilov wrote:
> drm_suballoc_try_free() reclaims an entire run of suballocations
> with signaled fences before drm_suballoc_insert() checks for space.
> When the allocator wraps around, even a small request can end up
> dropping hundreds of fence references and freeing as many objects
> under sa_manager->wq.lock. On non-RT kernels this delays preemption.

Yeah and that was completely intentional because it helps with cache locality.

> For example, on a Radeon RX 7900 XTX with KASAN enabled, a 1 KiB
> request reclaimed 1027 entries from a 1 MiB pool. The loop spent
> 21.3 ms freeing the last 954 entries after need_resched() was first
> observed to be set.

That is not a valid test case. KASAN is a debugging only feature, slows things down massively and make the cache locality advantage disappear.

> Stop reclaiming as soon as the aligned request fits before the next
> entry. Removing entries after the hole leaves its start unchanged,
> so compute the aligned start once per hole. Check the next offset
> before subtracting to avoid underflow within the alignment padding.
> Pass the full pool size at teardown to keep the existing drain.
> 
> This spreads the work over more calls and can keep references to
> signaled fences alive longer. Large requests may still need a long
> scan. In the same instrumented KASAN test with repeated AMDGPU VA
> updates, the longest observed lock hold fell from 22.599 ms to
> 1.618 ms.

As long as this doesn't result in an improvement without KASAN I'm pretty sure that it is a bad idea.

Cleaning up as much as possible in one call was totally intentional because it avoids bouncing the cache lines between different CPU cores who use the SA at the same time.

Regards,
Christian.

> 
> Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
> ---
> 
> Notes:
>     Is it acceptable to retain references to later signaled fences until
>     another allocation needs the space? I tested on AMDGPU and would
>     particularly appreciate feedback from Xe users.
>     
>     I used local builds based on db76e4b3b62c on a Ryzen 9 7950X. The
>     worker alternates MAP (read/write) and UNMAP at the same address
>     on one 4 KiB GTT buffer via amdgpu_bo_va_op_raw(). It submits no
>     command buffers and sleeps for 2 ms every 128 calls. Six trials
>     alternate the order of direct updates and a control phase that
>     sets AMDGPU_VM_DELAY_UPDATE.
>     
>     For the latency test, a SCHED_OTHER observer shares a logical CPU
>     with the worker (nice +8). It measures how late it returns from a
>     1 ms sleep, including both timer and scheduling delays.
>     
>     Direct updates, no tracing, 2048 pairs per trial, 24576 calls total
>     
>                                   KASAN off           KASAN on
>                                before    after     before    after
>     VA wall median (us)            11       14         60       77
>     VA wall p99 (us)               40       37        492      761
>     VA wall max (ms)            2.465    1.087     37.638    2.535
>     Observer lateness max (ms)  3.513    3.567     37.484    3.749
>     Observer late >= 10 ms          0        0         24        0
>     
>     In separate instrumented KASAN runs, the maximum number of entries
>     reclaimed per lock hold fell from 1189 to 4. Of 24600 lock holds
>     per build, 24 lasted at least 10 ms before the change and none did
>     afterwards.
>     
>     I also timed 8192 pairs per trial without KASAN or the observer.
>     These are sums of elapsed times for 768 blocks of 128 calls per
>     mode, including Python and libdrm overhead but excluding pauses.
>     
>                                 Direct (ms)          Control (ms)
>                                before     after     before    after
>     Default boot             1200.141  1333.909    424.352  440.088
>     With no_debug_objects    1049.903  1019.395    433.564  405.884
>     
>     The first run shows a throughput cost of about 10%. With
>     no_debug_objects the median direct block took 1.317 ms instead
>     of 1.242 ms, while p99 fell from 2.441 ms to 1.835 ms. The control
>     also got faster in that comparison. With only one session per
>     build and boot setting, I would not infer a throughput gain.
> 
>  drivers/gpu/drm/drm_suballoc.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_suballoc.c b/drivers/gpu/drm/drm_suballoc.c
> index b74277bbc14bf83f40f57f27ff042e313ad40f35..50371b2c48e7c014416a6cf0468f5ca84172eebc 100644
> --- a/drivers/gpu/drm/drm_suballoc.c
> +++ b/drivers/gpu/drm/drm_suballoc.c
> @@ -50,7 +50,8 @@
>  #include <linux/dma-fence.h>
>  
>  static void drm_suballoc_remove_locked(struct drm_suballoc *sa);
> -static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager);
> +static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager,
> +				  size_t start, size_t size);
>  
>  /**
>   * drm_suballoc_manager_init() - Initialise the drm_suballoc_manager
> @@ -101,7 +102,7 @@ void drm_suballoc_manager_fini(struct drm_suballoc_manager *sa_manager)
>  
>  	if (!list_empty(&sa_manager->olist)) {
>  		sa_manager->hole = &sa_manager->olist;
> -		drm_suballoc_try_free(sa_manager);
> +		drm_suballoc_try_free(sa_manager, 0, sa_manager->size);
>  		if (!list_empty(&sa_manager->olist))
>  			DRM_ERROR("sa_manager is not empty, clearing anyway\n");
>  	}
> @@ -126,7 +127,8 @@ static void drm_suballoc_remove_locked(struct drm_suballoc *sa)
>  	kfree(sa);
>  }
>  
> -static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager)
> +static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager,
> +				  size_t start, size_t size)
>  {
>  	struct drm_suballoc *sa, *tmp;
>  
> @@ -135,6 +137,10 @@ static void drm_suballoc_try_free(struct drm_suballoc_manager *sa_manager)
>  
>  	sa = list_entry(sa_manager->hole->next, struct drm_suballoc, olist);
>  	list_for_each_entry_safe_from(sa, tmp, &sa_manager->olist, olist) {
> +		/* Leave later entries for the next request once this one fits. */
> +		if (sa->soffset >= start && sa->soffset - start >= size)
> +			return;
> +
>  		if (!sa->fence || !dma_fence_is_signaled(sa->fence))
>  			return;
>  
> @@ -364,7 +370,9 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
>  			tries[i] = 0;
>  
>  		do {
> -			drm_suballoc_try_free(sa_manager);
> +			size_t start = round_up(drm_suballoc_hole_soffset(sa_manager), align);
> +
> +			drm_suballoc_try_free(sa_manager, start, size);
>  
>  			if (drm_suballoc_try_alloc(sa_manager, sa,
>  						   size, align)) {

