Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18A1606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 05:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2+IwaGVu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CABB10E297;
	Tue,  8 Dec 2026 05:47:57 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012049.outbound.protection.outlook.com
 [40.107.200.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 649E610E0D4;
 Tue,  8 Dec 2026 05:47:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JwI1WU3WhA7MZt1AqAi7lcBTaLHSBPAHxoRhERsYRcx9iEMzO0dfNYuoMAg2d+dxy12l1f/u00GlRF1yHPncMpwGwPX4JaWP+qsCKAHmV5pRvV/Q8nlwXCJM2eIKmjQBkvGg/9FQEdyF4bKmDkBHEMK62jbQYhVW6pd6ojY2xvcQfnDpW71JSjvhFnm4ofAzXfF56bn2S/NdTecVxTfhut+RVY7O9i9vwn+HL3LC9KG/ujz1M3vU6XMMJiaWEc2t+0M8FUUd47AOx1UXHWAqbZnV/K5v7ON1/SrAbdxnupdNHm5ZfwrJG/3S7p9KpCqjKi56j0JZ1SSKdr+X6d/X+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZZh6LcmCskYuhv37cTvc7Umykvj1XfGs2iOsXhlyyKo=;
 b=O4ZGgLBQlEd57a49uSwnaxGWw9IyUNFHsgSjIxWLGPLJzvz7NbFQt/xfgID3ib9pr7BdMZ5Dhpt/I+BqxGgNJRXfYZ/X4VBgm52Dx3bmW6e50R5APE+ExFZhjJbBDqTbZ0l0tQuNfaIGETDWf3CqWPc6IdILK9PgXs0PpzImCF404F/41pXQAioJE2tHc62ZbDIfxXXAVMaOMh3TEcMXhRkY8ykCl2J3iMiyfbQ9pxR1nfELh+AeJFd1JryrtPVpxg2vyoh0pzBi9mVT1aHGMfuscz7rPQNxlvxxABJN8s5J36D8hdD5KWcTfRDIcOUNWAYvOJ8lJuswX6utRg/B8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZZh6LcmCskYuhv37cTvc7Umykvj1XfGs2iOsXhlyyKo=;
 b=2+IwaGVuA9vYn8ev+2V4iA+siN8qPEZJhdAdUqa+5bvGNCEsSumBpYuRTLC+ovuaqgl6r4KnaTNeWEqWfQuGBwc4uESYaXIKzDBhSzY4B2c+RG/WCaAZtgtnNUJV8qLEuq6JuRNQs8DAOjdqSkM4In/7sbKix9woRLUdzlUfUps=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by CH3PR12MB570539.namprd12.prod.outlook.com (2603:10b6:610:346::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:47:47 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Tue, 8 Dec 2026
 05:47:47 +0000
Message-ID: <1cc80dec-d373-4990-bef8-ad1831c43d67@amd.com>
Date: Tue, 8 Dec 2026 00:47:45 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] drm/amdkfd: invalidate destroyed events and track all
 active waiters
To: Yaohan Li <shunsheng1218@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian Koenig <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Philip Yang <Philip.Yang@amd.com>, Oded Gabbay <oded.gabbay@gmail.com>,
 Kent Russell <kent.russell@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <cb4ec6c4-897c-4652-af23-5d6a1dd35470@amd.com>
 <20261205053808.2811171-1-shunsheng1218@gmail.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261205053808.2811171-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0020.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d1::23) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|CH3PR12MB570539:EE_
