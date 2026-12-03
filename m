Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA2B606A330
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 17:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eZla7s26
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED6C410E7DA;
	Thu,  3 Dec 2026 17:26:30 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012016.outbound.protection.outlook.com [52.101.53.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F249210E7DA;
 Thu,  3 Dec 2026 17:26:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CWuw6sVFGnFRu/cf7QnrtBsvr9lbKMd9gWSRiMjoSpI3yTTAOC9/g6+skJXHlYBW5ydmkuwEQE+DlROPQZj6+Cl3HsIkCcGZhDZNO65Yv289902pfwWyvEZ7z8ngAfLcDt1K7EkRaMCulGq50m0gdADoGopD9zx87FQz1dLmD1ThUiLalJZFHY9ychzpoY1Hn3IDdHFB7pprWdoH7E5CNOBdUku+oUm/KPzq7qDsuQDT/h3DSp5Do3KPb49tJAyBTBK5pKagQcvAS9CRQceqOt7R5YPwdZ5EewJzKBsRlX+NMZGlbh5i4VEMH0MeCXNCq397R3/Fe7y0lsLEp5MA3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gI8x7Y+rxiqwMtalOx4g2HN0qbVvM27xA1NYftPJvwE=;
 b=g4oyUCP/ccOShI9QoqHO6pxiVAw23XFlCGCFgvV50wNtElqj0dY36z9IfAE1fL6JksPHt5YfMw0Z6V4MintSUTcqKxKDD4encmWAg8SqjN8L9c2+U8uFNHnzzquhHgXLWRwtd4XzX+oCUPwL4XLgmLKGc5K+0BhgitzusZCSgkVDcVTcSuAt20514pvk9SlkyrHLnFZGCOM26yLF48hzPkdPiSfrqGGt4L1DAQaswqrRIUMkL3bNwtuvpUaYpYQusuQJELK8k9lnnfm5QOzGhLl/myG00hiaw9AOrdSNDNoC4j5UwdACE1TGvWkshtFMCqStbMxg8+dZ/lOGVXi0Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gI8x7Y+rxiqwMtalOx4g2HN0qbVvM27xA1NYftPJvwE=;
 b=eZla7s26f0MalzVZwJMxiEEn2iKK8WYp0+EjUk0NFusd3XbifihSJuHmUWMri13b9dUa1vOocVQ6+Qma575Pd61aX3C7MrYp6yImm8ejoySlNMrmS3xOmsmk93Rnn5kTgn4fE0vzgt/y/hfysC8z5Gkrfuje8IYbKfGePS48Y/s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by PH7PR12MB7818.namprd12.prod.outlook.com (2603:10b6:510:269::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:26:13 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Thu, 3 Dec 2026
 17:26:13 +0000
Content-Type: multipart/alternative;
 boundary="------------lvu2FG1dV8mKzAgT4rjlKHUv"
Message-ID: <2236a62b-6888-46d4-9610-4d27064dc4bf@amd.com>
Date: Thu, 3 Dec 2026 12:26:11 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdkfd: mark destroyed events invalid for RCU
 readers
To: Yaohan Li <shunsheng1218@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian Koenig <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Philip Yang <Philip.Yang@amd.com>, Oded Gabbay <oded.gabbay@gmail.com>,
 Kent Russell <kent.russell@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <4311f8c2-0802-4fdb-a3b0-de9925c90b16@amd.com>
 <20261203085236.2391950-1-shunsheng1218@gmail.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261203085236.2391950-1-shunsheng1218@gmail.com>
X-ClientProxiedBy: YQBP288CA0013.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:6a::9) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|PH7PR12MB7818:EE_
X-MS-Office365-Filtering-Correlation-Id: 546abbae-89c1-4ea5-0ef1-08df51628744
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|11063799006|261009223027099003|261009221227099003|261009220027099003|261009221727099003|261009223327099003|13003099007|8096899003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Y+RplEbCQGPUnnEeP1fTrTqC/jE7RDKZ+EAsYDbe9gsFsJzKu4qGCY2wmiW2g7Jfb+Q6I3g9Ze6uuk3iF76Hsd8u93XrXdTBT04wzYfwLoDRMElE8cxZV+TBDbPv0r4g9nuNqxe2xPd1IJT2/82JkcfG6ifRix9x32MVKFwyDNbxhTozYEJJ+XyJ3IZckAegvLOblyki7E9GCTpQHbygZw0Ts0xKlXRJvzEB8BeItiObHuOz5Edehz/pb7THbyaDScaCY3PdSpRnBi67XGfEgtJGYYM78YQ5I6rKiqJY2T9l81F5Tn0nkBxiFOtwQEF/mda0fyA205eRNGenHEMJyhct7NR//WrfulAv4Xud1O2EDdP8oe3KtEXVWQXMjU85hSda4VoG0qHhzfgYvz5IKUoDYu+euphwpDErSHGDTLMR1YRblbz9L4+MDhX3YjABy9Vm8cnGCYSroNtquVgKYBvO/MOfczVeSFWmymqYRWtEairGMkYmAb9UjX0ZDecsJREV9Z9mqBrUyBvwgTysJvajn1ux3g6BHk1z3RlIa9WSLByycElhvB94NC5KDl6GH8s/ihsX26kmH+crf+H2cT34BRg80GXbVP7cwrm6HOmNgGtSijFW5dnUUuQ6wmBm
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(261009223327099003)(13003099007)(8096899003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dEVSMHhxVTZyTW1wdnZZSzU1OTRRNytyZktNM2lYeXhwZUUzN0pEZkJNZGxj?=
 =?utf-8?B?cVV5QmFHcm5xbVRpeDFXeHc5YXBUSmMyQWF2YWw3MGNzcERaYmRoZkFmRE4x?=
 =?utf-8?B?WU1iY1FoN2VEazloVDcwK2ptUnl2dFBJcGk4Rm9qdldLZHpodGhDOWJyNUll?=
 =?utf-8?B?L2lHaDJ5VUxLaWU5Tm0zd0l4cXZWVUJ2UzFLTnd3NVNiZ1ZzVTZOdHRITUlm?=
 =?utf-8?B?Qm5jN1JyZW0zNUhOeHRuOVNuMG5KVXllc1FheEtWdDcxY1NvdFFmNlRtcUZH?=
 =?utf-8?B?REN1Y2YrMm1VYVl3UE5Na2lIeGpPUk0vUDl1R2V0ZWlLZWdNcnhDLzU1Umt1?=
 =?utf-8?B?WW9ZV2czV3Q4SHJuUTVaZWNlUjgxa0RtR01ya2RZR0xCTmdaQkNPdzNCOGdP?=
 =?utf-8?B?dTVLTEVsSXVLM2ZBNHRnZ09sdzM5MFdPczNOM2hydTcrLytkbnpzWTdtbjdl?=
 =?utf-8?B?QU1id2s4Um1adkJiY1hZR3hpKzRuU0E2RW1uUWtBYzQvN2MzOTJPZjVlQkI2?=
 =?utf-8?B?bFZ1cW5DdmQvR2tZS3Z6K1ZBcjRhVlRVSDJyc2JaSlpHVWhzeFU2Y1FRdy9Y?=
 =?utf-8?B?d1d6b1BRWFNaQ1ZOdWhyTnRzelB2SnJXalpxM0NnLzdHenFOUTJUQm0veHpu?=
 =?utf-8?B?VXlOR3U4dWY3c2JqbzluaGZGL0hpZFlXaklPNGt1ZGhzdElsa2p2ZGUyaCtS?=
 =?utf-8?B?ZGdoQlVJQTd0bEdLR0FoY2NSWENkbktKUDZRbXZBZEgxQWFwdW5PL3l6SHNL?=
 =?utf-8?B?NnNyTlkycit3WWxDb3lTR2NVM1pxSC9BT3BuU3RFL0R0alFadzdRWXpEK0Fl?=
 =?utf-8?B?cmNzYzkrb2Fya1JvUGxaUVlqeEE3c29FVlRGSVVEbE9PekcxbTFsNXB3ZWtM?=
 =?utf-8?B?RElvV0pFMkZudlNBUlNiYWRKVFRNamVncS85cUlvUWUvQStIRGNVUzB4bmV3?=
 =?utf-8?B?bmtZUmQ3elE0clZZNFBZMkRoWFBYT0luS0pXS2hiakZQeXJCcENjYlRld1FT?=
 =?utf-8?B?bkcwci8wZzZ5WEkyc08zUTFCc0RZK20xYTA2YW0rRCtmWVR1aDAvbk5uaE9h?=
 =?utf-8?B?L3BpMnFZdDFiSkI3NDU5QzVKYkY5ZHVsMTVNOWRvWVJoSHZoYUZvYWZHUkpS?=
 =?utf-8?B?NENSaWozR0dpcTBjTTR5aFIxcFpUS0tVMjR6amNsUXlXZTBEbXJtSnpDUGto?=
 =?utf-8?B?TXFKNzRQRVFHRjdQUmlmclQ4akdYeUIxTXFRbDA1MEd0SnJVVlYzckhiclQv?=
 =?utf-8?B?S0hHU3d1TDhvSjJHSmZHRHRBQzQzSDNDeUlScE9BbWN1bjY1OEhVeE54WTB2?=
 =?utf-8?B?ZkhVNFdXbFd2MlBtcGlMTkp3TUIzSEp0a2tMd0puSjMwSXkzdHNUaS9pSEVX?=
 =?utf-8?B?eWpmUU5RTFhDRS9rcjNiSXRGS0FlSi9yUXllbFlwbVV1cGorZk5GaFE1OXJK?=
 =?utf-8?B?MStMcjNZR0Znc0s4L21OelhSMHNYNG1nZTlydWVIZnBYUk9sU3BiSGtiTWNT?=
 =?utf-8?B?ME02aFhOQ3ZFNVRTOVVPMEpIK3dibWxoeTRrODhBWkpYOSs3TEE3ZkM0djIr?=
 =?utf-8?B?aWFoblFBSGdaUE11UVEyTWEvOGwzakFpam82M2NTY0hTOHVIVjZPV2Rqc1kz?=
 =?utf-8?B?dmF6UnVHQmY0ZksvY1hCeEF3ZDR6dzdQQ1E0V2VwNWVMMWY4SEtDMmowcG94?=
 =?utf-8?B?TU5VakZQbEtoUmxNZzg4U2Fielk0R1JLT2RGWTdNK2xGVjVZZlkxMVB6bEN1?=
 =?utf-8?B?S1Q2K25CbmNOMFo4cFl3dmM5d2lBOVYxSUQxY3U2Y2Y4dUlsQ3h0VCtEOXo4?=
 =?utf-8?B?SmFtaFd2a0JwZHZlNDVTbU5FbWZ5RHkvTE9UblVETFNHeFhtQnRZSGt0L3BT?=
 =?utf-8?B?d3ZEL3ZMM3NHQTJKcWhhK1hKTmtmRUtWSlNyVnRsY09JQ3dQVURvYUpTSzE5?=
 =?utf-8?B?QnZsODlEeUNSSU1SL1FPeHFXRDZoNW1HVkFnY3FSZDgrTUgvZGtoSDJmdmhE?=
 =?utf-8?B?c3B0K3VRUmwxMXNoenlTenBZOXU5bmY0ZTdUeTBUc1NoZGZNcTc2WjFGNGhF?=
 =?utf-8?B?WFlNY2x5S01uY04vNW1CSG5pTEhDbTl6Ym9pZGJuVFlRbUFqU2dvaFJLRndO?=
 =?utf-8?B?cC9NOUlEVW9JbnYwaExvQ0NCdVVlK2pFeXFsUTRZaCs0bXpQQ0Z4cXpEY2ZB?=
 =?utf-8?B?dlR0aTk4VVE0bDd1K0t4cWxlcVArSzhIc3VsTVJnMWV6L2F6aDVpeDFBNVVP?=
 =?utf-8?B?R3RRTzVIaXhCeGhWcFVSSUZpVTRtSWVTQURCanozUjlmWW9IdlIrdHFVY3Zz?=
 =?utf-8?B?UTlKaFdPWkF6a2Y2QlRPbi9pZWorRERNZWx2WEZuMFhuQlBOekZ5dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 546abbae-89c1-4ea5-0ef1-08df51628744
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:26:12.9864 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mjy9V4wfh4cpKTO6c0b6qqTPAQKU+kS9M49GnqflKd9TRkwsNEgkZIZLK1/oOeWrXrzeWqV6Pz7doVFxSa9Gyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7818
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------lvu2FG1dV8mKzAgT4rjlKHUv
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026-12-03 03:52, Yaohan Li wrote:
> destroy_event() wakes waiters on ev->wq, drops ev->lock, removes ev from
> p->event_idr, and schedules ev for RCU freeing.  If a waiter is already
> runnable when wake_up_all() runs, autoremove_wake_function() leaves it on
> ev->wq, and free_waiters() later skips remove_wait_queue() because
> waiter->event was cleared to NULL.
>
> That became reachable once commit 5273e82c5f47 ("drm/amdkfd: Improve
> concurrency of event handling") switched event signaling from
> p->event_mutex to RCU lookup plus ev->lock, and commit 34d292d57973
> ("drm/amdkfd: Asynchronously free events") replaced synchronize_rcu() in
> destroy_event() with kfree_rcu().  During that RCU grace period, a reader
> that looked up ev before idr_remove() can still enter set_event() and
> walk freed waiters on ev->wq.  While kfd_set_event() and
> kfd_reset_event() check ev->type under ev->lock,
> set_event_from_interrupt() checks event_can_be_gpu_signaled() and
> acknowledges the interrupt slot outside ev->lock, and the non-signal RCU
> event paths only check ev->type before taking ev->lock.
>
> Introduce an internal KFD_EVENT_TYPE_INVALID state (rejected by
> kfd_event_create()) and set ev->type to KFD_EVENT_TYPE_INVALID under
> ev->lock in destroy_event(), keeping the previous type for
> p->signal_event_count accounting.  Re-check ev->type inside ev->lock
> across the RCU signaling paths so torn-down events are ignored before
> acknowledging signals, updating exception data, clearing send_signal, or
> calling set_event().
>
> Fixes: 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event handling")
> Fixes: 34d292d57973 ("drm/amdkfd: Asynchronously free events")
> Suggested-by: Felix Kuehling<felix.kuehling@amd.com>
> Cc:stable@vger.kernel.org
> Signed-off-by: Yaohan Li<shunsheng1218@gmail.com>
> ---
> Changes in v2:
> - Implement Felix Kuehling's suggested KFD_EVENT_TYPE_INVALID approach under
>    ev->lock instead of unlinking wait-queue entries in destroy_event().
> - Save the original ev->type before invalidation so signal_event_count is
>    still decremented for SIGNAL and DEBUG events, and reject
>    KFD_EVENT_TYPE_INVALID in kfd_event_create().
> - Move the type check and acknowledge_signal() inside ev->lock in
>    set_event_from_interrupt(), and re-check ev->type under ev->lock across
>    lookup_events_by_type_and_signal(), kfd_signal_vm_fault_event(),
>    kfd_signal_reset_event(), kfd_signal_poison_consumed_event(), and
>    kfd_signal_process_terminate_event().
> - Update Fixes: from 74e4071665da to 5273e82c5f47 and 34d292d57973.
> - v1:https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/
>
> I don't have AMD GPU hardware available, so I tested this in QEMU (x86_64,
> KASAN + PROVE_LOCKING) using a test module that links the real kfd_events.c
> with stubbed KFD process/GPUVM helpers and simulated
> kfd_signal_event_interrupt() calls.  Unmodified kfd_events.c hits KASAN
> slab-use-after-free in set_event(); with this patch applied, all 8 RCU
> signaling paths, reused-ID slot/waitqueue checks, SIGTERM handling, and
> signal_event_count checks pass with 0 KASAN or lockdep warnings.  Also
> build-tested amdkfd with W=1 on x86_64 and arm64 (0 warnings).
>
> AI assistance: Claude and Gemini helped check the RCU signaling paths, put
> together the QEMU test harness, and draft the v2 changelog.  I reviewed the
> locking, event accounting, test results, and final patch myself.
>
>   drivers/gpu/drm/amd/amdkfd/kfd_events.c | 87 ++++++++++++++++---------
>   drivers/gpu/drm/amd/amdkfd/kfd_events.h |  3 +
>   2 files changed, 58 insertions(+), 32 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> index 6e32a892d56f0..a0a24db5c526b 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> @@ -220,16 +220,19 @@ int kfd_event_init_process(struct kfd_process *p)
>   static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
>   {
>   	struct kfd_event_waiter *waiter;
> +	int type;
>   
>   	/* Wake up pending waiters. They will return failure */
>   	spin_lock(&ev->lock);
> +	type = ev->type;
> +	WRITE_ONCE(ev->type, KFD_EVENT_TYPE_INVALID);
>   	list_for_each_entry(waiter, &ev->wq.head, wait.entry)
>   		WRITE_ONCE(waiter->event, NULL);
>   	wake_up_all(&ev->wq);
>   	spin_unlock(&ev->lock);
>   
> -	if (ev->type == KFD_EVENT_TYPE_SIGNAL ||
> -	    ev->type == KFD_EVENT_TYPE_DEBUG)
> +	if (type == KFD_EVENT_TYPE_SIGNAL ||
> +	    type == KFD_EVENT_TYPE_DEBUG)
>   		p->signal_event_count--;
>   
>   	idr_remove(&p->event_idr, ev->event_id);
> @@ -339,8 +342,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
>   		     uint64_t *event_page_offset, uint32_t *event_slot_index)
>   {
>   	int ret = 0;
> -	struct kfd_event *ev = kzalloc_obj(*ev);
> +	struct kfd_event *ev;
> +
> +	if ((int)event_type == KFD_EVENT_TYPE_INVALID)
> +		return -EINVAL;
>   
> +	ev = kzalloc_obj(*ev);
>   	if (!ev)
>   		return -ENOMEM;
>   
> @@ -671,12 +678,15 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
>   static void set_event_from_interrupt(struct kfd_process *p,
>   					struct kfd_event *ev)
>   {
> -	if (ev && event_can_be_gpu_signaled(ev)) {
> +	if (!ev)
> +		return;
> +
> +	spin_lock(&ev->lock);
> +	if (event_can_be_gpu_signaled(ev)) {
>   		acknowledge_signal(p, ev);
> -		spin_lock(&ev->lock);
>   		set_event(ev);
> -		spin_unlock(&ev->lock);
>   	}
> +	spin_unlock(&ev->lock);
>   }
>   
>   void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
> @@ -1033,15 +1043,17 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
>   
>   	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
>   	idr_for_each_entry_continue(&p->event_idr, ev, id)
> -		if (ev->type == type) {
> -			send_signal = false;
> -			dev_dbg(kfd_device,
> +		if (READ_ONCE(ev->type) == type) {
> +			spin_lock(&ev->lock);
> +			if (ev->type == type) {

I see this pattern repeated many times below:

* check type with READ_ONCE
* lock event
* re-check type
* ...
* unlock event

I think this combined lock and type check should be factored into a 
helper to avoid code duplication, excessive nesting, and make easier to 
ensure correctness in future changes:

static int spin_lock_event_type(struct kfd_event *ev, int type) {
	if (READ_ONCE(ev->type) != type)
		return -EINVAL;
	spin_lock(&ev->lock);
	if (ev->type != type) {
		spin_unlock(&ev->lock);
		return -EINVAL;
	}
	return 0;
}

Then you can use it like this

	if (!spin_lock_event_type(ev, type)) {
		...
		spin_unlock(&ev->lock);
	}

Regards,
   Felix


> +				send_signal = false;
> +				dev_dbg(kfd_device,
>   					"Event found: id %X type %d",
>   					ev->event_id, ev->type);
> -			spin_lock(&ev->lock);
> -			set_event(ev);
> -			if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
> -				ev->memory_exception_data = *ev_data;
> +				set_event(ev);
> +				if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
> +					ev->memory_exception_data = *ev_data;
> +			}
>   			spin_unlock(&ev->lock);
>   		}
>   
> @@ -1145,11 +1157,13 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
>   
>   	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
>   	idr_for_each_entry_continue(&p->event_idr, ev, id)
> -		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
> +		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY) {
>   			spin_lock(&ev->lock);
> -			ev->memory_exception_data = data ? *data :
> +			if (ev->type == KFD_EVENT_TYPE_MEMORY) {
> +				ev->memory_exception_data = data ? *data :
>   							memory_exception_data;
> -			set_event(ev);
> +				set_event(ev);
> +			}
>   			spin_unlock(&ev->lock);
>   		}
>   
> @@ -1218,19 +1232,23 @@ void kfd_signal_reset_event(struct kfd_node *dev)
>   
>   		id = KFD_FIRST_NONSIGNAL_EVENT_ID;
>   		idr_for_each_entry_continue(&p->event_idr, ev, id) {
> -			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
> +			if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_HW_EXCEPTION) {
>   				spin_lock(&ev->lock);
> -				ev->hw_exception_data = hw_exception_data;
> -				ev->hw_exception_data.gpu_id = user_gpu_id;
> -				set_event(ev);
> +				if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
> +					ev->hw_exception_data = hw_exception_data;
> +					ev->hw_exception_data.gpu_id = user_gpu_id;
> +					set_event(ev);
> +				}
>   				spin_unlock(&ev->lock);
>   			}
> -			if (ev->type == KFD_EVENT_TYPE_MEMORY &&
> +			if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY &&
>   			    reset_cause == KFD_HW_EXCEPTION_ECC) {
>   				spin_lock(&ev->lock);
> -				ev->memory_exception_data = memory_exception_data;
> -				ev->memory_exception_data.gpu_id = user_gpu_id;
> -				set_event(ev);
> +				if (ev->type == KFD_EVENT_TYPE_MEMORY) {
> +					ev->memory_exception_data = memory_exception_data;
> +					ev->memory_exception_data.gpu_id = user_gpu_id;
> +					set_event(ev);
> +				}
>   				spin_unlock(&ev->lock);
>   			}
>   		}
> @@ -1339,17 +1357,21 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
>   	rcu_read_lock();
>   
>   	idr_for_each_entry_continue(&p->event_idr, ev, id) {
> -		if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
> +		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_HW_EXCEPTION) {
>   			spin_lock(&ev->lock);
> -			ev->hw_exception_data = hw_exception_data;
> -			set_event(ev);
> +			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
> +				ev->hw_exception_data = hw_exception_data;
> +				set_event(ev);
> +			}
>   			spin_unlock(&ev->lock);
>   		}
>   
> -		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
> +		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY) {
>   			spin_lock(&ev->lock);
> -			ev->memory_exception_data = memory_exception_data;
> -			set_event(ev);
> +			if (ev->type == KFD_EVENT_TYPE_MEMORY) {
> +				ev->memory_exception_data = memory_exception_data;
> +				set_event(ev);
> +			}
>   			spin_unlock(&ev->lock);
>   		}
>   	}
> @@ -1377,9 +1399,10 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
>   	/* iterate from id 1 for KFD_EVENT_TYPE_SIGNAL events */
>   	id = 1;
>   	idr_for_each_entry_continue(&p->event_idr, ev, id)
> -		if (ev->type == KFD_EVENT_TYPE_SIGNAL) {
> +		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_SIGNAL) {
>   			spin_lock(&ev->lock);
> -			set_event(ev);
> +			if (ev->type == KFD_EVENT_TYPE_SIGNAL)
> +				set_event(ev);
>   			spin_unlock(&ev->lock);
>   		}
>   
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.h b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
> index 827a2c7d7721b..6ea9a47827455 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_events.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
> @@ -80,6 +80,9 @@ struct kfd_event {
>   #define KFD_EVENT_TYPE_DEBUG 5
>   #define KFD_EVENT_TYPE_MEMORY 8
>   
> +/* Internal state for events being torn down */
> +#define KFD_EVENT_TYPE_INVALID (-1)
> +
>   extern void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
>   				       uint32_t valid_id_bits,
>   				       bool signal_mailbox_updated);
--------------lvu2FG1dV8mKzAgT4rjlKHUv
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <div class="moz-cite-prefix">On 2026-12-03 03:52, Yaohan Li wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261203085236.2391950-1-shunsheng1218@gmail.com">
      <pre wrap="" class="moz-quote-pre">destroy_event() wakes waiters on ev-&gt;wq, drops ev-&gt;lock, removes ev from
