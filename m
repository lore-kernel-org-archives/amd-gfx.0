Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD74606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 21:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v72GfOrk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AF4C10ECC6;
	Fri,  4 Dec 2026 21:23:49 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012060.outbound.protection.outlook.com
 [40.107.200.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C015C10ECC6;
 Fri,  4 Dec 2026 21:23:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JqpFkHCQUeUFkWiZRMfaLwACiwCNvzICq6t0zvOWThlzaTlVPqcGxHiJwDcJFwNnkOn/xXsIKdqlmtof+oUSVoGvdoBaKhB3g2yf89pI0gzNbLnNxR2kIC4guWXev/raRdQ1lp8DeFRf6HiEivx0q2UFFeAyXi2haBUFTaqDheMFgoe5ITjrsgSZ4GhPQbtJVedJFoeALpaBdnZuSsbJD8BgUm5T2bBybe88iEMfoiUFKyLNkIdgLY8WWIkGA0nQgH9M9eTvznEp72wcE+Dt+ODiN9jIEs0DwaH7fhXMJAH4OyAtGl3BUSpRL52t7N/mNfJKkYTJpPfFpK3xLQOFwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9D+V7q61VQulpLscLWyZaL89/0SQHPjRle4jGPFhMgY=;
 b=HWiq9J6cuDHwh1NM7tWtwAheaGrXcRHWf7z2S/hVxrzvJ4Xug4H+Y8SnNkpqsUUoTYJu4o9Ldw1lOCAhn9q5I+sVnu3iz2j9KVrkLW5fNsM7J9dKeMmp7FwMVpmHN6OxtQQN8tMPBEVypxKIga2TDn+lavOt47FUwiHsmj+brtRCq4fIC55+8QfAAgn3oCvfBNFPtH4uYqqtRsXein6NHH9JISY/ckZqhdvwzkDLuqSlp2DZ3RlcbP0d4yopOXw1NN4o3qIQweo+32k44g5rl1e+yrHLq5ph3Y2Yki0Q1xHu6ETo7dkfUza2IRw4aS5JBapOvAL7BTz9jcgOHASB6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9D+V7q61VQulpLscLWyZaL89/0SQHPjRle4jGPFhMgY=;
 b=v72GfOrkH76815uwr+zzyBEv3NDXmyucpmNjoYz3xtfH+mofeua5GGefWYt/N0Lk/feEPTqoOFK9OpYlpvtwjae2WnU/LZh4f96DaxKEhFLfNHrR1H+YkIUPXvNvyDKzNqNrRguqcjKLHpAbpDrGgFtMwfgJhlADTpKrmShS/fM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by IA0PR12MB7627.namprd12.prod.outlook.com (2603:10b6:208:437::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 21:23:36 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 21:23:36 +0000
Content-Type: multipart/alternative;
 boundary="------------eNfATVbCbil6f4hvS8oAk5i8"
Message-ID: <cb4ec6c4-897c-4652-af23-5d6a1dd35470@amd.com>
Date: Fri, 4 Dec 2026 16:23:35 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/amdkfd: invalidate destroyed events and track all
 active waiters
To: Yaohan Li <shunsheng1218@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian Koenig <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Philip Yang <Philip.Yang@amd.com>, Oded Gabbay <oded.gabbay@gmail.com>,
 Kent Russell <kent.russell@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <2236a62b-6888-46d4-9610-4d27064dc4bf@amd.com>
 <20261204042056.411925-1-shunsheng1218@gmail.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261204042056.411925-1-shunsheng1218@gmail.com>
X-ClientProxiedBy: YT4PR01CA0166.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ac::27) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|IA0PR12MB7627:EE_
X-MS-Office365-Filtering-Correlation-Id: a702fc8f-7cb0-4009-bd2a-08df524cdba2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261009221227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|11063799006|4143699003|13003099007|8096899003|3023799007;
X-Microsoft-Antispam-Message-Info: BxIgPJR6YhUFR9y8LDinjkr+Tdftra7m1S6K9+D6Bj3ZKG4rWwY8guB2DZtdz9Lis6zCVB4XbxNXuZAEXU4g/JpObdrimJyV2VLlx9rN9UJL5aPnuOLZRAUGVplfXl4szq3qmehtgK6+lxkORnYTO0UeCxZVo0l6bGTQ8dszkZZK8OrwviT+/OjrMpew8i6wIOwT2MN50Ycmq8A2BRk1AwpiLjU5KBInfrn5eI+0m3Ts9Phs8DPQ+Zz4Yi2OHZ3/XU/39bYJq7sUNI+yOoK3yxiH3mQF7TfNDUUuFxWTm1F4h0dYKm+oX407GLAr8mcqu8SGQHvMpzjfGztPosvG32D21MX51cJWx6L1DMOeYeeDR+xaYWyUI+X7r0RzJv4RyU+wNshGQj5T8p4ZDAuJwW1QGGemcjnPE8dX7QT/MS10Z6RRbqF2Zd21FveAjGm+m95sb3fEl63dw8nUOgAI3sCMnSwVyo6Jx0lVaPBirXOnnclY6+gcWrQfvE/6MnymWBdIoZbvauWuz0bTq75GomVTVZNVmt8oEIJ7ix4fYzVrXCFf9PFC0WjjFr9SS7RIZ0Ou9nkcjZ+QVNPZ6LnJXe/feodgcqzHpzZ7JybS4F6WHwNKMomkwegSMCq+jtfu
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(11063799006)(4143699003)(13003099007)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b2dsTDZCZ0RTQ3RYWmRQbUs1Q1pMemhBeGZZR1U2empid1dzdGxjdFFhaHRr?=
 =?utf-8?B?ZmpLc3oxd1lqNXpEVGNZOS9pUzZYcUt0SlVQRlpjOU1VTU41Z3pJUm5SM0tQ?=
 =?utf-8?B?TnA1SHp2Yzc2VmNVcnBtSlN1QTJEUVAxa3JmVm05ekg0OFdUdFR0NWlNQWJr?=
 =?utf-8?B?aTFZNzdqeldKRXB0ZXRBVFUyVE54a0tacEdmZUZNOGJyNlZQUkVtVURQOTZV?=
 =?utf-8?B?SVVsVFR0YTRJTEp6dk85VTJmckhoeE9TbVphcXB6OE1DZkFoaDRzMFptclVq?=
 =?utf-8?B?aTRZTUlBWDY4RFkyRlUvUXg3d3EwUWJ2aExIeWhOWTJnUVBUdzBQZ1ViZC9a?=
 =?utf-8?B?QytoRC9wL242TEhFa0RTQzVrUEFKdGVRSGZZdldkNUduN3hUbWdYb3BaQWoy?=
 =?utf-8?B?K1hpd1cxVFo3ek5KVWhXYisvTkpRdjRWeUpsOFNsRHkwRTNVTkpUZHA1bUhw?=
 =?utf-8?B?b1k5Q0NKVStnTmxvNXFMZU9rMHZLMVV1UndIOWd1Y2FNbFB6RWpzOTRFazFE?=
 =?utf-8?B?cUtwUS9ENnNQQ2FlQy9kU0N1UkhaTUsyS01YZE0wNEt4UUYxaU5tL25YSTdH?=
 =?utf-8?B?Y2RCU0tOVENWNDFlYjVOb1ErMUlCUWUyUFdlSjBLQjFLZVdPaU1CSXpHZTUx?=
 =?utf-8?B?L1h2bEIxZnpWcXZqK2VXMmJUaDNvdmdHZlRKZFU4NHZYSWVWejR3T0FQaUdv?=
 =?utf-8?B?MEVDWHYvY0FoS2hSQ0JINnMyL3E0L0dNL3lXZ2RKRGsxZTZZTUNCWTlpQWJI?=
 =?utf-8?B?NkNSVnRlbnJXNy9MQi8wV0VJcFdFeTZ4SDNYNU9IQ2VOdS9RWW1jcUNKYUc2?=
 =?utf-8?B?eWVIUUxMVklhVVRZTkhkZTcwVTBJajQzTUNpZ2hMOVhOZFU4YXQwUWlwS29Q?=
 =?utf-8?B?dWpySHBYTFh5emxCM3NYbzhZYm5NcWdnOGRYWkp2OTZTaENTRHNnYmVQREM1?=
 =?utf-8?B?T1ZYdmxFdnUzOXNoWnBSeWFwUmJ3OUkzTDVDVmFnNlhiclAwWTJDWEo2c0ZC?=
 =?utf-8?B?M21Pa1hCS0ZWTmJBblEwd2VSOGI0blJHU3V0ZUZHZ2dmNE1wQ0pmSnNyN1pn?=
 =?utf-8?B?VUZmUmloR1BVVnpaNS82NmtXeVhwakdRM29jdVMvWXQxd3NkYTlkeEozbExl?=
 =?utf-8?B?QzRucXVBa1plR2txQzBwVVBtbTU5UlBMVGluazlWTHUxTHd3UHpwY1hZMldl?=
 =?utf-8?B?SWhjbTFOS1ExUUJtUHR0djcvL2Vnak9oOTNvVDRmZzI1Q1p5K1F5RWhiVWFT?=
 =?utf-8?B?WEh2WVJUdUlzN3RZdVo2TjArZW5jb05lQnphaWFWa0RyZEZ5R0gxRlV2dUZR?=
 =?utf-8?B?cHNhbktNRThCbzhUQWFYN3oyczNDaEJrU3JIYm0vaUVPazBqTkR5YURTSVQ3?=
 =?utf-8?B?ZURXNGZvcittd3Z6ZHdrUnBmUThOY3ZGNVNsa21Sdm0rNUgrTVdJajJSdVdO?=
 =?utf-8?B?NkVjODcwQ1V4eVl1QVhodGFVbE1LMFg4cWtpbEdaYlBESVdtTFEvUitjS2d6?=
 =?utf-8?B?bTlpVUhTKzg2ank4czhsTWJFNGk5TXNWTVBIRHhLaWtWeDlid05hYXNZSldr?=
 =?utf-8?B?SndlVjArb1drZGV3SzJOcFdUcjkybmZDUFRGNVVJVll6MDV5Y01ud2YwUklM?=
 =?utf-8?B?bnhKQTAyd3J5N2tRci8wL2Q1UXJWbmw2bkhycmpTZ2tQZUhtc1NMeU12Q3JP?=
 =?utf-8?B?K3BWY0w3TTAxVVdGdG9STEZBd0VYcVpKcjM0ZmFlZk41b3dhbWlzRCtmdVVN?=
 =?utf-8?B?dGN1dUVmV05xN3Y1NVVmSG1NUTB0UWdha012VFZJV2hjMTdYcTNvcmxPRjBh?=
 =?utf-8?B?TmQzeVVJUG83YmVpd2NOWjJteVhOczVBQnl2cGZsSlk5OHZHTnUvRHhZYmZ1?=
 =?utf-8?B?NjhCbS9zMDdiaTJPZTcreGNSelM0clZVUjlYVHlUVDBackJPbjMySTloV1c4?=
 =?utf-8?B?MVE0M0lKOTJXNE1hUDR4UWR5RW10Q3dteUtnQytXdDF6UVA0d201czcrUEpq?=
 =?utf-8?B?QStHNldiRmIvV3lJOHBxMGxOZmZzckNna2Y4SVVqZ2RmUU5WbG5KUjJ3bmh5?=
 =?utf-8?B?Z29GUkcrRUQrRjQzS2NzYmVhRkhxVlNNaDBiYTMyR1p5cFRMM213aWVvSWxV?=
 =?utf-8?B?bCt6Rm9aWE5qeGdyMVE1cTIrNG8rRG1QUkVpY1FROW1YRDVWcGV4ZnFwWlFp?=
 =?utf-8?B?dkwyTEVvcWJ5MWJHWjB6dFFlbkgzbTFNdDVyK3Y0OFhsVWZTNEp3RHZCT2tO?=
 =?utf-8?B?STF4QUF2UUc5VHdGSDBLYkJzdnkwZHNlaEt3Q29GNkk3aVd5cVRBY1UyVHM4?=
 =?utf-8?B?VnYxckxtT1BKTUtOeElraDdITENBN3hYL2ljOUZDbXNFSHhzYWZzUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a702fc8f-7cb0-4009-bd2a-08df524cdba2
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:23:36.7568 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4w5fK1MxEJh/6xlfPvDTBP02tNaGYx2k0rpgaebaY5lNW7cR2cXEwnH41oiEw2542bFOedqM29UvpGO1Nl71HA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7627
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------eNfATVbCbil6f4hvS8oAk5i8
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Looks like you (or your AI agent) found more problems, but I'm getting 
exhausted by walls of text with long winded explanations. Let me try to 
summarize the issues more concisely:

 1. RCU readers can access kfd_events after they have been destroyed.
    Mark destroyed events as invalid and prevent RCU readers from
    accessing destroyed kfd_event internals
 2. ev->wq.head is not a reliable way to track all waiters referencing
    an event because some waiters with satisfied conditions never get
    added to the wait queue and others can be auto-removed when their
    condition becomes true and the waiter is woken. Removing stale
    pointers from waiters to destroyed events requires a separate list
    that contains all waiters

I think that's enough to motivate the changes without going into 
excruciating detail of the internal workings of wait queues, autoremove etc.

A few more question and comments inline ...

On 2026-12-03 23:20, Yaohan Li wrote:
> destroy_event() wakes waiters on ev->wq, drops ev->lock, removes ev from
> p->event_idr, and frees ev with kfree_rcu().  Two lifetime gaps leave
> dangling pointers across event destruction:
>
> First, commit 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event
> handling") moved signaling to RCU lookup plus ev->lock, and commit
> 34d292d57973 ("drm/amdkfd: Asynchronously free events") switched
> destroy_event() from synchronize_rcu() to kfree_rcu().  As a result, an
> RCU reader that looked up ev before idr_remove() can still enter
> set_event() after a woken waiter was left on ev->wq and later freed by
> free_waiters().  Several RCU signaling paths also read ev->type or call
> acknowledge_signal() outside ev->lock.
>
> Second, destroy_event() only clears waiter->event for entries currently
> on ev->wq.  A wait_for_all waiter whose event was already signaled in
> init_event_waiter() (never queued on ev->wq) or detached earlier by
> autoremove_wake_function() still keeps waiter->event pointing at ev
> after destroy_event() returns and kfree_rcu() frees ev.  When that
> waiter later exits into copy_signaled_event_data() or free_waiters(),
> it dereferences freed event memory or calls set_event() on a destroyed
> event.
>
> Add an internal KFD_EVENT_TYPE_INVALID state (rejected by both
> kfd_event_create() and kfd_criu_restore_event()) and track every waiter
> referencing ev on a new ev->waiters list initialized on both create and
> CRIU restore paths.  In destroy_event(), remove ev from p->event_idr
> first so new RCU lookups skip it, then under ev->lock mark ev->type
> invalid, unlink and clear waiter->event for every entry on ev->waiters
> (waking any waiter not on ev->wq), wake ev->wq, and detach any
> remaining entries from ev->wq.
>
> Factor the repeated READ_ONCE(ev->type) check, spin_lock(&ev->lock),
> and lock-held type re-check across RCU signaling paths into a
> spin_lock_event_type() helper.  Have set_event_from_interrupt() return
> whether it signaled an event so kfd_signal_event_interrupt() falls back
> to the exhaustive scan instead of dropping an aliased partial-ID
> interrupt when a lookup hits a dying event.
>
> Fixes: 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event handling")
> Fixes: 34d292d57973 ("drm/amdkfd: Asynchronously free events")
> Suggested-by: Felix Kuehling<felix.kuehling@amd.com>
> Cc:stable@vger.kernel.org
> Signed-off-by: Yaohan Li<shunsheng1218@gmail.com>
> ---
> Changes in v3:
> - Factor the repeated READ_ONCE(ev->type) check, spin_lock(&ev->lock),
>    and re-check into spin_lock_event_type() across
>    lookup_events_by_type_and_signal(), kfd_signal_vm_fault_event(),
>    kfd_signal_reset_event(), kfd_signal_poison_consumed_event(), and
>    kfd_signal_process_terminate_event() (Felix Kuehling).  Keep
>    set_event_from_interrupt() checking the GPU-signalable event types
>    directly under ev->lock.
> - Track every active waiter holding waiter->event on a separate
>    ev->waiters list (initialized in both kfd_event_create() and
>    kfd_criu_restore_event(), with KFD_EVENT_TYPE_INVALID rejected on
>    both paths).  destroy_event() unlinks and clears waiter->event across
>    ev->waiters, wakes waiters that are not on ev->wq, wakes ev->wq, and
>    detaches any runnable entries left on ev->wq.
> - Remove ev from p->event_idr before invalidating ev->type in
>    destroy_event(), skip KFD_EVENT_TYPE_INVALID in
>    lookup_signaled_event_by_partial_id(), and have
>    set_event_from_interrupt() return bool so kfd_signal_event_interrupt()
>    falls back to the exhaustive scan instead of dropping an aliased CIK
>    partial-ID interrupt when a lookup races with destroy_event().
> - v2:https://lore.kernel.org/r/20261203085236.2391950-1-shunsheng1218@gmail.com/
> - v1:https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/
>
> I don't have AMD GPU hardware available, so I tested this in QEMU
> (x86_64, KASAN + PROVE_LOCKING) using a test module that links the real
> kfd_events.c with stubbed KFD process/GPUVM helpers and simulated
> interrupt calls.  On v2, wait_for_all with an already-signaled or
> autoremove-detached event hits KASAN slab-use-after-free in
> set_event()/copy_signaled_event_data()/free_waiters(), and an 8-bit
> partial-ID lookup racing with destroy_event() drops wakeups for an
> aliased live event.  With v3 applied, those cases pass with 0 KASAN or
> lockdep warnings, along with all spin_lock_event_type() signaling paths,
> reused-ID checks, SIGTERM/signal_event_count accounting, a 300-round
> stress run, duplicate-ID waits, partial-init rollback, timeout cleanup,
> and CRIU restore (both valid events and rejecting
> KFD_EVENT_TYPE_INVALID).  Also build-tested on x86_64 and arm64 with
> W=1 (0 warnings).
>
> AI assistance: Claude and Gemini helped trace the unqueued waiter and
> partial-ID races, extend the QEMU test harness, and draft the v3
> changelog.  I reviewed the spin_lock_event_type() refactor, waiter
> invariants, test logs, and final diff myself.
>   drivers/gpu/drm/amd/amdkfd/kfd_events.c | 132 +++++++++++++++---------
>   drivers/gpu/drm/amd/amdkfd/kfd_events.h |   6 +-
>   2 files changed, 91 insertions(+), 47 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> index 6e32a892d56f0..5ac673ff2e460 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> @@ -41,6 +41,7 @@
>    */
>   struct kfd_event_waiter {
>   	wait_queue_entry_t wait;
> +	struct list_head event_list; /* Link on ev->waiters */
>   	struct kfd_event *event; /* Event to wait for */
>   	bool activated;		 /* Becomes true when event is signaled */
>   	bool event_age_enabled;  /* set to true when last_event_age is non-zero */
> @@ -126,20 +127,25 @@ static struct kfd_event *lookup_signaled_event_by_partial_id(
>   	 */
>   	if (bits > 31 || (1U << bits) >= KFD_SIGNAL_EVENT_LIMIT) {
>   		if (signal_mailbox_updated &&
> -		    p->signal_page[id] == UNSIGNALED_EVENT_SLOT)
> +		    READ_ONCE(p->signal_page[id]) == UNSIGNALED_EVENT_SLOT)
>   			return NULL;
>   
> -		return idr_find(&p->event_idr, id);
> +		ev = idr_find(&p->event_idr, id);
> +		if (ev && READ_ONCE(ev->type) == KFD_EVENT_TYPE_INVALID)
> +			return NULL;

I don't think this change belongs here. lookup_event_by_id doesn't do it 
either. lookup_signaled_event_by_partial_id is used in 
kfd_signal_event_interrupt, which ends up calling 
set_event_from_interrupt. That function already checks the event type. 
So this check (outside the ev->lock) is redundant.


> +		return ev;
>   	}
>   
>   	/* General case for partial IDs: Iterate over all matching IDs
>   	 * and find the first one that has signaled.
>   	 */
>   	for (ev = NULL; id < KFD_SIGNAL_EVENT_LIMIT && !ev; id += 1U << bits) {
> -		if (p->signal_page[id] == UNSIGNALED_EVENT_SLOT)
> +		if (READ_ONCE(p->signal_page[id]) == UNSIGNALED_EVENT_SLOT)
>   			continue;
>   
>   		ev = idr_find(&p->event_idr, id);
> +		if (ev && READ_ONCE(ev->type) == KFD_EVENT_TYPE_INVALID)
> +			ev = NULL;

Same as above.


>   	}
>   
>   	return ev;
> @@ -219,20 +225,30 @@ int kfd_event_init_process(struct kfd_process *p)
>   
>   static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
>   {
> -	struct kfd_event_waiter *waiter;
> +	struct kfd_event_waiter *waiter, *tmp;
> +	int type = ev->type;
> +
> +	/* Remove from IDR first so new RCU lookups skip the dying event. */
> +	idr_remove(&p->event_idr, ev->event_id);
>   
>   	/* Wake up pending waiters. They will return failure */
>   	spin_lock(&ev->lock);
> -	list_for_each_entry(waiter, &ev->wq.head, wait.entry)
> +	WRITE_ONCE(ev->type, KFD_EVENT_TYPE_INVALID);
> +	list_for_each_entry_safe(waiter, tmp, &ev->waiters, event_list) {
> +		list_del_init(&waiter->event_list);
>   		WRITE_ONCE(waiter->event, NULL);
> +		if (list_empty(&waiter->wait.entry))
> +			wake_up_process(waiter->wait.private);

Why is this needed. I think the list_empty checks that the waiter is not 
on the wait queue, so it's not actually waiting for this event. So why 
do we need to wake this process?

Regards,
   Felix


> +	}
>   	wake_up_all(&ev->wq);
> +	list_for_each_entry_safe(waiter, tmp, &ev->wq.head, wait.entry)
> +		remove_wait_queue(&ev->wq, &waiter->wait);
>   	spin_unlock(&ev->lock);
>   
> -	if (ev->type == KFD_EVENT_TYPE_SIGNAL ||
> -	    ev->type == KFD_EVENT_TYPE_DEBUG)
> +	if (type == KFD_EVENT_TYPE_SIGNAL ||
> +	    type == KFD_EVENT_TYPE_DEBUG)
>   		p->signal_event_count--;
>   
> -	idr_remove(&p->event_idr, ev->event_id);
>   	kfree_rcu(ev, rcu);
>   }
>   
> @@ -264,6 +280,18 @@ static bool event_can_be_cpu_signaled(const struct kfd_event *ev)
>   	return ev->type == KFD_EVENT_TYPE_SIGNAL;
>   }
>   
> +static int spin_lock_event_type(struct kfd_event *ev, int type)
> +{
> +	if (READ_ONCE(ev->type) != type)
> +		return -EINVAL;
> +	spin_lock(&ev->lock);
> +	if (ev->type != type) {
> +		spin_unlock(&ev->lock);
> +		return -EINVAL;
> +	}
> +	return 0;
> +}
> +
>   static int kfd_event_page_set(struct kfd_process *p, void *kernel_address,
>   		       uint64_t size, uint64_t user_handle)
>   {
> @@ -339,8 +367,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
>   		     uint64_t *event_page_offset, uint32_t *event_slot_index)
>   {
>   	int ret = 0;
> -	struct kfd_event *ev = kzalloc_obj(*ev);
> +	struct kfd_event *ev;
>   
> +	if ((int)event_type == KFD_EVENT_TYPE_INVALID)
> +		return -EINVAL;
> +
> +	ev = kzalloc_obj(*ev);
>   	if (!ev)
>   		return -ENOMEM;
>   
> @@ -350,6 +382,7 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
>   
>   	spin_lock_init(&ev->lock);
>   	init_waitqueue_head(&ev->wq);
> +	INIT_LIST_HEAD(&ev->waiters);
>   
>   	*event_page_offset = 0;
>   
> @@ -414,7 +447,8 @@ int kfd_criu_restore_event(struct file *devkfd,
>   	}
>   	*priv_data_offset += sizeof(*ev_priv);
>   
> -	if (ev_priv->event_id > INT_MAX) {
> +	if (ev_priv->event_id > INT_MAX ||
> +	    (int)ev_priv->type == KFD_EVENT_TYPE_INVALID) {
>   		ret = -EINVAL;
>   		goto exit;
>   	}
> @@ -431,6 +465,7 @@ int kfd_criu_restore_event(struct file *devkfd,
>   
>   	spin_lock_init(&ev->lock);
>   	init_waitqueue_head(&ev->wq);
> +	INIT_LIST_HEAD(&ev->waiters);
>   
>   	mutex_lock(&p->event_mutex);
>   	switch (ev->type) {
> @@ -668,15 +703,23 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
>   	WRITE_ONCE(p->signal_page[ev->event_id], UNSIGNALED_EVENT_SLOT);
>   }
>   
> -static void set_event_from_interrupt(struct kfd_process *p,
> -					struct kfd_event *ev)
> +static bool set_event_from_interrupt(struct kfd_process *p,
> +				     struct kfd_event *ev)
>   {
> -	if (ev && event_can_be_gpu_signaled(ev)) {
> +	bool signaled = false;
> +
> +	if (!ev)
> +		return false;
> +
> +	spin_lock(&ev->lock);
> +	if (event_can_be_gpu_signaled(ev)) {
>   		acknowledge_signal(p, ev);
> -		spin_lock(&ev->lock);
>   		set_event(ev);
> -		spin_unlock(&ev->lock);
> +		signaled = true;
>   	}
> +	spin_unlock(&ev->lock);
> +
> +	return signaled;
>   }
>   
>   void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
> @@ -700,9 +743,7 @@ void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
>   		ev = lookup_signaled_event_by_partial_id(p, partial_id,
>   							 valid_id_bits,
>   							 signal_mailbox_updated);
> -	if (ev) {
> -		set_event_from_interrupt(p, ev);
> -	} else if (p->signal_page) {
> +	if (!(ev && set_event_from_interrupt(p, ev)) && p->signal_page) {
>   		/*
>   		 * Partial ID lookup failed. Assume that the event ID
>   		 * in the interrupt payload was invalid and do an
> @@ -754,8 +795,10 @@ static struct kfd_event_waiter *alloc_event_waiters(uint32_t num_events)
>   	if (!event_waiters)
>   		return NULL;
>   
> -	for (i = 0; i < num_events; i++)
> +	for (i = 0; i < num_events; i++) {
>   		init_wait(&event_waiters[i].wait);
> +		INIT_LIST_HEAD(&event_waiters[i].event_list);
> +	}
>   
>   	return event_waiters;
>   }
> @@ -771,6 +814,7 @@ static int init_event_waiter(struct kfd_process *p,
>   
>   	spin_lock(&ev->lock);
>   	waiter->event = ev;
> +	list_add_tail(&waiter->event_list, &ev->waiters);
>   	waiter->activated = ev->signaled;
>   	ev->signaled = ev->signaled && !ev->auto_reset;
>   
> @@ -886,16 +930,20 @@ static void free_waiters(uint32_t num_events, struct kfd_event_waiter *waiters,
>   {
>   	uint32_t i;
>   
> -	for (i = 0; i < num_events; i++)
> -		if (waiters[i].event) {
> -			spin_lock(&waiters[i].event->lock);
> -			remove_wait_queue(&waiters[i].event->wq,
> -					  &waiters[i].wait);
> +	for (i = 0; i < num_events; i++) {
> +		struct kfd_event *ev = waiters[i].event;
> +
> +		if (ev) {
> +			spin_lock(&ev->lock);
> +			list_del_init(&waiters[i].event_list);
> +			remove_wait_queue(&ev->wq, &waiters[i].wait);
>   			if (undo_auto_reset && waiters[i].activated &&
> -			    waiters[i].event && waiters[i].event->auto_reset)
> -				set_event(waiters[i].event);
> -			spin_unlock(&waiters[i].event->lock);
> +			    ev->type != KFD_EVENT_TYPE_INVALID &&
> +			    ev->auto_reset)
> +				set_event(ev);
> +			spin_unlock(&ev->lock);
>   		}
> +	}
>   
>   	kfree(waiters);
>   }
> @@ -1033,12 +1081,10 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
>   
>   	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
>   	idr_for_each_entry_continue(&p->event_idr, ev, id)
> -		if (ev->type == type) {
> +		if (!spin_lock_event_type(ev, type)) {
>   			send_signal = false;
> -			dev_dbg(kfd_device,
> -					"Event found: id %X type %d",
> -					ev->event_id, ev->type);
> -			spin_lock(&ev->lock);
> +			dev_dbg(kfd_device, "Event found: id %X type %d",
> +				ev->event_id, ev->type);
>   			set_event(ev);
>   			if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
>   				ev->memory_exception_data = *ev_data;
> @@ -1145,10 +1191,9 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
>   
>   	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
>   	idr_for_each_entry_continue(&p->event_idr, ev, id)
> -		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
> -			spin_lock(&ev->lock);
> +		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
>   			ev->memory_exception_data = data ? *data :
> -							memory_exception_data;
> +						memory_exception_data;
>   			set_event(ev);
>   			spin_unlock(&ev->lock);
>   		}
> @@ -1218,16 +1263,14 @@ void kfd_signal_reset_event(struct kfd_node *dev)
>   
>   		id = KFD_FIRST_NONSIGNAL_EVENT_ID;
>   		idr_for_each_entry_continue(&p->event_idr, ev, id) {
> -			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
> -				spin_lock(&ev->lock);
> +			if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_HW_EXCEPTION)) {
>   				ev->hw_exception_data = hw_exception_data;
>   				ev->hw_exception_data.gpu_id = user_gpu_id;
>   				set_event(ev);
>   				spin_unlock(&ev->lock);
>   			}
> -			if (ev->type == KFD_EVENT_TYPE_MEMORY &&
> -			    reset_cause == KFD_HW_EXCEPTION_ECC) {
> -				spin_lock(&ev->lock);
> +			if (reset_cause == KFD_HW_EXCEPTION_ECC &&
> +			    !spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
>   				ev->memory_exception_data = memory_exception_data;
>   				ev->memory_exception_data.gpu_id = user_gpu_id;
>   				set_event(ev);
> @@ -1339,15 +1382,13 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
>   	rcu_read_lock();
>   
>   	idr_for_each_entry_continue(&p->event_idr, ev, id) {
> -		if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
> -			spin_lock(&ev->lock);
> +		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_HW_EXCEPTION)) {
>   			ev->hw_exception_data = hw_exception_data;
>   			set_event(ev);
>   			spin_unlock(&ev->lock);
>   		}
>   
> -		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
> -			spin_lock(&ev->lock);
> +		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
>   			ev->memory_exception_data = memory_exception_data;
>   			set_event(ev);
>   			spin_unlock(&ev->lock);
> @@ -1377,8 +1418,7 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
>   	/* iterate from id 1 for KFD_EVENT_TYPE_SIGNAL events */
>   	id = 1;
>   	idr_for_each_entry_continue(&p->event_idr, ev, id)
> -		if (ev->type == KFD_EVENT_TYPE_SIGNAL) {
> -			spin_lock(&ev->lock);
> +		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_SIGNAL)) {
>   			set_event(ev);
>   			spin_unlock(&ev->lock);
>   		}
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.h b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
> index 827a2c7d7721b..3ef593d24a71e 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_events.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
> @@ -60,7 +60,8 @@ struct kfd_event {
>   	int type;
>   
>   	spinlock_t lock;
> -	wait_queue_head_t wq; /* List of event waiters. */
> +	wait_queue_head_t wq; /* List of sleeping event waiters. */
> +	struct list_head waiters; /* All active waiters referencing ev. */
>   
>   	/* type specific data */
>   	union {
> @@ -80,6 +81,9 @@ struct kfd_event {
>   #define KFD_EVENT_TYPE_DEBUG 5
>   #define KFD_EVENT_TYPE_MEMORY 8
>   
> +/* Internal state for events being torn down */
> +#define KFD_EVENT_TYPE_INVALID (-1)
> +
>   extern void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
>   				       uint32_t valid_id_bits,
>   				       bool signal_mailbox_updated);
--------------eNfATVbCbil6f4hvS8oAk5i8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <div class="moz-cite-prefix">Looks like you (or your AI agent) found
      more problems, but I'm getting exhausted by walls of text with
      long winded explanations. Let me try to summarize the issues more
      concisely:</div>
    <div class="moz-cite-prefix">
      <ol>
        <li>RCU readers can access kfd_events after they have been
          destroyed. Mark destroyed events as invalid and prevent RCU
          readers from accessing destroyed kfd_event internals</li>
        <li>ev-&gt;wq.head is not a reliable way to track all waiters
          referencing an event because some waiters with satisfied
          conditions never get added to the wait queue and others can be
          auto-removed when their condition becomes true and the waiter
          is woken. Removing stale pointers from waiters to destroyed
          events requires a separate list that contains all waiters</li>
      </ol>
    </div>
    <div class="moz-cite-prefix">I think that's enough to motivate the
      changes without going into excruciating detail of the internal
      workings of wait queues, autoremove etc.</div>
    <div class="moz-cite-prefix"><br>
    </div>
    <div class="moz-cite-prefix">A few more question and comments inline
      ...</div>
    <div class="moz-cite-prefix"><br>
    </div>
    <div class="moz-cite-prefix">On 2026-12-03 23:20, Yaohan Li wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261204042056.411925-1-shunsheng1218@gmail.com">
      <pre wrap="" class="moz-quote-pre">destroy_event() wakes waiters on ev-&gt;wq, drops ev-&gt;lock, removes ev from
p-&gt;event_idr, and frees ev with kfree_rcu().  Two lifetime gaps leave
dangling pointers across event destruction:

First, commit 5273e82c5f47 (&quot;drm/amdkfd: Improve concurrency of event
handling&quot;) moved signaling to RCU lookup plus ev-&gt;lock, and commit
34d292d57973 (&quot;drm/amdkfd: Asynchronously free events&quot;) switched
destroy_event() from synchronize_rcu() to kfree_rcu().  As a result, an
RCU reader that looked up ev before idr_remove() can still enter
set_event() after a woken waiter was left on ev-&gt;wq and later freed by
free_waiters().  Several RCU signaling paths also read ev-&gt;type or call
acknowledge_signal() outside ev-&gt;lock.

Second, destroy_event() only clears waiter-&gt;event for entries currently
on ev-&gt;wq.  A wait_for_all waiter whose event was already signaled in
init_event_waiter() (never queued on ev-&gt;wq) or detached earlier by
autoremove_wake_function() still keeps waiter-&gt;event pointing at ev
after destroy_event() returns and kfree_rcu() frees ev.  When that
waiter later exits into copy_signaled_event_data() or free_waiters(),
it dereferences freed event memory or calls set_event() on a destroyed
event.

Add an internal KFD_EVENT_TYPE_INVALID state (rejected by both
kfd_event_create() and kfd_criu_restore_event()) and track every waiter
referencing ev on a new ev-&gt;waiters list initialized on both create and
CRIU restore paths.  In destroy_event(), remove ev from p-&gt;event_idr
first so new RCU lookups skip it, then under ev-&gt;lock mark ev-&gt;type
invalid, unlink and clear waiter-&gt;event for every entry on ev-&gt;waiters
(waking any waiter not on ev-&gt;wq), wake ev-&gt;wq, and detach any
remaining entries from ev-&gt;wq.

Factor the repeated READ_ONCE(ev-&gt;type) check, spin_lock(&amp;ev-&gt;lock),
and lock-held type re-check across RCU signaling paths into a
spin_lock_event_type() helper.  Have set_event_from_interrupt() return
whether it signaled an event so kfd_signal_event_interrupt() falls back
to the exhaustive scan instead of dropping an aliased partial-ID
interrupt when a lookup hits a dying event.

Fixes: 5273e82c5f47 (&quot;drm/amdkfd: Improve concurrency of event handling&quot;)
Fixes: 34d292d57973 (&quot;drm/amdkfd: Asynchronously free events&quot;)
Suggested-by: Felix Kuehling <a class="moz-txt-link-rfc2396E" href="mailto:felix.kuehling@amd.com">&lt;felix.kuehling@amd.com&gt;</a>
Cc: <a class="moz-txt-link-abbreviated" href="mailto:stable@vger.kernel.org">stable@vger.kernel.org</a>
Signed-off-by: Yaohan Li <a class="moz-txt-link-rfc2396E" href="mailto:shunsheng1218@gmail.com">&lt;shunsheng1218@gmail.com&gt;</a>
---
Changes in v3:
- Factor the repeated READ_ONCE(ev-&gt;type) check, spin_lock(&amp;ev-&gt;lock),
  and re-check into spin_lock_event_type() across
  lookup_events_by_type_and_signal(), kfd_signal_vm_fault_event(),
  kfd_signal_reset_event(), kfd_signal_poison_consumed_event(), and
  kfd_signal_process_terminate_event() (Felix Kuehling).  Keep
  set_event_from_interrupt() checking the GPU-signalable event types
  directly under ev-&gt;lock.
- Track every active waiter holding waiter-&gt;event on a separate
  ev-&gt;waiters list (initialized in both kfd_event_create() and
  kfd_criu_restore_event(), with KFD_EVENT_TYPE_INVALID rejected on
  both paths).  destroy_event() unlinks and clears waiter-&gt;event across
  ev-&gt;waiters, wakes waiters that are not on ev-&gt;wq, wakes ev-&gt;wq, and
  detaches any runnable entries left on ev-&gt;wq.
- Remove ev from p-&gt;event_idr before invalidating ev-&gt;type in
  destroy_event(), skip KFD_EVENT_TYPE_INVALID in
  lookup_signaled_event_by_partial_id(), and have
  set_event_from_interrupt() return bool so kfd_signal_event_interrupt()
  falls back to the exhaustive scan instead of dropping an aliased CIK
  partial-ID interrupt when a lookup races with destroy_event().
- v2: <a class="moz-txt-link-freetext" href="https://lore.kernel.org/r/20261203085236.2391950-1-shunsheng1218@gmail.com/">https://lore.kernel.org/r/20261203085236.2391950-1-shunsheng1218@gmail.com/</a>
- v1: <a class="moz-txt-link-freetext" href="https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/">https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/</a>

I don't have AMD GPU hardware available, so I tested this in QEMU
(x86_64, KASAN + PROVE_LOCKING) using a test module that links the real
kfd_events.c with stubbed KFD process/GPUVM helpers and simulated
interrupt calls.  On v2, wait_for_all with an already-signaled or
autoremove-detached event hits KASAN slab-use-after-free in
set_event()/copy_signaled_event_data()/free_waiters(), and an 8-bit
partial-ID lookup racing with destroy_event() drops wakeups for an
aliased live event.  With v3 applied, those cases pass with 0 KASAN or
lockdep warnings, along with all spin_lock_event_type() signaling paths,
reused-ID checks, SIGTERM/signal_event_count accounting, a 300-round
stress run, duplicate-ID waits, partial-init rollback, timeout cleanup,
and CRIU restore (both valid events and rejecting
KFD_EVENT_TYPE_INVALID).  Also build-tested on x86_64 and arm64 with
W=1 (0 warnings).

AI assistance: Claude and Gemini helped trace the unqueued waiter and
partial-ID races, extend the QEMU test harness, and draft the v3
changelog.  I reviewed the spin_lock_event_type() refactor, waiter
invariants, test logs, and final diff myself.
 drivers/gpu/drm/amd/amdkfd/kfd_events.c | 132 +++++++++++++++---------
 drivers/gpu/drm/amd/amdkfd/kfd_events.h |   6 +-
 2 files changed, 91 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
index 6e32a892d56f0..5ac673ff2e460 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
@@ -41,6 +41,7 @@
  */
 struct kfd_event_waiter {
 	wait_queue_entry_t wait;
+	struct list_head event_list; /* Link on ev-&gt;waiters */
 	struct kfd_event *event; /* Event to wait for */
 	bool activated;		 /* Becomes true when event is signaled */
 	bool event_age_enabled;  /* set to true when last_event_age is non-zero */
@@ -126,20 +127,25 @@ static struct kfd_event *lookup_signaled_event_by_partial_id(
 	 */
 	if (bits &gt; 31 || (1U &lt;&lt; bits) &gt;= KFD_SIGNAL_EVENT_LIMIT) {
 		if (signal_mailbox_updated &amp;&amp;
-		    p-&gt;signal_page[id] == UNSIGNALED_EVENT_SLOT)
+		    READ_ONCE(p-&gt;signal_page[id]) == UNSIGNALED_EVENT_SLOT)
 			return NULL;
 
-		return idr_find(&amp;p-&gt;event_idr, id);
+		ev = idr_find(&amp;p-&gt;event_idr, id);
+		if (ev &amp;&amp; READ_ONCE(ev-&gt;type) == KFD_EVENT_TYPE_INVALID)
+			return NULL;</pre>
    </blockquote>
    <p>I don't think this change belongs here. lookup_event_by_id
      doesn't do it either. lookup_signaled_event_by_partial_id is used
      in kfd_signal_event_interrupt, which ends up calling
      set_event_from_interrupt. That function already checks the event
      type. So this check (outside the ev-&gt;lock) is redundant.</p>
    <p><br>
    </p>
    <blockquote type="cite" cite="mid:20261204042056.411925-1-shunsheng1218@gmail.com">
      <pre wrap="" class="moz-quote-pre">
+		return ev;
 	}
 
 	/* General case for partial IDs: Iterate over all matching IDs
 	 * and find the first one that has signaled.
 	 */
 	for (ev = NULL; id &lt; KFD_SIGNAL_EVENT_LIMIT &amp;&amp; !ev; id += 1U &lt;&lt; bits) {
-		if (p-&gt;signal_page[id] == UNSIGNALED_EVENT_SLOT)
+		if (READ_ONCE(p-&gt;signal_page[id]) == UNSIGNALED_EVENT_SLOT)
 			continue;
 
 		ev = idr_find(&amp;p-&gt;event_idr, id);
+		if (ev &amp;&amp; READ_ONCE(ev-&gt;type) == KFD_EVENT_TYPE_INVALID)
+			ev = NULL;</pre>
    </blockquote>
    <p>Same as above.</p>
    <p><br>
    </p>
    <p></p>
    <blockquote type="cite" cite="mid:20261204042056.411925-1-shunsheng1218@gmail.com">
      <pre wrap="" class="moz-quote-pre">
 	}
 
 	return ev;
@@ -219,20 +225,30 @@ int kfd_event_init_process(struct kfd_process *p)
 
 static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
 {
-	struct kfd_event_waiter *waiter;
+	struct kfd_event_waiter *waiter, *tmp;
+	int type = ev-&gt;type;
+
+	/* Remove from IDR first so new RCU lookups skip the dying event. */
+	idr_remove(&amp;p-&gt;event_idr, ev-&gt;event_id);
 
 	/* Wake up pending waiters. They will return failure */
 	spin_lock(&amp;ev-&gt;lock);
-	list_for_each_entry(waiter, &amp;ev-&gt;wq.head, wait.entry)
+	WRITE_ONCE(ev-&gt;type, KFD_EVENT_TYPE_INVALID);
+	list_for_each_entry_safe(waiter, tmp, &amp;ev-&gt;waiters, event_list) {
+		list_del_init(&amp;waiter-&gt;event_list);
 		WRITE_ONCE(waiter-&gt;event, NULL);
+		if (list_empty(&amp;waiter-&gt;wait.entry))
+			wake_up_process(waiter-&gt;wait.private);</pre>
    </blockquote>
    <p>Why is this needed. I think the list_empty checks that the waiter
      is not on the wait queue, so it's not actually waiting for this
      event. So why do we need to wake this process?</p>
    <p>Regards,<br>
      &nbsp; Felix</p>
    <p><br>
    </p>
    <blockquote type="cite" cite="mid:20261204042056.411925-1-shunsheng1218@gmail.com">
      <pre wrap="" class="moz-quote-pre">
+	}
 	wake_up_all(&amp;ev-&gt;wq);
+	list_for_each_entry_safe(waiter, tmp, &amp;ev-&gt;wq.head, wait.entry)
+		remove_wait_queue(&amp;ev-&gt;wq, &amp;waiter-&gt;wait);
 	spin_unlock(&amp;ev-&gt;lock);
 
-	if (ev-&gt;type == KFD_EVENT_TYPE_SIGNAL ||
-	    ev-&gt;type == KFD_EVENT_TYPE_DEBUG)
+	if (type == KFD_EVENT_TYPE_SIGNAL ||
+	    type == KFD_EVENT_TYPE_DEBUG)
 		p-&gt;signal_event_count--;
 
-	idr_remove(&amp;p-&gt;event_idr, ev-&gt;event_id);
 	kfree_rcu(ev, rcu);
 }
 
@@ -264,6 +280,18 @@ static bool event_can_be_cpu_signaled(const struct kfd_event *ev)
 	return ev-&gt;type == KFD_EVENT_TYPE_SIGNAL;
 }
 
+static int spin_lock_event_type(struct kfd_event *ev, int type)
+{
+	if (READ_ONCE(ev-&gt;type) != type)
+		return -EINVAL;
+	spin_lock(&amp;ev-&gt;lock);
+	if (ev-&gt;type != type) {
+		spin_unlock(&amp;ev-&gt;lock);
+		return -EINVAL;
+	}
+	return 0;
+}
+
 static int kfd_event_page_set(struct kfd_process *p, void *kernel_address,
 		       uint64_t size, uint64_t user_handle)
 {
@@ -339,8 +367,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 		     uint64_t *event_page_offset, uint32_t *event_slot_index)
 {
 	int ret = 0;
-	struct kfd_event *ev = kzalloc_obj(*ev);
+	struct kfd_event *ev;
 
+	if ((int)event_type == KFD_EVENT_TYPE_INVALID)
+		return -EINVAL;
+
+	ev = kzalloc_obj(*ev);
 	if (!ev)
 		return -ENOMEM;
 
@@ -350,6 +382,7 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 
 	spin_lock_init(&amp;ev-&gt;lock);
 	init_waitqueue_head(&amp;ev-&gt;wq);
+	INIT_LIST_HEAD(&amp;ev-&gt;waiters);
 
 	*event_page_offset = 0;
 
@@ -414,7 +447,8 @@ int kfd_criu_restore_event(struct file *devkfd,
 	}
 	*priv_data_offset += sizeof(*ev_priv);
 
-	if (ev_priv-&gt;event_id &gt; INT_MAX) {
+	if (ev_priv-&gt;event_id &gt; INT_MAX ||
+	    (int)ev_priv-&gt;type == KFD_EVENT_TYPE_INVALID) {
 		ret = -EINVAL;
 		goto exit;
 	}
@@ -431,6 +465,7 @@ int kfd_criu_restore_event(struct file *devkfd,
 
 	spin_lock_init(&amp;ev-&gt;lock);
 	init_waitqueue_head(&amp;ev-&gt;wq);
+	INIT_LIST_HEAD(&amp;ev-&gt;waiters);
 
 	mutex_lock(&amp;p-&gt;event_mutex);
 	switch (ev-&gt;type) {
@@ -668,15 +703,23 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
 	WRITE_ONCE(p-&gt;signal_page[ev-&gt;event_id], UNSIGNALED_EVENT_SLOT);
 }
 
-static void set_event_from_interrupt(struct kfd_process *p,
-					struct kfd_event *ev)
+static bool set_event_from_interrupt(struct kfd_process *p,
+				     struct kfd_event *ev)
 {
-	if (ev &amp;&amp; event_can_be_gpu_signaled(ev)) {
+	bool signaled = false;
+
+	if (!ev)
+		return false;
+
+	spin_lock(&amp;ev-&gt;lock);
+	if (event_can_be_gpu_signaled(ev)) {
 		acknowledge_signal(p, ev);
-		spin_lock(&amp;ev-&gt;lock);
 		set_event(ev);
-		spin_unlock(&amp;ev-&gt;lock);
+		signaled = true;
 	}
+	spin_unlock(&amp;ev-&gt;lock);
+
+	return signaled;
 }
 
 void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
@@ -700,9 +743,7 @@ void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
 		ev = lookup_signaled_event_by_partial_id(p, partial_id,
 							 valid_id_bits,
 							 signal_mailbox_updated);
-	if (ev) {
-		set_event_from_interrupt(p, ev);
-	} else if (p-&gt;signal_page) {
+	if (!(ev &amp;&amp; set_event_from_interrupt(p, ev)) &amp;&amp; p-&gt;signal_page) {
 		/*
 		 * Partial ID lookup failed. Assume that the event ID
 		 * in the interrupt payload was invalid and do an
@@ -754,8 +795,10 @@ static struct kfd_event_waiter *alloc_event_waiters(uint32_t num_events)
 	if (!event_waiters)
 		return NULL;
 
-	for (i = 0; i &lt; num_events; i++)
+	for (i = 0; i &lt; num_events; i++) {
 		init_wait(&amp;event_waiters[i].wait);
+		INIT_LIST_HEAD(&amp;event_waiters[i].event_list);
+	}
 
 	return event_waiters;
 }
@@ -771,6 +814,7 @@ static int init_event_waiter(struct kfd_process *p,
 
 	spin_lock(&amp;ev-&gt;lock);
 	waiter-&gt;event = ev;
+	list_add_tail(&amp;waiter-&gt;event_list, &amp;ev-&gt;waiters);
 	waiter-&gt;activated = ev-&gt;signaled;
 	ev-&gt;signaled = ev-&gt;signaled &amp;&amp; !ev-&gt;auto_reset;
 
@@ -886,16 +930,20 @@ static void free_waiters(uint32_t num_events, struct kfd_event_waiter *waiters,
 {
 	uint32_t i;
 
-	for (i = 0; i &lt; num_events; i++)
-		if (waiters[i].event) {
-			spin_lock(&amp;waiters[i].event-&gt;lock);
-			remove_wait_queue(&amp;waiters[i].event-&gt;wq,
-					  &amp;waiters[i].wait);
+	for (i = 0; i &lt; num_events; i++) {
+		struct kfd_event *ev = waiters[i].event;
+
+		if (ev) {
+			spin_lock(&amp;ev-&gt;lock);
+			list_del_init(&amp;waiters[i].event_list);
+			remove_wait_queue(&amp;ev-&gt;wq, &amp;waiters[i].wait);
 			if (undo_auto_reset &amp;&amp; waiters[i].activated &amp;&amp;
-			    waiters[i].event &amp;&amp; waiters[i].event-&gt;auto_reset)
-				set_event(waiters[i].event);
-			spin_unlock(&amp;waiters[i].event-&gt;lock);
+			    ev-&gt;type != KFD_EVENT_TYPE_INVALID &amp;&amp;
+			    ev-&gt;auto_reset)
+				set_event(ev);
+			spin_unlock(&amp;ev-&gt;lock);
 		}
+	}
 
 	kfree(waiters);
 }
@@ -1033,12 +1081,10 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id)
-		if (ev-&gt;type == type) {
+		if (!spin_lock_event_type(ev, type)) {
 			send_signal = false;
-			dev_dbg(kfd_device,
-					&quot;Event found: id %X type %d&quot;,
-					ev-&gt;event_id, ev-&gt;type);
-			spin_lock(&amp;ev-&gt;lock);
+			dev_dbg(kfd_device, &quot;Event found: id %X type %d&quot;,
+				ev-&gt;event_id, ev-&gt;type);
 			set_event(ev);
 			if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY &amp;&amp; ev_data)
 				ev-&gt;memory_exception_data = *ev_data;
@@ -1145,10 +1191,9 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id)
-		if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY) {
-			spin_lock(&amp;ev-&gt;lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 			ev-&gt;memory_exception_data = data ? *data :
-							memory_exception_data;
+						memory_exception_data;
 			set_event(ev);
 			spin_unlock(&amp;ev-&gt;lock);
 		}
@@ -1218,16 +1263,14 @@ void kfd_signal_reset_event(struct kfd_node *dev)
 
 		id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 		idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id) {
-			if (ev-&gt;type == KFD_EVENT_TYPE_HW_EXCEPTION) {
-				spin_lock(&amp;ev-&gt;lock);
+			if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_HW_EXCEPTION)) {
 				ev-&gt;hw_exception_data = hw_exception_data;
 				ev-&gt;hw_exception_data.gpu_id = user_gpu_id;
 				set_event(ev);
 				spin_unlock(&amp;ev-&gt;lock);
 			}
-			if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY &amp;&amp;
-			    reset_cause == KFD_HW_EXCEPTION_ECC) {
-				spin_lock(&amp;ev-&gt;lock);
+			if (reset_cause == KFD_HW_EXCEPTION_ECC &amp;&amp;
+			    !spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 				ev-&gt;memory_exception_data = memory_exception_data;
 				ev-&gt;memory_exception_data.gpu_id = user_gpu_id;
 				set_event(ev);
@@ -1339,15 +1382,13 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
 	rcu_read_lock();
 
 	idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id) {
-		if (ev-&gt;type == KFD_EVENT_TYPE_HW_EXCEPTION) {
-			spin_lock(&amp;ev-&gt;lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_HW_EXCEPTION)) {
 			ev-&gt;hw_exception_data = hw_exception_data;
 			set_event(ev);
 			spin_unlock(&amp;ev-&gt;lock);
 		}
 
-		if (ev-&gt;type == KFD_EVENT_TYPE_MEMORY) {
-			spin_lock(&amp;ev-&gt;lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 			ev-&gt;memory_exception_data = memory_exception_data;
 			set_event(ev);
 			spin_unlock(&amp;ev-&gt;lock);
@@ -1377,8 +1418,7 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
 	/* iterate from id 1 for KFD_EVENT_TYPE_SIGNAL events */
 	id = 1;
 	idr_for_each_entry_continue(&amp;p-&gt;event_idr, ev, id)
-		if (ev-&gt;type == KFD_EVENT_TYPE_SIGNAL) {
-			spin_lock(&amp;ev-&gt;lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_SIGNAL)) {
 			set_event(ev);
 			spin_unlock(&amp;ev-&gt;lock);
 		}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.h b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
index 827a2c7d7721b..3ef593d24a71e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
@@ -60,7 +60,8 @@ struct kfd_event {
 	int type;
 
 	spinlock_t lock;
-	wait_queue_head_t wq; /* List of event waiters. */
+	wait_queue_head_t wq; /* List of sleeping event waiters. */
+	struct list_head waiters; /* All active waiters referencing ev. */
 
 	/* type specific data */
 	union {
@@ -80,6 +81,9 @@ struct kfd_event {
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

--------------eNfATVbCbil6f4hvS8oAk5i8--