X-MS-Office365-Filtering-Correlation-Id: fd724362-4b6d-4186-79e2-08df54eec953
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: /T1duMRZYBpR2KvA3fPEqeWErDLkziCQs27kk16MlwuYooAZcmJf9CJIdoNS3WbZbooECLpQdO9D29z1WAD1boUHnTnNfuqsTdQb/PnHrImEWfbwOCR9Lvd0MAH5bcZUI74S+O6hvPQcymSDo/mppbMC9FA/S9o14Rd1pVk9r6HKr3u6cc/DR4eDvx0XymhgUeFhm1Brubh5WaJQVzcFjYM3ZhLJ05bXHCglhDvuWU0Ep4883onDvW8F+p03KOGkhTboMUlrx2lhX6Q8hOLh1LF4O6WmeIBGc+PqqDPB3Sxwvy2ZSJHS89/x4aNP0cb/t3z+kocijHayotGTy0DqIZ5nO38gTDpt/pojkaYvftKYQQQavWJbdDr8F331fZ2C2+Nua0KFFsGKWq5VIJyjX2oI3rq9hMno/gybfupukbELbbp9BHpqr4LIuKK107PgFpASQ0q+cuHMgV3WBbTQ57o5sD73zZs5o/mTWz/on8254bybhx+xCwmtpTIlu5K1kPZlApsR5FcNw6PD9zWSjP1ch4X5sdIfXTSc1H6612E9BPWGwETK/9YeYt2ZIH2DDJbn61j0NBun7T4Idz1FGWBSEtZlKsSZksFEoUr89fiT893Tnzka1ikPNpXBjWA5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cldzS3dkLytBeUZFUTVXaXFSMkQ3SVVyeFRPMHdTSlpYYmVORXZDWll4T29H?=
 =?utf-8?B?NldJa3lUMi9McnhEMy9VazJVc1B0ekNFK3J1cDhkd2NKVDVxMk1xeiswK2VG?=
 =?utf-8?B?QTRERHZzdFRvT3Y1cStGQlVrR0xTV0NwMTFVV0JJcHFQRWs3a1ZHZnIxWVhZ?=
 =?utf-8?B?YWZrMHg5T0tiSzVSaE4zZ1Zsb0ticzJScEZjTEoyM25tQitlOXl5cTU4Zmh1?=
 =?utf-8?B?ZFdiNHZGU3YrcHhCYWVrN09hRUt2MFR4WVdpWTBNSmg0Q3V0NDNkM3d5TkdD?=
 =?utf-8?B?WE9UMEVnY0ZhVWU4cjl6L05RZ1VidGVBb3pHZ3ZBeWJoSG1rZU5FM0Yyek0w?=
 =?utf-8?B?c2d4OFpXZTJUWjZtV0dGb0dFbWFhUTJYYVlkWW5oZ3laOUd1KzN1cFJmVEQw?=
 =?utf-8?B?WU45elhVSHV5aUZZRjRMTjF5bit3MXFUSUxtMDFGcWdFRmJpRUs4SG1wdW82?=
 =?utf-8?B?bWZiaUlYMTQ3Z0s2ZktnZU1MdjY1K2RKMGdORjhnekhkNE0wVG5zbXgycjZZ?=
 =?utf-8?B?Mk9EaFpZK01HbDYxNmJabjJWWlVRV3pQR254ek85NGdEamtMV0RvQlZTbEdL?=
 =?utf-8?B?S25LSWVzS1lRTGZsdEJjSzQrM3BoUjBGc2pBaFZqOW52NW5NWHNQVnpyVSt6?=
 =?utf-8?B?N3VhczFuQmdwRzNTTWNwQ2Q1d2p1TE43K2hobVZxQ2hiV1ZQQ3FyUDgzVDkz?=
 =?utf-8?B?dUd5WnBEYVVQTFM2cjUwSXV0RHgvVXM4bWV4Z3dTazI2RU5BNjhDM2pyQ0li?=
 =?utf-8?B?cHE3THBUUVFoNXhSbGFONnlMUlJ6WXMxam9tS2tRaVBvdDY2SlM5ZSt4ZzBn?=
 =?utf-8?B?bnRUcjRlK0tBUm8rWkFUQng0Nit5b01OSVN5dU5IeG9TTWt2TW5OYS9SeUNp?=
 =?utf-8?B?RWdlV1MyQkV3ZTE3L25oT25QbUkwcCtyeko4VklHVWNGeEVySjVHQzJKZ2NI?=
 =?utf-8?B?STkvK0poaUY4RVYwWUdaUUtRSmpvczcrbkhES3VRWHFlK2U2S2xDRmhTcmNq?=
 =?utf-8?B?S2diSlYvVjdTRW9KM3FUTkVHNXo3NmpRMTBrU3RBOEpKZHVkemtVOUE3bTlB?=
 =?utf-8?B?dStmanBtdmFta3dtVFd1VytaYU5IanhvZGt4L1FYNlZZQ1ExTk5CU0dYZldt?=
 =?utf-8?B?ZnVicUNPZjUzUnlqTnNVZnNVeW5NSkdrTXpvUDlZaTlZMnB6OUpGQkdGQzRy?=
 =?utf-8?B?amo5NDl6eUUybU5SR0hSZHFYMlpqdmJiWStEWU9RQ1BmbDl1ZjZ5YWlQTy9Y?=
 =?utf-8?B?RHFyNWZjMEJ1eCtPditYejBMNnFzNVBKRTVXRk1xYzlZMElvUXZNSmtYT2JD?=
 =?utf-8?B?N2NITHNLUGgxRFFhb0VUYS93aFgwSXNoZDE3TDlQVDhpdmhUT3Bzb3FWNXg5?=
 =?utf-8?B?Q2FNVURCUXNGQ3NBVEtmc01KNGcxVHNza2dPczd4d0t0RFFxUzRzR1F3ejR1?=
 =?utf-8?B?enVkRDN2TEpsVS8xVlQwSUVuVVV2aUpuQUNGUjBzekgvNFo4VEpXSTV3dFVT?=
 =?utf-8?B?ZEFTMzhkWXlTdWgrTE9jaDJyRHBkY1NlOVVnUzQ3eVh4c1B6ZVd6cWthUnhC?=
 =?utf-8?B?ZDM0alB3cGhsOS9aSEJRSVNTc0xUaFd4bVRrelJVLzIzVzRHZXNacmQva2hv?=
 =?utf-8?B?UFMyckd3bWY2djdTL3NudWVIVGtINlV2YXo2WGNZRkxEY3RtWWd2dXUzSFJC?=
 =?utf-8?B?OEJIdERPWEJJdk5Ddmg3cTBWNklNSnhmZWoyVDljTEJBcTZnZ2VqWk50djNx?=
 =?utf-8?B?dUs4bWdVYklTZzZZR0VYTjM1VTVpQy9oZXlib3ZnZjFZWUduZGZZU0JRS2Uz?=
 =?utf-8?B?MnU5bXNHNWRGYW45amVjWHB4RkpCOU1Lejl0SzZGTzM0cktESzlnMjBvcnM5?=
 =?utf-8?B?TXZMdVpoU1hlL2hUOFlDRUdTVlhJaDBTbW9CK0VYSXlWUVRmb2VVSmV2Ui9v?=
 =?utf-8?B?RzFMcHpRd1pmbmVlVVB0L0ZVNzdSdmFFa0ZTZWVJMXZ5blh0ajZPL0R2UTZr?=
 =?utf-8?B?Nit6MlJkbHJuRVZXQ1RCc0l3bFZtbzQ3aU1ITzNZdG5OdUNTRjBDWnNXTFFU?=
 =?utf-8?B?cEtCdW1LZDRXLzlHcmx0ZmwwUXh4RHRLRWdhNEZmc3FQZlduV3pDUjgzRHhH?=
 =?utf-8?B?Q3RpbmJBeHVrY25xbWlGL3ZpWDcyL0ZTUzJyeWNrcUNISUZEMmpXdWFhYnJU?=
 =?utf-8?B?cGFiNXRRemxEU29zYUd5dWh4a0Q2Q1pDbmZINTdJZEV3WHdqbEZIcXNVOXp6?=
 =?utf-8?B?QUcxUkJrVE9OV2hPbldzTmhnZmlxY2IvblNBVjdDZ3luT1RnNFFwVWNjWVhq?=
 =?utf-8?Q?NFIGjUVJGJf+oZ1rMo?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd724362-4b6d-4186-79e2-08df54eec953
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:47:46.8945 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0OZYLpPbEXTNSiwwKG1KySGIcjgAEQ+c23ubgjemqN/EZPnv6lPkOamiJNW4qS6eNRLaGCDfpcXCiXR/piwi/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB570539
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-05 00:38, Yaohan Li wrote:
> Fix two event-destruction lifetime issues:
>
> 1. RCU readers can access kfd_events after they have been destroyed.
>     Remove the event from p->event_idr first, mark ev->type with an
>     internal KFD_EVENT_TYPE_INVALID state under ev->lock, and check the
>     event type under ev->lock across the RCU signaling paths via a
>     spin_lock_event_type() helper (and in set_event_from_interrupt(),
>     returning false so partial-ID interrupts fall back to the full scan).
>
> 2. ev->wq.head does not track all waiters referencing an event, because
>     waiters with satisfied conditions are never queued on ev->wq and
>     others are auto-removed when woken.  Track all active waiters on a
>     separate ev->waiters list so destroy_event() clears every stale
>     waiter->event pointer and wakes any wait_for_all task still sleeping
>     on another event.
>
> Fixes: 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event handling")
> Fixes: 34d292d57973 ("drm/amdkfd: Asynchronously free events")
> Suggested-by: Felix Kuehling <felix.kuehling@amd.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>