p-&gt;event_idr, and schedules ev for RCU freeing.  If a waiter is already
runnable when wake_up_all() runs, autoremove_wake_function() leaves it on
ev-&gt;wq, and free_waiters() later skips remove_wait_queue() because
waiter-&gt;event was cleared to NULL.

That became reachable once commit 5273e82c5f47 (&quot;drm/amdkfd: Improve
concurrency of event handling&quot;) switched event signaling from
p-&gt;event_mutex to RCU lookup plus ev-&gt;lock, and commit 34d292d57973
(&quot;drm/amdkfd: Asynchronously free events&quot;) replaced synchronize_rcu() in
destroy_event() with kfree_rcu().  During that RCU grace period, a reader
that looked up ev before idr_remove() can still enter set_event() and
walk freed waiters on ev-&gt;wq.  While kfd_set_event() and
kfd_reset_event() check ev-&gt;type under ev-&gt;lock,
set_event_from_interrupt() checks event_can_be_gpu_signaled() and
acknowledges the interrupt slot outside ev-&gt;lock, and the non-signal RCU
event paths only check ev-&gt;type before taking ev-&gt;lock.

Introduce an internal KFD_EVENT_TYPE_INVALID state (rejected by
kfd_event_create()) and set ev-&gt;type to KFD_EVENT_TYPE_INVALID under
ev-&gt;lock in destroy_event(), keeping the previous type for
p-&gt;signal_event_count accounting.  Re-check ev-&gt;type inside ev-&gt;lock
across the RCU signaling paths so torn-down events are ignored before
acknowledging signals, updating exception data, clearing send_signal, or
calling set_event().

