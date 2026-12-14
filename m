Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB94606A686
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 11:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DGGJN/jP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25AFB10F4A4;
	Mon, 14 Dec 2026 11:13:14 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013031.outbound.protection.outlook.com
 [40.93.201.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3215710F4A4
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 11:13:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Im7C5Kt5ff5U2fYoXjUwSwpeyl00apGRGCUXfjQ9MqLHG9s5t0qJhKlah2LrFeskJiRo/moWJZwbG+lhYseG0o2cWWamN5PTc3viVrqBh8rXq63JKml5g9xAOG8vcDwi5vr2MhTJ2DYe+GrFf0uHJvr0FJTmFWZy5DNEJHaimmWeafS/iZH5gDf7XHyJrdrxTknGQdCdVOmTekCkcMAq5+pPA6hsCSVabTvyXYmIJcWfC9MOtT1HMv3lnSzTPDxAO68BePa0r9AevFvzmfhQ2plEqZ22Yuf3wnl3Pemi3TVdFoqoDU8xCFxOUTZiRW3Os54sLj+SKzHwd3lwg3MLGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AQ4sLWhHgD0SWEEGI6GyTOx8o+S+SoJrtVLSJesXBUY=;
 b=iRYpgbHj7ZTHjpduUAU2n1Sg/SXFC4bpNz2Mub9rnGkVo/jzbrJ5kL+WmJAwzLQ1irJk1Kd8Ub5veulO2993N25KRTCUGRPR4jlqtnMfFBEdyuK/FYPuRAd0lCFPjuG4WF6TQP8ZtQSKlk0rNXAjQHpL3VwUB33EdvN8pCzWImk51xz4qvsqzI41YpOBQwApi7qJf4n02SPQkz89Z49XnFNc9ZLwvtvvexj/kWIqeZLOhjYptVmFh3qSiZaaffOUrMLMOJKqiA0diJdYPayhbBhhXp0WbCJD4TQfJK6X6wSoOwEWT3RDFBWoQjZV+n7L9oFKVvsxEphowXM2RehCaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AQ4sLWhHgD0SWEEGI6GyTOx8o+S+SoJrtVLSJesXBUY=;
 b=DGGJN/jPPfezbYFxy+oLkp5HLfqVSYQq/5CnvR9TOWvKSBYCYWBJGKrlluCnfDDbd8R51LoJlVqQeG58eE+XEik8iWMkBqH042sAOcqUeOlKwWaeZ/Tw27vkf1IbZGG1oW3ZAva3cZCuQUMmzZgQuzloKVtu06wpxvOO3WNEHxk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB8786.namprd12.prod.outlook.com (2603:10b6:8:149::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:13:04 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Mon, 14 Dec 2026
 11:13:03 +0000
Message-ID: <ccefe090-27cd-418a-bdcd-5c721472f8c3@amd.com>
Date: Mon, 14 Dec 2026 12:13:00 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/amdkfd: add a secondary local memory pool on APUs
To: Satya Devineni <meghasri.devineni@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261213194302.42173-1-meghasri.devineni@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0149.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:96::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB8786:EE_
X-MS-Office365-Filtering-Correlation-Id: 74f2775d-308d-40a0-db7e-08df59d338b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261022113327099003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: HS6uvfJlw8hGZO3hsOx4OFyCxM0aeum/lACymJeEtrorfevGpOExgrPRgIB/QV+Q6QIDHuQZQwEArv6iSNh/i8mtShkll1dV824hyFXs7XC3RqtXygSxL6lE73rspFolyn8O6IH86DuH2aUXwsLLKBWVROuBNoOkiuxweGU1RbuOmsjHZQfhboGxselUqTWwMa15nxPGJ9qudDKNoRDz6SLCGhMAmyVQbDVuIrEQmPsrn+lafOZ3OHS9ddXQ6kRJKqjirvws7rNPbUaYWoVV7crzEEqhj5bAnrROEORI1WJi8WVtcmHB1MxBltb2yE8G5Y5I3ZmFPuHShJvYQoWFDdDIstrmYHmQAdMAT6zD/2MgeHI+7cTs2USW3+Zkep/m8a/eGuYLT9J0UBj282s3yeLipXAHWtXoQz2ZJMt6NFZe7vNV1f+N2TKpJljXlG9pTyNGM6PYTTQgh/iELXwRfK5XBSR9It6bsUiSoZFQUFrgwHItuBMSyVQaWEDdgFmcoA70ElZeenk7uaDGydQm88JoxaC1WECqpOPptKUGllwqH7Y6teTgGB53LDsDAiHXCKr5QikoLeg07Mn5d72uGDf47+mgfImlK5DL5Y+K5j2VeWmFvOqY4JyFY5NCtiSGALInPLtnN+dPapSiF4m0IK7H6uoGOdSS2awLzrjgybc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261022113327099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d3lLZUptNUxRT2QxRW91QmRQcmw5ZTN2N3ZKaG1aZVkyNzRtSWJCaE1EZjVu?=
 =?utf-8?B?aGo4Rit2bGExVVYwbmlxbkFxUm9zM24rOEFoczROM1ZrRnJDY01jeUJ2VEJD?=
 =?utf-8?B?YktIRGtra3ZDMzVhaFRFYXBCNzZ1cWIzY3owUmg5YVc3S3ZMTVRwbENwWkVS?=
 =?utf-8?B?RXFHZDF3c2JVa3pzWEpyVnU1VWEyWFJwZGk3TDcyQnJCMDN5dHZqRklyNFUr?=
 =?utf-8?B?TkVTbUJxTnN3ZkloTmphNWYvVjJjbC9aSnFwamV4YkNMei9TcEpEdzFGY0Rn?=
 =?utf-8?B?R01TKzNDRW1XcnpDYjRIOU1USVlXaDI0eXJoRDA1SlU1eGZ3aE81ZSt5cVZl?=
 =?utf-8?B?S3pKVWN1eHp2T1FYSExQL2ZqRDZ1SnFEdkNJVVlmL1dyVG5rL1lCM0ZJRlZk?=
 =?utf-8?B?Qk5rQlNaamNhQVhNYnJOcEJRU0YvczRJQ1cwZ2s2ZCtoUkFKUk43aTFveXJx?=
 =?utf-8?B?WGkzYytjbmhwQnRudGVUdmIrYlN2YWlNVFdUWnE4TFE5SGNZVTlLajlCNUtE?=
 =?utf-8?B?b3BzZ3hHKzJOT3FFYnNDVTJMeit6eUdaNk9iaitqb25GOUNwdmpURTFjcXhs?=
 =?utf-8?B?MVEwSmRBbFgzdnFtcjBDVkM3RThNa00wQnoxQjdRSTJTdURHaXlQcGJ0V01Y?=
 =?utf-8?B?NHVsVWI4MnBCc2xOMmVHSzN6bHpkVE1aTnoxV3cvMi9hWllkNHh6SG9VdHBU?=
 =?utf-8?B?WXdSMCtWYVdjbklzem5TTU0wU1FyNGRhN1VHdmtERC83R2pWUklBeWNuUXdW?=
 =?utf-8?B?L0FadTAzcG9qbHdBK1ZaRG5LL0hMSjBYWTRjTHBZcWM0eEU4MDdRVnNDWlFW?=
 =?utf-8?B?ajY5SENjdG5rK2xkaGtFL3ZEd1dIT1lDa1M2NUhjQWdZVzVNWTNDQk1VTi90?=
 =?utf-8?B?L201WUljaXZtNjBnNEx0aHVQMXFuaW04eGVpWkhsM082VFF1M0R6dTRzSlMz?=
 =?utf-8?B?eW4wL0Npdnc1WG1kVkZBdkY0dGxKb3RHZTc3RDhVS01ibndMbit2MFpYYlB6?=
 =?utf-8?B?YWhFVHFIU0JvWmVoWUNnUFhDcXdiZ2RiWHYrTHNWL09BRTNzSEtqN3Iwa3Nj?=
 =?utf-8?B?MmV1Tk14TnNKWkZRZlY5YVN2Wm4wVmdTNDhwVUE4dnQ1ZjBqTjVCUnhoZ0hr?=
 =?utf-8?B?dVFyYkVvMzRhNTdoeG5pbno4OHVtdXUvZHV3Uit1LzVFNWdmVEJKTVg3Mm9a?=
 =?utf-8?B?cHVZZ1hmYWIzWkVwUExaU0orLzNOMHpuSDhXQWhidGs3eDNzSDRvQ3ZnZUxR?=
 =?utf-8?B?aTY3TzZyV214ZjFJdmRWWnNEK3JhSEZqRTYrZk04aFVIdUlZVHdtZ2JDbEs4?=
 =?utf-8?B?UzI4U2gwOEZHM3BkZjJGQmFycVlmVm5uV2lCVlBrcDQyeVJNM3Rwa2pJcjVG?=
 =?utf-8?B?WlZlVmlTUHhkelNyMUpDbWJoV0pEU0pYdldhb2NuaVlJam00S2xIeTJqK044?=
 =?utf-8?B?RTlpRUxrRHFudFNKZ2tqZ2JDdCtqQ3ExVkx4Q1RLVEcvTFZ5UW1UNnRTVk90?=
 =?utf-8?B?RE5HRkx0NFdEVGZBNGFGdnlhcndkN3p5ZzlmMGtscnlpcmM3VVVpSlU4NUlx?=
 =?utf-8?B?L3UzaFpQdDdpZUNiSE9XQW9rUlVpd2VrZGsvN29DQ2wvZFRjdmpqQW1USFQ1?=
 =?utf-8?B?dnE2Si9tMFR2bjBqVFNxc3ZndVNMRWlRTHVuajhYSHFnNkdnVVgwRTBlc0Rl?=
 =?utf-8?B?YjBIak93SlM2REJtamNFOXZOM29RWE10YllTNGxXRGhub2ttYUtWaU9CLzNH?=
 =?utf-8?B?aG0zaVRDV3hEMGtCZ3pmMmIyMGpjblBuaUErYjQ2b3RWeEFFN0RrMFJHUU5z?=
 =?utf-8?B?TmZpOWRwL1FYTnRycXRDWmtqK0hqZHZkTVhYWGJ4cytVc2hxYkVtTXdkTHcr?=
 =?utf-8?B?cDFFM2dxWHh0K1UzY2FBRTFXbmxiNDgvYU1NTDN6T1U0MzhxWHNJT3N2WEZr?=
 =?utf-8?B?dHMwQkRVb0N6dVBibnpycWsrRTBDQnNDVVNzelJZTVFkb3NBS2NuSTQwRGxS?=
 =?utf-8?B?MjZhV1VBcWJzdWJSR21EbDJFSUQwVW0zRDdTU0R6dGtwTDZzU0lCQStuTHN4?=
 =?utf-8?B?Q3JJMzZERmRGdFRqWmp4MlI5cnh4K1lrenJvc3pUc2MwU3hTUHE2K2JRdmdQ?=
 =?utf-8?B?RHY4Y2MxRDJLc21USW1KRjBDK1lhUGtjRXllK0szOWxZRFh6WHFCNk1MV3BD?=
 =?utf-8?B?TElFL3d5bDU2ak5QOUpjbFkrbXYySE8zd2J1WDhhZ2JyeUNiR3p4RWFvU3po?=
 =?utf-8?B?NnJkOU9IbnJUOXJBbGEyc253Mk5GdlAxRmR6cUlBcisvVytPVW5acXpoWmph?=
 =?utf-8?Q?Jwd+lKTNxZUt9zc8Az?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74f2775d-308d-40a0-db7e-08df59d338b0
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:13:03.6500 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vfAQDhCCOhaQQQT6QsNhd1luDaIlSDfzaZN5ETgdlwYm8ePJE2gsPGEuMQIIKWMF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8786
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

On 12/13/26 20:42, Satya Devineni wrote:
> On APUs, KFD local memory is either the VRAM carve-out or GTT, whichever
> is larger. A compute buffer cannot use the other one.

Yes it can, over allocation of a pool is perfectly supported by the kernel but intentionally blocked for KFD.

> Large language
> model weights often do not fit in either pool alone. Example: Strix Halo
> (gfx1151) with a 64 GiB carve-out and 31 GiB of GTT. llama.cpp's HIP
> backend puts the weights of Qwen3.5-122B (Q4_K_XL) in one 71 GiB
> allocation. It fits in neither pool, so layers go to the CPU. The same
> model loads fully on the GPU with Vulkan, and with HIP on Windows,
> because those use both pools.
> 
> This series exposes the smaller pool as a secondary local memory pool.
> User mode selects it explicitly:

Absolutely clear NAK to such hacks.

If you don't want the over allocation be blocked on KFD then disable that instead.

Regards,
Christian.

> 
> - The topology reports it as a separate memory bank with a new heap
>   type, HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY (8).
> - KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together with
>   KFD_IOC_ALLOC_MEM_FLAGS_VRAM, places a BO in it.
> - AMDKFD_IOC_AVAILABLE_MEMORY reports its free memory when
>   KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY is set in the former pad
>   field.
> - The KFD ioctl version becomes 1.26.
> 
> Patches 1 and 2 prepare the accounting, with no functional change. A
> VRAM-flag BO is charged by the domain it is placed in, and that domain
> is recorded in the BO. Patch 3 adds the pool.
> 
> Design choices:
> 
> - The primary pool does not change. Old user mode sees the same bank
>   sizes, the same free memory and the same gpu_id as before. It ignores
>   the new bank.
> - There is no automatic fallback between pools. Allocations without the
>   new flag are placed as before.
> - One BO is still in one pool. User mode splits a large allocation into
>   several BOs and fills the primary pool first, then the secondary pool.
> 
> User mode: libhsakmt.
> - Split large allocations: https://github.com/ROCm/rocm-systems/pull/18260
> - Use the secondary pool: https://github.com/ROCm/rocm-systems/pull/18301
> 
> Tested on Strix Halo (gfx1151) with a 64 GiB carve-out (secondary pool
> = GTT) and with a 32 GiB carve-out (GTT is the primary pool, secondary
> pool = VRAM):
> 
> - A standalone ioctl test covers topology, free memory, allocation in
>   each pool, invalid flag combinations and accounting after free.
> - kfdtest KFDMemoryTest.*: same results as without the series
>   (FlatScratchAccess fails on this system with or without it).
> - With the libhsakmt changes: single allocations up to 90 GiB (64 GiB
>   carve-out) and up to 74 GiB (32 GiB carve-out), with data checked.
>   HIP IPC of a BO in the secondary pool works. Several llama.cpp models
>   load at the same time, across both pools.
> - Stock ROCm 7.2.1 user mode on the patched kernel reports the same
>   memory as on an unpatched kernel.
> 
> Mario Limonciello (2):
>   drm/amdkfd: charge VRAM allocations by the domain they are placed in
>   drm/amdkfd: factor out the BO create flags for VRAM allocations
> 
> Satya Devineni (1):
>   drm/amdkfd: add a secondary local memory pool on APUs
> 
>  drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    |  32 ++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   5 +
>  .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 242 ++++++++++++++----
>  drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  24 +-
>  drivers/gpu/drm/amd/amdkfd/kfd_crat.c         |  19 ++
>  .../gpu/drm/amd/include/kgd_kfd_interface.h   |   1 +
>  include/uapi/linux/kfd_ioctl.h                |  12 +-
>  include/uapi/linux/kfd_sysfs.h                |   5 +
>  8 files changed, 281 insertions(+), 59 deletions(-)
> 
> 
> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
> --
> 2.43.0
> 

