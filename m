Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A745606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jyh2oTI+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18C9D10E987;
	Wed, 16 Dec 2026 12:19:44 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012067.outbound.protection.outlook.com [40.107.209.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB52411281E
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:19:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dB0bEt7+7IMak5E8r9xWkWrI8G383ZAFt/BAnZcYgHFJFNY1YyEnbMx9wzOnyc1uMr42+709rad27qeWrJsF3wDbydkBiqVpkXh0ditdx/U2o2tNr2aRk56QdcWh5IkxyQ4eFKym4jB3YiJYy/Dmw2kIS4QtnpSO4Vzv6XZAtUH8gu7rQCiKJjwNrZtsJ9sv5tvkc6ffzmfJtUAbyNxJbw7IrAoe04HBWz75qWvu3Gpyi1O/jVMzNTFIrAQp4KwqTuZXNABE9sd188aNo+mkqUZ8jW3IHgQU+hRxz8nDRXFemHUuX4zQUJYMnSy9YgTpjMHj+RhYb7K0LukR02hdIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DFLJlx7FK6ZD75aDNry9S73STcJmkqiL1v/mo9Z4akA=;
 b=skw9sLcsCd4YxXJx7XZx9Sq/Gz/Pua8EqToXK43i8VwxqBP6bFG0VwcBhJImULSH5saHG1jP0sfWxFd4ddt3CNzju0k/T42hmw7ZKVrABnUp4K20X4zjCpHDzLZcxmphPqPKl8fuDvN78S/QsVHut4aPfW3NURBltcsHE5Sut4FiIrcAM2bVN76x3wZ2AYSQ/ujOtrBQWL7ZPFtYDMbXJ5roZQuefcNBQy84xcNWYikSUG2wnpVz+bbO7z+J9Z3wOjsQK30XvSwddafWmjhKRz5ScGmTjhWtcCpqkQ24+kiLhnuRwwGN7oPfsuUAhc+EQ9GtXEXQvhDqSvWkyPBilQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DFLJlx7FK6ZD75aDNry9S73STcJmkqiL1v/mo9Z4akA=;
 b=Jyh2oTI+patj8LCuD7t7ZEF1tdxTk8DcC5w0r3/JAvbF7gfHnF2W5FnuvgZpxRZPXPvMpyXOrIyfYydMYE3GhzFZhtpMHcjZq4xRyxOqcnTIKGM0CbTCqDwbpCnCItMZgVHaoVMqT5JWOnoumESKnVs6th3B4ThTBSYRo/hWq1M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB9446.namprd12.prod.outlook.com (2603:10b6:8:192::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 12:19:33 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:19:31 +0000
Message-ID: <fa3c600d-2b2e-44d4-9e2e-3f311669c81e@amd.com>
Date: Wed, 16 Dec 2026 13:19:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: restore SVM ranges on an unbound high
 priority workqueue
To: Perry Yuan <perry.yuan@amd.com>, Alexander.Deucher@amd.com,
 Yifan1.Zhang@amd.com, amd-gfx@lists.freedesktop.org
References: <20261216073319.1228024-1-perry.yuan@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216073319.1228024-1-perry.yuan@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN2PR05CA0043.namprd05.prod.outlook.com
 (2603:10b6:208:236::12) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB9446:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b0887d2-d665-4b8d-fab3-08df5b6ed64f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261022075727099003|261021135927099003|261021121427099003|261009223027099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 0UXQGaaw0mxhEY2vaGhApg5F8gJsAxrU49IgszvVQV6XnnOcQKii01zc5ZRpPmetVj+YnvzALx1mikZ6LTqLWQDcJM3EcV9UIfA/0nGgC86rq8ITaLYeAIrufCtfzGdjcfQ0nio3/m3NS0BWdFtZlzTjXZjbDlGSIOLylCWl80MMOnRKqcfADkNQ8btGPSTpxQiavDPPP4JobtGX+TBjWqqQrJPkrnVbYB+ss8+Lq3jNWBQ52qSJiZ9xQtoQSeVvtH49Z06gnbW5Z4Dmo4VINC+xSLb2PvWyYYlQ8CaAsZWwNTimF+yAckJEtS64Q6d4hLsy7spPwRQ+b2k0JoAVf+uKq+Gn7UbL8Anv+ilF90Kqhb8qX5pivcUVc7NzXbvCMcQBwHQke3+ZKQZoA7Zfe6SNx9sY31MQfbK1/3nA8KUKBz3TPLqWCsHhhK/+bEjNbDB4RIMA0yFXWDjrc8dgw1q7bYmvirwwRS9ShEzf3/5upZV+XWEuQNsRN8zdkxHr4g2QPkMVsa9aVxbKcoO3C9UYu6zY2eZTDRFEmBnZVB4uxsGAZtECHkC89SyI+1wDFEmrw8KhTsKB7oAVqsI3aC40WiCIkAqnKG4nYqug0CFEuxPz3EZMDhYmxyqZRRdsZHKKV29X1MsEqqRr8TKP/L064RV2SDrkWnh4MKhsRTw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TC9XUkExV1VhbVUyem5hUnNuTTJNdk5JbjFtT3BEc2g5cmlJRXpuSWxEMmYx?=
 =?utf-8?B?QkEwLzBzajZqYytTak11blpyRHZxdThiWFJtdjBWS255YVd1bm5vNDFYMXAy?=
 =?utf-8?B?RS9jZHVxek9jTktPeVMreHRKRU14SHlPRjZ4Y00wZ09hYklRd2JKbUFqT1VE?=
 =?utf-8?B?c1VNczRwbVg1RUFGVTI5WXQ2dGVJSHN4OTNMbkIwOHBUUW81MlVRWW1zc0VC?=
 =?utf-8?B?WHhBa00xQ2wrZFdvWVdtNm9jQi9wYjZTdFI5Zjd4UG5wQ09LQUNKSGsxTHA5?=
 =?utf-8?B?R2NKYVVnRTA1bklsOHNzZlhrVE1wUzYvQjZWRWNhSS9GS1o2dnJVVHpiT24z?=
 =?utf-8?B?aWRVczZ5Vkl6ZEZqN3duV1lhMFVaYVhNSENmdlpCZlpIakYyd3pzb0cwelY1?=
 =?utf-8?B?WVF6bk9UL2RncW5ubHdha0JmUXhGRGtvc214NlQwWUF2TFZSYmgySllLb1pH?=
 =?utf-8?B?Y3p0NlVWdFpTOVVvSGgraEhrZUsvUzJOS2YzWm1pZXorZG9qME1sUXY5Zytm?=
 =?utf-8?B?NklSY2gxSWdDTFVJdEQycDhyRVBWU2JYb3ZwN29IYkFDTXFwTDFjdkw1bS9T?=
 =?utf-8?B?RWZ4dTBxUE9pMzMwVFVVZUVmVmM2elloZzB3UWNIZFZLZTl2Uzg4QXNsaVR5?=
 =?utf-8?B?dmJUSkFMRnZmNHB3cVFLYjc2b1JzRVFzUEg3RExkaXg5NTR1cVBJNHJIY2h0?=
 =?utf-8?B?NHdsTkVtVDhRYk9NQjVEdjBlcHhUN3VHSmZyenYxWWRPRDRsTFFZUnQ0d1JV?=
 =?utf-8?B?S0FqOWhaM0ZoaE9TME9oVHhIKzlnbWZoMUh6ekJvMExsSTlTYlliL2d4TzVx?=
 =?utf-8?B?NU1FcGlmaUxNM1d1WjlnTS92TVZwbXJCa00wbWtqMHAxT0x5anl0ZjMycTFq?=
 =?utf-8?B?ME4yZnRPMkxYN3FoaTNlcXRsZnpZM2dvUlcvT3N4MTBEVk45MmJ0RzhZMmZJ?=
 =?utf-8?B?b0lCUWE0aUdYYnhPTk1aMy9FMXVzL1RMTXVkQUtUY2luNm85bG1sTFkzem0r?=
 =?utf-8?B?SytnRjdnSlhYaWMvMHRWYkszdjJVMFBnSnVHYmR5b0RTb0VFMTRGSnVldWpz?=
 =?utf-8?B?YWRrRWtuOFBxNk1MaEJpRCt3VW5aakxHb0pyWEdoQjVvNUwvZnlSRHZ1OHdr?=
 =?utf-8?B?SXZOaWVBM2VXS1JUYUVzWGZ0UENvalRtWWFEUExNZ2VjTWdKc0V1RGN2MXFt?=
 =?utf-8?B?SEd4d2JrbUZVdjM5YlBpSk5QaWRuQWZ2U0dQT1lBMHljNVpuNVlldlozZDJq?=
 =?utf-8?B?dng5eTN5TFMzNkpZQzhKNFBoUmRWQ2ZzVzJpV014cGEyWlc3dlVMMFJuTWcy?=
 =?utf-8?B?NHhwZS9nYU05Z1NFODZLZjc3MUJUb1hJRXZQYmIvanFZQnM1UUh4Z3ZWWmM2?=
 =?utf-8?B?RFQ0ekxDZFA2Z3JoV3BtOFFTZjJjZVVicS9BTjJCMXVpK2lqbExDVHo3NlJU?=
 =?utf-8?B?WnA2RGNoUVQ4R1daR2NQcFQ4S2xhQ2lXN29PYkFHc3doZ2V0bVpSOUZkRkEz?=
 =?utf-8?B?V3pCY3hwTXE0MmtWWHcxcUFYbmpJYUdlUmdzQXZzS3Q3ODdVUzBEeU5YOXFI?=
 =?utf-8?B?VHVpMlIxU2locVVMZDJjd1ByajZHaGJkMDJYNjFqZGlQZDFQZjlKNTU1blIw?=
 =?utf-8?B?OStPOXdhczI5N3F4U0JhUkhrZjlmaGRDNXNCRnVBM2hxdFA0Ym4zUFc2dlVO?=
 =?utf-8?B?cDdYMzRpMGJJMURJemVQRDJYVUgwK1lEd0gzcEtWS0pVZ0VrTFY3Sm1tOHo4?=
 =?utf-8?B?Q05McC9WdHBEM09PYll6OHlsb2J5YmRCUHEvTjhQcU01QWJJRkZvbm56TEEw?=
 =?utf-8?B?b2xlZnJyV091S3IwUXpmSEFmdTlXbzZHbG9tN2tXYlhJcWY1Smg5YnZTOURZ?=
 =?utf-8?B?Ry9aTE5PU0VKanNpYUFrTm5nbk91UkJMVUFoOGtVMGhzTU9xTURmblpiY3NY?=
 =?utf-8?B?TURoY1JYSTFuMUNjOEVJMlZhQ01jNjFxREp5ek5vMmZJbk83R3U5MW5VdHIy?=
 =?utf-8?B?WDg0WjNwZTBUNDNQTE4rV1JVL3NJZEQyUTVUY1J3U1MzWEdBOUhPNjZBcTVD?=
 =?utf-8?B?TlIwclo5WForVERVRVd4TmY2T3BKMmxxSFY2YVVsY0t1aDB6aU9KeHNKeWNy?=
 =?utf-8?B?ZDVDRGJONHh2eXZZTDNQQ3dsTFNiaEQwUm1laGc2Q1UrWTRIV2EycFBMVlhj?=
 =?utf-8?B?OWNuVmpnMytoVUJzeWYrSUpJSFFvSkJvbm1GY0R1cTZyTUFTOVdtdk8yNkxE?=
 =?utf-8?B?T3BlNytOK2Q5RUlKMm5peTlzWUZvYzMrcDBzL01zM1VWeGNHKzJHQWJTc2xC?=
 =?utf-8?Q?643H5WoFtUj1hTmNXy?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b0887d2-d665-4b8d-fab3-08df5b6ed64f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:19:31.1853 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tzBP4fLNFkGzy1IZslx3YgrFUI3tc54IVGJy5QxrwP4ATc1I64L9/O9povl1fF8H
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9446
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 08:33, Perry Yuan wrote:
> With XNACK off, an MMU notifier that invalidates a mapped SVM range
> evicts the queues of the process and schedules svm_range_restore_work()
> to map the ranges again and restore the queues.
> 
> The work is queued on system_freezable_wq, which is a per-CPU workqueue.
> It runs with normal priority on the CPU where its timer expires, which
> is normally the CPU on which the MMU notifier ran, and competes with the
> tasks running there while the queues of the process stay stopped.
> 
> Queue it on a dedicated workqueue that is unbound and high priority. The
> workqueue is still freezable. It is visible in sysfs, so that its nice
> value, CPU mask and affinity scope can be changed while testing.
> 
> Tested on one AMD Instinct MI308X with XNACK disabled, using
> 
> The benchmark repeatedly migrates GPU-mapped SVM ranges between
> two NUMA nodes using move_pages(), while a GPU kernel reads one
> DWORD per 4 KiB page.
> 
> The migration thread and GPU submission thread are pinned to
> CPU 16 and CPU 18, respectively. Gap is the sleep interval after
> each migration. Busy indicates an additional CPU-bound thread
> running on the migration CPU.

We already found that restoring the GPU context in workqueues is a bad idea to begin with, giving it elogated priority is even worse.

The thread which restores the GPU context needs to be part of the application using it and have the same priority of that.

Absolutely clear NAK to that. The whole approach here is rejected.

Regards,
Christian.

> 
> Before: system_freezable_wq
> After:  WQ_UNBOUND | WQ_HIGHPRI | WQ_FREEZABLE | WQ_SYSFS
> 
> GPU kernel completion rate (kernels/s, higher is better)
>      Size    Gap  Busy      Before       After       Gain
>    16 MiB   5 ms    no    20266.74    17977.35    -11.30%
>    64 MiB   5 ms    no      779.33     1819.86   +133.51%
>    64 MiB   5 ms   yes      349.53     2993.98   +756.57%
>   256 MiB   5 ms    no       33.10      254.45   +668.70%
>    64 MiB  20 ms    no     4223.57     5254.64    +24.41%
>    64 MiB    off    no    16420.78    16474.99     +0.33%
> 
> NUMA page migration throughput (GiB/s, higher is better)
>      Size    Gap  Busy      Before       After       Gain
>    16 MiB   5 ms    no       0.967       1.172    +21.25%
>    64 MiB   5 ms    no       1.144       1.379    +20.60%
>    64 MiB   5 ms   yes       0.682       0.796    +16.83%
>   256 MiB   5 ms    no       0.758       1.007    +32.93%
>    64 MiB  20 ms    no       1.007       1.051     +4.31%
> 
> Queue suspension time (us, lower is better)
>      Size    Gap  Busy      Before       After      Saved
>    16 MiB   5 ms    no        6647        7907    -18.96%
>    64 MiB   5 ms    no       35945       35626     +0.89%
>    64 MiB   5 ms   yes       95103       60806    +36.06%
>   256 MiB   5 ms    no      388929      229322    +41.04%
>    64 MiB  20 ms    no       35975       35684     +0.81%
> 
> Dispatch latency is measured from the first workqueue enqueue
> to svm_range_restore_work() entry, excluding the delayed-work
> timer.
> 
> Queue suspension time is measured from kgd2kfd_quiesce_mm()
> entry to kgd2kfd_resume_mm() return, including scheduling delays,
> mapping validation and retries.
> 
> Throughput values are medians of four untraced runs. Latencies
> are medians collected from separate ftrace runs.
> 
> The dedicated workqueue reduces median restore worker dispatch
> latency from 5-9 ms to 4 us. Queue suspension time decreases by
> 36.06% under CPU contention at 64 MiB and by 41.04% at 256 MiB.
> 
> The 16 MiB workload shows an 11.30% reduction in GPU kernel
> completion rate. Earlier worker execution also increases restore
> retries during ongoing page migration.
> 
> Signed-off-by: Perry Yuan <perry.yuan@amd.com>
> ---
>  drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  1 +
>  drivers/gpu/drm/amd/amdkfd/kfd_process.c | 17 ++++++++++++++++-
>  drivers/gpu/drm/amd/amdkfd/kfd_svm.c     |  4 ++--
>  3 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> index 10bb14b08824..38d4ab17a10d 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> @@ -1114,6 +1114,7 @@ struct amdkfd_ioctl_desc {
>  bool kfd_dev_is_large_bar(struct kfd_node *dev);
>  
>  struct kfd_process *create_process(const struct task_struct *thread, bool primary);
> +extern struct workqueue_struct *kfd_svm_restore_wq;
>  int kfd_process_create_wq(void);
>  void kfd_process_destroy_wq(void);
>  void kfd_cleanup_processes(void);
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> index 7fc09674a3bd..c71f5fc360e0 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -66,6 +66,12 @@ static struct workqueue_struct *kfd_process_wq;
>   */
>  static struct workqueue_struct *kfd_restore_wq;
>  
> +/* Restoring evicted SVM ranges takes CPU time while the queues of the
> + * process are stopped. Unbound and high priority, so that it does not
> + * compete for the CPU on which the MMU notifier ran.
> + */
> +struct workqueue_struct *kfd_svm_restore_wq;
> +
>  static struct kfd_process *find_process(const struct task_struct *thread,
>  					bool ref);
>  static void kfd_process_ref_release(struct kref *ref);
> @@ -713,7 +719,12 @@ int kfd_process_create_wq(void)
>  		kfd_restore_wq = alloc_ordered_workqueue("kfd_restore_wq",
>  							 WQ_FREEZABLE);
>  
> -	if (!kfd_process_wq || !kfd_restore_wq) {
> +	if (!kfd_svm_restore_wq)
> +		kfd_svm_restore_wq = alloc_workqueue("kfd_svm_restore_wq",
> +						     WQ_UNBOUND | WQ_HIGHPRI |
> +						     WQ_FREEZABLE | WQ_SYSFS, 0);
> +
> +	if (!kfd_process_wq || !kfd_restore_wq || !kfd_svm_restore_wq) {
>  		kfd_process_destroy_wq();
>  		return -ENOMEM;
>  	}
> @@ -731,6 +742,10 @@ void kfd_process_destroy_wq(void)
>  		destroy_workqueue(kfd_restore_wq);
>  		kfd_restore_wq = NULL;
>  	}
> +	if (kfd_svm_restore_wq) {
> +		destroy_workqueue(kfd_svm_restore_wq);
> +		kfd_svm_restore_wq = NULL;
> +	}
>  }
>  
>  static void kfd_process_free_gpuvm(struct kgd_mem *mem,
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index e76a60e2ecaa..21d1f73bf5b7 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -2167,7 +2167,7 @@ static void svm_range_restore_work(struct work_struct *work)
>  	 */
>  	if (evicted_ranges && r != -ENODEV) {
>  		pr_debug("reschedule to restore svm range\n");
> -		queue_delayed_work(system_freezable_wq, &svms->restore_work,
> +		queue_delayed_work(kfd_svm_restore_wq, &svms->restore_work,
>  			msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
>  
>  		kfd_smi_event_queue_restore_rescheduled(mm);
> @@ -2250,7 +2250,7 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
>  				pr_debug("failed to quiesce KFD\n");
>  
>  			pr_debug("schedule to restore svm %p ranges\n", svms);
> -			queue_delayed_work(system_freezable_wq, &svms->restore_work,
> +			queue_delayed_work(kfd_svm_restore_wq, &svms->restore_work,
>  					   msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
>  		}
>  		mutex_unlock(&svms->evict_lock);

