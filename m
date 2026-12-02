Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67442606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o0xYw2/E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEDDA10E62F;
	Wed,  2 Dec 2026 22:13:47 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012009.outbound.protection.outlook.com [40.107.209.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 849A010E62F
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:13:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rIXbFhSVgO8yPVNU8l52s7y0fRp4+bWaoIHRxBbgrxyRtT3PGC9KMphbhtiZ7QmO7W8Cq0Xz1IsUgCJ7v/ORnZlyd62GTay+Hr2ZQ3p4sGbtnnB6prReaFNH+RuJ76Ec8gohDXtjAfrPppGPrNJ0iGRs3mjrOOHVZAmDzKKSzWcO4Z0Y9aFeyhkhhIquyhqqLZuNe3sQrFSKg+VmGz3K2FXC+cBoqw4NpXn9XL7SKpeOMDIkL+VIr2Hr+aX15QT4KN+w+DTEvikRAlJSbjt4wzixoGRtQVG/zi7CkfNc037+PI3ZGlRa/nTDwLQGIZDPPo3m2amE7CVhN2KNhX4iYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sspaq+3IskkoKwrqgf+EFA5rhJUxF49rlaAAMFsgMGY=;
 b=rMp+eHw8/DNj0OG3yAQ0hoaMQCG8KDiwPa6hUwOeQeidWAy5/R389z0XDWXseyd/2HCE7VSe4rs5c1KZY8jezxm9EDQBq98b5kpYg1SpXfDHGpmHg9EEzN0Jgx6JEwXX5VvFB7SDPEHQXY63pqdmARQvpAHipUGRm1/38KAxw6BfLBX/b9dUemp2cn5Qc/bXXUaWSUPjvOgm4kiWyZ4T9EhUWK76F2DMqxd8ITN10a4i2S0Q+KD3mg6Dw0CwCRkw4TA71BHrQQDf0qrRj35aZIH1Gj8h25dYE/VxBRXqFGcKPkG3994Bzi8Po2FTuMz7HvRcKFsDQj/k4MFRALLS2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sspaq+3IskkoKwrqgf+EFA5rhJUxF49rlaAAMFsgMGY=;
 b=o0xYw2/EQyt27SCs7LnVZlyMLMQ9aeSAsbKRc0PD6Ek4pKnvBwJvwZy2arTAIPSMv/DDi3q2HPN9ylEw6wLITZ0X8MlYK4cgEYKczvstb2iYrMt9XR/VafuVCZr1raanAsJewYsdOkjJhQnXX/RcQj1mG1pkoJnOLuQsXgIWDzY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by LV8PR12MB9207.namprd12.prod.outlook.com (2603:10b6:408:187::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 22:13:37 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 22:13:35 +0000
Message-ID: <17841288-f20c-4903-a734-c347a0024264@amd.com>
Date: Wed, 2 Dec 2026 17:13:33 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/9] drm/amdgpu/amdkfd: fix MES queue lifecycle on
 multi-GPU
To: Armas Spann <zappel@simple-co.de>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com
References: <20261125141933.154222-1-zappel@simple-co.de>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261125141933.154222-1-zappel@simple-co.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0447.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::11) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|LV8PR12MB9207:EE_
X-MS-Office365-Filtering-Correlation-Id: 619a58c3-ecc1-46ae-1dd4-08df50c1822c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|5023799004|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|56012099006|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261026140227099003|261022075727099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: CFVLjSHSEvam4C3ZXTmUgAQ7HmUyMRjqqd/uwv81YIyRdnpxHe1hyIomHJpVolc0kxrK/9YniFmGhGKV5xVYdYJNhOlq1KdWYRBHfjcB9tzgca25caMr0P/bR+8TKAiVUcjxb3lVtoL6uj84mxXU4NlGsVrN3ExUEaMjp+3q0iuYwAZgX85fohvyvtaYGhkp/mQBKRzZnCfw2y0BFbDQavmBru8WLfB+ele2AWoankRW57WNeZS8K0hXq9D7Tx8xKeYC3gRyZM0p0V13Uu5mgA0Ngb/szrKC6lvX+hEtD1NL7z5GJYG5XR+MJoLHlGY+sZ6EArRvKcMq29h54y6WyRN9V0Y1I0/oME9qLHFOedVR4+yk+LHxt0g9hfEdtCXKl6uiHsVJ710beYb9DkO8SWIooj1hj4lhffTRqM0XFIESi1DeTMzFxi+hWHFHYcaPdkrEmDvA3K+ZaMO4/Yb4PsmIScgmN814iD+UjD4soJD/uggET8YWSjV00uIyUtverzYNBLYdsTnmf5IrCPdc6PVopwMMpgU68tF7+VzVKxjyZY3a8Unv8Bb4YAwl8wq3ZCEbhAfqlheslKk2pc5+KovGevVTOSx8x6qzhhQ+WO8gTrKWCm2LseNGnU0qd7pDVn0CMK8Mu82YfQVKF2AYr3qTvB9+yPLZKi1Sej/prtc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VVhZcDBsWjBvWUd2KzNUZjgwVkM0dDVRQTZhTlRTbVFjdVVPT2lzYW9lVXdN?=
 =?utf-8?B?WEE4WGtVNmtRWmNURTNvd0grb3VSdUtJYUljeWQ0cWFzL1FMVlJab1crSjRy?=
 =?utf-8?B?OE1EWmJSSVVRYTk5VHNJdEFsOE8yKzA5akJ4NlhURExUYmM1RzA5REpKaEha?=
 =?utf-8?B?S2FFSGJMWmdIc3BKZTVOSWRYRHpOZmc5MlRJOUdRMzlkZjhQMXFEcERIMHY2?=
 =?utf-8?B?NWl6Qk13Mms2OXRhNVVqejRYZmNvUjlzaHhOY1J1bGQwblBUSzhrOTVGQzZx?=
 =?utf-8?B?WE03RnlyMXNXOWZrNVZoKzRFdjF6S3dXaEs1SkNNTm1SRzZXejVPdWlDQmQv?=
 =?utf-8?B?Zmd2aUVVMkNHcURWVENqWEJNcWt3YzA1Y1FJVituSlNPYWJDVUMrblkrdlVD?=
 =?utf-8?B?ekRFMGhiL0FNZWVQZnJHd0ZUNGpOb0dyTzJGSDE4SDVhbHVEVkhNOXRJS0kz?=
 =?utf-8?B?UVJoejVCdEVkQ1lQRDkyeWRtSzIwY2MrRnI5Zm9OanpRR1NMS1ZrWUI1Vjcr?=
 =?utf-8?B?a2YxMlZKamhMRjNtZnZMRnlyTlQ2T0N2UjRCRmJjUjFHd1JVU2d3OUhzYnJt?=
 =?utf-8?B?T3g3Q0s5ZWRVTlJoTHNXQ1RWNDZab01JUWN0N1NpOHY3NzlxTjhvOTZ0THVz?=
 =?utf-8?B?YnRlN01wNlN1aHA3cmZabFp3czRTV0phZ2gxdDVhVkV3SDNQcy81ZjdwQk5i?=
 =?utf-8?B?QlRGWEJjYnZERFR4bUZDeVZ5M1hpbDMzeW1LTDdIMTB6ZktzZ0hZcm9FTjRv?=
 =?utf-8?B?TmZmRklWby9GVm41VUtDeUVmWWNmVVd0TFdOM0pmK0xmdkFFSjI3UjY2RUFI?=
 =?utf-8?B?akNOSVNCVFYzNm9oVDMvTUg2WEFIWWo4SnVsZnNqSG9HcG50cmY4cGtaNWx2?=
 =?utf-8?B?NGpFUGppbUZKcXQ3YTFFeXNUSDJJN1JkTkNZMStKd2YycnRhakQ5TlZ5Tlpn?=
 =?utf-8?B?bDFKZllBQUZ0clVSTFhlc00vN2ZsMCs5ZnlzK3JPTWtyRS9WUEN6Mm9BRWx5?=
 =?utf-8?B?SjlqQ1hHNUJONVRmQjNXcjQ5MmlJL0pDYis2Y2x5L2lRL2x1SVNadVNzSUM3?=
 =?utf-8?B?eVFmaDVDaWtVOFQ1aXFHVG82RFRjY05Yb0NmeDNBSlZIS0YvMnFaNERHZXAw?=
 =?utf-8?B?M0NLN1RMTHBuQ3Y2dFNuUG1hMSs1NkhKZVJ0SVp3UmdCaSs3V0hzM2tEMmJz?=
 =?utf-8?B?V2ZlY21kWlBmcU9GdWo1Q0xweWF0SWozRnZyWURaNlFqT3I0WkVYLzdTUE5B?=
 =?utf-8?B?S053TWlCeWVhRDFFQ25TckFpc2pRRG9qRmNhNVh4ZzZhOVYrZTZnZDZyQ0tu?=
 =?utf-8?B?WlFqYWlVeS9tTUhjUVBySllVUHJPeElKcHRxM0lHcmR4d0Q5aDZlanZUZ29D?=
 =?utf-8?B?NHluQWNwUWY5ampZSlk1bDdjbEhYWmQ5dC9kc1VZcDY0aVBqTHQ4bGVEMmtV?=
 =?utf-8?B?eVhGMkd4ZTNpKzhDY0o2aWFDM0lpampJUVcvUlh6MEh6T1ZnU29IcXRLM3l3?=
 =?utf-8?B?VVRoRXNiNW1LRnZib092aWxhUDNrSFEvbFZ5Mm9qNi9YTlcwL2E2L1JLRWFU?=
 =?utf-8?B?ajkrNU95QmxFKzBLRWVaNkdUcDdQcFpUME5BTXZGZm5yck1wWnl0T2w5RDQw?=
 =?utf-8?B?dng0Nmk3d1ZlbkpuVlR3MlBsalBoMU1nZ3pFVnZtUFFQS1dTQ0lJOVV2SDhv?=
 =?utf-8?B?MEhBQ3FGTlNqR3hSM1RwUjdGei9oSVFwcHFoYkNWcGtrMTdzWStoWVhaZUph?=
 =?utf-8?B?Z0pmeUhxNTNBTExMUUN1TkZFWDE3WnNGUmlhZTlJd3IzVWlHbGkwUjN1RUpH?=
 =?utf-8?B?YUxPRmZTM2xabUtqVTRaMFZXUDdoeC9IbXV0NDNQVm0vYmtNT0JwWThVamVQ?=
 =?utf-8?B?U2xIUmMxY29mb2xlVnFFaEtrNVlrMGFPSXVIZ2JjcEp0d2lzSHlYejVEeXdW?=
 =?utf-8?B?UndnRElua1lFUFVNTkF4VzFiZTExWTlnalhTU1ZoendjaFI4VmhrWXB5eXha?=
 =?utf-8?B?MkdXYmNHZ0lCRUdoeEJZYWdyUDQzN05vUEhlNWlYRmpkMVRUS3ZOVWRzMGZ4?=
 =?utf-8?B?QklPdW5BbWRMNjFRc2tsMHk3bjBQQitaQXpFWWdiaCtFWjlWUlhXTUdPdjZp?=
 =?utf-8?B?YjM0T050UVlIckNkK21PcEhuN1dYRnBqNmtzVkdydk1Ianh5QncvRWRnVEdY?=
 =?utf-8?B?c1pLK0F4ZjIxWXR1aktaRlNmLzB6Ui91WFREN0ZuR1lhM1U1T2x4VGUyV3pu?=
 =?utf-8?B?d2d1aVZGakp3VURjbk1IWTM3NkwyUXVIM2xldEs3RVRsKytydGo3L2RRVXhi?=
 =?utf-8?B?V3VwWm9JQ2E5SWUxQTZwWnhJZ0hzaWR2WlNZMlY0OUtDR29RdEFwdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 619a58c3-ecc1-46ae-1dd4-08df50c1822c
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:13:35.4145 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +e8+UkfdqfeM82x/6YH1PGLkrsvX4XjPYcz9NO/DJB4+qZ3rphLig5F/YIl2UBMwamEZDnGZOd/6TFAiTHVwxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9207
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-25 09:19, Armas Spann wrote:
> [Some people who received this message don't often get email from zappel@simple-co.de. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> On a dual R9700 Pro (gfx 12.0.1) system running RCCL distributed
> training, MES hits 2-second preemption timeouts on REMOVE_QUEUE and
> SUSPEND after 90 to 120 seconds of operation. Both GPUs fail during
> RCCL collectives. The timeout triggers a MODE1 reset, which loses VRAM
> and cascades into a second reset on the peer GPU.
>
> Root cause: cwsr_enable=0

cwsr_enable=0 is not a supported configuration. The option exists purely 
for triaging firmware problems. You should never run with this on 
production systems. I will not consider patches that try to workaround 
lack of CWSR. It's a fundamental feature of our compute queue 
architecture that's necessary to support arbitrarily long-running wave 
fronts.


>   prevents MES from preempting running compute
> waves. When an RCCL kernel on GPU0 waits for its peer on GPU1, and
> GPU1's queue gets evicted, MES cannot preempt GPU0's kernel because
> there is no CWSR. The 2s MES preemption timeout fires, MES rejects the
> command, and the driver treats it as a hang.
>
> Separately, KFD frees queue storage (MQD, doorbell id, gang context)
> before MES has confirmed the removal. A REMOVE_QUEUE that completes
> late writes the queue state back into an MQD that has been given to the
> next queue. This is a use-after-free on the firmware side.

That sounds like a legitimate bug that should be addressed. Please send 
a patch series that addresses that issue separately.

Regards,
   Felix


>
> This series fixes both problems:
>
>    1/9  Distinguish rejected from timed-out MES commands so callers
>         can tell a firmware that said no from one that stopped answering.
>         Add a ticket for late completion polling.
>    2/9  Factor out per-queue MES resource freeing into a helper.
>    3/9  Track per-queue MES state (mapped/unmapped/pending) so the rest
>         of the dqm knows whether MES may still reference storage.
>    4/9  Add a quarantine for queues that MES has not released. A reaper
>         workqueue polls for late completions and cleans up.
>    5/9  Defer freeing of queue storage until MES has confirmed retirement
>         in all four teardown paths (destroy, create failure, termination,
>         process exit).
>    6/9  Keep eviction and restore consistent when MES fails. Do not
>         restore a queue whose eviction was not confirmed.
>    7/9  Apply queue property updates only after the queue is unmapped,
>         not while MES still owns it.
>    8/9  Reconcile KFD queue state with MES after a scheduler restart.
>         Queues from the previous firmware instance are retired.
>    9/9  Force cwsr_enable=1 on gfx11+ discrete GPUs when a second MES
>         GPU is present. Per-device decision, logged to dmesg.
>
> Tested on a dual R9700 Pro system (gfx 12.0.1, Threadripper 1950X,
> 64GB, Gentoo, kernel 7.3.5-p1 with these patches):
>
>    - F5-TTS dual-GPU training (batch 4 + grad accum 2): 30 min,
>      500+ updates, 2.93s/update, both GPUs 100%, stable
>    - F5-TTS dual-GPU training (default frame batching, pretrained
>      weights): 10 min, 319 updates, 1.58s/update, both GPUs 100%
>    - dmesg after all tests: zero MES rejects, zero resets
>    - Patch 9 override test (cwsr_enable=0 in cmdline): kernel forces 1,
>      logs warning per affected GPU
>    - VRAM usage stable at 65% throughout, no OOM under normal batch
>      sizes
>
> Related reports:
>
>    https://github.com/ROCm/hrx-system/issues/2938
>    https://github.com/ROCm/TheRock/issues/9279
>    https://github.com/ROCm/TheRock/issues/9299
>    https://github.com/ROCm/rccl/issues/2193
>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Christian König <christian.koenig@amd.com>
> Cc: Felix Kuehling <Felix.Kuehling@amd.com>
>
> Armas Spann (9):
>    drm/amdgpu/mes: distinguish rejected from timed out commands
>    drm/amdkfd: factor out freeing of per-queue MES resources
>    drm/amdkfd: track whether MES knows each queue
>    drm/amdkfd: add a quarantine for queues MES has not retired
>    drm/amdkfd: keep queue storage until MES confirmed retirement
>    drm/amdkfd: keep eviction and restore consistent when MES fails
>    drm/amdkfd: apply queue property updates only after unmap
>    drm/amdkfd: reconcile queue state with MES after a restart
>    drm/amdkfd: force CWSR on with more than one MES GPU
>
>   drivers/gpu/drm/amd/amdgpu/amdgpu.h           |   1 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |  99 ++-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c       |  85 ++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h       |  53 ++
>   drivers/gpu/drm/amd/amdgpu/mes_v11_0.c        |  54 +-
>   drivers/gpu/drm/amd/amdgpu/mes_v12_0.c        |  55 +-
>   drivers/gpu/drm/amd/amdgpu/mes_v12_1.c        |  89 ++-
>   drivers/gpu/drm/amd/amdkfd/kfd_device.c       |  42 +-
>   .../drm/amd/amdkfd/kfd_device_queue_manager.c | 747 ++++++++++++++++--
>   .../drm/amd/amdkfd/kfd_device_queue_manager.h |  31 +
>   drivers/gpu/drm/amd/amdkfd/kfd_priv.h         |  48 ++
>   drivers/gpu/drm/amd/amdkfd/kfd_process.c      |  64 +-
>   .../amd/amdkfd/kfd_process_queue_manager.c    | 183 +++--
>   drivers/gpu/drm/amd/amdkfd/kfd_queue.c        |  63 +-
>   14 files changed, 1460 insertions(+), 154 deletions(-)
>
> Changes v1 -> v2:
>
> Addresses the review of v1. Nine patches as before, the fixes went
> into the patches that introduced the problems.
>
> 1/9 drm/amdgpu/mes: distinguish rejected from timed out commands
>    - mes.fw_gen is one counter per XCC, incremented in the xcc_hw_init of
>      each MES version; a ticket records the XCC it was submitted on and
>      the poll compares against that entry
>    - mes_v12_1 reads the status slot as 64 bits and prints the firmware
>      error code in the upper half; it was read as 32 bits, so the code
>      the patch set out to print was never seen there
>    - dma_rmb() between the fence and the status read in
>      amdgpu_mes_ticket_poll() and after the fence poll in the three
>      submit paths
>
> 3/9 drm/amdkfd: track whether MES knows each queue
>    - fence MES on a timed out ADD_QUEUE, as the REMOVE path does
>    - a removal that cannot be sent because the scheduler is halted or
>      stopped returns -EIO for a queue MES still has, instead of success;
>      the is_reset shortcut is gone
>    - reset_queue_mes() looks at the result of the remove-after-reset:
>      a timeout fences MES and fails the per-queue reset so that the
>      caller escalates to a GPU reset, a rejection keeps the queue
>      UNKNOWN as before
>    - after the grace period, a REMOVE_QUEUE that is still unanswered
>      fences MES and escalates directly; reset_queues_mes() and its three
>      commands only run when MES answered
>    - __remove_queue_mes() retires a queue whose earlier REMOVE_QUEUE
>      completed between the caller's check and its own, instead of
>      sending a duplicate; after a failed reset_queues_mes() the retired
>      state is re-checked before escalating
>    - reset_queues_mes() fills gang_context_array_index and the ticket of
>      the REMOVE_QUEUE it hands to amdgpu_gfx_reset_mes_compute(), and
>      refuses to run behind an unanswered command
>    - the explicit removal of a queue the recovery left in MES moved from
>      remove_queue_mes_on_reset_option() into reset_queues_mes(), so
>      kfd_dqm_suspend_bad_queue_mes() gets it too
>    - remove_all_kfd_queues_mes() keys on kfd_mes_queue_retired() instead
>      of is_active, like the other teardown paths
>
> 4/9 drm/amdkfd: add a quarantine for queues MES has not retired
>    - kgd2kfd_teardown_processes() retires the queues and waits for the
>      processes also when the process table is already empty; a process
>      with zombies leaves the table before it is freed
>    - a per-queue reset of a zombie does the MES side only and skips
>      set_queue_as_reset(): no counter change, no has_reset_queue and no
>      is_reset for a queue the process no longer owns
>    - cancel svms.restore_work in the notifier release, next to the other
>      works of the process, instead of in the deferred release
>    - kfd_queue_ref_bo_vas() dropped (see 5/9)
>
> 5/9 drm/amdkfd: keep queue storage until MES confirmed retirement
>    - pqm_destroy_queue() drops the bo_va queue_refcounts once, after the
>      dqm has dequeued the queue, instead of before the destroy with a
>      re-ref on failure; a second destroy of a queue id while the first
>      one sleeps on a suspended queue no longer leaves one count too many
>    - a queue quarantined from a failed create takes its own references
>      on the ring, pointer, EOP and CWSR buffers (kfd_queue_hold_buffers())
>      before the ioctl drops its set; zombie_no_user_bos is gone and the
>      reaper releases the buffers of every zombie
>    - the cleanup path of create_queue_cpsch() clears is_active after it
>      decremented the count, so a later per-queue reset of the zombie
>      cannot decrement it again
>    - kfd_dqm_suspend_bad_queue_mes() decrements the active count only if
>      the reset it asked for has not done so already (pre-existing)
>    - kfd_queue_unref_bo_vas() reserves the VM without being
>      interruptible, it runs after the queue is gone now
>
> 6/9 drm/amdkfd: keep eviction and restore consistent when MES fails
>    - kfd_process_evict_queues() returns -EIO when any device returned
>      it, instead of the result of the last device (pre-existing)
>    - a failed restore_process_queues_cpsch() takes the queues restored
>      in that attempt off the hardware again, so the process is fully
>      evicted and the retry starts from a known state (pre-existing)
>    - a queue is counted before ADD_QUEUE is sent and taken out of the
>      count on failure, so the GFX11 oversubscription check in
>      add_queue_mes() sees it
>
> 7/9 drm/amdkfd: apply queue property updates only after unmap
>    - the new properties travel in struct mqd_update_info (new_props)
>      with the update_queue() call, q->pending_props is gone; a perfcount
>      update from another process can no longer apply, or race with, the
>      properties of an update in flight
>    - update_queue_locked() returns -EBUSY for a no-HWS queue updated
>      while the scheduler is stopped, instead of 0 with nothing applied
>
> 8/9 drm/amdkfd: reconcile queue state with MES after a restart
>    - the deactivate/evict branch is gone; the reconcile retires the
>      stale MES state, releases lost tickets and lifts the fence, and
>      warns if it finds a queue still marked active. Deactivation stays
>      in set_queue_as_reset() and evict_process_queues_cpsch()
>    - commit message reworded accordingly
>
> Unchanged: 2/9, 9/9.
>
> Not addressed here, pre-existing and for separate patches: the lock
> order between the KGD and KFD per-queue reset paths
> (kfd_reset_queue_mes() without the dqm lock), has_reset_queue tested
> after the unmap in update_queue(), context id 0 freed on an allocation
> failure in create_process(), and the queue_refcount taken on a mapping
> without a BO in kfd_queue_buffer_get().
>
> --
> 2.47.3
