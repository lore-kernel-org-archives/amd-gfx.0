Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B667D606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 05:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oOzQwgzl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F75110E416;
	Thu, 17 Dec 2026 05:06:56 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011013.outbound.protection.outlook.com
 [40.93.194.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9C7410E416
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 05:06:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mTboynmYG+tAoQ1/KUVrZV6MnE2Jsyfn9mtAN9c734PiIknL0pC39ATU4XXQZNn4YquQT77KtYD8Ur/z+mPNhytzXJ3bur0rnix3Nmwjpc/6aQuuB5GcNQ71ae8I+leoDBqROfqqAq2P72kU/qskOAIvsyVqPJyZwOgLSilsi3PNTigd/fhA+IN22We0e8inuNT43nstnejkTdMFRPjdfXK93/8eetRnN4sSCuYWdwTbvXf9Ds7vj/wgEFY1QWbc1H7n+77KPV5RjSJTMrYp66uI5vHJzMFtNn0yhm9a+ur3xHa4OiGJha42krkPTTEwEKIWijeXa7zTaIKXvVZO1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aqqucxDNkZvBglXtnIHNdw5ADju9UB5Uci/0xsGRhG8=;
 b=b779/WQh2OBUMMuGbUi1MMYIuJcToJOAY8QuvN58mY3xuoYFobxn4QxcCFQNi9bKPDMmILKtL0Q8qpCqgTdN72cjzU8EBL0PCWrR5Z7/VETqQz0A5TSo7NhVfE3vfiXPesPP6ntHUk8MPS+KAe+BpkhZWbCThLbYmSU/dO+oDZQCNFDlZr/YAXS5VPqhq94G6jvEfC03mUm1+2BTSY6lP4jEEvv2ewrM567aujD2qnyHxASNfTSvaj6taK5HPQotHZMLpsrpcyf7mzFxYZ0EdU1DJaX6yCHUyyXFdQ2XRG0IpzD85DkU4SxIK3aro0BL/DqhfhXdNcJsmlJvYRgMHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aqqucxDNkZvBglXtnIHNdw5ADju9UB5Uci/0xsGRhG8=;
 b=oOzQwgzlmZ8h07eaCcg9gNnGiQ6JbhugCR+QWdmW1EP/T3k77GsSjYRYxvspnFvwUWP8QPsh3ZarJNzSz2DmU/dzDO4riyaam9R3x15HknQH2D2YiWavZr/qLOBVJTqgd/5NHIMDGkGeX5Pm1NzbpdIoR2NVuxAEhH4iGx2yZ4s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by PH7PR12MB6540.namprd12.prod.outlook.com (2603:10b6:510:213::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 05:06:46 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 05:06:45 +0000
Message-ID: <8d623958-5940-4c75-aafd-f8084978c0a3@amd.com>
Date: Thu, 17 Dec 2026 10:36:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: Dusica Milinkovic <Dusica.Milinkovic@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Jesse Zhang <Jesse.Zhang@amd.com>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org
References: <20261215213404.26293-1-Dusica.Milinkovic@amd.com>
 <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0066.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::8) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|PH7PR12MB6540:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fe4ea57-aa53-4613-d6ba-08df5bfb8bea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261028144727099003|261021121427099003|10067099003|261021123027099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|261009221727099003|261009220027099003|261009223027099003|261009221227099003|6133799003|4143699003|56012099006|11063799006|261009223327099003;
X-Microsoft-Antispam-Message-Info: Bq//TllZoAwLkcxZSQ6/C8No+Cr1GV3YNJWKJos0Zisdmh+6qYL/SVaZEpgq3Jd2QHQIayZGPYxm40/ioYJeIstThsjStDgUS1o9MEvm2761Zau2xVRFrsNrE39UJg3eJQOTpXwjs7u9AlWRuOlSbLPNWxgmA88CAegF+ZzwU5p5HX646zjWBDbbzsUj5nuA4Ss80PMI57qdHkvY3aejtU+ZSQznFrlJqWEVFLu04K7Za77cVDX8IZRs8Sp++zb6OVd/BYKyjkHCJ6tSRuj4I9fIt6hmrULWUV/ZBABkTRDImakfo/MRGd4vnuXdXtKBsLzjGemegDcIjbegvqNk+vgZfM0FHMn3OminNhDID+zxI0G1Fsvag3+N+F/Nxk6oHBmGnB0bUxkyTtN/h4NHdA3teNrQiZ8rAHfy5f0pA2d4UHSICf5KOAnT+fanZx5A/bmSkf8R3NurPcAT5b29CJBMVEB0xlKaF43V4FXVJplFnhG9UC6L80wyHbNaK/3H1ZCfQP0gNpfC5GDVAFG7rXy0i0D6To4TCk60UFHb83gxPcmO/FQvf3TR6ULZIymGngy1Vlk5rU6fTdy2EEcFB953J0Rb1FLy6issrURwkmJzc+O0ay5WDZkkFcG99pb8Yi7H22qgv6rnizMbyMPkJ9SGpyXKMKbjVgnhbAzeU4Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(10067099003)(261021123027099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009221227099003)(6133799003)(4143699003)(56012099006)(11063799006)(261009223327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OVBRMmFhY0YxR3l6Q0d0YUl0N1U0VE1kMGNrU2VlTjdqendkVlRxQ3RPZFkr?=
 =?utf-8?B?OG1kNjRwenVnNGhwdDY1RndxR0dtbXU2Qkl6TS9KcmRmY1N5WUs3Q0JaQ1g1?=
 =?utf-8?B?bDNocTlNTkpyTk1nMC9EZDNVM0VrRVhsYUlUNWo0eHhJZlF5YjJ1MWp6VThU?=
 =?utf-8?B?WGNwRkJ4MFZXL1BzaDloQkxrZlRuRmRBUHR4VVIzdXBkeW5nbXYrMlg5TDJ6?=
 =?utf-8?B?RC9yWXpSWnczcnNHbkUrUzd0S29ROHFJK3g5eHVBTVE5aVB1bVdMcWYrc3JH?=
 =?utf-8?B?NXZwZTdSeWJZY29TY3R2SDM5b1BaUTUvck8vckFOeHhCdWthcTB1a2lDVDJr?=
 =?utf-8?B?SVozYlk1NFRuOFVQZlFaYWFjUmZkSlVKRGdDOGVCMlVpcGpQaG5Zb1Z2UC9k?=
 =?utf-8?B?UnFVZksyTGMvZXVhUHVGMTZHOVJFSkNhSFJoNFhTQ3UxUXFpVGtLZzIxM2Zy?=
 =?utf-8?B?eTg3RDNFOWN5OHprcE00c1liTGZpS1N6cm94Y1ZBZjJmMDVoQ3EwZ0J3S0Jo?=
 =?utf-8?B?MzlGWkJlZjBwTjZpMy9TcXp4dFliWXEyUytIbFgzeWptUVFJM0dmSXpQWTl6?=
 =?utf-8?B?V213c2d3NU1acFptN2RGdDlUVXlIWlVZbEc1UWtuQ1BZUyt0REc0Q1VWZjRq?=
 =?utf-8?B?VnNtRVpjend4elRya3FCYjgxZTdWbWJLQlM0dXZKTUN5Zmw5UVg4ZDFIM01B?=
 =?utf-8?B?dHU2eVEwVGI5RFdpWWhZQXUxZXRnYzZoU2NlYk9hUXAxeG5pbDF1M0pETnNa?=
 =?utf-8?B?Y1pZOHkxNWdGRjlPbEdDTmhVUWo1d3EzY0EybFBjMG8yamtpOGRLUVFNS2FJ?=
 =?utf-8?B?OG5Jcm4vUWRmWkFvemR1NTVGYmtwakNEU3RSL2ZmRGFFQUUvdmRlNEFsQWtv?=
 =?utf-8?B?VFBTKzk3ZXU2cnNsbmJ0L1JWZ1BCam13dlNVOGNLU2JPWHJTS3BPVzhWd0d4?=
 =?utf-8?B?NkZvZ3F1K05McVB1T2N3cXp3ZEl0eHQzcjlETmU5QXM5SXFRU0pic3FpZ0VF?=
 =?utf-8?B?Wi9IcXMxQTlCNFZPRnJ4RjBBWTBkNlZGcktrTzhWRUFieTM1Y0hUMkpuWU91?=
 =?utf-8?B?WHkrSm40clE5SG44WGV3b3pUOWVZelJzWENjRUkwS0VDVGtkTGxnVTJmSklX?=
 =?utf-8?B?Yk9ONXNLVi9DSlo2V1l0a0JPUGczcjhRT3RWMjBWMjY4VGFLeDdCMUNjU0tm?=
 =?utf-8?B?blY2Uk1XM0hPZGoyZzU1SFh6WkpPM0ZySWF3NnlmMnpDc2RnZTRxd3grVFl0?=
 =?utf-8?B?cDJjRVpWZ1ZyaXF2Z1k2S3YxTE11ekNMOVhhOXVnU04wN3RnanB2eGFnakFK?=
 =?utf-8?B?cnFvN1hGa0VXZkRxS3cxd0k2dUFYYnMzNFJ0UDRaRW1tdURzcUFqU1k4RDFz?=
 =?utf-8?B?amM1Q0dEZ0c4NDd1aTNWR290bXJQdk1rWmdkSE9ZSVNIbjAwZStzRTNpM25Z?=
 =?utf-8?B?VGdScWxFcWhQYUtqc1AyczR0eFFON3dmTjlnQVg1UlVocGxYclJ2ZFUvWEVk?=
 =?utf-8?B?Uzk2MUgwTy9sbzE0NVc2dXp1UnBTaGxJRHJueFBqMGVVbWprQ0JlMCtqMFFS?=
 =?utf-8?B?YlpvWFZicVg0Y1BKUjYvcVI0dTljQlpYY1BJU1h2cm4yd0JTbThycGFaQ3lK?=
 =?utf-8?B?UE1pd0VhZXFrdkdFbUV0QzcvUzVKd2VLY0tnQlJoL1RrdVVtbGptUFRZYXlz?=
 =?utf-8?B?NjViaEFwMU5ocHpuNFQ4MUV2a3F2R0ZRRjBHbER5YTZCTDlkWmNUSXU2QTdM?=
 =?utf-8?B?UkZMU0gwZUlkOFEvM1Mzalg4TlllVHpSdUtlQUNqMnNTRFRMRVVDR1FFL0Mv?=
 =?utf-8?B?VkRMM2hrZ21HVG5lQW8zRVhTY1BjVFFYSFNxM1E5cjB4a3RlRWpkaW9WY0ZR?=
 =?utf-8?B?MVN0bksxR01zSi9FaFhTM1RtSkt4UXhOK2d0RXVXcGFHSmpKRnZUVFJVQ1Nt?=
 =?utf-8?B?dm10TmhsaUU2ZEJsalVqTmgza3hXUkJZaVZndmU1SjFEZWtIYjI4WUpra0pF?=
 =?utf-8?B?TEtnSDZpYXFvR1lnV1NWQ01YQXgrV1RxQjIza3FsK2Z0SUJJOGFnRWlIMUtG?=
 =?utf-8?B?WnlzZDljK0EySmhwYXdLN3hyUGIwakZNeU5qaDhUaUdIcDdPcW5aMDVCSDBt?=
 =?utf-8?B?OXFoaHBha3JXQThvTFBWeTk5MjRKRXl1WlFXS1FvNmtpRjJONGFrd3R1NStz?=
 =?utf-8?B?SFppQTI2ZlVPaFo5RXk3ODRScWVlMmNuOEpSbVByb3hXTTBtTU1BWGg5ejRJ?=
 =?utf-8?B?OTJZbFlrYzhkM1RSbkRMU1lHY2dGZHdzN2dQWEpuQ2k4b3oycVRUQll6RXk5?=
 =?utf-8?Q?Xm/iSkyKY1QgbOyY8Q?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fe4ea57-aa53-4613-d6ba-08df5bfb8bea
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 05:06:45.4832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bJ1f38zEzdHy0Dgva79V+0YrQjnPsBZdO5Z4i/UVz7F5343ldbzW1/nvs6MOdVgd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6540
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16-Dec-26 10:26 PM, Dusica Milinkovic wrote:
> [why]
> amdgpu_device_pre_asic_reset() force completes all HW fences while the
> engines which were not hung are still running. Their memory can then be
> freed while still in use, and they can write an older seq over the force
> completed one, so the IB test after the reset times out. Seen on SR-IOV
> when a compute ring hangs while gfx is busy.
> 
> [how]
> Force complete the fences in amdgpu_device_force_complete_fences() once
> the engines are stopped: after the reset handler's perform_reset, after
> the bare metal ASIC reset, after the SR-IOV FLR, and on a failed reset to
> release the waiters. Mode2 doesn't reset VCN/JPEG, those are completed
> as before. The rings are selected by fence_drv.initialized, which also
> covers KIQ and MES.
> 
> The UVD fence is in VRAM, which isn't accessible after a full reset
> until the ASIC is posted again. Signal those fences in software only
> with amdgpu_fence_driver_force_completion_sw(), and keep the fallback
> timer from reading the fence memory during a reset.
> 
> amdgpu_dpm_compute_clocks() stops waiting for the ring fences and leaves
> the clocks alone once a reset starts, so it can't block the reset.
> 
> v2: force complete after the ASIC reset, not after the suspend
> v3: handle the UVD fence in VRAM and the amdgpu_dpm_compute_clocks() wait
> v4: signal the UVD fences in software, stop the DPM wait on a reset
> v5: fix the DPM wait, UVD fallback timer and fence processing races
> 
> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> ---
> Testing:
> - Bare metal (v5): mode2 reset through amdgpu_gpu_recover while a gfx
>    workload runs. Without the patch the IB test after the reset fails.
> - SR-IOV (v2, same path in v5): compute hang while a gfx workload runs.
>    Without the patch the IB test after the FLR fails.
> - UVD and legacy DPM are not tested. Timur, could you give it a try on
>    an older generation?
> 
> Sashiko points from v4 fixed in v5:
> - DPM wait livelock: wait for one fixed fence instead of the latest one.
> - DPM clock update during a reset: skipped when a reset started meanwhile.
> - UVD fallback timer during the reset: it doesn't read the fence memory.
> - Fallback timer re-arm and concurrent fence processing in the software
>    completion: delete the timer again, take the fence out with xchg().
> 
> Sashiko points not changed in the code:
> - XGMI: if a hive node fails the reset, the other nodes may still be
>    resetting when their fences are signaled. Before this patch they were
>    signaled even earlier, and flushing all reset works can hang with BACO.
> - UVD on SR-IOV: the fence memory is still written after the FLR, VRAM
>    of a VF should be accessible then (not verified, Vega10 only).
> - Mode2 and VCN/JPEG: the mode2 handlers only reset GFX, SDMA and MES,
>    VCN/JPEG keep running and their fences are force completed as before
>    this patch. A hung VCN/JPEG ring normally goes through the per queue
>    reset. Intentionally not changed here.
> - UVD saved_bo: a reset during suspend restores the old fence value, as
>    it did before this patch.
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 115 ++++++++++--------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  | 128 +++++++++++++++------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |   3 +
>   drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |  24 +++-
>   6 files changed, 199 insertions(+), 85 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index 455505cf7762..90cfe3e82f84 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -1044,6 +1044,10 @@ void amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
>   int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>   				 struct amdgpu_reset_context *reset_context);
>   
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +					 struct amdgpu_reset_context *reset_context,
> +					 bool vram_accessible);
> +
>   int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>   			 struct amdgpu_reset_context *reset_context);
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index 20245502ccfa..a6c40249dd59 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -4971,6 +4971,50 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
>   	return 0;
>   }
>   
> +/**
> + * amdgpu_device_force_complete_fences - force complete all HW fences for a reset
> + *
> + * @adev: amdgpu_device pointer
> + * @reset_context: amdgpu reset context pointer
> + * @vram_accessible: whether the fence memory in VRAM (UVD) can be accessed
> + *
> + * Called once the engines are stopped, otherwise their memory can be freed
> + * while in use and they can overwrite the force completed seq. A failed
> + * reset still calls it to release the waiters.
> + *
> + * The rings are selected by fence driver, since stopping the engines clears
> + * sched.ready of some of them (KIQ, MES, VPE).
> + *
> + * When VRAM may not be accessible (full or failed reset), the fences in VRAM
> + * (UVD) are only signaled in software.
> + */
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +					 struct amdgpu_reset_context *reset_context,
> +					 bool vram_accessible)
> +{
> +	struct dma_fence *fence = NULL;
> +	int i;
> +
> +	if (reset_context->reset_req_dev == adev && reset_context->job)
> +		fence = &reset_context->job->hw_fence->base;
> +
> +	amdgpu_fence_driver_isr_toggle(adev, true);
> +
> +	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
> +		struct amdgpu_ring *ring = adev->rings[i];
> +
> +		if (!ring || !ring->fence_drv.initialized)
> +			continue;
> +
> +		if (!vram_accessible && ring->funcs->type == AMDGPU_RING_TYPE_UVD)
> +			amdgpu_fence_driver_force_completion_sw(ring, fence);
> +		else
> +			amdgpu_fence_driver_force_completion(ring, fence);
> +	}
> +
> +	amdgpu_fence_driver_isr_toggle(adev, false);
> +}
> +
>   /**
>    * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
>    *
> @@ -4998,6 +5042,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
>   	if (r)
>   		return r;
>   
> +	/* the VF engines only stop with the FLR done by the host */
> +	amdgpu_device_force_complete_fences(adev, reset_context, true);
> +
>   	amdgpu_ras_clear_err_state(adev);
>   	amdgpu_irq_gpu_reset_resume_helper(adev);
>   
> @@ -5254,62 +5301,14 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
>   int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>   				 struct amdgpu_reset_context *reset_context)
>   {
> -	struct amdgpu_job *job = NULL;
> -	struct dma_fence *fence = NULL;
>   	struct amdgpu_device *tmp_adev = reset_context->reset_req_dev;
>   	bool need_full_reset =
>   		test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
>   	int i, r;
>   
> -	if (reset_context->reset_req_dev == adev)
> -		job = reset_context->job;
> -
>   	if (amdgpu_sriov_vf(adev))
>   		amdgpu_virt_pre_reset(adev);
>   
> -	amdgpu_fence_driver_isr_toggle(adev, true);
> -
> -	if (job)
> -		fence = &job->hw_fence->base;
> -
> -	/* block all schedulers and reset given job's ring */
> -	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
> -		struct amdgpu_ring *ring = adev->rings[i];
> -
> -		if (!amdgpu_ring_sched_ready(ring))
> -			continue;
> -
> -		/* after all hw jobs are reset, hw fence is meaningless, so force_completion */
> -		amdgpu_fence_driver_force_completion(ring, fence);
> -	}
> -
> -	/*
> -	 * MES scheduler rings have no drm scheduler, so they are missed by the
> -	 * loop above. Realign their polling fence too (one per XCC), otherwise the
> -	 * first post-reset submission polls forever on a stale seq. sched.ready is
> -	 * only set while the driver owns the ring.
> -	 */
> -	for (i = 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
> -		struct amdgpu_ring *mes_ring = &adev->mes.ring[i];
> -
> -		if (mes_ring->fence_drv.initialized && mes_ring->sched.ready)
> -			amdgpu_fence_driver_force_completion(mes_ring, fence);
> -	}
> -
> -	/*
> -	 * KIQ rings are polling-fence/no_scheduler like MES, so realign their
> -	 * fence too (one ring per XCC), otherwise the first post-reset KIQ
> -	 * submission polls forever on a stale seq.
> -	 */
> -	for (i = 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
> -		struct amdgpu_ring *kiq_ring = &adev->gfx.kiq[i].ring;
> -
> -		if (kiq_ring->fence_drv.initialized && kiq_ring->sched.ready)
> -			amdgpu_fence_driver_force_completion(kiq_ring, fence);
> -	}
> -
> -	amdgpu_fence_driver_isr_toggle(adev, false);
> -
>   	r = amdgpu_reset_prepare_hwcontext(adev, reset_context);
>   	/* If reset handler not implemented, continue; otherwise return */
>   	if (r == -EOPNOTSUPP)
> @@ -5547,6 +5546,10 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>   		}
>   	}
>   
> +	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
> +		amdgpu_device_force_complete_fences(tmp_adev, reset_context,
> +						    !need_full_reset);
> +
>   	if (!r && amdgpu_ras_intr_triggered()) {
>   		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
>   			amdgpu_ras_reset_error_count(tmp_adev,
> @@ -5820,8 +5823,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>   	if (amdgpu_sriov_vf(adev)) {
>   
>   		/* Bail out of reset early */
> -		if (amdgpu_ras_is_rma(adev))
> +		if (amdgpu_ras_is_rma(adev)) {
> +			amdgpu_device_force_complete_fences(adev, reset_context, false);

This looks like unnecessarily complicating things. In the current sequence -

1) scheduler is stopped, no more work is scheduled to the hardware.
2) Outstanding fences are force completed. Signals the waiting ones and 
software part is done. This completes the software side of it.
3) Hardware is suspended.
4) Reset happens

