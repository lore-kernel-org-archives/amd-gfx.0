Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876AE606A680
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ir8s+bGd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EA5D10E588;
	Mon, 14 Dec 2026 14:33:28 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011031.outbound.protection.outlook.com
 [40.93.194.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 537E510F6A8
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:33:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MXHIbuf/+ww1cCK56UmfJNCNk34i/Cyv6m69wU5UORcAUv4gK8LbKz7TFpCOV+a41Lmu3pj0pluKTJ6YpSudA75Hst2zcSXqB7p2HI3DcO/LfZnokxOvDZEp5Q6mCSHlZ2dmDzBcd3IHDBO7S97MVfa4JvCH/Xhm7ad8Gm7wypUbt0A0nTFF/3chrZrm08T6NIQ/bUbpXWtsNc2RapzypQA4SnN9bJExsPkCKT1PC/Pg91QWIKfhwmwZ/lUBYb0LPeCoizpzqrq0cARrGTIr39E0IJAyMN9J8el95z9h6lIKyEheOWfUjofTYm4mA6AggFS0OZrJRpBxAglWsHQT/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IYFVZfH448Hg0U+Y891RwcgecggyeUlhNWSFlOF+Cck=;
 b=GlN+v0PeVg8cgYpmwGs+P+yE5dZqsDcCdh8WP8iOQz95Esr5pib/DGs/x1CK2lXzvJtUIZR+CIioWTy3dBgMDDkgHGyqfRMqUt8IyMfLONt8K0scRE8zrOlt9UR9pEhXFvJbBUL3LCnVnokFh7hB7/ef7v331CSFHkkKIjdyl7yZGdt0tp2GPha2ewa4eYJSbLrlj2lL6maOR7EgJ4Az2rrzTIoDU87zJ3vWPRQQuPRR0OfpxscJwjaZiYdyA98fPllNdawNd85x4g0PdfBqDLU5Li4d1jNo0z5ufTyWMgVLjF2hYlKO0YgECKg+mo4ePvv1GeXAeKu8pP9iWIapWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IYFVZfH448Hg0U+Y891RwcgecggyeUlhNWSFlOF+Cck=;
 b=Ir8s+bGdS0AFr+UxN08mPTMXVaWoKxyic1ZBJlnnDbypgA/dZRllWmKZ3fASAJunr5Tt/RxurMOW6giiQWateIKNLs5IE0g73LArkb7Ez+MK8sarlSUYw/OwD9ESX5Q6wBKX60+aJqFeBXxN+43AlnmUiwAH/32G+n9DTpeRDZo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DS7PR12MB5910.namprd12.prod.outlook.com (2603:10b6:8:7b::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.16; Mon, 14 Dec 2026 14:33:15 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 14:33:15 +0000
Message-ID: <38b7dd5f-727e-45eb-af77-7a68c532ac2c@amd.com>
Date: Mon, 14 Dec 2026 08:33:09 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/amdkfd: add a secondary local memory pool on APUs
Content-Language: en-US
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Satya Devineni <meghasri.devineni@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
 <ccefe090-27cd-418a-bdcd-5c721472f8c3@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <ccefe090-27cd-418a-bdcd-5c721472f8c3@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BN9PR03CA0583.namprd03.prod.outlook.com
 (2603:10b6:408:10d::18) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DS7PR12MB5910:EE_
X-MS-Office365-Filtering-Correlation-Id: 7dde2905-09f7-4284-4787-08df59ef300b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|10067099003|3023799007|6133799003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022113327099003|261021123027099003|261022075727099003|261009223027099003|261028144727099003|11063799006|4143699003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: RZYmbj/9yYqsPijWpsK4bCQwhiVSQusEpRWpQLJvwBKcbyT5GHUuo5+TXxXlmfongHLxby1v/Mr1k0STayf8XNd3dZRit4XMCpR3nLVCyFOCTSdYzW06Ybt4cNo62FGlXluTlyy+9RRy63/RuDMwJf9P+6rEvpth68TdSQZQt8yNXrjF4IBqPjLdAUFO61SnW7CuKGJo3Q+ZrHQvsfOJjMU846hJpbqvY/AZJ5XtbB/KfvHta3z9ZN9uGP2QWOcyutNYRhHJJukSSILVUsTqJa/FXdW8MxTUiHh9Vkh1y/isjble6LnGzTOzsjyhp9c1E5CsKJ74fXZulVDg5pLrmEZ5RRK0jNjLmHiOLTzCC/8S7Nw0t7KSEG1z8iRH2WlU3GmKtKAwuA+f2iWh97VBz+SIopVnazhBnX5YEhNzCyeCYV0aPz4q3OqOCm+0DV+5OxbGT3LB63go6XLFsBsFKXCuvIEFVvOggZ7KxxNrpcfEVz2gaSoy5cUA6UdO+5EXFRmuKnrcgplw5q0RI6JxyGs0E3lppSHqAn/elp0m3VwmOtMQK29WdKgbMt+Y4Bfw9AosgEnNp18RAfChIocX2paK/GkAaftKf3pbAAprA7jsbm0F1nikz1s3zLNTEdRKftHFUEqRDkOM+fkOdmEmkIEZE4dl6cYkI7Z48NizPuY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(10067099003)(3023799007)(6133799003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261021123027099003)(261022075727099003)(261009223027099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3hnNzNwQkczd1NlOC9SeUJaZE9MR1kyRVpjQnUvQVhoY0l3c0R2cXJScnYv?=
 =?utf-8?B?Um1Qd0RPSDF6aHpEV0xNSnBteHFjMzNBcm5COFdUZmtwVzBOOCtNRVYzWnd5?=
 =?utf-8?B?N1NqbU1Qc0I1T216QU1vbTZnb21GS3BDYjNiZEZXQVVwQmtnRTVRT0toZUx0?=
 =?utf-8?B?S3BQbVkxV1piZVJqYkc4aktjZUIwQS9lRzFQWEdRUHdYUmtUdUxMSDRuTHRh?=
 =?utf-8?B?aUxnSFAxbW01N1Y5ZHkxZjlHcjh3cm1KSTFVbEMwY0w3d2ZRbGRSM09JbHFy?=
 =?utf-8?B?ZEE0WUxpaUJ3TmFYcmY4ZnNkOXRWb2lSZ0tSUDEyZ3JKemNFcVZiQzZldzk2?=
 =?utf-8?B?VFVBMlh3NXI2NUdhRDdQaHA1R3NZU010aHlnUGYxSFV0QUF0cTlsWUxSOTdu?=
 =?utf-8?B?QmJVeEhONjhNdVlmYUdrMHRKZFJGQmYyVTVzLy9EWmJFemx1K09MZkFoSmNR?=
 =?utf-8?B?NkZ0enNxY1dnTkZMclRrL2FySWtDa0duZnlSUWVkdkFOQXZNdWViTWVTS01C?=
 =?utf-8?B?V3pGMjdQcGJLNFZmVXh2WUc2V3dlcHNkN3ZLZVBUWTFVTFpMN01TM2MrZzhZ?=
 =?utf-8?B?WlJnb0VtRUZxM2IzQnBsUjZRcGZLV3FkQjgxYlI3VUlTemZocWo2a3cxOEdU?=
 =?utf-8?B?TmFQKzdwR25GbWdGS3BHY3VVRlNJTGNzQkE0QmRaNmd2ZnVhT0hnOWpKZmJ2?=
 =?utf-8?B?aG0raDZJTERKNzZCaktqL05VK21EeU9HOFJpMkFPay9MSUFOQ21TY3hpYWps?=
 =?utf-8?B?azlUOE9DWiszUGNjN3Z5azRBZFl0eUF5eXkvUXNRT25uUlJwUjErd0lIU203?=
 =?utf-8?B?OGNKMWZRV0k0djZVdDhBOWM0dC95bFlqK21iUmZOZm1VYllrc0tuTXByTXFn?=
 =?utf-8?B?QzFkUkhMUFZvZzhQdUErMjl3K3F2dGJuZk84NVdsRXhVbGtOQzRGdFJiNmpU?=
 =?utf-8?B?Qm5TcW5kcHBpUHFoYzZTbkNrcXlqc2E1M09CdndLRVhUaUJQWFRVMU5lWU4y?=
 =?utf-8?B?RlU1V3FGOTd4Z2VuY3V0RXorN2Q2UFEreVc5dGZsM0gwNm8xRkpzaTJXOSt0?=
 =?utf-8?B?WjlRVGJIM2dBT1hJSC9wWWJhUHk3aTVJVElHU0pMYVZIb00xdjB5L0lwV0xi?=
 =?utf-8?B?YlRCOUpiVlU0aU4xRmhhcG4relNzUWswTnRhVXQzc2hEZmdOZDRocVAwNWlp?=
 =?utf-8?B?L3hSVlNGcUZzWGNEbGJvMWUwTkx6ZlNHbXJtNENxeERzZ2NDZFhVK3ZGNDVh?=
 =?utf-8?B?UEsvQmdVU283ZDRsOVF1cVVCSWpTZUpQd1B1czMrV2hLajhOL1lSaWdXbFJR?=
 =?utf-8?B?RDVxS1IvUTJPVTNjUFNWU3NkSDh5RzMxYytYL3FMUjlLSk43U3BYYTdSUExj?=
 =?utf-8?B?bnRTdC9nekpaNDJVQnV0SjNRc0YzWDdJa0hqZVkyajlDaDJWbE9PZHBXYURo?=
 =?utf-8?B?VkIxSGRGSUJ2QU5UMlQ4UlVJNmJIUTdjTGkwQ2lhSFN4Z0MvanlLWHFmZGw3?=
 =?utf-8?B?c2tDVkZnWWU3MGhhODdPcHhDZFVITWV2MXBneGVyYkZ0dWxDNG11bFpFYU5s?=
 =?utf-8?B?TWRaOWNxdnZ1K1NtNnovelhkbmF4VDVlaGVoS21GdzBHUVptMVQ0dDRjeHF6?=
 =?utf-8?B?MHk5cU1XRWsxZHNweVh0cWUrcFkrcDdYb2loMitBcG00U3hvUjJoRWlYdFcx?=
 =?utf-8?B?eCtVODM1L2ZncElZY2hyZThQOFROMjJhdjJQWVJFWTZPeUF0dHRlS2t4YXRu?=
 =?utf-8?B?Mlg0Z09yMk42ejBmYU1FOFJhT29GdVQ5ei9UTUFYRE1YZGs3S3lWbE8yenlT?=
 =?utf-8?B?TXhMaENHUUpUeFl4THpXa0VRRCt3UU1vRVhQelBKdVRoNDFySEVSKzd4OVdC?=
 =?utf-8?B?dStBWklhQ0h1Vlk0SXR0SmZlYnUrVjVjQkYyR2p2YXVTSml5K1ZocWVGa1gw?=
 =?utf-8?B?eEJVcm5RbURJSFJJOXlsM3l0WHNrWXk0bVppZTQwQnM2UVEvV1BKMkRvRUJN?=
 =?utf-8?B?S0t0eXBsM0VUb3UrL3c5cHlzbFZsZGlCZFJqcHBtd2JuZEdubXYycW9mUXpm?=
 =?utf-8?B?QmJaTnQveHJNbXR4bkFVeVlDTGxSUmtZd00wMC96NW9BMXJ5MEh6RTlQM3Br?=
 =?utf-8?B?UWRCWnVYZE9qaFQ0c0FucUNZVm5FZWpXNGRRZmdQazA4Z1hRL1ZXZWRVeG9j?=
 =?utf-8?B?RHZoUXdJVzhaQVIwMS9HKy9XRVVmOVVtUnZrMnhEVUNuVUlzS09aY01NVFpR?=
 =?utf-8?B?UFhDVmI4VVc5YXFDWDJWZlY1VVZ4OUt2SUw2dDE3TEt0ZFJ4M0J2c3ZEN25T?=
 =?utf-8?B?UWdCbklNTDFNMWRPN0FoZ2RMYy9venVyZXJiZFAzWmdQM1gyUzdwdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dde2905-09f7-4284-4787-08df59ef300b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:33:15.0036 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l1q+6FTqrdZvEls/tTwF3trBpgsFKjuXnu5QYTKvKRDriWgJgajLZlkzhOqTeCyC0X67x1H4zaHOJfIWtiPXhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5910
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 05:13, Christian König wrote:
> On 12/13/26 20:42, Satya Devineni wrote:
>> On APUs, KFD local memory is either the VRAM carve-out or GTT, whichever
>> is larger. A compute buffer cannot use the other one.
> 
> Yes it can, over allocation of a pool is perfectly supported by the kernel but intentionally blocked for KFD.
> 
>> Large language
>> model weights often do not fit in either pool alone. Example: Strix Halo
>> (gfx1151) with a 64 GiB carve-out and 31 GiB of GTT. llama.cpp's HIP
>> backend puts the weights of Qwen3.5-122B (Q4_K_XL) in one 71 GiB
>> allocation. It fits in neither pool, so layers go to the CPU. The same
>> model loads fully on the GPU with Vulkan, and with HIP on Windows,
>> because those use both pools.
>>
>> This series exposes the smaller pool as a secondary local memory pool.
>> User mode selects it explicitly:
> 
> Absolutely clear NAK to such hacks.
> 
> If you don't want the over allocation be blocked on KFD then disable that instead.
> 
> Regards,
> Christian.

I don't think it's just about overallocation of the pool.  Userspace 
needs to know how much is really available.

If you have a 192GB system and configure carveout to 32GB then what will 
happen is that you get 160GB system memory.  This would mean that KFD 
advertises from the 160GB pool (we have a path that offers the bigger of 
GTT or carveout for APUs).

Userspace would think it needs to work from that pool, since KFD 
wouldn't spill over to the 32GB, so you'll be limited to what those 
models could load.

Satya and I did talk about this and it doesn't seem to be only a kernel 
change to offer the bigger pool.  ROCm userspace shouldn't be trying to 
make the bigger one shot allocation in the first place.  It should do 
smaller chunks like Vulkan does.

> 
>>
>> - The topology reports it as a separate memory bank with a new heap
>>    type, HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY (8).
>> - KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together with
>>    KFD_IOC_ALLOC_MEM_FLAGS_VRAM, places a BO in it.
>> - AMDKFD_IOC_AVAILABLE_MEMORY reports its free memory when
>>    KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY is set in the former pad
>>    field.
>> - The KFD ioctl version becomes 1.26.
>>
>> Patches 1 and 2 prepare the accounting, with no functional change. A
>> VRAM-flag BO is charged by the domain it is placed in, and that domain
>> is recorded in the BO. Patch 3 adds the pool.
>>
>> Design choices:
>>
>> - The primary pool does not change. Old user mode sees the same bank
>>    sizes, the same free memory and the same gpu_id as before. It ignores
>>    the new bank.
>> - There is no automatic fallback between pools. Allocations without the
>>    new flag are placed as before.
>> - One BO is still in one pool. User mode splits a large allocation into
>>    several BOs and fills the primary pool first, then the secondary pool.
>>
>> User mode: libhsakmt.
>> - Split large allocations: https://github.com/ROCm/rocm-systems/pull/18260
>> - Use the secondary pool: https://github.com/ROCm/rocm-systems/pull/18301
>>
>> Tested on Strix Halo (gfx1151) with a 64 GiB carve-out (secondary pool
>> = GTT) and with a 32 GiB carve-out (GTT is the primary pool, secondary
>> pool = VRAM):
>>
>> - A standalone ioctl test covers topology, free memory, allocation in
>>    each pool, invalid flag combinations and accounting after free.
>> - kfdtest KFDMemoryTest.*: same results as without the series
>>    (FlatScratchAccess fails on this system with or without it).
>> - With the libhsakmt changes: single allocations up to 90 GiB (64 GiB
>>    carve-out) and up to 74 GiB (32 GiB carve-out), with data checked.
>>    HIP IPC of a BO in the secondary pool works. Several llama.cpp models
>>    load at the same time, across both pools.
>> - Stock ROCm 7.2.1 user mode on the patched kernel reports the same
>>    memory as on an unpatched kernel.
>>
>> Mario Limonciello (2):
>>    drm/amdkfd: charge VRAM allocations by the domain they are placed in
>>    drm/amdkfd: factor out the BO create flags for VRAM allocations
>>
>> Satya Devineni (1):
>>    drm/amdkfd: add a secondary local memory pool on APUs
>>
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    |  32 ++-
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   5 +
>>   .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 242 ++++++++++++++----
>>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  24 +-
>>   drivers/gpu/drm/amd/amdkfd/kfd_crat.c         |  19 ++
>>   .../gpu/drm/amd/include/kgd_kfd_interface.h   |   1 +
>>   include/uapi/linux/kfd_ioctl.h                |  12 +-
>>   include/uapi/linux/kfd_sysfs.h                |   5 +
>>   8 files changed, 281 insertions(+), 59 deletions(-)
>>
>>
>> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
>> --
>> 2.43.0
>>
> 

