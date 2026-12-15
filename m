Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A64606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jLBYOpXn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFD1010E6E3;
	Tue, 15 Dec 2026 08:39:38 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011019.outbound.protection.outlook.com
 [40.93.194.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75BA510E8D2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 08:39:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zEtC0qI8M3NRN3sEqiai0tuEwzxviWchiN6eOrSjloDpQFC7lpU+1BlELnDSIWsZfa94kviKszLqYWWiVAhKVf1USka9Th0eo3irORNfkjzlUEpnQ24Xo+ZWBHo80bPY1wsXk9rCixat7Nbh21lxl6Aeljtj2PLIvKOIo7qPTItwDE7JQdEPCam4f1x5LwyZ3mexutifqSra0JejRh9ZwKEa+rqs8drYH44tXxjGFl3hl8keXYKlSbMhYTBNK02LcSScy6raQmSPPLcE2C+AqWrTrBPyqfRSpIFuqCzXLu+PrudNIH/UsBvTe/Bzpr9A8FLHKIXyJrD/LsTXAlO4WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ttLeWPE8zi9M1f2c6dmMu8qQcaIwITIUkS7d4rDXGq0=;
 b=eScaqLJlGS6bZqIOOG20YRaY5JRESKJbKFvLpC9xui45AKaF2GskjnPKRGKM/AhoZnOgoK6dh1m4O65XMcowatE1YmCcUJ6wPGxUCS6wsle42kSR3PN4rebk1OzRWWFljX45FTwSGsEHsF/m1AufN1XFG+fcZRrpBhryeV1M5Giucvj+HMbr5cJk0yYAY+H70aL84IvFlL6T9OKXfjOaLtzUW5ipRBAtSGqF1Xeu+iIxWx6ULZfxWVBb31HCp8WExNnHaicYXAzizvauV4ubvkplQBMDkMTDaAwmTf87zMePftME7FHHKWUbie/tnbErlvNmeNrwzwGrgr3DIMg1lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ttLeWPE8zi9M1f2c6dmMu8qQcaIwITIUkS7d4rDXGq0=;
 b=jLBYOpXnG0wDMAZOFOsFC7n2gkLwofrZ884CVuSa1e45NN8K/D491dZsBqfnd8FdUe3FOGLZpQ9/en8NRcydi0gFipMN/1YFvNCDdeHcFyLkZ7YFP+hNf1KOS6LIUlsG/SRSiEhu+6FzLG6u8Err75luvqg0BKcleNvz77XOkBQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS4PR12MB189445.namprd12.prod.outlook.com (2603:10b6:8:53e::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 08:39:29 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 08:39:28 +0000
Message-ID: <582d4625-a5a9-4c6a-bfbb-c1b48bd046c4@amd.com>
Date: Tue, 15 Dec 2026 09:39:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/amdkfd: add a secondary local memory pool on APUs
To: Mario Limonciello <mario.limonciello@amd.com>,
 Satya Devineni <meghasri.devineni@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
 <ccefe090-27cd-418a-bdcd-5c721472f8c3@amd.com>
 <38b7dd5f-727e-45eb-af77-7a68c532ac2c@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <38b7dd5f-727e-45eb-af77-7a68c532ac2c@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0074.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::11) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS4PR12MB189445:EE_
X-MS-Office365-Filtering-Correlation-Id: 6221117b-ce11-4971-f1f1-08df5a86ee99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261026121527099003|261022113327099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|261021121427099003|261102130727099003|261009223027099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 88xvuFAA6rMYm0mA0cpIXhvTH8FNMjeeCXnUGfcqP9TDKPwRl7DDtm4zr3+j1ShcBZEkYpfdqIag+m05GPqmU029cUAQg60QQg9r25vApk53dew0HR2JEpG3K5cDnnvInsTLjvSEToPNGMcqoxeOKjv9xmpED92FZfJgOXVk/QjpSfIS5kXMZW7LcK0QPjDnHjbB8vlDzShLyXOU7HutsI/VglckIJuXrpw+x1Z3J4J5/RlgdCTuB4THq82vokX5Zbb3mDYGmfFf10uo0BcXkpTRE12LByL0bH4mYYY7NHP0o42OE0uWdsURd8dzgW289Y/x5V/usmrDyLrt+leBrOB3yNXqMBoPYM5uFLpQL0vo+1ztlM71cEspxBlXOhOg3PFGb5f1gxGL0FgQPNjfFzIHChsfYvF9arW7P3jlI4CC1B57vAxRQ+h48CseibD8clz1nt1nnTtKkWP8dTvftkwKLVQdw1tVNlXIXg7KW6VqMbzTaslQhWXbWPBfVtpTodwxOLWfH5YxPvtR0vpa2V8qwb2WYfg3cJCBuhh9eNa4IaEjGIn5EWX7W/n7ErtPzlqIKxic7KqUmG3aC92lIV+lqhZEUY8grLOqQycmn0UbJoTyr/fWlW8iZEnhkKYlUNeU8/MEWxcPbmCK+qGDc/gU8sYV5woHA53e6UB3+x0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022113327099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(261021121427099003)(261102130727099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVBPNGhycXltaXQ4eG43Yk9VS1F1MEFaUlpHbDBjY1VmN2hQbVhjakdreHZw?=
 =?utf-8?B?VXZXL0Q2TU1rUzhmdCtOUTVvR0c0dGV3SWR0Z2FuSlorU2RnbFFNcDdkdHZE?=
 =?utf-8?B?dVMxZTBlZFcrZll4VTM3WE1LTG9pSnR4WDduTzNHd0tTQXdSYStUTy8wOTdl?=
 =?utf-8?B?VHJJSXdsQlYwbVBkNFBmRkgxSEozclA3UEYzRnJnblRHRTJudFNNMnFwenNn?=
 =?utf-8?B?RlI5Szc4WlhWdllPLzRxd3lkN01kMGdwSjhCR1Y4UGRScFI2N2swZGxtOVRu?=
 =?utf-8?B?MnhsVzlhVVQrbUxrdmpHSFNkQ0YvTFFYRTNETzdFUHpvU2tDUnpYVkFSVHdK?=
 =?utf-8?B?ZHFXdHpybDM1MmE4UmQ2NGF1emJnNWIzaklsSWF2V2gvcnNwRmpKTmZCRCtU?=
 =?utf-8?B?M1BrUktiS3RNdDdOb0Y3cXpJdm01NjFJc1VpRGNLekNxRzVUQ293NjFNanBF?=
 =?utf-8?B?U2l0Nk9YVXBacTBJNDkrNkdHNnhOd0Q4UEd2TzhoUzFLcEdxNUY2ak4vK2Qv?=
 =?utf-8?B?b0pEWGRzWjF4TEhOQUtXSG56QkU5cHl4aUc1eVNlMk1LU01VVHZSNHdiWklu?=
 =?utf-8?B?TVBCb3VBWElBMCtrYmowZjI1R0pXZFpZRzZRM2FKVXl6MXNVREVoWGlsM2pY?=
 =?utf-8?B?blJMNkVFUnd6Q0Q4NHM2dHpuRW9xNDFiS1FuVlN4S3pqS3BMNFdtcW9hTUVz?=
 =?utf-8?B?T2FhcjBjSHZyQW9mcDhUQ2thYWl0am51eTJIUkxlWW1KaGZkSmVha01SVTJi?=
 =?utf-8?B?NENvbDErR1cwNkhkWHIxTWZwT3JrdEE4dzE4cHFrQ1V1WG14YmhwOUVhNnFq?=
 =?utf-8?B?MmhFOVE3V1BkVGNDcTFNSmxocXRmaUxvbi9ReW95c2pCZTlvRkFndW5kaWJT?=
 =?utf-8?B?eVhaMUpsaWg2MGhxZi90RWhmaXFFMFJWcFQ5RU5PamhLaVc0UTVXSkE5QkNo?=
 =?utf-8?B?THc5VUt3dFlxSmF3enZ3UXhDNW5iNFFjc1FQMHNOOWhMa0NEQ1dXQUxIUzZY?=
 =?utf-8?B?a0gzUkk3RzgrYU1GSjZrYnVoZlBnUVBDQnpNclJMZVdqdDllSmNHUEVWOWtY?=
 =?utf-8?B?WERhWjI0bEk0SmVwOWtvem4wQngzeXNnL3RuWmo5VzYwZVNFS0NkcGJkMnBy?=
 =?utf-8?B?VDhIVEIvc2tWY1ZLUWZHRm1RS1QzeU53em5BQnlpRUk4a3JLUGRFeVdxc050?=
 =?utf-8?B?bnBZRTg0c2pjK2gzRmtDQXlmZUZnNFU4aDYvc211TjRmQ0hhdUEzaXRrOW13?=
 =?utf-8?B?R2xodnRqR1dhV2d6SkNUcng2SXNwNUJrTzlCT1p4emtvditiNGEwR295cytH?=
 =?utf-8?B?Z2VTWFJlcEhtUVdCZzhBOEJnVlhFSFhRenFXRkxSZUlueEJZejVqYmd4RDZ3?=
 =?utf-8?B?R3lGdGZrejdoajRvZ1hMc2FlMmZUeFZMYkwyZXhxaGJyM1g4Z1licVFMSENq?=
 =?utf-8?B?UDlaM0NCaC9FNDlUOWJKL01uR0o1dXVxTUt0VmRBSU1jQ01KVmRGRm9mWitI?=
 =?utf-8?B?ajdKWjhQMUkxSk5Nd0orYTNDd0lpeHF3L1pGSXM4OXY0R0ZFNVhzaTR2VnhP?=
 =?utf-8?B?L0c1VGFqOHF0bzhOUzN3cHdVek9PTVhvMzQ2djc1d0p1MDU4bTN5QWh0NEVi?=
 =?utf-8?B?ZkRLRTNaMis0dUwxbjF1WitpNVZmN2tXUG4yYkR4cytjVlpSQ2RMUlBsUVB0?=
 =?utf-8?B?bkx2VjNoQm9HWkZiS3dSSGkxdm56UThkUUlVWUlIaXFUMXhjeVJpY2hjalFm?=
 =?utf-8?B?Q21XVTlFODNBdklpS0FYSlo3djBLN2wxZ0JlSFo3WTlkWmFkRGZSK05JN3hF?=
 =?utf-8?B?ZmU2VWZScjg5WDFJSW43MHAzR2ZZVUdtd1UvaENuMjI1MURVNFJNeG1mdUJH?=
 =?utf-8?B?SjJxazhUMjYyZkZYMDAzY3NhaDB5RUsrY3BRQU80MGhHekVHWVVlV1VqNWl2?=
 =?utf-8?B?MUZjWElMS3BKcG1nM04yNXdIU1VyK1c3c0xPZVNhc0I3STNYeGNwQkNwak9C?=
 =?utf-8?B?bFJGTzQ4YXJXMDdWRk9HZjVtd2VXWkZIYm5pbjdKKzhTeFNkRnU0VHRSSUZr?=
 =?utf-8?B?Qm1SUXUvZkxDWWwyU3hZaklYcEVSWUE5eitWRzdyQXpiZ3pzdno1QW9wWVRP?=
 =?utf-8?B?cXAyRGo2Mk5YTjE4d3l3RlMxTlpIcy85aERMbjlZUi9henZsYithSUh6aWwr?=
 =?utf-8?B?WXJ1KysyUEJlRW5iY3AvbTFxclJQWC8zdlg5UkdPKzdDdHdTMTkrdWd5MzBu?=
 =?utf-8?B?MVlKaTdCcll4bnNSbHZ6Z2hnRW5lSVJaSzFIVGF3TklyenRLSmhFR3NkMVlw?=
 =?utf-8?Q?dE4wNfgOSv5++etOJh?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6221117b-ce11-4971-f1f1-08df5a86ee99
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:39:28.6442 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nV5/4XROYsDVcpuHRlICyPwaGqL+IqBWof7YClK/+Q4l62mVG803Y9eTCQljQ9Ga
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB189445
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

On 12/14/26 15:33, Mario Limonciello wrote:
> On 12/14/26 05:13, Christian König wrote:
>> On 12/13/26 20:42, Satya Devineni wrote:
>>> On APUs, KFD local memory is either the VRAM carve-out or GTT, whichever
>>> is larger. A compute buffer cannot use the other one.
>>
>> Yes it can, over allocation of a pool is perfectly supported by the kernel but intentionally blocked for KFD.
>>
>>> Large language
>>> model weights often do not fit in either pool alone. Example: Strix Halo
>>> (gfx1151) with a 64 GiB carve-out and 31 GiB of GTT. llama.cpp's HIP
>>> backend puts the weights of Qwen3.5-122B (Q4_K_XL) in one 71 GiB
>>> allocation. It fits in neither pool, so layers go to the CPU. The same
>>> model loads fully on the GPU with Vulkan, and with HIP on Windows,
>>> because those use both pools.
>>>
>>> This series exposes the smaller pool as a secondary local memory pool.
>>> User mode selects it explicitly:
>>
>> Absolutely clear NAK to such hacks.
>>
>> If you don't want the over allocation be blocked on KFD then disable that instead.
>>
>> Regards,
>> Christian.
> 
> I don't think it's just about overallocation of the pool.  Userspace needs to know how much is really available.

It does, we have well defined DRM render node interfaces for that.

So you can query things like the size and usage of the VRAM and GTT pools and on allocation time even specify VRAM|GTT as flags for the allocation and the kernel will do exactly what expected here.

The problem is that KFD came up with their own interfaces and memory allocation model which roughly matches the model used on Windows instead of that used on Linux.

But that memory management model on Windows is running into the exact those issues now and on Linux we are in the process to completely deprecate the KFD interfaces.

So yes the kernel driver can perfectly do all of that already, it's just that ROCm doesn't make use of it.

> If you have a 192GB system and configure carveout to 32GB then what will happen is that you get 160GB system memory.  This would mean that KFD advertises from the 160GB pool (we have a path that offers the bigger of GTT or carveout for APUs).
> 
> Userspace would think it needs to work from that pool, since KFD wouldn't spill over to the 32GB, so you'll be limited to what those models could load.
> 
> Satya and I did talk about this and it doesn't seem to be only a kernel change to offer the bigger pool.  ROCm userspace shouldn't be trying to make the bigger one shot allocation in the first place.  It should do smaller chunks like Vulkan does.

Yes that is also a problem. The issue is simply that ROCm doesn't know which resources might be exporter to other drivers and therefore need to be backed by a single allocation.

All of this is currently WIP and driven by Jenny kernel interface unification project.

Regards,
Christian.

> 
>>
>>>
>>> - The topology reports it as a separate memory bank with a new heap
>>>    type, HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY (8).
>>> - KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together with
>>>    KFD_IOC_ALLOC_MEM_FLAGS_VRAM, places a BO in it.
>>> - AMDKFD_IOC_AVAILABLE_MEMORY reports its free memory when
>>>    KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY is set in the former pad
>>>    field.
>>> - The KFD ioctl version becomes 1.26.
>>>
>>> Patches 1 and 2 prepare the accounting, with no functional change. A
>>> VRAM-flag BO is charged by the domain it is placed in, and that domain
>>> is recorded in the BO. Patch 3 adds the pool.
>>>
>>> Design choices:
>>>
>>> - The primary pool does not change. Old user mode sees the same bank
>>>    sizes, the same free memory and the same gpu_id as before. It ignores
>>>    the new bank.
>>> - There is no automatic fallback between pools. Allocations without the
>>>    new flag are placed as before.
>>> - One BO is still in one pool. User mode splits a large allocation into
>>>    several BOs and fills the primary pool first, then the secondary pool.
>>>
>>> User mode: libhsakmt.
>>> - Split large allocations: https://github.com/ROCm/rocm-systems/pull/18260
>>> - Use the secondary pool: https://github.com/ROCm/rocm-systems/pull/18301
>>>
>>> Tested on Strix Halo (gfx1151) with a 64 GiB carve-out (secondary pool
>>> = GTT) and with a 32 GiB carve-out (GTT is the primary pool, secondary
>>> pool = VRAM):
>>>
>>> - A standalone ioctl test covers topology, free memory, allocation in
>>>    each pool, invalid flag combinations and accounting after free.
>>> - kfdtest KFDMemoryTest.*: same results as without the series
>>>    (FlatScratchAccess fails on this system with or without it).
>>> - With the libhsakmt changes: single allocations up to 90 GiB (64 GiB
>>>    carve-out) and up to 74 GiB (32 GiB carve-out), with data checked.
>>>    HIP IPC of a BO in the secondary pool works. Several llama.cpp models
>>>    load at the same time, across both pools.
>>> - Stock ROCm 7.2.1 user mode on the patched kernel reports the same
>>>    memory as on an unpatched kernel.
>>>
>>> Mario Limonciello (2):
>>>    drm/amdkfd: charge VRAM allocations by the domain they are placed in
>>>    drm/amdkfd: factor out the BO create flags for VRAM allocations
>>>
>>> Satya Devineni (1):
>>>    drm/amdkfd: add a secondary local memory pool on APUs
>>>
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    |  32 ++-
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   5 +
>>>   .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 242 ++++++++++++++----
>>>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  24 +-
>>>   drivers/gpu/drm/amd/amdkfd/kfd_crat.c         |  19 ++
>>>   .../gpu/drm/amd/include/kgd_kfd_interface.h   |   1 +
>>>   include/uapi/linux/kfd_ioctl.h                |  12 +-
>>>   include/uapi/linux/kfd_sysfs.h                |   5 +
>>>   8 files changed, 281 insertions(+), 59 deletions(-)
>>>
>>>
>>> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
>>> -- 
>>> 2.43.0
>>>
>>
> 