Thank you. The patch is

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>

I'm applying it to amd-staging-drm-next.

Regards,
   Felix


> ---
> Changes in v4:
> - Shorten the commit message per Felix's summary.
> - Drop the redundant changes in lookup_signaled_event_by_partial_id();
>    set_event_from_interrupt() already validates ev->type under ev->lock.
> - Keep wake_up_process(waiter->wait.private) when
>    list_empty(&waiter->wait.entry) with a comment: in wait_for_all, a task
>    whose first event was already signaled (or auto-removed) is still
>    sleeping on another event's wq, so wake_up_all(&ev->wq) cannot wake it
>    to return KFD_IOC_WAIT_RESULT_FAIL.
> - v3: https://lore.kernel.org/r/20261204042056.411925-1-shunsheng1218@gmail.com/
>
> Tested in QEMU (x86_64, KASAN + PROVE_LOCKING) with a test module
> linking the real kfd_events.c (no AMD GPU hardware available): all RCU
> signaling, waiter-lifetime, CIK partial-ID, and CRIU tests pass with 0
> KASAN/lockdep warnings.  For wait_for_all with an already-signaled or
> auto-removed event destroyed while waiting on a second event (2000 ms
> timeout, no signals), destroy_event() wakes the waiter in <=1 ms with
> wake_up_process(), whereas removing it stalls for the full 2000 ms
> timeout.  Build-tested on x86_64 and arm64 with W=1 (0 warnings).
>
> AI assistance: Claude and Gemini helped with the test harness and v4
> edits; I reviewed the code, test results, and final diff myself.
>   drivers/gpu/drm/amd/amdkfd/kfd_events.c | 122 +++++++++++++++---------
>   drivers/gpu/drm/amd/amdkfd/kfd_events.h |   6 +-
>   2 files changed, 84 insertions(+), 44 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
> index 6e32a892d56f0..662476645a56a 100644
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
> @@ -219,20 +220,31 @@ int kfd_event_init_process(struct kfd_process *p)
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
> +		/* A wait_for_all task may still be sleeping on another event. */
> +		if (list_empty(&waiter->wait.entry))
> +			wake_up_process(waiter->wait.private);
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
> @@ -264,6 +276,18 @@ static bool event_can_be_cpu_signaled(const struct kfd_event *ev)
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
> @@ -339,8 +363,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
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
> @@ -350,6 +378,7 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
>   
>   	spin_lock_init(&ev->lock);
>   	init_waitqueue_head(&ev->wq);
> +	INIT_LIST_HEAD(&ev->waiters);
>   
>   	*event_page_offset = 0;
>   
> @@ -414,7 +443,8 @@ int kfd_criu_restore_event(struct file *devkfd,
>   	}
>   	*priv_data_offset += sizeof(*ev_priv);
>   
> -	if (ev_priv->event_id > INT_MAX) {
> +	if (ev_priv->event_id > INT_MAX ||
> +	    (int)ev_priv->type == KFD_EVENT_TYPE_INVALID) {
>   		ret = -EINVAL;
>   		goto exit;
>   	}
> @@ -431,6 +461,7 @@ int kfd_criu_restore_event(struct file *devkfd,
>   
>   	spin_lock_init(&ev->lock);
>   	init_waitqueue_head(&ev->wq);
> +	INIT_LIST_HEAD(&ev->waiters);
>   
>   	mutex_lock(&p->event_mutex);
>   	switch (ev->type) {
> @@ -668,15 +699,23 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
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
> @@ -700,9 +739,7 @@ void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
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
> @@ -754,8 +791,10 @@ static struct kfd_event_waiter *alloc_event_waiters(uint32_t num_events)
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
> @@ -771,6 +810,7 @@ static int init_event_waiter(struct kfd_process *p,
>   
>   	spin_lock(&ev->lock);
>   	waiter->event = ev;
> +	list_add_tail(&waiter->event_list, &ev->waiters);
>   	waiter->activated = ev->signaled;
>   	ev->signaled = ev->signaled && !ev->auto_reset;
>   
> @@ -886,16 +926,20 @@ static void free_waiters(uint32_t num_events, struct kfd_event_waiter *waiters,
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
> @@ -1033,12 +1077,10 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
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
> @@ -1145,10 +1187,9 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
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
> @@ -1218,16 +1259,14 @@ void kfd_signal_reset_event(struct kfd_node *dev)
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
> @@ -1339,15 +1378,13 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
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
> @@ -1377,8 +1414,7 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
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
