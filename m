Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF44D606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PgHHCYlK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8244310E516;
	Thu, 17 Dec 2026 15:23:33 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013039.outbound.protection.outlook.com
 [40.93.201.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F05F410E516;
 Thu, 17 Dec 2026 15:23:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eYjHTb7/mVFhz9o/dy8KfSgluP7lEdquv6UXcTJW9jRMWZ0TPmbKSwy8Q0eYbx2w4Op5aQLs+nRA9oqJrokkHOIMqZnCYNEKoCI8K6X2etw/yIrmsAuuewWWMKaDPLyaUJzZ4Fjhm0z9Nup+bxxcbTXmJup43ulKHH9M1VGSjIPvrmzRC/fCiUm11YzR8yi5zj0DRbvmhsYHbZvXpNU9ysb3L3ynMKTWrpq0n7qsV9hgYkIvIBLRhRDCC23ztZ9bdi8Vjs8qKAnmb4VW9dj5rBncWuueMxeGmYfUI3S7q1GVHSsVcUS/RlksOgn1WhaNVtwv/oFHfaBN3c6TzrcHpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=By3rci0FYxbLFXXj1QSikb5sTHj783J7EVKjKVe6uGI=;
 b=uW+OHvkkW+Yeoqmc74YKbfAHrgIet6CIpQVlZbFzIceJt4sc6f2mZZujKBMlAqtGciDKuRj/HxVqZ4tSPA1RI/DEIzk/lQac49KyBgvHS5rhMWNDqQbv6tIjqpFeBjVDkrc2NGUI91V2HNeGuFtaSxwB9K7fYpBZYwI3zKv+4KUxcam4DZQW537IFWcH8hrofwgHTqNKA2CY0F7UCQ0AvlYyEt5vBQJ6qE682cy9Vt1dENQwC4UXLiITb7e9GM2j2yYWRNJyKTUr7/NW8viUuouHaslQdz2r+mZSSfn1w786TuF6gS427+MMg/u3NDqEMqc3z9QiQwCiAG6nEwZ4AQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=By3rci0FYxbLFXXj1QSikb5sTHj783J7EVKjKVe6uGI=;
 b=PgHHCYlKLje2gPuzV9umuSc9WW9KumvAYjhUjt6bVxcXlLfK3pkBp1P+bvpReW/pAG5E2FZNizkGViNw+aeH5Bsgxq5BVW+YOlXulRpjx6PR4PT1F5ZMOCxuywk52Cz4ltbs8f2a/rguzOZRSIIj/I4eA0G+zaKQuzqYfBBSMO4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH0PR12MB7886.namprd12.prod.outlook.com (2603:10b6:510:26e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 15:23:22 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 15:23:22 +0000
Message-ID: <ce372ce6-9803-4553-a634-b952e7fb6c85@amd.com>
Date: Thu, 17 Dec 2026 16:23:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
To: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261217144831.848999-1-wirsbf@gmail.com>
 <ff592797-0167-4773-8823-9701d38e2f56@amd.com>
 <179752068724.884251.15696415319960384185@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <179752068724.884251.15696415319960384185@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0437.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::7) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH0PR12MB7886:EE_
X-MS-Office365-Filtering-Correlation-Id: c17fab61-bd36-4656-f600-08df5c51afca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|261022075727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: lBiAFr/V8X1u8wkosgYqG7CW7Fagg4OhnroN19XjrnJOolb8e+NW6kFWqgNkuPs4LXApdw4kcVqJQ/lLTMAIK+G7otJb1k0tEou3W3PMbAGVRG3y88LAWujTVLrEU5RoneIespmq12izJ48tuFky9fiY7QV6o5ZPtr0klgM15tp7i/GpBxsNTPkykPkYnOSskeW4mY8bZzTA0SZEQqXDyOHre2+r6iFgm9hmK1zsX7bkRRy1kh2YOSH4w7RBBbZ0f8Ab5zkhHM7j02mhjs3soQl1/+eAyAi0WEweYcDFIz4gCw0fHH42W9/PAfte6bJ/N5gtmF7C9y1TS6A2/2lh9ETBZ6GtJowicqMJ1CGMQ52CjAOruQ4Z6tzselunQclRWBh/8+M7VEM5iypq/THSB5NBwEIPTgruaza7xAZQg+tKqfQp0y20DIL0UJP2dvr0NKfuLlToW/ShTDRlTHByf6GhBHyk+nvH8uiqFeUTJUmo+FNICk5+CJddZ36Oad5pn1lPav0e0Osxc+cIHGuiEajrf9Pj2v3bgtGNTe7zojUNiS9lIzmbJVuZufphsBeHxDwjkexfGO7V5YAhMx49LK8JGNF/KFDcnDaCUnMyZSbd7oUAqj6rfEyau22urke0XnibLgVowiZtXbzkVr658p5AwDzcqHPSmt9p/6psCBE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NEJDQ0g4WVZPdTJDRStWNmxVcjFrbCt1OStxNm5BRS83NVljakthd3VtUEZQ?=
 =?utf-8?B?cW1DWSsxOVMwSXZHTEJHVlgyNEZWdzRYS2QvNWxLSldnVlluY21oYmRkTHZk?=
 =?utf-8?B?YWI5Y3daUzB0VHIwbVdWSTh3ck9YeTU0R25uZHFNdlFpQmM0dkVhbGIxUEYv?=
 =?utf-8?B?THNyek8zRm1BR2JsUEVuUzNuUnJEclBNMHUyK0pZd1JyUWpjWDFjbTlDNERK?=
 =?utf-8?B?Ty92NFBDSGYxWVNnck5BeXVYei8wV0ZaWWorRElQd2JJbkoxQUFZbVc1Q2ZQ?=
 =?utf-8?B?UjFZNzNtTXVUSGQwbXNlUzJQNmlMdDBTdjRvRzFDNXgrUi9vdERPZnpYaTJn?=
 =?utf-8?B?YzdpVkpGRHhxaklKRWxRY1I3RjgxaytFT0RTZVJnMS9LeE1Kbjlua2U5VUZt?=
 =?utf-8?B?OURLb25tdXdrc20yZlBtcnFOTStDa29nWTd6RVUxQVdHRGhYbWVjRUhwMjVE?=
 =?utf-8?B?dExxVENWRE9PVUIxb0xzWUVIQnZpVVNMNEZzVE5iY2tPd1VkTnVUS2djNWpE?=
 =?utf-8?B?TVdvUTAvWG1BbmY1LzBkMUlacU4wZXIwOXFHZ1JsMnZuN1dkTFczVkdLVEtn?=
 =?utf-8?B?SmY0bWJzTTBlN3FNUjNLdmhZWWQrMW9LY1g1RzdvV3lCb3IyMmN0dmhXWkJj?=
 =?utf-8?B?ZkUrSXMvMDNIRGJpS1YzbVV5MnJ0K3hsbnBBdFJDcy84ejExWHdlRlBxUWQ3?=
 =?utf-8?B?U1p0RERNWEMyTE1GWjQ4UG4yK1JPemcrNjRsckYveXBiSVYrNHBzYUJTOFhP?=
 =?utf-8?B?YnF6VUovdlNGdGlycnJVRzQ1TWZBRzZHcGpRQlc4UWg3OXkycEFaaW5LMERP?=
 =?utf-8?B?T3V5Qyt0KzBLQjcvT2VSYUtoVjBSa0dnVExuKytVSEhqVzZ6Y2dTRDFmVmdU?=
 =?utf-8?B?ajVHZ0NyWGs3dFplQzFRSHI0c28yNjZZTy9VTDcwZVJOay8xK2pMcnN1WHU1?=
 =?utf-8?B?ZW1rcW02bitOYWxXMTZXTXozNXREczY0T3o0SmQwZ3J1RTQyKzZMUWNlM3NY?=
 =?utf-8?B?RC9NM1FUQzJ1NWdPdExiMHRSbVdLbUNNMnNML2haMlJJelFIUXNNV25LSXdB?=
 =?utf-8?B?emhiR3BlQ01HMzlLeEprdCtXWlJJRGxjbHNMak1lVlNvQjBjWklLWEo0RlNv?=
 =?utf-8?B?akN6TmJuUWZpbWJNT3p4VWFlQWt2d0ZJOXpwZG5HTXRMZWh5MG5TNjVtZUZW?=
 =?utf-8?B?UE03Z0ZQMEI5MGVpWi9YYnZQZTMvSTJzTHpFTm1OTmtsY0REZFY2c0w1SFdT?=
 =?utf-8?B?SlIvTnhsL3Y1dm42b3c3R0RjZVI3eFBJODNvbWRSOW5iY085cmJ4N0xEOVM1?=
 =?utf-8?B?aVdYTU93STFtUlI2dENGQnJZU05QUDJWekdqQUhGZHNNV2dUbEU1eWU3bGp1?=
 =?utf-8?B?SGtnOGsvdkFaQk9SVEZ0NW92Vmo3YmdmdmJkLzEzRTd0TVNRWDYrRDYwYlRr?=
 =?utf-8?B?eUtGcmxGbjhXMmZadlczQVljM3ZXYnJUdDUzSHFKY3RGU0lqbnpuWFVLRk5l?=
 =?utf-8?B?WDBmMWZHL1BBYkdTcjlNTUtYVmhONXlGaC92d1cybWp0VnpWOWJtU3QyU3BJ?=
 =?utf-8?B?NHRpMWpzVTM0SDd5VnNNY3FBeDlRU1lZOW5oOXZmdjB1Y2x0Tml1K2x0QVVV?=
 =?utf-8?B?YnJCTkdKUVZjbGlDanVGZHBZZlZHNXB1VVRxR1FzWDZwVnlubGZmRnE0ZndU?=
 =?utf-8?B?OWREUUpweVlMRkpuVEZWQjNWSmEySXpYWmoyTkxsSE9JMjJDTUk0NHBWcUdI?=
 =?utf-8?B?OXJPZCtUMndNRnNXdXF6RW1Ed2x5Nmt1L2RpaG5ZYjlUWTBRRE93bkw2UWFt?=
 =?utf-8?B?SklvVVgvNXdPaWRRUTgrdGhMTnFMNnhRZHNYWEFIQlAySWxGUGx5Q2FYZ053?=
 =?utf-8?B?MmhpcVBRS0JKOHFQVHFxdzdadUhBUHM3MkVNaDcralY3emxES2ttK0gxU1ph?=
 =?utf-8?B?dHVDMGZvR0M0SEp5a2QyVTFuMUI3bTZiYmJrM3BOeDFOUEhpVndEaHo4Qzhy?=
 =?utf-8?B?V3VrUkN6K2UyTGdZc1J0ZGZZWXRRRDVBUVVsVnl2MDlIdHdacFFjalM5TGtr?=
 =?utf-8?B?VEhNdXA4QnFMQ3FxT21rZFJPcXJ4ZSt2MjhLSlRiOS9wdzhoSy9oWGpyVFVT?=
 =?utf-8?B?bk95bWtwck91dDljU3NjUDFmczNNTHFhTXVMeWRMeVI2ZlJhWFRRU1JNY2gw?=
 =?utf-8?B?VWVGdmliWjJGeDlDZjJEc25MYTJrYWJmTVBtUDB1RUlHMDM0VCtMWVBBeUZH?=
 =?utf-8?B?UmVQb3lqSE5HK3kyMTllZUVuSFBMeXNDVHpUMWk3M2dDOWVOK2NTTjB3VUhJ?=
 =?utf-8?Q?YP9bwYu//uB8BkNtgE?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c17fab61-bd36-4656-f600-08df5c51afca
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:23:22.3018 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QzAaQwQ5/vwTuRl0OvKiZ5tnxkAt2Iivtkhde35ttrFMO+OtNmoKQ6o5odPeniwS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7886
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 16:18, Li Sheng wrote:
> On 12/17/26 15:54, Christian König wrote:
>> No it can't. That is the whole point of the algorithm used here.
>>
>> Prev either points to the unchangeable list head or a buffer which is locked.
>>
>> We still need to better handle userptrs, but that is WIP.
> 
> Agreed, prev itself is safe for non-userptr BOs, and my commit message
> was misleading by mixing that in.
> 
> The problem is prev->next: after re-taking individual_lock the loop
> assumes prev->next is still the bo_va we just locked. But between
> spin_unlock() and drm_exec_prepare_obj() actually acquiring A's resv,
> anybody holding A's resv (another VM validating the shared BO, or an
> eviction) can move A off the idle list without the root PD:

No that isn't possible. Moving anything to the idle list requires the root PD lock.

What could be is that the BO is moved to the end of the needs_update list.

> 
>   idle = [A, B, C], prev = &vm->individual.idle
> 
>   CPU0 (lock_individual)          CPU1
>   bo_va = A
>   spin_unlock(individual_lock)
>                                   dma_resv_lock(A->resv)
>                                   amdgpu_bo_move_notify(A)
>                                     amdgpu_vm_bo_invalidate()
>                                       list_move(A, &individual.needs_update)
>                                   dma_resv_unlock(A->resv)
>   drm_exec_prepare_obj(A)
>   spin_lock(individual_lock)
>   prev = prev->next               /* == B, not locked */
> 
> So B is skipped (never locked, no eviction fence), and prev now points
> to an unlocked BO which can itself be moved onto needs_update later.
> 
> Minimal fix keeping your cursor approach:
> 
> -		prev = prev->next;
> +		if (prev->next == &bo_va->base.vm_status)
> +			prev = prev->next;
> 
> If that looks fine to you I'll send it as v2.

Yeah that looks sane to me.

Regards,
Christian.

> 
> Regards,
> Li Sheng

