Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E896D606A326
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YyaFJ+Kj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71F8E10E143;
	Tue, 15 Dec 2026 20:44:10 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011070.outbound.protection.outlook.com [52.101.57.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE65510E143
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:44:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RDsm66wl/sZAl0tdquqSUQwvKtGj5OpLrE6izSnItm1Q0IPs5yS/AR3Y7jfTSNmm4YzASxbsD11u+ZSA6KhUEZMnpHprbTmwWPXY5ufKVH2N7JkMIWSZ243AGxqfxM6SrJl6Gpgftj969kakdzAMph31zXyLSaDbVVtwyC94hFHIYnAZIANHdinWCvRiE/DCmQJxOM4jpxjZ9U4tnY372DRQlFPzENdPt63BU6QCFqoUHQ4+oHGAHVntLm1I7fZSg40CHFAUdYxG0wq4xdLWW9FZtkYt8A5ZvzRFzVdR9YPbZYKc4GonUDyybppA85kM9MMWtYeSZ9hdribTEvuhWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RNki7Xs/Wzpk4+DyLiMa/jOKtKkkZiCQV8pDMjPu/as=;
 b=vO7emqtU6uf7hyx5vJO9jZZN3k9rPgcu6WZt+XLIP/9r0iWE4ur34fAt2BgdL04f8a/+dOJhsuiT82uy8KPlv80h/qORihLYej+Jw7Y2vyX8aT5G9zoCQRigAhi4wTXNcBcJZw+ZSWD8DdoHY1VRo5kdlJ0z0V/2iHmdgIzAVgdDAUDC3pKFX+3dIrliE/FCNWcmZR1WytNC9sEjPNmWpj15dgqjY2Hw0UY0v4sfrfweSO18Lo+uWRmFjBtrwQClwXTGiS74LecJ7qDA1lMdidelIsMMtVJp02pl8Fn50XZi3pd8kMIlG3oDsuqFHdVMv7rk3eaXkRnMdF8if82xGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RNki7Xs/Wzpk4+DyLiMa/jOKtKkkZiCQV8pDMjPu/as=;
 b=YyaFJ+Kj4UgVQ2va7bMz96f+dSfQwAxsuOh3bgLjt+1tTWmkSMKcfyg24XxOaYRo8YstNPcOb9Xg7GWwliDa8Tqzlj55M/zCy5fn2E+zbdOtyBxbzmNKN8ErYclNDRYt6Wj/cTXAK9PQgicQHoEvjfNiQYYoll4Edm1vooCmGcU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by DS5PR12MB592442.namprd12.prod.outlook.com (2603:10b6:8:47d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 20:44:01 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 20:44:01 +0000
Content-Type: multipart/alternative;
 boundary="------------WnjynzArR76LLe6arpWy7XIg"
Message-ID: <0300442e-70ca-49fe-af33-6e1dcaf63d20@amd.com>
Date: Tue, 15 Dec 2026 15:43:58 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/4] drm/amdkfd: ask for a contiguous CWSR buffer in
 VRAM
To: James Zhu <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, philip.yang@amd.com,
 Harish.Kasiviswanathan@amd.com, vladimir.indic@amd.com, Heng.Zhou@amd.com,
 Felix.Kuehling@amd.com, jamesz@amd.com
References: <20261214185027.390012-1-James.Zhu@amd.com>
 <20261214185027.390012-4-James.Zhu@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261214185027.390012-4-James.Zhu@amd.com>
X-ClientProxiedBy: YQZPR01CA0076.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::19) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|DS5PR12MB592442:EE_
X-MS-Office365-Filtering-Correlation-Id: d46bcef3-0c74-434b-fe9d-08df5aec25e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|4143699003|11063799006|56012099006|8096899003|22082099003|18002099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: NQD/8WZFMq7EhftEGNWYgK0pceB7kg1oBsUN+7JMOqF1VJ/2rrH2zl3wvTaoKlk7hIevAYlfOKvrpF2wEf5II3KUCNgruToXUScVnB2p/5HhUMWkWS20H7Sm55+Nc+R84ZHD5yg75drRXA4PKjDd8W6m5Tbk7StQf+joBpTW9SJ/p6eiuE0/NQiNwdS9wNTinuhEkBhULLV4gl9V6GhdEm7MTi6BTGPCRnG+qH5tQmlRvEQ7J7qLj8cX/MoSQgSGmEJXM8eCVMfS9GH1zxmFJIHlDB6SNljXoOAs/XtRJyTszv88R8HjHpTvNz0SReqGdL/1M1uTX2BSmylNfnU8h/pHiGCHhL6b9EejXzAZYRz32HUYYnMBBBqPZ3wnehD1vIisGOj2t46iqHPLfJFpGz3sFNVy0FylCDHzGdW7ktDXzBErw31WtYcDu433SqHAvuSQrZnj670N+Um3XbAfbF/xAVEfuJveWvSeeNHgWwlkWg+rXZmovrzmM4oaDjuv8YgA8Bynw1sbEdno1HWkKWAVbpvwr6EhbfjNSPoymU0HcSd3gw3VIgIBH4WV+FoIaWBLRDzUjQ6ltF1uUUiaCEIBRMr/lHG126mo/divBarsQXt3AlsS2+jeqxLF6p8Iz2O6k8VB1vXhQRzyyBr8WEBXi4thyG1t/GWIeeZo+I4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(4143699003)(11063799006)(56012099006)(8096899003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFhRTlo2WmZxOTB1THJBQmgvbTlBUFV0OElxbWFiS0plRjFtd1lkeXNuZml4?=
 =?utf-8?B?ajI1RjY2ZEpJUVhWMFZWMnNxWERZTWVWbjd1a0FjRGs4U2x4TmxwZUUvTXlQ?=
 =?utf-8?B?K3d5VHo3NW9XMU9WSGtLdnFtN0xGQ1VBK2piL0FzbDFFdVg1aWl0LzJTZUdt?=
 =?utf-8?B?VTVQUllqeHQyK1NYcnF3WkF3dm9sWWpUTlB1Mko4MVZ4WGEvMzdvS0RlZWpP?=
 =?utf-8?B?eXJPai9jRTFVM05SVVhQQzlUb0xRaExpTTdtOXV4V29vcnpOQWRoYVhyZGtJ?=
 =?utf-8?B?bzZsa0xRMmFhcDVlbGtNUU9IaC9YbkMrNm9Yd2dzdnF2ZnhWMDQySTJ1aEVE?=
 =?utf-8?B?Y3FYSDVKOVVLOFdhYjZBMlNGaHRKczZFWnY4OUpJRnVHKyszaTFUbWdTK0Ex?=
 =?utf-8?B?RG9YV1V0K2YvWkVTNk8waWhETkJuL21aRU5vbmdTekkxZnlFbGorNWJWT3U5?=
 =?utf-8?B?RExKUndJVSt4b1ZSU3RUc0NZTTc2djhxUS84ekw3ZWtHWFVEdDArb2dtUTQ1?=
 =?utf-8?B?ckNHek4rRnhhNkdBNzZ4UE9PeWR6MURGTnhwZW4zck1YckVKYUt3MWcvbzh1?=
 =?utf-8?B?TUYvSGw4aVpEbTJoSzByOWFRZGtac2xtSEthdTZGL2I2QW9NRVdwYnJobU9E?=
 =?utf-8?B?enF5QnhXQmpkcEVWUU5xZldQV29meEhtZnA1Zm5iNjRTYURrenN4aUlhS3dK?=
 =?utf-8?B?bFJxUTZKaHJsekxzUlZNYnE3ZzJHeGdWWm92WkJtUmZpOXlaSTNlblQyYlB0?=
 =?utf-8?B?LzJaaFJlVWtKbXpoN1JlaVBiTE81aXdwOHNkbzlkdTlHU2JucmJYTUNYZkQr?=
 =?utf-8?B?MjdaK1VMUnIxbWlhd3d5d2hlR2RrNFVISlNQR0tpK0FzUlRpVCt4OVp6WE9l?=
 =?utf-8?B?R0MveTRrMlV4NlAvMWVTYkVyYUZ5cWNCNkN3dGNnU3RwNDR1Q0pIbm9wNVk4?=
 =?utf-8?B?ZmVWQ0k5cjBqbU9ZM3EvTUFTaUlvMUJpZXA5TUlxVjBoalJ1L1ZaUVAwck5m?=
 =?utf-8?B?ZVlkU2hZbzF3Zk8rWU5ueWsxcm1KWFFzT1hyd05hVXJQMnNUVklOMzNXNzFE?=
 =?utf-8?B?eFJmeVp3ZFpQSVd2aVZtdDVtRXAyRHJBVEsxM3o3MVhMK1JyV3M3VmpSMTk4?=
 =?utf-8?B?SzlvTVI3dDREem51ZDhmQ3ZSN3ZKR1ByTXRpMmhibXdPdUZMeGZGRFZDL3pZ?=
 =?utf-8?B?SHpHWGZoa29JWDFjcUlzZU9PSzNsVE1nTzYzcXhkK1YwcUpuOXF4ZU1kaGRI?=
 =?utf-8?B?RkdPb1MzRmxLZFZKSnkvQzQ5bFhPOFAxZUprdWpnRmlqalpjZ0RjZ1Nkd3Bi?=
 =?utf-8?B?V1ZtWERlRUlpTkhDS1NqbXJULzErQU96S0ZsdFpyR3JscmhoZkYwYVlPNnRo?=
 =?utf-8?B?UGlGQmhKc1RDZ2svc3pVc3lEUnhxVlUyeEg1ckhDY1MreXdRR2g2VCtSVnJ2?=
 =?utf-8?B?SGdyWGtGUGdVZHl6bnEwQnpSb0czcHM5S1l3YUt0R2FMaVFpZnlVeVdXMEdT?=
 =?utf-8?B?SVJ2eWxuYXZRTHhxWUxtRHpHeEM0Z0JpSFNzVTluYTJqNTU5anZsVEVNL3g3?=
 =?utf-8?B?UWpnSG16dkxaTDBlRm5rU3N4WHd6Unljek44UUdBN04vVUVUWlpnQlpoZk1w?=
 =?utf-8?B?Tk5QSi9wdFIrV1BxdWQwMzFtbURpR3dFd1Z5c1NNdGJ3Qlc5TGlqZ25nR0ln?=
 =?utf-8?B?YktFbGdRdncwTDhKMU9ubThLM3VPY2ZQc2V1b3pSY2xvajAxeExTa2Y4MC85?=
 =?utf-8?B?Si9CRW1vVnJURGcwR05tTkozN3hZSjFQWW5sNHZQamZ6cGUvN01vbDNiVmR4?=
 =?utf-8?B?ajk2b1FRY2tkQzluZHNudVZZbVBoTGNhVVRVano2OU5la3JnOVJLUEpXVE92?=
 =?utf-8?B?OVEwWmVQNHhYL3o4YXQzcEdFeE5PV1k3WVg2OTRsYnYwY2JleDljeWJyTG9Q?=
 =?utf-8?B?UEJyUDhSc09KQklJRk8vOElSK0QxWkw4ek43UXZIZWVqd01wMmtMblh2UC9X?=
 =?utf-8?B?VEdWcVhCd1pVWWI4OEFLTFBaTmRPUE9FRG5HTER1VjlIYytCbC9KMUZjOFJV?=
 =?utf-8?B?dlU2ek5iSE41cUo5Wll2Z3FoeTdiQnlBaUFiNkMvVHpqSUYvaU05aFJMRWRl?=
 =?utf-8?B?VEJ5TW1CZ0lDcmNveHUzckRMVXpKRk1YSXFxcW01a0VvL3VlUXBneGpGcTNj?=
 =?utf-8?B?SmVOYWJZOEptOEVrcGhOMDEzYUh0NThGbVM1UTY3YmJ6Wm5Ta1E2ZkJoY0FF?=
 =?utf-8?B?bWpqbFhHVkdmeGxwdExTaEFjeWVoNnVEVnlPSnV5dHIvcGpZUGVITkF3cjR3?=
 =?utf-8?Q?HTwXnuSjoFSX0T/hPl?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d46bcef3-0c74-434b-fe9d-08df5aec25e1
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:44:01.1059 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BsyAYkseU6QmmvZQrwR3Xd1wr9id1n4RXKPmREK9pzIMGHKLJKyhyx5u/wvJjBRO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB592442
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------WnjynzArR76LLe6arpWy7XIg
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-12-14 13:50, James Zhu wrote:
> The kernel maps the CWSR TBA/TMA buffer in VRAM linearly from its first
> block through the BAR. When VRAM is too fragmented for one 8 KB block the
> VRAM manager splits the buffer into two separate pages, and the mapping
> then covers an unrelated page: the trap handler can be written over
> other VRAM, and one page of the buffer is never initialized.
>
> Ask for a contiguous buffer. For a device BO the VRAM manager still
> falls back to separate pages when no contiguous range is free, but
> amdgpu_bo_pin(), which runs before the kernel mapping is made, then
> moves the buffer to a contiguous range and evicts other buffers if
> needed. The process has to be evicted and restored to fix up the GPU
> mapping, as for a buffer that is moved into CPU visible VRAM.
>
> If VRAM cannot give a contiguous range even then, the pin fails and the
> buffer is placed in system memory instead of failing the process setup.
>
> v4: new patch (sashiko-bot)
> v5: ask for a contiguous buffer, instead of checking the result after
>      the pin and always using system memory
>
> Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
> Signed-off-by: James Zhu<James.Zhu@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> index c7296a0b284a..13aa33d5a0a5 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1693,11 +1693,29 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>   		 * mapping was set up.
>   		 */
>   		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
> +
> +		/*
> +		 * The kernel maps a VRAM buffer linearly from its first block,
> +		 * so it must be one contiguous block. The pin for the kernel
> +		 * mapping makes it contiguous if VRAM was too fragmented.
> +		 */
> +		flags |= KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
>   	}
>   
>   	/* Allocate CWSR TBA/TMA buffers */
>   	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>   				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
> +	if (ret && ret != -ERESTARTSYS &&
> +	    (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)) {
> +		/* VRAM cannot give a contiguous buffer, use system memory */
> +		flags &= ~(KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
> +			   KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
> +			   KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS);
> +		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
> +		ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
> +					      KFD_CWSR_TBA_TMA_SIZE, flags,
> +					      &mem, &kaddr);
> +	}
I suggest removing the GTT fallback from this patch. The primary purpose 
is to ensure contiguous VRAM allocation for CWSR, not to change the 
existing allocation failure handling.