Fixes: 5273e82c5f47 (&quot;drm/amdkfd: Improve concurrency of event handling&quot;)
Fixes: 34d292d57973 (&quot;drm/amdkfd: Asynchronously free events&quot;)
Suggested-by: Felix Kuehling <a class="moz-txt-link-rfc2396E" href="mailto:felix.kuehling@amd.com">&lt;felix.kuehling@amd.com&gt;</a>
Cc: <a class="moz-txt-link-abbreviated" href="mailto:stable@vger.kernel.org">stable@vger.kernel.org</a>
Signed-off-by: Yaohan Li <a class="moz-txt-link-rfc2396E" href="mailto:shunsheng1218@gmail.com">&lt;shunsheng1218@gmail.com&gt;</a>
---
Changes in v2:
- Implement Felix Kuehling's suggested KFD_EVENT_TYPE_INVALID approach under
  ev-&gt;lock instead of unlinking wait-queue entries in destroy_event().
- Save the original ev-&gt;type before invalidation so signal_event_count is
  still decremented for SIGNAL and DEBUG events, and reject
  KFD_EVENT_TYPE_INVALID in kfd_event_create().
- Move the type check and acknowledge_signal() inside ev-&gt;lock in
  set_event_from_interrupt(), and re-check ev-&gt;type under ev-&gt;lock across
  lookup_events_by_type_and_signal(), kfd_signal_vm_fault_event(),
  kfd_signal_reset_event(), kfd_signal_poison_consumed_event(), and
  kfd_signal_process_terminate_event().