All we need is -
5) Resync the fence values after a reset if at all hardware wrote to it 
between step 2 and 3.

For fences in VRAM, there is no need to resync if vram got reset.

The ideal expectation that hardware can be suspended completely may not 
work in a reset scenario because MES/MEC firmware itself could be hung 
to pre-empt/remove queues, but the hardware could be still be executing 
and changing fences.

In a reset case, the assumption that hardware has stopped completely can 
be assumed safely only after a successful reset and not at any point 
before that.

I don't see any gain in deferring fence completion to a later stage and 
complicating things.

Thanks,
Lijo

>   			return -ENODEV;
> +		}
>   
>   		if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
>   			dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
> @@ -5834,12 +5839,22 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>   			amdgpu_virt_release_full_gpu(adev, true);
>   			goto retry;
>   		}
> -		if (r)
> +		if (r) {
> +			/* the FLR may have never happened, still release the waiters */
> +			amdgpu_device_force_complete_fences(adev, reset_context, false);
>   			adev->asic_reset_res = r;
> +		}
>   	} else {
>   		r = amdgpu_do_asic_reset(device_list, reset_context);
>   		if (r && r == -EAGAIN)
>   			goto retry;
> +		if (r) {
> +			/* the ASIC may have never been reset, still release the waiters */
> +			list_for_each_entry(tmp_adev, device_list, reset_list)
> +				amdgpu_device_force_complete_fences(tmp_adev,
> +								    reset_context,
> +								    false);
> +		}
>   	}
>   
>   	list_for_each_entry(tmp_adev, device_list, reset_list) {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> index 83bd18f3bfac..8350882ef9af 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> @@ -193,18 +193,11 @@ static void amdgpu_fence_schedule_fallback(struct amdgpu_ring *ring)
>   		  jiffies + AMDGPU_FENCE_JIFFIES_TIMEOUT);
>   }
>   
> -/**
> - * amdgpu_fence_process - check for fence activity
> - *
> - * @ring: pointer to struct amdgpu_ring
> - *
> - * Checks the current fence value and calculates the last
> - * signalled fence value. Wakes the fence queue if the
> - * sequence number has increased.
> - *
> - * Returns true if fence was processed
> +/*
> + * Signal the fences up to the value in the fence memory, or up to the last
> + * emitted fence when the fence memory can't be accessed.
>    */
> -bool amdgpu_fence_process(struct amdgpu_ring *ring)
> +static bool amdgpu_fence_process_seq(struct amdgpu_ring *ring, bool read_mem)
>   {
>   	struct amdgpu_fence_driver *drv = &ring->fence_drv;
>   	struct amdgpu_device *adev = ring->adev;
> @@ -212,7 +205,7 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
>   
>   	do {
>   		last_seq = atomic_read(&ring->fence_drv.last_seq);
> -		seq = amdgpu_fence_read(ring);
> +		seq = read_mem ? amdgpu_fence_read(ring) : drv->sync_seq;
>   
>   	} while (atomic_cmpxchg(&drv->last_seq, last_seq, seq) != last_seq);
>   
> @@ -233,9 +226,12 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
>   		last_seq &= drv->num_fences_mask;
>   		ptr = &drv->fences[last_seq];
>   
> -		/* There is always exactly one thread signaling this fence slot */
> -		fence = rcu_dereference_protected(*ptr, 1);
> -		RCU_INIT_POINTER(*ptr, NULL);
> +		/*
> +		 * amdgpu_fence_driver_force_completion_sw() doesn't update the
> +		 * fence memory, so a concurrent caller reading it can move
> +		 * last_seq back and walk the same slots.
> +		 */
> +		fence = xchg(ptr, NULL);
>   
>   		if (!fence)
>   			continue;
> @@ -248,6 +244,22 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
>   	return true;
>   }
>   
> +/**
> + * amdgpu_fence_process - check for fence activity
> + *
> + * @ring: pointer to struct amdgpu_ring
> + *
> + * Checks the current fence value and calculates the last
> + * signalled fence value. Wakes the fence queue if the
> + * sequence number has increased.
> + *
> + * Returns true if fence was processed
> + */
> +bool amdgpu_fence_process(struct amdgpu_ring *ring)
> +{
> +	return amdgpu_fence_process_seq(ring, true);
> +}
> +
>   /**
>    * amdgpu_fence_fallback - fallback for hardware interrupts
>    *
> @@ -260,6 +272,11 @@ static void amdgpu_fence_fallback(struct timer_list *t)
>   	struct amdgpu_ring *ring = timer_container_of(ring, t,
>   						      fence_drv.fallback_timer);
>   
> +	/* the UVD fence is in VRAM, which may not be accessible during a reset */
> +	if (ring->funcs->type == AMDGPU_RING_TYPE_UVD &&
> +	    amdgpu_in_reset(ring->adev))
> +		return;
> +
>   	if (amdgpu_fence_process(ring))
>   		dev_warn(ring->adev->dev,
>   			 "Fence fallback timer expired on ring %s\n",
> @@ -275,26 +292,42 @@ static void amdgpu_fence_fallback(struct timer_list *t)
>    * Returns 0 if the fences have passed, error for all other cases.
>    */
>   int amdgpu_fence_wait_empty(struct amdgpu_ring *ring)
> +{
> +	struct dma_fence *fence = amdgpu_fence_get_last(ring);
> +	int r;
> +
> +	if (!fence)
> +		return 0;
> +
> +	r = dma_fence_wait(fence, false);
> +	dma_fence_put(fence);
> +	return r;
> +}
> +
> +/**
> + * amdgpu_fence_get_last - get the last emitted fence of a ring
> + *
> + * @ring: ring index the fence is associated with
> + *
> + * Returns a reference to the last emitted fence, or NULL if there is none
> + * left to wait for.
> + */
> +struct dma_fence *amdgpu_fence_get_last(struct amdgpu_ring *ring)
>   {
>   	uint64_t seq = READ_ONCE(ring->fence_drv.sync_seq);
>   	struct dma_fence *fence, **ptr;
> -	int r;
>   
>   	if (!seq)
> -		return 0;
> +		return NULL;
>   
>   	ptr = &ring->fence_drv.fences[seq & ring->fence_drv.num_fences_mask];
>   	rcu_read_lock();
>   	fence = rcu_dereference(*ptr);
> -	if (!fence || !dma_fence_get_rcu(fence)) {
> -		rcu_read_unlock();
> -		return 0;
> -	}
> +	if (fence && !dma_fence_get_rcu(fence))
> +		fence = NULL;
>   	rcu_read_unlock();
>   
> -	r = dma_fence_wait(fence, false);
> -	dma_fence_put(fence);
> -	return r;
> +	return fence;
>   }
>   
>   /**
> @@ -671,15 +704,8 @@ void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error)
>   	spin_unlock_irqrestore(&drv->lock, flags);
>   }
>   
> -/**
> - * amdgpu_fence_driver_force_completion - force signal latest fence of ring
> - *
> - * @ring: fence of the ring to signal
> - * @timedout_fence: fence of the timedout job
> - *
> - */
> -void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
> -					  struct dma_fence *timedout_fence)
> +static void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
> +						 struct dma_fence *timedout_fence)
>   {
>   	struct amdgpu_fence_driver *drv = &ring->fence_drv;
>   	unsigned long flags;
> @@ -698,11 +724,47 @@ void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
>   		}
>   	}
>   	spin_unlock_irqrestore(&drv->lock, flags);
> +}
>   
> +/**
> + * amdgpu_fence_driver_force_completion - force signal latest fence of ring
> + *
> + * @ring: fence of the ring to signal
> + * @timedout_fence: fence of the timedout job
> + *
> + */
> +void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
> +					  struct dma_fence *timedout_fence)
> +{
> +	amdgpu_fence_driver_set_reset_errors(ring, timedout_fence);
>   	amdgpu_fence_write(ring, ring->fence_drv.sync_seq);
>   	amdgpu_fence_process(ring);
>   }
>   
> +/**
> + * amdgpu_fence_driver_force_completion_sw - force signal all fences of ring
> + * without accessing the fence memory
> + *
> + * @ring: fence of the ring to signal
> + * @timedout_fence: fence of the timedout job
> + *
> + * For when the fence memory can't be accessed, e.g. the UVD fence in VRAM
> + * after a full ASIC reset. The fence memory must be written again before the
> + * ring is used.
> + */
> +void amdgpu_fence_driver_force_completion_sw(struct amdgpu_ring *ring,
> +					     struct dma_fence *timedout_fence)
> +{
> +	/* the fallback timer reads the fence memory */
> +	timer_delete_sync(&ring->fence_drv.fallback_timer);
> +
> +	amdgpu_fence_driver_set_reset_errors(ring, timedout_fence);
> +	amdgpu_fence_process_seq(ring, false);
> +
> +	/* a waiter can have armed it again before its fence was signaled */
> +	timer_delete_sync(&ring->fence_drv.fallback_timer);
> +}
> +
>   /*
>    * Kernel queue reset handling
>    *
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> index 8b8cd8f905e1..890c59f38f03 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> @@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
>   {
>   	int ret;
>   	struct amdgpu_reset_handler *reset_handler = NULL;
> +	struct amdgpu_device *tmp_adev;
>   
>   	if (adev->reset_cntl)
>   		reset_handler = adev->reset_cntl->get_reset_handler(
> @@ -270,6 +271,15 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
>   	if (ret)
>   		return ret;
>   
> +	/* prepare_hwcontext doesn't stop all engines, only the reset does */
> +	if (reset_context->method != AMD_RESET_METHOD_ON_INIT &&
> +	    reset_context->reset_device_list) {
> +		list_for_each_entry(tmp_adev, reset_context->reset_device_list,
> +				    reset_list)
> +			amdgpu_device_force_complete_fences(tmp_adev, reset_context,
> +							    true);
> +	}
> +
>   	return reset_handler->restore_hwcontext(adev->reset_cntl,
>   						reset_context);
>   }
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> index 107f4a1e64b2..4a952368d968 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> @@ -159,6 +159,8 @@ extern const struct drm_sched_backend_ops amdgpu_sched_ops;
>   void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error);
>   void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
>   					  struct dma_fence *timedout_fence);
> +void amdgpu_fence_driver_force_completion_sw(struct amdgpu_ring *ring,
> +					     struct dma_fence *timedout_fence);
>   void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
>   					     struct amdgpu_fence *guilty_fence);
>   
> @@ -176,6 +178,7 @@ int amdgpu_fence_emit_polling(struct amdgpu_ring *ring, uint32_t *s,
>   			      uint32_t timeout);
>   bool amdgpu_fence_process(struct amdgpu_ring *ring);
>   int amdgpu_fence_wait_empty(struct amdgpu_ring *ring);
> +struct dma_fence *amdgpu_fence_get_last(struct amdgpu_ring *ring);
>   signed long amdgpu_fence_wait_polling(struct amdgpu_ring *ring,
>   				      uint32_t wait_seq,
>   				      signed long timeout);
> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> index 50ab2b690e7d..18fef7adf036 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> @@ -578,6 +578,7 @@ int amdgpu_dpm_set_apu_thermal_limit(struct amdgpu_device *adev, uint32_t limit)
>   void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
>   {
>   	const struct amd_pm_funcs *pp_funcs = adev->powerplay.pp_funcs;
> +	bool in_reset = amdgpu_in_reset(adev);
>   	int i;
>   
>   	if (!adev->pm.dpm_enabled)
> @@ -591,10 +592,29 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
>   
>   	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
>   		struct amdgpu_ring *ring = adev->rings[i];
> -		if (ring && ring->sched.ready)
> -			amdgpu_fence_wait_empty(ring);
> +		struct dma_fence *fence;
> +
> +		if (!ring || !ring->sched.ready)
> +			continue;
> +
> +		fence = amdgpu_fence_get_last(ring);
> +		if (!fence)
> +			continue;
> +
> +		/*
> +		 * Don't block a reset, the fences of a hung ring are only force
> +		 * completed after the ASIC reset.
> +		 */
> +		while (!amdgpu_in_reset(adev) &&
> +		       !dma_fence_wait_timeout(fence, false, msecs_to_jiffies(10)))
> +			;
> +		dma_fence_put(fence);
>   	}
>   
> +	/* don't touch the HW while a reset which started meanwhile runs */
> +	if (!in_reset && amdgpu_in_reset(adev))
> +		return;
> +
>   	mutex_lock(&adev->pm.mutex);
>   	pp_funcs->pm_compute_clocks(adev->powerplay.pp_handle);
>   	mutex_unlock(&adev->pm.mutex);

