Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADF5606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EyLGn7/a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68D2210E3F2;
	Tue, 15 Dec 2026 14:07:45 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012037.outbound.protection.outlook.com [40.107.209.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 561CB10FF60
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:07:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PuOBtyLHd6jsTNrf172C94PlsrDOgG4LFLUOk+CszIksYw/Ay9GD3VrwEOIH1rUS1ImDdZARtDQ8O33+F8brcIzhPNWF1/GivnIxHyUFTN+tw7HN9uK7RKbs0gV9tO8kkOnPgo1I30x5B+IWK1c4qtjwbKBm5+QLxhtlHOtPvMAksAseCkUWWJ/VDxFzjMQO5mK5WZ1Y6iv8nVYwV71MxP+yH1Pd++O44YH6v6ZivsmMn6N46CwuaggMTZGpkvhJcL5uYw713c6KW1jHw6BOL5oupoZU/EweTsISiSgkucQaJL7FIRbSB1dKLCTnTup5MLM/pgpT1iuRobXl76b3LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ilsoDv1iuT+gvvv2jkzDFVxn2ZQTemCb59mBlstbTj4=;
 b=X3OFPptQO2mfX9zwXo1RcZhnTjRJslu3OENhcBqqyPU3X5Um7JvOSANo0HhTyvnI+AE0ektgSDlCAxtaDj2PQuu1dOzIaKk6Sdio6wO594HAVnay98wOhB7/Shr2AudBGxDUlXSeYrPgmqNh6uXANbfTqDER6m4qmVQ0AQVMP+N4dXf308xx08tkgkPfCtbM8kDCrhKE+KPHlgD96QmFCEoDmjB3rEkpmcNF/N9O2PgW943a4BUTU3alPpTA1Irsx29zCAOZJp2vKoL+OVm8x+ZkKYBE/eq+oOAv3JHmQksFytFwdFNS+b+zSgnkK57D5ENSweR/mNwjsqGMCZ3KnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ilsoDv1iuT+gvvv2jkzDFVxn2ZQTemCb59mBlstbTj4=;
 b=EyLGn7/ayL9xgXC9yxUatNwwZujtMDPRrXMcxvKk6lwl1uChu/nACScG2eW+U6DO6w1J8ZPuzAua1GISbGCzCVk3QGS5n0WdPqZiBOyPxYxtsoAHL2KiuyiQt7ZiA1br9RCEEOVWy707TvDKJrNjFc6CsAaLXmaippvCZlskIs0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 LV1PR12MB663552.namprd12.prod.outlook.com (2603:10b6:408:514::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 14:07:35 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 14:07:35 +0000
Message-ID: <4503839c-3e92-4d54-b551-2ec4b32cbd39@amd.com>
Date: Tue, 15 Dec 2026 08:07:33 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/amdkfd: add a secondary local memory pool on APUs
Content-Language: en-US
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Satya Devineni <meghasri.devineni@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
 <ccefe090-27cd-418a-bdcd-5c721472f8c3@amd.com>
 <38b7dd5f-727e-45eb-af77-7a68c532ac2c@amd.com>
 <582d4625-a5a9-4c6a-bfbb-c1b48bd046c4@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <582d4625-a5a9-4c6a-bfbb-c1b48bd046c4@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS7P221CA0028.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:8:25c::14) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|LV1PR12MB663552:EE_
X-MS-Office365-Filtering-Correlation-Id: 6adfa0ac-edf0-4675-21f4-08df5ab4c483
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|11063799006|56012099006|4143699003|6133799003|3023799007|22082099003|18002099003|261021123027099003|261022075727099003|261028144727099003|261022105027099003|261102130727099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003|261026140227099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: gqMDmwBfGFUqiaiSRtWRT5RYJZhxXsjCNPgnUmysR+7LUd2eKkG1NyOSm81nsmRXrgtztiQaMM7+GDM2dJZklrs8QuoXVVQAhuelA/yC6EdMi+QuSrxalazBQIX/eqFCBq8ZN/FhrHhssdpw/D1W5WfuKZQhQRT2/U3l+2kjx3vJ2jp2EEYxRaOmYpoWeHA01qx6Z82W9lvHufC7pFYQc7j9VE0KDyDRD+GXzRDvkQRIR0rXV4fkdfp2EYtFS/w5YDBO3yZfhYdnDp/tBt+UubyEl6Ltk8NEMZgU9vCM+MF3JXCWV7bbP9uJ7KqtmrHeeWfCXFz4m9GIwpfQEASazqJg1o/aXZF4Tf02JKNP5s1/qApoz2CBvh5dOMcpES550JSATwhFvh50LU9mh9xRhZxEgt8unSEGLHyvQqfo+XASrLCoAIm6bFqt5xzBCjcXbwVBv8qTNlspwNNndIz0HA1k9LYvHaTizfxpzIoHnMaaUVQgnHESr09dKoPQvCYK4DhZC76/O99QavAoJpUX4KbS/og2nUmznUBHlyalp+Trwrtl/Lm8lFFaaSNzn9/IUP7B/KsbuU/0h+I7SL3PgaO6j5teU9bEBJYHg4y2H1BMM49vrcEnBkssSxcHPXg4ZRl7wRmcORx3THY9eVCSAWDQKRI24394FvGEvm/G7LU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261102130727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TXp5b3R4ZWJQWjQxTnFXSXV3WWIvejVsUlg0ckF3OGJOWlVsS1dqSnB0VFJo?=
 =?utf-8?B?eTdLRWtETUFja1FldzV1R1hTaHUzUG5najBhbDludktDSEVLbGZMM21OcmVr?=
 =?utf-8?B?RVd2UjFiZUhSdjRCZFYvV01YNnNxVExUMmI2YVVwa0hRbitCQWdyUmF3VTNP?=
 =?utf-8?B?ampuaFdieE5SRGhBUEVzQWpPdGZuSksvRkwxNnk0WGx5dWoyRS9pOHNUNHM3?=
 =?utf-8?B?bGZiaTFvUjYyWVl3UVdqSEhiY3dUbFZ6TDRJNWluQVdUTWY2VDJyeE9sWG9T?=
 =?utf-8?B?ZmtpKzVBOERxOFNZRWFhVDBmL08wOG5mSnRuaFU3V041cEt1aGhFRDQ5L0hF?=
 =?utf-8?B?Ri9vUXZYS01YU2dWT2dGYWFFY3k5ekxTTDJ3eW9iSzFHNWk3OWxISUROMDc4?=
 =?utf-8?B?SGRoaFlTWlJKWmhRMTh4SHZCT0UvQXpReHBrQWpXZFdNTTNEUjVxR2VxK28r?=
 =?utf-8?B?c3U5ODhidWJUdmxqNGlsajdOaGJHbHJXTmNPbHZaS1dLa2NDKy9URlRlc0h1?=
 =?utf-8?B?RUZWdlhNbGF5NHFMakpBZVQxOTVDUkd0dFZZaHZrRGlaeWZxZ2xESmtFU2Vi?=
 =?utf-8?B?Nm5Ga3dCZ1V6dmJ5UVlXZ01aTThHaElIemN5OEpHTE56SXJOWHFVYmxxQjd0?=
 =?utf-8?B?SUg1cGxFRUd4VGU4QVlKL0hmdFQ3aDVuN3p5N1NjWUkwWkdoYURHYnRuYWI1?=
 =?utf-8?B?aUpMSHc0d0JLTkswNDAzRmUvd2hFc2pyMzcxdE9TSG9RQ3o0Sit1VldCRGNI?=
 =?utf-8?B?NURrdkxZeW5tOUMyMmkrU0EyK3BSYW5STVpIMmtaS0pidFhwWFNWdk15aDFL?=
 =?utf-8?B?aHBiQnNZeGZ5NlVva1ZMWS9HdlpEaTVCb0tsYnJYMUg4SUxjYnkzVDZkdTdq?=
 =?utf-8?B?VkNHaFhtdDBPSmNqUXZ5c3FHenkrbC9IYWd1U1BiOGVLNjBKMllhQTFNdU1C?=
 =?utf-8?B?aE9NLzdUMDdIV24xWUp5VkhqcUE1Ynp5cE9vZkFoUWVrL1k2UHpET0pLWWdZ?=
 =?utf-8?B?NHpkTWZEdVR4S1hnSTJRL0RwWEdycmNYVEwzQ0lwZlNwSVEvSVFzMlFENVVr?=
 =?utf-8?B?V1NKZlArcERWb3VlUFd5K0UxOHo3NkpTU29XVzNZWUY5ME5LY2ljZ3JueWRS?=
 =?utf-8?B?dGpIOG5Ec0J6UUNYQ3AwanBxTnBJOE5zdmR4cnhjWG5SeS9jY2NsQmk3UlBJ?=
 =?utf-8?B?RURVRmZhM0s4Z0txclpnNXFuUVNGcUpQNFZLQUJFOTVKVmR2OUU0SWZqczlo?=
 =?utf-8?B?YlZMSTFXRlA3Z3NLSFdXNXZvN2tOTWhJTkZvVnVJbnlaeDBuQStCTkJQU21h?=
 =?utf-8?B?eTBoVUJldndjVTB4aWlRamNMVzVOcU1ueVZrSWlkNCtYSWVudW04MFlHbDlw?=
 =?utf-8?B?ZzdjUndVeHJ4c2ZRTTJHQk5FbHk0UlU2MEJTc251ZUJXN2tCalp4ckJYZUky?=
 =?utf-8?B?enU3S1g2QUlnanhCWStEbG1iaHVWeEVaWHRIQzBKUlpVbkZUM29EMEFpNFJS?=
 =?utf-8?B?SDBYQm1NT3pVbEd4MlFNZi9FdmpBT21HcUhzci8wL0NWQW9Ca0kxSnQzaEk3?=
 =?utf-8?B?OGtaZXhGUXg0c2Z0bitWU1ljblhYck5wSXdoa2hqQzlSYnd1T29rZHNIWjU0?=
 =?utf-8?B?cVE5RUNTU3JRVkxTbGNUb1oxL0xFUmxzR0dma3hsOHlSRTdhY013UFZPaDZI?=
 =?utf-8?B?cElnSHJ1N1hnVnp0dGxHOVlwdWhlUHRrN2ZQVHh5WThjVm1TbS9XTlUzSHdz?=
 =?utf-8?B?dTNKSHRNZHN5VHdUbHpHZWJmSnM1Q1p6TCs5dlNMN3Bib3NwNyszTnZnY1Vv?=
 =?utf-8?B?TUdGajdqMENxMFA3OTcyYThpa0dmUjZianRtblRoSDlQbXErOWl2SnpPYXVM?=
 =?utf-8?B?SzdTRTlaaHBXZlVDVytoRFA5WjY2MEFwdkoxb0ZGb0dJSUlhN2RwWDE1NlN2?=
 =?utf-8?B?aFVTeGJDRGwwV1BoMUtGbXNZUTJDQzJ6MS91RWt2elpoaGowSnZ0ZG1LWEZx?=
 =?utf-8?B?b1Z0ZU9lRnlqbTZXOGFUeHo5SlowdkRrS3JMVU8ydm5Hbis4M1RZWmhmWm5z?=
 =?utf-8?B?V1liczJsVFl4dk41T3BFU05ZaWIyVkJGcXdmTHlIVU5Da05DWnZldUk5UEVJ?=
 =?utf-8?B?UCtNOG5Cc1FZbmdQWWRoZVVDeDd2ZTlDbDB3QTlUYUk3TUx3cmljaHA1bFRO?=
 =?utf-8?B?bGhEeTFtWHZrMGlQNVJ2aGRHdThoMDlnOWxCV3pCZCtrQjJISW5tN0NETWRN?=
 =?utf-8?B?YWJmYlhZOWtzU253NUVQeGsxN3dOS20xVTBHSUR2d20xMitXV0RkeE1kWUJl?=
 =?utf-8?B?OEJTaUJsU2NaNkZhdmdCSld5K1huMmZqaytqRm1nS0ExY2J4YUhJQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6adfa0ac-edf0-4675-21f4-08df5ab4c483
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:07:35.0312 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nbs5BT7q/sHa0fg9gRKN3Xk2t+QFTRtzLr0j77+sgJNjWP4NVE7bvlUOEsfFhKwh1NWcTg33HTEtFtGfk9SW3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB663552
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 02:39, Christian König wrote:
> On 12/14/26 15:33, Mario Limonciello wrote:
>> On 12/14/26 05:13, Christian König wrote:
>>> On 12/13/26 20:42, Satya Devineni wrote:
>>>> On APUs, KFD local memory is either the VRAM carve-out or GTT, whichever
>>>> is larger. A compute buffer cannot use the other one.
>>>
>>> Yes it can, over allocation of a pool is perfectly supported by the kernel but intentionally blocked for KFD.
>>>
>>>> Large language
>>>> model weights often do not fit in either pool alone. Example: Strix Halo
>>>> (gfx1151) with a 64 GiB carve-out and 31 GiB of GTT. llama.cpp's HIP
>>>> backend puts the weights of Qwen3.5-122B (Q4_K_XL) in one 71 GiB
>>>> allocation. It fits in neither pool, so layers go to the CPU. The same
>>>> model loads fully on the GPU with Vulkan, and with HIP on Windows,
>>>> because those use both pools.
>>>>
>>>> This series exposes the smaller pool as a secondary local memory pool.
>>>> User mode selects it explicitly:
>>>
>>> Absolutely clear NAK to such hacks.
>>>
>>> If you don't want the over allocation be blocked on KFD then disable that instead.
>>>
>>> Regards,
>>> Christian.
>>
>> I don't think it's just about overallocation of the pool.  Userspace needs to know how much is really available.
> 
> It does, we have well defined DRM render node interfaces for that.
> 
> So you can query things like the size and usage of the VRAM and GTT pools and on allocation time even specify VRAM|GTT as flags for the allocation and the kernel will do exactly what expected here.
> 
> The problem is that KFD came up with their own interfaces and memory allocation model which roughly matches the model used on Windows instead of that used on Linux.
> 
> But that memory management model on Windows is running into the exact those issues now and on Linux we are in the process to completely deprecate the KFD interfaces.
> 
> So yes the kernel driver can perfectly do all of that already, it's just that ROCm doesn't make use of it.

Got it.  This series should totally be discarded then.

> 
>> If you have a 192GB system and configure carveout to 32GB then what will happen is that you get 160GB system memory.  This would mean that KFD advertises from the 160GB pool (we have a path that offers the bigger of GTT or carveout for APUs).
>>
>> Userspace would think it needs to work from that pool, since KFD wouldn't spill over to the 32GB, so you'll be limited to what those models could load.
>>
>> Satya and I did talk about this and it doesn't seem to be only a kernel change to offer the bigger pool.  ROCm userspace shouldn't be trying to make the bigger one shot allocation in the first place.  It should do smaller chunks like Vulkan does.
> 
> Yes that is also a problem. The issue is simply that ROCm doesn't know which resources might be exporter to other drivers and therefore need to be backed by a single allocation.
> 
> All of this is currently WIP and driven by Jenny kernel interface unification project.

Ah, I didn't realize there was something like that going on.  If the 
render node has everything needed why does rocr-runtime still talk to 
kfd?  I would think just pure userspace changes switching that to render 
nodes would work.

> 
> Regards,
> Christian.
> 
>>
>>>
>>>>
>>>> - The topology reports it as a separate memory bank with a new heap
>>>>     type, HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY (8).
>>>> - KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together with
>>>>     KFD_IOC_ALLOC_MEM_FLAGS_VRAM, places a BO in it.
>>>> - AMDKFD_IOC_AVAILABLE_MEMORY reports its free memory when
>>>>     KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY is set in the former pad
>>>>     field.
>>>> - The KFD ioctl version becomes 1.26.
>>>>
>>>> Patches 1 and 2 prepare the accounting, with no functional change. A
>>>> VRAM-flag BO is charged by the domain it is placed in, and that domain
>>>> is recorded in the BO. Patch 3 adds the pool.
>>>>
>>>> Design choices:
>>>>
>>>> - The primary pool does not change. Old user mode sees the same bank
>>>>     sizes, the same free memory and the same gpu_id as before. It ignores
>>>>     the new bank.
>>>> - There is no automatic fallback between pools. Allocations without the
>>>>     new flag are placed as before.
>>>> - One BO is still in one pool. User mode splits a large allocation into
>>>>     several BOs and fills the primary pool first, then the secondary pool.
>>>>
>>>> User mode: libhsakmt.
>>>> - Split large allocations: https://github.com/ROCm/rocm-systems/pull/18260
>>>> - Use the secondary pool: https://github.com/ROCm/rocm-systems/pull/18301
>>>>
>>>> Tested on Strix Halo (gfx1151) with a 64 GiB carve-out (secondary pool
>>>> = GTT) and with a 32 GiB carve-out (GTT is the primary pool, secondary
>>>> pool = VRAM):
>>>>
>>>> - A standalone ioctl test covers topology, free memory, allocation in
>>>>     each pool, invalid flag combinations and accounting after free.
>>>> - kfdtest KFDMemoryTest.*: same results as without the series
>>>>     (FlatScratchAccess fails on this system with or without it).
>>>> - With the libhsakmt changes: single allocations up to 90 GiB (64 GiB
>>>>     carve-out) and up to 74 GiB (32 GiB carve-out), with data checked.
>>>>     HIP IPC of a BO in the secondary pool works. Several llama.cpp models
>>>>     load at the same time, across both pools.
>>>> - Stock ROCm 7.2.1 user mode on the patched kernel reports the same
>>>>     memory as on an unpatched kernel.
>>>>
>>>> Mario Limonciello (2):
>>>>     drm/amdkfd: charge VRAM allocations by the domain they are placed in
>>>>     drm/amdkfd: factor out the BO create flags for VRAM allocations
>>>>
>>>> Satya Devineni (1):
>>>>     drm/amdkfd: add a secondary local memory pool on APUs
>>>>
>>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    |  32 ++-
>>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   5 +
>>>>    .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 242 ++++++++++++++----
>>>>    drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  24 +-
>>>>    drivers/gpu/drm/amd/amdkfd/kfd_crat.c         |  19 ++
>>>>    .../gpu/drm/amd/include/kgd_kfd_interface.h   |   1 +
>>>>    include/uapi/linux/kfd_ioctl.h                |  12 +-
>>>>    include/uapi/linux/kfd_sysfs.h                |   5 +
>>>>    8 files changed, 281 insertions(+), 59 deletions(-)
>>>>
>>>>
>>>> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
>>>> -- 
>>>> 2.43.0
>>>>
>>>
>>
> 