- Update Fixes: from 74e4071665da to 5273e82c5f47 and 34d292d57973.
- v1: <a class="moz-txt-link-freetext" href="https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/">https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/</a>

I don't have AMD GPU hardware available, so I tested this in QEMU (x86_64,
KASAN + PROVE_LOCKING) using a test module that links the real kfd_events.c
with stubbed KFD process/GPUVM helpers and simulated
kfd_signal_event_interrupt() calls.  Unmodified kfd_events.c hits KASAN
slab-use-after-free in set_event(); with this patch applied, all 8 RCU
signaling paths, reused-ID slot/waitqueue checks, SIGTERM handling, and
signal_event_count checks pass with 0 KASAN or lockdep warnings.  Also
build-tested amdkfd with W=1 on x86_64 and arm64 (0 warnings).

AI assistance: Claude and Gemini helped check the RCU signaling paths, put
together the QEMU test harness, and draft the v2 changelog.  I reviewed the
locking, event accounting, test results, and final patch myself.

 drivers/gpu/drm/amd/amdkfd/kfd_events.c | 87 ++++++++++++++++---------
 drivers/gpu/drm/amd/amdkfd/kfd_events.h |  3 +
 2 files changed, 58 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
index 6e32a892d56f0..a0a24db5c526b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
@@ -220,16 +220,19 @@ int kfd_event_init_process(struct kfd_process *p)
 static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
 {
 	struct kfd_event_waiter *waiter;
+	int type;
 
 	/* Wake up pending waiters. They will return failure */
 	spin_lock(&amp;ev-&gt;lock);
+	type = ev-&gt;type;
+	WRITE_ONCE(ev-&gt;type, KFD_EVENT_TYPE_INVALID);
 	list_for_each_entry(waiter, &amp;ev-&gt;wq.head, wait.entry)
 		WRITE_ONCE(waiter-&gt;event, NULL);
 	wake_up_all(&amp;ev-&gt;wq);
 	spin_unlock(&amp;ev-&gt;lock);
 
-	if (ev-&gt;type == KFD_EVENT_TYPE_SIGNAL ||
-	    ev-&gt;type == KFD_EVENT_TYPE_DEBUG)
+	if (type == KFD_EVENT_TYPE_SIGNAL ||
+	    type == KFD_EVENT_TYPE_DEBUG)
 		p-&gt;signal_event_count--;
 
 	idr_remove(&amp;p-&gt;event_idr, ev-&gt;event_id);
@@ -339,8 +342,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 		     uint64_t *event_page_offset, uint32_t *event_slot_index)
 {
 	int ret = 0;
-	struct kfd_event *ev = kzalloc_obj(*ev);
+	struct kfd_event *ev;
+
+	if ((int)event_type == KFD_EVENT_TYPE_INVALID)
+		return -EINVAL;
 
+	ev = kzalloc_obj(*ev);
 	if (!ev)
 		return -ENOMEM;
 
@@ -671,12 +678,15 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
 static void set_event_from_interrupt(struct kfd_process *p,
 					struct kfd_event *ev)
 {
-	if (ev &amp;&amp; event_can_be_gpu_signaled(ev)) {
+	if (!ev)
+		return;
+
+	spin_lock(&amp;ev-&gt;lock);
+	if (event_can_be_gpu_signaled(ev)) {
 		acknowledge_signal(p, ev);
-		spin_lock(&amp;ev-&gt;lock);
 		set_event(ev);
-		spin_unlock(&amp;ev-&gt;lock);
 	}
+	spin_unlock(&amp;ev-&gt;lock);
 }
 
 void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
@@ -1033,15 +1043,17 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id)
-		if (ev-&gt;type == type) {
-			send_signal = false;
-			dev_dbg(kfd_device,
+		if (READ_ONCE(ev-&gt;type) == type) {
+			spin_lock(&amp;ev-&gt;lock);
+			if (ev-&gt;type == type) {</pre>
    </blockquote>
    <p>I see this pattern repeated many times below:</p>
    <p>* check type with READ_ONCE<br>
      * lock event<br>
      * re-check type<br>
      * ...<br>
      * unlock event</p>
    <p>I think this combined lock and type check should be factored into
      a helper to avoid code duplication, excessive nesting, and make
      easier to ensure correctness in future changes:</p>
    <pre>static int spin_lock_event_type(struct kfd_event *ev, int type) {
	if (READ_ONCE(ev-&gt;type) != type)
		return -EINVAL;
	spin_lock(&amp;ev-&gt;lock);
	if (ev-&gt;type != type) {
		spin_unlock(&amp;ev-&gt;lock);
		return -EINVAL;
	}
	return 0;
}
</pre>
    <p>Then you can use it like this</p>
    <pre>	if (!spin_lock_event_type(ev, type)) {
		...
		spin_unlock(&amp;ev-&gt;lock);
	}
</pre>
    Regards,<br>
    &nbsp; Felix
    <p><br>
    </p>
    <blockquote type="cite" cite="mid:20261203085236.2391950-1-shunsheng1218@gmail.com">
      <pre wrap="" class="moz-quote-pre">
+				send_signal = false;
+				dev_dbg(kfd_device,
 					&quot;Event found: id %X type %d&quot;,
 					ev-&gt;event_id, ev-&gt;type);
-			spin_lock(&amp;ev-&gt;lock);
-			set_event(ev);
-			if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY &amp;&amp; ev_data)
-				ev-&gt;memory_exception_data = *ev_data;
+				set_event(ev);
+				if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY &amp;&amp; ev_data)
+					ev-&gt;memory_exception_data = *ev_data;
+			}
 			spin_unlock(&amp;ev-&gt;lock);
 		}
 
@@ -1145,11 +1157,13 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id)
-		if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY) {
+		if (READ_ONCE(ev-&gt;type) == KFD_EVENT_TYPE_MEMORY) {
 			spin_lock(&amp;ev-&gt;lock);
-			ev-&gt;memory_exception_data = data ? *data :
+			if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY) {
+				ev-&gt;memory_exception_data = data ? *data :
 							memory_exception_data;
-			set_event(ev);
+				set_event(ev);
+			}
 			spin_unlock(&amp;ev-&gt;lock);
 		}
 
