Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FA7606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 21:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pyAFfe48
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD03010E70C;
	Wed,  2 Dec 2026 21:41:37 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011021.outbound.protection.outlook.com [52.101.52.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07F4310E63C
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 21:41:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lrZZBFTXQT9iaxW5GCfWlHWUS1XhyttRDrPOrFvxmCBtw6W/uMT/0X8VllGL5eDE3WG+Yo9+MmJcpltx9XHRj8YXjXhW12iJ6hOpQj2N/y61i4l4Xivtxrni3IPiAnsPLcuXcTNk954TSd4tMS1CxETRWoICBcKeQH7xqa68nzLCJpPAI3ItySZw8vVnj8UJsCrnuQGsxLHKGhgRoUkhIkYsURFihNZ2nf7XYnLrfOZgizHG2JHcPOjdZMVFlqsnXnIffYk64Hxgkc27ozGs0j5UytLUxvs2YXp+M80PVV4RWvQRWySppFczJj61VtpAXgUYFuPKLrsWmIVDTNiAZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8xtHN9SI34JYQzIk+sJ4PFaZ0KparLM8VXAIOIwh0uo=;
 b=KUB8MVpbPcNzCGLPLiHJxxA/GzD5MZjZ+wrmEXIurbshH53KgF2JEVOTL2hAhyTctdjcOoL+uPUso0SQb634DbdxVNlXyunF2rrYDUwnWczT1ZceHQlc/6gDeaBgcIlZEny+RRqXyuTItDakv8g9K1gAVA4D+k3ZPazLagoVgaXItm2tpJAp+sG83rzHOifdWlc0dceADTojXSgsq0rd3xpD5l8uA3qgwqJrORD5PIsmeApZZug2D2tuUDDAM5k+qhtHv+jZhE7UZ4RvfRbivukl/lCJ3fWe+YDCN4BLy/yHJ09Naarl4blKjSSBIyIjcHyYUra3WG8OHJfTT3kGCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8xtHN9SI34JYQzIk+sJ4PFaZ0KparLM8VXAIOIwh0uo=;
 b=pyAFfe482qgkPOibbtJtUwBFpwwhcZt5xCtILG49BjfAwcOmc/ls4uKDn/HBTnTUJ0xPxHaUW9b2Zzh0qbpekIBNGCcAB3o31ImebWqp55ElW0L7MWEouMBydvNbSQmszc2j2MlXeZwMy/6GLG9e6TPE/jdsoJHHv9Z4sgF0sz8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by IA1PR12MB9466.namprd12.prod.outlook.com (2603:10b6:208:595::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:41:29 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 21:41:28 +0000
Message-ID: <18bbc3de-a788-4cac-ae08-d583d0af4c75@amd.com>
Date: Wed, 2 Dec 2026 16:41:27 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drm/amdkfd: bound the APU GTT pool size by KFD's
 system memory limit
To: Priya Hosur <Priya.Hosur@amd.com>, amd-gfx@lists.freedesktop.org,
 Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>
Cc: Pratik Vishwakarma <Pratik.Vishwakarma@amd.com>,
 Veerabadhran Gopalakrishnan <Veerabadhran.Gopalakrishnan@amd.com>
References: <20261127082854.112025-1-Priya.Hosur@amd.com>
 <20261127101908.8313-3-Priya.Hosur@amd.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261127101908.8313-3-Priya.Hosur@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0162.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ac::28) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|IA1PR12MB9466:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b4ccffd-77f9-42c1-e617-08df50bd05c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|6133799003|22082099003|18002099003|261026140227099003|10067099003|56012099006|261102123227099003|261021123027099003|11063799006|261009223027099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: oS05cWGY6lmDkGpnWzSAGF8TDbzy2K7uGMbOI5HfR6/tzmOLGur9penM5St5v0MJnydyAkjFLLjW8R7WFOB4xLG3NDqSmB8XLPzqnmne42lFDKqBHLsopfry7Mx72TbPcD1cUJmyaG9Zg6LtWPnMIZK3D7/n0QCPoVh0Nd3GMaNVeeMm1UCmPGJjtpInC1VqP92C9rweoCSgzEbWE6t3s/KK5GwR0a9QZuKhRry5P3gmwpwmF6ui1WxbTycjH2+w1jaSrAKbv4ylS2KGShe23p6+zrvFV07Ura2K/zBL1O0esHCA/aSi+9ZP+HvQcArJsIg7UxED0OKHh0Xm6Zd534DwznUxZRb9/l1r8ITZ+wWn7iT+EVKpTq26VvW3I9BYx6kK1fNJakEq9WgvVQE+OUDmDAkPMjJqpabCIhRnYbpZ4W4IoiwT5m7inlPGX4GqHCU+ykR74R0hDNXg/lkDVLT4AoXvy3UggO70GybnWgBw/kej4QLNtOTwU/M9/1cfEDcZbvHUsdTAKwRdaBjyKniKBocnQT3ucghGu+arlwPWknE7qkaLDz5KcmN3bNgMaxwx2lI4yhKc+WMkPhKFhHrGs40Y5kpcWqWyWGHynb+kA61P8aYZVpPX5XgB5vt96MQoW0vRiiNsa53IWOP3VlNjew9GAa6qBrnLIjaAic8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(6133799003)(22082099003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(11063799006)(261009223027099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QzlURnlSWElxUkM3U1dtdDJpbEpLM2FmelgzQllyd2VCV0JaQzV6NDNJODlR?=
 =?utf-8?B?ZU8vOUoyZUoweUtYdjZBeWk5VkFsSWUrR3JYcDBoWmRPRk02NHVxRXhQNG5i?=
 =?utf-8?B?eEoxTUE0TXhVVysxVEliK01IYm01ZFdldzZSMWxKditnK2NqeWNYMW5yWU5G?=
 =?utf-8?B?SlVpcTRJQzYzNGdrTVlmOTM5R3l3V3RwNlkwU2h4eFBjeG1uTDgrT0FpMG40?=
 =?utf-8?B?dkwwU0llYXF5VTBRcnEwcU5Sd0J4UWN6dE4ya1Z1OVV2MElQWjBlZFhjT3lZ?=
 =?utf-8?B?RTNHMkxDdnhHTUZrY0lqZWtKR0hOdEtPSnVNTkd4NXJCVlRTRUFQY0JrZmxW?=
 =?utf-8?B?MklyNUs4YjQzNUl1VW9zOFdqOFNlZVM5WXRCMTRrSjUxTGJ0eDRlM1RzSXA4?=
 =?utf-8?B?dExXWmQ4TFlDZDJkTFRCdEk4Tkh0YXBBYW52VFZFTFRoQzR5dG9MMjNCL2JE?=
 =?utf-8?B?YXF0MHkwVzhPdDBQM21URmJrUDFFS0NPc01CZUFLZXRWbHdkMGtLbFR5QVg0?=
 =?utf-8?B?L0dPZWx6cG9ka095d1c3SXEydWh0WGlhWkpQczNILzZsandCWEMyOTE1aVc0?=
 =?utf-8?B?NVRZM3ZEZm5FZUJmTzJWNFZmMWZDMXpRZ2RSSzBuUStLMDFlTjBBWVgwcEYz?=
 =?utf-8?B?NHBNWnF4Yit6NnlESzBURmRGMVVUT2pRNEVzbmRYWGphc0MwbHBLODJ3cVFV?=
 =?utf-8?B?QWlUUkpzcCs2N1VIZ3pldmM1WVJ5RDhiYlRaR2pkaE43cU5lOHhrcHZkS1lE?=
 =?utf-8?B?TVFzWVN0RUk0T2dwcnF1YzVqS0VMOGE1S3plUUZ4N2cxUENSL05JZnA0cDRG?=
 =?utf-8?B?OENmRnozUGpISXJjNnpYRUxmeTZ6NWxBR3M4T3RHRXlyc2ZCeDFRN0NKeE0w?=
 =?utf-8?B?OVM4U3FlN2ZLb3IwTmRPeS9CbnA4djhsdEFhanhyOHZKSDFyNnM1cGZMS0x5?=
 =?utf-8?B?QXE0UnlabGU5MkdpSVp6dXZJb0RZYnFHRVZ2bXhBd2M4Qk9FaWN0cFVlWlJj?=
 =?utf-8?B?dUJPc01wQVUwUFJocUYzR3RRN3hMMXVuNlBjKzVYaGlwN1VGNkZrbVFpRVpJ?=
 =?utf-8?B?anlJMGNaUE90UENXSjVHQkJ4MXNwL0lBRG5xQXA3dU5BWTlxMHRTSDR0bHdU?=
 =?utf-8?B?TUFLS2dVOXRlQzkxd0FSNm4vQkltQXBFbEZSM3FtdTNtNDdwNUxWOHBuN0tR?=
 =?utf-8?B?d0tGRWc1YWRUMWJTMHNkb2JMZEdKREcwZUJJNnd2SjVjT3Y0QzJ4L0x1WGdT?=
 =?utf-8?B?YTJtVEhLdFdCMWdqZm9lQUVYTjY1cnc4Yng5RllScXYyc01scFdqYWNkTkw3?=
 =?utf-8?B?bWlML1J6RDIrbWprNDVrWThVanh0cS9KQ1g5N2FUZ3dla201NkFFYWh6c0Rw?=
 =?utf-8?B?S3BkaUVEUGVKZGtrbWVhSksvbWdqOXp0WlhEdnpxREk1c3ZuVFFqSTRyWlMy?=
 =?utf-8?B?YnBTV2cwNithMjF4VVg3Ykc3VHoxSTJKb0pMKzZETzhaUDd3eC9uYWdJNmhO?=
 =?utf-8?B?WlRBMW4yTzY2S0RxSXk1KzU1NGxnbW9VSDZKYXN6UlZCOGpXemNGV1lKY0Fw?=
 =?utf-8?B?SldjRTYzcWJUcmRydERsaXQ2cURxQittVFU1ZyttQUlTZWd4OEpCZzR0L3FJ?=
 =?utf-8?B?UEhZT1JpL1djVDZWWnZzamhYWGhWTHpyVEZCSEVTbGZmUnNyUXBqdklzaU4y?=
 =?utf-8?B?bFZ0WjVua1daa20yd3VLSXdydkFJbytiNEUyRi9rQ01XVkhSbGdzRHQyQkZh?=
 =?utf-8?B?enBoaENLcExsc3d6THpGV3ExR1lsQ1ZnN092cGMvN1RZMEFiMHBZajg4SkVw?=
 =?utf-8?B?b3dSWnRMTW8yK3g2cHppOWFvMit5cHFPVzRZYTh6VFNWZlFwNlpLeXk4dTRy?=
 =?utf-8?B?VnFvbUFiTHZhNWErTlUvZEFMZk5ic2FIZWgxeTg4azhJTVVRVFJrRFo1UXAr?=
 =?utf-8?B?c3FpYlJtc2t0aVlIeXdFVW9tTyt0RExmTmEzMGJVdG1EM1p6UzVFK1R0M1Rv?=
 =?utf-8?B?dlR5TCsvcTRiUWZGcmtPUXNLNmlWTWxvTEhKZU0yNjhnczRIdFA3eWVUQzBD?=
 =?utf-8?B?VG85b05TMjFPM2N4cTBiUUtsYW1GL09OeE85bDZtUnVXRG54VDBJWmF5OUYw?=
 =?utf-8?B?RzNNdWIyeGlxcHJ6ZEhzMkh2SHVGTjB5a1ZaaDF2KzhuSU1YV3dHSFRUM0hF?=
 =?utf-8?B?MmJYNG5ROVlkbzRseDdQTysydWhpbDFQbWd6czl4eEVEM2l6dTMveU1MczBz?=
 =?utf-8?B?WFBxT0pvbUcyam5weEpUd1psWWhVSGFsRkgyK01tTVN3YkROTWNROERremlC?=
 =?utf-8?B?dFZjOVFkY21kNXQ3VTA2bVNkSlphcUtZUDhTK2VIa25CazN4Z0lyZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b4ccffd-77f9-42c1-e617-08df50bd05c2
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:41:28.7338 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UjtXvyBBTD20FO70dxBofWFeibQvpR4UL3JM1a0zpKOqKcwJ5RGKXjsFG1yUjnoNW8ddl9pTGHtARqIz9VyQuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9466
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-27 05:19, Priya Hosur wrote:
> With apu_prefer_gtt, KFD reports ttm_tt_pages_limit() as the local
> memory size, which HIP exposes as the device's total memory. TTM may
> legitimately be configured above physical memory, since it can swap
> buffers out,

That's new. The TTM pages limit used to be much less than the physical 
memory size. If that assumption no longer holds, I agree with this patch.

The series is

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>


>   but KFD allocations are additionally bounded by
> kfd_mem_limit.max_system_mem_limit, which is derived from physical
> memory. KFD therefore advertises a pool it will never allocate from: on
> a Ryzen AI MAX+ 395 with 62 GiB RAM and ttm.pages_limit set to 80 GiB,
> HIP reports 80 GiB total while KFD caps allocations at 59.69 GiB, so
> applications sizing against a fraction of total fail.
>
> Report the smaller of the TTM limit and KFD's system memory limit, via a
> new amdgpu_amdkfd_system_mem_limit() accessor, rounded down to PAGE_SIZE
> since max_system_mem_limit is not necessarily page aligned while KFD
> allocations are. When no_system_mem_limit is set to allow overcommit,
> the TTM limit is reported unchanged. GTT and TTM sizing are not
> affected.
>
> Co-developed-by: Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>
> Signed-off-by: Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Priya Hosur <Priya.Hosur@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c       | 15 +++++++++++++--
>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h       |  6 ++++++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c |  9 +++++++++
>   3 files changed, 28 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
> index 0dab267eb382..7f6c172e7e53 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
> @@ -521,6 +521,17 @@ uint32_t amdgpu_amdkfd_get_fw_version(struct amdgpu_device *adev,
>   	return 0;
>   }
>   
> +/*
> + * Size of the GTT-backed pool reported on APUs. TTM may be configured above
> + * physical RAM, but KFD will not allocate beyond its system memory limit, so
> + * don't report more than that.
> + */
> +static u64 amdgpu_amdkfd_gtt_pool_size(void)
> +{
> +	return ALIGN_DOWN(min((u64)ttm_tt_pages_limit() << PAGE_SHIFT,
> +			      amdgpu_amdkfd_system_mem_limit()), PAGE_SIZE);
> +}
> +
>   void amdgpu_amdkfd_get_local_mem_info(struct amdgpu_device *adev,
>   				      struct kfd_local_mem_info *mem_info,
>   				      struct amdgpu_xcp *xcp)
> @@ -535,7 +546,7 @@ void amdgpu_amdkfd_get_local_mem_info(struct amdgpu_device *adev,
>   			mem_info->local_mem_size_private =
>   					KFD_XCP_MEMORY_SIZE(adev, xcp->id);
>   	} else if (adev->apu_prefer_gtt) {
> -		mem_info->local_mem_size_public = (ttm_tt_pages_limit() << PAGE_SHIFT);
> +		mem_info->local_mem_size_public = amdgpu_amdkfd_gtt_pool_size();
>   		mem_info->local_mem_size_private = 0;
>   	} else {
>   		mem_info->local_mem_size_public = adev->gmc.visible_vram_size;
> @@ -863,7 +874,7 @@ u64 amdgpu_amdkfd_xcp_memory_size(struct amdgpu_device *adev, int xcp_id)
>   
>   		return ALIGN_DOWN(tmp, PAGE_SIZE);
>   	} else if (adev->apu_prefer_gtt) {
> -		return (ttm_tt_pages_limit() << PAGE_SHIFT);
> +		return amdgpu_amdkfd_gtt_pool_size();
>   	} else {
>   		return adev->gmc.real_vram_size;
>   	}
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
> index 74dc307e5140..f504f133f2a4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
> @@ -400,6 +400,7 @@ void amdgpu_amdkfd_release_notify(struct amdgpu_bo *bo);
>   void amdgpu_amdkfd_account_vram_pin(struct amdgpu_bo *bo, int xcp_id);
>   void amdgpu_amdkfd_account_vram_unpin(struct amdgpu_bo *bo, int xcp_id);
>   void amdgpu_amdkfd_reserve_system_mem(uint64_t size);
> +u64 amdgpu_amdkfd_system_mem_limit(void);
>   #else
>   static inline
>   void amdgpu_amdkfd_gpuvm_init_mem_limits(void)
> @@ -426,6 +427,11 @@ static inline
>   void amdgpu_amdkfd_account_vram_unpin(struct amdgpu_bo *bo, int xcp_id)
>   {
>   }
> +
> +static inline u64 amdgpu_amdkfd_system_mem_limit(void)
> +{
> +	return U64_MAX;
> +}
>   #endif
>   
>   #if IS_ENABLED(CONFIG_HSA_AMD_SVM)
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index 0a04516e137e..5b530ddf06b1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -130,6 +130,15 @@ void amdgpu_amdkfd_gpuvm_init_mem_limits(void)
>   		(kfd_mem_limit.max_ttm_mem_limit >> 20));
>   }
>   
> +/* Returns U64_MAX if the system memory limit is disabled or not yet set up. */
> +u64 amdgpu_amdkfd_system_mem_limit(void)
> +{
> +	if (no_system_mem_limit || !kfd_mem_limit.max_system_mem_limit)
> +		return U64_MAX;
> +
> +	return kfd_mem_limit.max_system_mem_limit;
> +}
> +
>   void amdgpu_amdkfd_reserve_system_mem(uint64_t size)
>   {
>   	kfd_mem_limit.system_mem_used += size;
