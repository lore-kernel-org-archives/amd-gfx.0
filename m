Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB153606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mgR9fkfS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60F4310EEB2;
	Fri, 11 Dec 2026 19:30:17 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013008.outbound.protection.outlook.com
 [40.107.201.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2460510EEB2
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 19:30:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wisq1wilT2BZwV5e9gSub+frgmHi4xGfW4R8lOkyllcn9fJGtDOG/XlV0fjjq7YbKJol0XJgOk2LTS1JMoDOkndnfT9tJ48GkoDbrAJtCcAPUhlQ5t0vDfBopXHrYXKJNJFixPMK43yevRPe4rJyZgAmefGXYGqPU3hgZfCkGKftBIYHqLUoBYU8mupF8aKm1v/95NYJHkDPighhhfQMX/VRCPNUJCzOrNUWdS0ciyQLa3MPC9xuz7Hq/1WWII49g0NIE2JNtu/jCsn5w8t9r1M4r8G6tSVQmPxADNGQICeP3uwXYAG12fU3SQEgF4/SX33dd5NW59bN+baWfmoqiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZiEeCdsCi7KvfkKjtBUPSszRhRkQmrgnC/v6v9iwVBc=;
 b=mzCGz8+8TWzfkXObq2mWwnCxytbW4FJMSp6fkBtDhjO5yE2N+m13r9sI+pYVNgK8M9a5S1WCmpojzdmFrPwyUHmP8PstHVrKn2tTimPkJd4V56MINt4bTfGbcjiMZ9b6o5zFTIdEFXznAhKdcnS62uh5EKtdgRMzpU5Gbkar5DydcKgBzE6bK7snVTbywkVwyK+lCaoAepck2Swvwg5vWIM0LWGJvX8N9Iij6/I5/CCISIMJaQuO5YkjfOQyB14nImUWymYvlIlOAblW1NfGQ1kIsv785OHlZBOShFBo+jAVXjZGTI45MLDA0X1+T0+6YhyhayGwX+1lZrt83kOd8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZiEeCdsCi7KvfkKjtBUPSszRhRkQmrgnC/v6v9iwVBc=;
 b=mgR9fkfSvqsjgPZJLvSaqusAwE0X+E63RctVVkULoOHQVIDzxDh1iKTziC1tfLBAcGZbjY1NJptpAZNdeE3pX0IEOBV65A8fKY9nz0Lp1p9+P5i8/5dXc7cbGlL9w4vlE8/BETmm4qRMyA7sE8u/NvN8XJbda1PN/fVYw5MqUGs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH0PR12MB5607.namprd12.prod.outlook.com (2603:10b6:510:142::22)
 by CH1PPF68E8581EB.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::611) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Fri, 11 Dec
 2026 19:30:07 +0000