CWSR requires only 8 KB of contiguous VRAM. If VRAM is full or 
fragmented, TTM can evict other BOs to satisfy the allocation. If 
eviction fails, we may have more serious memory pressure issues that 
could also affect subsequent operations, such as updating GPU page tables.

Perhaps we could squash this patch into the previous one, since both 
modify the CWSR allocation flags.

Regards,
Philip

>   	if (ret)
>   		return ret;
>   

--------------WnjynzArR76LLe6arpWy7XIg
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-14 13:50, James Zhu wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261214185027.390012-4-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">The kernel maps the CWSR TBA/TMA buffer in VRAM linearly from its first
block through the BAR. When VRAM is too fragmented for one 8 KB block the
VRAM manager splits the buffer into two separate pages, and the mapping
then covers an unrelated page: the trap handler can be written over
other VRAM, and one page of the buffer is never initialized.

Ask for a contiguous buffer. For a device BO the VRAM manager still
falls back to separate pages when no contiguous range is free, but
amdgpu_bo_pin(), which runs before the kernel mapping is made, then
moves the buffer to a contiguous range and evicts other buffers if
needed. The process has to be evicted and restored to fix up the GPU
mapping, as for a buffer that is moved into CPU visible VRAM.

If VRAM cannot give a contiguous range even then, the pin fails and the
buffer is placed in system memory instead of failing the process setup.