@@ -1218,19 +1232,23 @@ void kfd_signal_reset_event(struct kfd_node *dev)
 
 		id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 		idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id) {
-			if (ev-&gt;type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+			if (READ_ONCE(ev-&gt;type) == KFD_EVENT_TYPE_HW_EXCEPTION) {
 				spin_lock(&amp;ev-&gt;lock);
-				ev-&gt;hw_exception_data = hw_exception_data;
-				ev-&gt;hw_exception_data.gpu_id = user_gpu_id;
-				set_event(ev);
+				if (ev-&gt;type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+					ev-&gt;hw_exception_data = hw_exception_data;
+					ev-&gt;hw_exception_data.gpu_id = user_gpu_id;
+					set_event(ev);
+				}
 				spin_unlock(&amp;ev-&gt;lock);
 			}
-			if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY &amp;&amp;
+			if (READ_ONCE(ev-&gt;type) == KFD_EVENT_TYPE_MEMORY &amp;&amp;
 			    reset_cause == KFD_HW_EXCEPTION_ECC) {
 				spin_lock(&amp;ev-&gt;lock);
-				ev-&gt;memory_exception_data = memory_exception_data;
-				ev-&gt;memory_exception_data.gpu_id = user_gpu_id;
-				set_event(ev);
+				if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY) {
+					ev-&gt;memory_exception_data = memory_exception_data;
+					ev-&gt;memory_exception_data.gpu_id = user_gpu_id;
+					set_event(ev);
+				}
 				spin_unlock(&amp;ev-&gt;lock);
 			}
 		}