Received: from PH0PR12MB5607.namprd12.prod.outlook.com
 ([fe80::26e0:df91:f91:c41]) by PH0PR12MB5607.namprd12.prod.outlook.com
 ([fe80::26e0:df91:f91:c41%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:30:07 +0000
Message-ID: <20a0471e-eb5e-48b7-883c-b4de8a3e6c56@amd.com>
Date: Fri, 11 Dec 2026 19:30:02 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: gfx12.1 trap handler tensor op save PC
 workaround
To: Siwei He <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Yaoming.Mu@amd.com, Adil.Lashab@amd.com, Jay.Cornwall@amd.com,
 Adil Lashab <adlashab@amd.com>
References: <20261210200236.1149105-1-siwei.he@amd.com>
Content-Language: en-US
From: Lancelot SIX <Lancelot.Six@amd.com>
In-Reply-To: <20261210200236.1149105-1-siwei.he@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FRYP281CA0011.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::21)
 To PH0PR12MB5607.namprd12.prod.outlook.com
 (2603:10b6:510:142::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR12MB5607:EE_|CH1PPF68E8581EB:EE_
X-MS-Office365-Filtering-Correlation-Id: cdafc2be-a0b0-42e1-291c-08df57bd29a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021123027099003|56012099006|10067099003|11063799006|261028144727099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261022115727099003|261026121527099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info: EzOYI0a8K65uAifMSE0kvgQf8IX5hhaIZnPQ7do3uAn8F/1pjt9N9EqNuUdurIk6ZaeEg3QFJIm95HgBN27hfA54yXW7tx/iQrklDjgkWrbFWKDvnN7CNUthPKMnxHETwdlQFP+9tAA+VG0TATG8RlwXez3yRFxGsbGl8ZD+HpaX80Jt3loqVzutt5ZmBzacIF5uB8w4GKkzy6JQ69Usf1T6URphuUlXDUQ8YJ38m0RVP1m1R7ULrqRmRlmHun16XT5jDJM0gOiLbXoB1Yfl5rGj0eO+0zdnUTZDWEtPmZ61Hzczx8NpjAyhX7QDGO56Jl6OOVBQ81/ZD9vr3w8hrtoXmm0orwAk9MJtwvXftSRFXs2kp2ui7B/u0doEUzdy/IyUU6ZhPLEZsPtaIZYnkp5PJUfXBRX65vFOsjsRbn/SXDPcXybzPi1S5yMMM1iiiszBJ2HwgQLgqx0F44zyCf4ClvfzEIiMJgSUXKKti9Aku9Q+W5kx4/Q7ThckcOCDCG8tUpZsAdkL2GlXTTmeIuKLeaknJTGBvojU+sdhwYCyDDjxapSiPsbo1dvzrREb5f9kVldGxSWKvEZmZnl7aPi+QOxdTut/32yWSAtJLNHDpx31sKeEXJXYUIHxuHR3tSTYUm0UfGFUMdpIhyUiMiVSeYogPDFRSdt7uOArBqE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR12MB5607.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021123027099003)(56012099006)(10067099003)(11063799006)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022115727099003)(261026121527099003)(18002099003)(22082099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0pOVWRseXdjK21VRldiM1JoVE4wYTNucTNCdjBuaDJyK0hjYytHZldWVkJM?=
 =?utf-8?B?UTBBVXNHRWxnN1RWMkdxY25iSnVFT09SVFhMaDA0Ujhyem44VHY1REo5dWY5?=
 =?utf-8?B?QWYxL0FITUsrd1dEYm4waXhSeXhGcHNjVUNRUmN4MWluNmFCVk1tT053ZG5M?=
 =?utf-8?B?aVJ5amhSUzZ5NXhjd0xlb2sxbGNSL1FFTU5iWVBUYmpXM29yVXBEYytIYnBv?=
 =?utf-8?B?RWxZbDNOa01ueG05N3hTejBPZFJuU0hVcjZ5VzVWelg4UkpxR3hRNWJSa0h3?=
 =?utf-8?B?Yit1Qnp4UDRMM1ZiMWFDbjJTZkVTK1BqaStScSsrelNmVis1elVnQlFVL0xz?=
 =?utf-8?B?S2pXRHd2SkZNREhiQzNMSGF1N3U5TFJuMmhIUTJEakdYWUsvQitXRS9LUHlq?=
 =?utf-8?B?VGNiTThaemRFMVpleVprUjdJckxueWhKWTJSSml6YmJTVnBvTHZYRXNjY1lw?=
 =?utf-8?B?L3Iza2pCclhJUStHMHdjSWlQUGlXckN6NE55ck14UXJJYnN4Qnh0SXNuUFZC?=
 =?utf-8?B?aUxRaERxMzZLUExtZ1lUcm1MYk8zVzdZS1A1ZFZYMHAxYkVXdUU5dFlIejhr?=
 =?utf-8?B?dWlld3RjRUdieGVVRTBwZUxPY0F1TFVZTnZSWXIrRWtEVTlaZXFQUWZ0ZElX?=
 =?utf-8?B?NDhmVm1JOWpRRW0yNU4xMFRIRDA5cGZ2c1RhWDBFRmtGanEyeUl0eEtVSTI2?=
 =?utf-8?B?UnlYS1IwQndPVGY4cDZrT3Y5Z2ZXZDdqUGhrK3FYdlZYSVJLRE4wS1N1dGxV?=
 =?utf-8?B?NE5HU3FLaStBMVM5VFdpSGpnRjRGaVNyNEFITU9yRXYxK09YN1FDRzJVMUZJ?=
 =?utf-8?B?TnZrTzBkd2hlclpRUmVoeVo2YWlBU1YxVmw2bVZsemRuSjg3TnpZTEUwcitI?=
 =?utf-8?B?NjAyVmMzc09qYjN0bi9TeUpTMkwwamgyUWdDRDFIVE1JbEZRbFlpcEVFQnMz?=
 =?utf-8?B?YnVsRmFBamdNMkRGcFQrQXZxM0hBRWFBaEI5ejhldjJZejhvMEwzdlRxRG9S?=
 =?utf-8?B?UTFGWDBESTJwbW00UWRwbXlBVFU2bGQwYTcyRVd3K3UwU2VONFlkOXltL0t1?=
 =?utf-8?B?REVINGZhTlFyZ3kyQnVXVE9jN0ZGbGszSGZ1SXVJRFZ4dVc2SW5HRE11K1d6?=
 =?utf-8?B?TENXNThuTEFTbWQ0aDUxNjFxaCtKRjNCUGdyd1pFNEJtR0hkS0tWWWVSNmt4?=
 =?utf-8?B?dTV0b1RYS2Q3VGt4bnhxc0tvYm9OVkZ6eHBLRHRXbm5vbGtUcENGcW1HWmoy?=
 =?utf-8?B?U05Rb3Arb3JIazhHaDNONGlaKy8yTHE2SlFxU1A4Ym0zdndKY2xFaURmZXFv?=
 =?utf-8?B?UTRxbVRlQ2JlMlMvWG5PLzhncjRkZ0JybkprNDd4cVd0U28vMzZ0MFlEQkRD?=
 =?utf-8?B?dzhqYytrajExTkFFMmtidVNqc2I4VHlFRndTQzJiaXNBRnNadkFXZWNJRmFv?=
 =?utf-8?B?MUhMb2JQY2MvVVA4VWtRSHowaWMyT2RLenR6ajZMM1dmZjh5elRTbkRpajhh?=
 =?utf-8?B?UTd3NStTTEx6a3h3aWhqRGlzWWNHVTlFVEhEaW5uMklRbHhsM1duY0VzZjJz?=
 =?utf-8?B?VmhUWlgwVXJUL1FJM28zenFicVdSY2RyVzk5bTVNZ2hPWU9NQ0U1dE5qbllM?=
 =?utf-8?B?d1hidERtb0lGU1dVZDJ6djdzY2JMUG9peWVhWDNMV2JBTjRSMzg2bWV1SHA1?=
 =?utf-8?B?WHFSblRieHBBU2UxWSthcGtqZHJQMjBmREE0VzRteG56UnNJdTY2RFJmamND?=
 =?utf-8?B?S0M2WENCNVAzbjU5d2l2MmVMdmF2U25RLzNFM1YxWlNvUWRqTnp6enZZcGR4?=
 =?utf-8?B?NEdETjdpa1d5dkdpY2pOaDIvdGppNFBPcHc5T2o0TlVyN2xuOXQ3MDlMZVlI?=
 =?utf-8?B?ekl1ZHh2OFBOVWtFdStyUHdMa0xHUkZBcjBwcXRlSXlzRHBsT3k5bU9YbU40?=
 =?utf-8?B?NW9aaEIveXJkM3hXZkRRZm1HTHJzanVTSUQrSm9yL05BakM4RHIrNWNaamJN?=
 =?utf-8?B?TnY2N0F2ajRGdldkMkdTaHhMcy81UHlnQmc0SzdsTDBSQWVZb0h2WTR1OVlH?=
 =?utf-8?B?VmQwbDZsT0lhQzhrbXdxamEwRy9FdVpTRUI4bUl3OFlkMFBoVkxNY3l6OHVW?=
 =?utf-8?B?N1I5TlB3MDJwQkQ0R3NtS21JYjRiQkNBZU40QjZmZkVieERpTkpYYkt3NUcy?=
 =?utf-8?B?NTQzSHkwbWdYRGk5U3ZkWGU5ZHlzVUZPM2xsWEluOG1OenBPRm9xRnpvZklz?=
 =?utf-8?B?UVBRVVFTcVRWSWh6dklSMHBaQTNkMlVkeUwveFViVjRNTzY5YkZmWlNURHZK?=
 =?utf-8?Q?5BPFAp5Je4b92l8TKY?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdafc2be-a0b0-42e1-291c-08df57bd29a2
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB5607.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:30:07.0613 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eLVlEzaJWpZMwbxpMH0sMsnVRBx3w4vSI8VbQwhg5JwXRxPr71LotVpCnB7/8/QXqgtUDEO6YzyTbc34zz+rWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF68E8581EB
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for submitting this.

On 10/12/2026 20:02, Siwei He wrote:
> On gfx12.1 a context save can drop a tensor_load_to_lds or
> tensor_store_from_lds that the wave already issued and still save a PC
> inside the op. After restore the op never runs and the wave goes on
> from one of its later dwords, so the kernel works on stale LDS data or
> never writes its tile out.
> 
> The handler can't see this case by itself. The workaround puts a v_nop
> right after every tensor op in the kernel. The saved PC is then 4 bytes
> into the op, or 8 bytes when the v_nop co-issues with the instruction
> after it (s_set_vgpr_msb, s_delay_alu, s_wait_alu). The save path
> checks for both:
> 
> - 4 bytes in: PC-4 is a tensor load or store (encoding and opcode only,
>    dim, dmask and the other fields are ignored, so the LLVM and the sp3
>    encodings both match), PC looks like the second dword of a tensor op
>    (vaddr4 NULL, no tfe, rsrc or vdata) and PC+8 is a v_nop.
> - 8 bytes in: PC-8 is a tensor load or store, PC-4 looks like the
>    second dword, PC looks like the third one (the D# group registers,
>    every byte below 0x80) and PC+4 is a v_nop.
> 
> If one of them holds, the save path moves the PC back onto the op so
> restore issues it again. Running the co-issued instruction a second
> time is fine for those three, s_set_vgpr_msb sets the MSBs outright and
> the other two only wait. The cache policy bits are not checked, thats
> on purpose: a version that checked them missed every system scope
> tensor store.
> 
> A literal that looks like a tensor op, followed by dwords that fit the
> other checks and a v_nop, still matches. The dword checks make that a
> lot less likely, they can't rule it out.
> 
> Tested on a gfx12.1 B0 board, queue evicted once in every launch, 40
> launches per run, with the opcode match of this patch built into the
> driver. A hand written kernel from the bug report with the v_nop after
> every tensor op had 0 wrong work-groups, 716 and 652 on the stock save
> path in two runs. A second one with two tensor stores per step was
> clean with the change and wrong on stock. Compiled kernels with the
> v_nop were clean on both drivers. The kfdtest save / restore tests
> passed 25 of 25 on both. Not tested on A0.
> 
> Signed-off-by: Adil Lashab <adlashab@amd.com>
> Signed-off-by: Siwei He <siwei.he@amd.com>
> ---
>   .../gpu/drm/amd/amdkfd/cwsr_trap_handler.h    | 60 ++++++++++++++++++-
>   .../amd/amdkfd/cwsr_trap_handler_gfx12.asm    | 59 ++++++++++++++++++
>   2 files changed, 117 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
> index 354eb20d9cbc..e46123247f84 100644
> --- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
> +++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
> @@ -4601,7 +4601,7 @@ static const uint32_t cwsr_trap_gfx9_5_0_hex[] = {
>   };
>   
>   static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
> -	0xbfa00001, 0xbfa003e2,
> +	0xbfa00001, 0xbfa0041a,
>   	0xb0804009, 0xb8f8f804,
>   	0xbefa007e, 0xbefe0081,
>   	0xbeee0080, 0xbeef00c1,
> @@ -4812,6 +4812,34 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
>   	0xbefb006f, 0xbfa0ffa4,
>   	0x80ec886c, 0x82ed806d,
>   	0xbfa0fff7, 0xbfc70000,
> +	0xb8fbf811, 0xbf0d847b,
> +	0xbfa20035, 0x8b79ff6c,
> +	0x00000fff, 0xbfa10032,
> +	0xf4001eb6, 0xf8fffffc,
> +	0xf4001ef6, 0xf8000000,
> +	0xbfc70000, 0x8b79ff7a,
> +	0xfc3f8000, 0xbf06ff79,
> +	0xd0310000, 0xbfa1000e,
> +	0x8b7bff7b, 0xff83feff,
> +	0xbf06ff7b, 0x7c000000,
> +	0xbfa10023, 0xf4001e76,
> +	0xf8000008, 0xbfc70000,
> +	0xbf06ff79, 0x7e000000,
> +	0xbfa1001d, 0x80ec846c,
> +	0x82ed806d, 0xbfa0001a,
> +	0x8b7aff7a, 0xff83feff,
> +	0xbf06ff7a, 0x7c000000,
> +	0xbfa10015, 0x8b7bff7b,
> +	0x80808080, 0xbfa20012,
> +	0x8b79ff6c, 0x00000ff8,
> +	0xbfa1000f, 0xf4001eb6,
> +	0xf8fffff8, 0xf4001e76,
> +	0xf8000004, 0xbfc70000,
> +	0x8b7aff7a, 0xfc3f8000,
> +	0xbf06ff7a, 0xd0310000,
> +	0xbfa10005, 0xbf06ff79,
> +	0x7e000000, 0xbfa10002,
> +	0x80ec886c, 0x82ed806d,
>   	0xbeee007e, 0xbeef007f,
>   	0xbefe0180, 0xbefe4d84,
>   	0xbf8a0000, 0x8b7aff7f,
> @@ -5307,7 +5335,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
>   };
>   
>   static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
> -	0xbfa00001, 0xbfa003d0,
> +	0xbfa00001, 0xbfa00408,
>   	0xb0804009, 0xb8f8f804,
>   	0xbefa007e, 0xbefe0081,
>   	0xbeee0080, 0xbeef00c1,
> @@ -5509,6 +5537,34 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
>   	0xbefb006e, 0xbfa0ffad,
>   	0xbfc70000, 0xbefb006f,
>   	0xbfa0ffaa, 0xbfc70000,
> +	0xb8fbf811, 0xbf0d847b,
> +	0xbfa20035, 0x8b79ff6c,
> +	0x00000fff, 0xbfa10032,
> +	0xf4001eb6, 0xf8fffffc,
> +	0xf4001ef6, 0xf8000000,
> +	0xbfc70000, 0x8b79ff7a,
> +	0xfc3f8000, 0xbf06ff79,
> +	0xd0310000, 0xbfa1000e,
> +	0x8b7bff7b, 0xff83feff,
> +	0xbf06ff7b, 0x7c000000,
> +	0xbfa10023, 0xf4001e76,
> +	0xf8000008, 0xbfc70000,
> +	0xbf06ff79, 0x7e000000,
> +	0xbfa1001d, 0x80ec846c,
> +	0x82ed806d, 0xbfa0001a,
> +	0x8b7aff7a, 0xff83feff,
> +	0xbf06ff7a, 0x7c000000,
> +	0xbfa10015, 0x8b7bff7b,
> +	0x80808080, 0xbfa20012,
> +	0x8b79ff6c, 0x00000ff8,
> +	0xbfa1000f, 0xf4001eb6,
> +	0xf8fffff8, 0xf4001e76,
> +	0xf8000004, 0xbfc70000,
> +	0x8b7aff7a, 0xfc3f8000,
> +	0xbf06ff7a, 0xd0310000,
> +	0xbfa10005, 0xbf06ff79,
> +	0x7e000000, 0xbfa10002,
> +	0x80ec886c, 0x82ed806d,
>   	0xbeee007e, 0xbeef007f,
>   	0xbefe0180, 0xbefe4d84,
>   	0xbf8a0000, 0x8b7aff7f,
> diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
> index 89844d08f3ce..1789deda46f9 100644
> --- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
> +++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
> @@ -41,6 +41,7 @@
>   #define HAVE_VOP3PX_FIXUP (ASIC_FAMILY == CHIP_GC_12_0_3_REV_0)
>   #define HAVE_VGPR_MSB_FIXUP (ASIC_FAMILY >= CHIP_GC_12_0_3_REV_0)
>   #define HAVE_INSTRUCTION_FIXUP (HAVE_VOP3PX_FIXUP || HAVE_VGPR_MSB_FIXUP)
> +#define HAVE_TDM_SAVE_PC_FIXUP (ASIC_FAMILY >= CHIP_GC_12_0_3_REV_0)
>   
>   #define SINGLE_STEP_MISSED_WORKAROUND 1	//workaround for lost TRAP_AFTER_INST exception when SAVECTX raised
>   #define HAVE_VALU_SGPR_HAZARD (ASIC_FAMILY == CHIP_GFX12)
> @@ -530,6 +531,10 @@ L_HAVE_VGPRS:
>   	fixup_instruction()
>   #endif
>   
> +#if HAVE_TDM_SAVE_PC_FIXUP
> +	fixup_tdm_save_pc()
> +#endif
> +
>   	/* inform SPI the readiness and wait for SPI's go signal */
>   	s_mov_b32	s_save_exec_lo, exec_lo					//save EXEC and use EXEC for the go signal from SPI
>   	s_mov_b32	s_save_exec_hi, exec_hi
> @@ -1518,6 +1523,60 @@ L_BARRIER_RESTORE_LOOP:
>   L_BARRIER_RESTORE_DONE:
>   end
>   
> +#if HAVE_TDM_SAVE_PC_FIXUP
> +function fixup_tdm_save_pc
> +	// A save can drop a TENSOR_LOAD_TO_LDS / TENSOR_STORE_FROM_LDS the wave already issued and leave
> +	// the PC 4 bytes into it, so restore would never run the op. The workaround puts a V_NOP right
> +	// after every tensor op in the kernel, so a tensor op at PC-4 and a V_NOP at PC+8 means this
> +	// case. Move the PC back onto the op.
> +	// The dword at PC has to look like the op's second dword too, so most literals that happen to
> +	// look like a tensor op dont move the PC.
> +	// When the V_NOP co-issues with the instruction after it (S_SET_VGPR_MSB, S_DELAY_ALU,
> +	// S_WAIT_ALU) the PC is left 8 bytes into the op instead, see L_TDM_SAVE_PC_8.
> +	s_getreg_b32	ttmp15, hwreg(HW_REG_WAVE_EXCP_FLAG_PRIV)
> +	s_bitcmp1_b32	ttmp15, SQ_WAVE_EXCP_FLAG_PRIV_MEM_VIOL_SHIFT		// PC read may fault, as in fixup_instruction
> +	s_cbranch_scc1	L_TDM_SAVE_PC_DONE
> +	s_and_b32	ttmp13, ttmp0, 0xfff					// PC-4 may be on an unmapped page
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
> +	s_load_b32	ttmp14, [ttmp0, ttmp1], -4 scope:SCOPE_CU
> +	s_load_b32	ttmp15, [ttmp0, ttmp1], 0 scope:SCOPE_CU
> +	s_wait_kmcnt	0
> +	s_and_b32	ttmp13, ttmp14, 0xfc3f8000				// ENC_VIMAGE 31:26 and opcode 196 / 197 at 21:14
> +	s_cmp_eq_u32	ttmp13, 0xd0310000
> +	s_cbranch_scc0	L_TDM_SAVE_PC_8
> +	s_and_b32	ttmp15, ttmp15, 0xff83feff				// DW1: vaddr4 NULL, no tfe / rsrc / vdata
> +	s_cmp_eq_u32	ttmp15, 0x7c000000
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE

As there is a real risk of false positive when doing this process, we 
could as well check for DW2 here, as this is done in the TDM_SAVE_PC_8 
branch.  WDYT?  We already have the latency to read at [ttmp0,ttmp1] + 
8, we can as well read at +4.

Other than that part, the patch looks reasonable, considering the stated 
limitation of risk of false positives.

Best,
Lancelot.

> +	s_load_b32	ttmp13, [ttmp0, ttmp1], 8 scope:SCOPE_CU
> +	s_wait_kmcnt	0
> +	s_cmp_eq_u32	ttmp13, 0x7e000000					// V_NOP
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
> +	s_sub_co_u32	ttmp0, ttmp0, 4
> +	s_sub_co_ci_u32	ttmp1, ttmp1, 0
> +	s_branch	L_TDM_SAVE_PC_DONE
> +L_TDM_SAVE_PC_8:
> +	// DW1 at PC-4, DW2 at PC, V_NOP at PC+4 and the op itself at PC-8.
> +	s_and_b32	ttmp14, ttmp14, 0xff83feff
> +	s_cmp_eq_u32	ttmp14, 0x7c000000
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
> +	s_and_b32	ttmp15, ttmp15, 0x80808080				// DW2: D# groups 0-3, SGPRs or NULL
> +	s_cbranch_scc1	L_TDM_SAVE_PC_DONE
> +	s_and_b32	ttmp13, ttmp0, 0xff8					// PC-8 may be on an unmapped page
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
> +	s_load_b32	ttmp14, [ttmp0, ttmp1], -8 scope:SCOPE_CU
> +	s_load_b32	ttmp13, [ttmp0, ttmp1], 4 scope:SCOPE_CU
> +	s_wait_kmcnt	0
> +	s_and_b32	ttmp14, ttmp14, 0xfc3f8000
> +	s_cmp_eq_u32	ttmp14, 0xd0310000
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
> +	s_cmp_eq_u32	ttmp13, 0x7e000000					// V_NOP
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
> +	s_sub_co_u32	ttmp0, ttmp0, 8
> +	s_sub_co_ci_u32	ttmp1, ttmp1, 0
> +L_TDM_SAVE_PC_DONE:
> +end
> +#endif
> +
>   #if HAVE_INSTRUCTION_FIXUP
>   function fixup_instruction
>   	// PC read may fault if memory violation has been asserted.