v4: new patch (sashiko-bot)
v5: ask for a contiguous buffer, instead of checking the result after
    the pin and always using system memory

Fixes: fe5966d4fdcb (&quot;drm/amdkfd: move TBA/TMA from system to device memory&quot;)
Signed-off-by: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com">&lt;James.Zhu@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index c7296a0b284a..13aa33d5a0a5 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1693,11 +1693,29 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 		 * mapping was set up.
 		 */
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
+
+		/*
+		 * The kernel maps a VRAM buffer linearly from its first block,
+		 * so it must be one contiguous block. The pin for the kernel
+		 * mapping makes it contiguous if VRAM was too fragmented.
+		 */
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
 	}
 
 	/* Allocate CWSR TBA/TMA buffers */
 	ret = kfd_process_alloc_gpuvm(pdd, qpd-&gt;cwsr_base,
 				      KFD_CWSR_TBA_TMA_SIZE, flags, &amp;mem, &amp;kaddr);
+	if (ret &amp;&amp; ret != -ERESTARTSYS &amp;&amp;
+	    (flags &amp; KFD_IOC_ALLOC_MEM_FLAGS_VRAM)) {
+		/* VRAM cannot give a contiguous buffer, use system memory */
+		flags &amp;= ~(KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
+			   KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
+			   KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS);
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
+		ret = kfd_process_alloc_gpuvm(pdd, qpd-&gt;cwsr_base,
+					      KFD_CWSR_TBA_TMA_SIZE, flags,
+					      &amp;mem, &amp;kaddr);
+	}</pre>
    </blockquote>
    I suggest removing the GTT fallback from this patch. The primary
    purpose is to ensure contiguous VRAM allocation for CWSR, not to
    change the existing allocation failure handling.<br>
    <br>
    CWSR requires only 8 KB of contiguous VRAM. If VRAM is full or
    fragmented, TTM can evict other BOs to satisfy the allocation. If
    eviction fails, we may have more serious memory pressure issues that
    could also affect subsequent operations, such as updating GPU page
    tables.<br>
    <br>
    Perhaps we could squash this patch into the previous one, since both
    modify the CWSR allocation flags.<br>
    <br>
    Regards,<br>
    Philip<br>
    <br>
    &nbsp;&nbsp;
    <blockquote type="cite" cite="mid:20261214185027.390012-4-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">
 	if (ret)
 		return ret;
 
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------WnjynzArR76LLe6arpWy7XIg--