@@ -1339,17 +1357,21 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
 	rcu_read_lock();
 
 	idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id) {
-		if (ev-&gt;type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+		if (READ_ONCE(ev-&gt;type) == KFD_EVENT_TYPE_HW_EXCEPTION) {
 			spin_lock(&amp;ev-&gt;lock);
-			ev-&gt;hw_exception_data = hw_exception_data;
-			set_event(ev);
+			if (ev-&gt;type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+				ev-&gt;hw_exception_data = hw_exception_data;
+				set_event(ev);
+			}
 			spin_unlock(&amp;ev-&gt;lock);
 		}
 
-		if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY) {
+		if (READ_ONCE(ev-&gt;type) == KFD_EVENT_TYPE_MEMORY) {
 			spin_lock(&amp;ev-&gt;lock);
-			ev-&gt;memory_exception_data = memory_exception_data;
-			set_event(ev);
+			if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY) {
+				ev-&gt;memory_exception_data = memory_exception_data;
+				set_event(ev);
+			}
 			spin_unlock(&amp;ev-&gt;lock);
 		}
 	}
@@ -1377,9 +1399,10 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
 	/* iterate from id 1 for KFD_EVENT_TYPE_SIGNAL events */
 	id = 1;
 	idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id)
-		if (ev-&gt;type == KFD_EVENT_TYPE_SIGNAL) {
+		if (READ_ONCE(ev-&gt;type) == KFD_EVENT_TYPE_SIGNAL) {
 			spin_lock(&amp;ev-&gt;lock);
-			set_event(ev);
+			if (ev-&gt;type == KFD_EVENT_TYPE_SIGNAL)
+				set_event(ev);
 			spin_unlock(&amp;ev-&gt;lock);
 		}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.h b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
index 827a2c7d7721b..6ea9a47827455 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
@@ -80,6 +80,9 @@ struct kfd_event {
 #define KFD_EVENT_TYPE_DEBUG 5
 #define KFD_EVENT_TYPE_MEMORY 8
 
+/* Internal state for events being torn down */
+#define KFD_EVENT_TYPE_INVALID (-1)
+
 extern void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
 				       uint32_t valid_id_bits,
 				       bool signal_mailbox_updated);
</pre>
    </blockquote>
  </body>
</html>

--------------lvu2FG1dV8mKzAgT4rjlKHUv--
