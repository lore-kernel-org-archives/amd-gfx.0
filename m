Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF70606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 16:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iX2f8/ZA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F023113238;
	Thu, 17 Dec 2026 16:50:36 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010058.outbound.protection.outlook.com [52.101.201.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAC84113229
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 16:50:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j1kwbpydp4E5YLpiuWu5MKafF30i52SSDUFrVeeN2IwewSJ3nSmy0PXtnbEh/UPd4aPcIm6s9Ru/eZDbl4xnp8hZxgJb8i3lq0AdHfFhpN6g+11SYUNHTg73RHyfCBKgpj0R8py2VxZVpFcQyZtfK9WB52zU+zySvGAjuFyJhCS/d3V1M9lrSaJpuWxUuKefLR5Y+6rM5/etUiEat8j312oCjtx9hJU/fG7FFxbbZbauLIg87Hf8YhoG1xSNgpkNRwWP+hkscLKI2yw4qy91xOtQAiZlqAgPS5ik/b2znjkUm8nF7YIi0uteBpwn0eYM36mNcxTloYP7o1mwo5BcpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c7Balkdj2AL4sbUCwO/Ejfc8ORpxv+OZb+aS6P1xRQU=;
 b=BmDUKZmfeFiDjZyg+XjhJsTislb1ytE6PX6GOGaWmQwgfKP0FdDOkgRtab43lvLBQSOZLuRgDybvoTrgZ8ZP0qQ8aUDzebsA0dmfqw07ENyCGa8iaWRAJi3WeKf7ub0y165ukDKf9vJ2+XhutdRftVyxeXs786ZTCMD3AEGYuWPTKqrjtbImmvnP9mGSo2bP5EUjN7UHg0vU6BEqx6iF5AdsnzK4kuRFGPU1b3Z/v/4QVuCvRroV8mmMd41aUC5Dp3W4v1GTv+ltxL/AA1I5ABlbwbPPxUcJ9KiFmfVxGfEEyNgwUJzngQg1rEozXv4fvsdbWOVbkib/fM4JlzpSjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c7Balkdj2AL4sbUCwO/Ejfc8ORpxv+OZb+aS6P1xRQU=;
 b=iX2f8/ZAlAZnhwKiz+t8S4Usc8yaHJgmII36S03Hi1SxEpJys+SlrikZvjnyzhADrvFsqJGGbB566sIaO+RkP3fgzGFybYs/6F/6K6jzge635wMAmI7RmHjLwRCM/k9vvLf6qjW3ivX7fESkBJL/BpT+rndJms7F8nKMRrgrG2I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by PH0PR12MB8823.namprd12.prod.outlook.com (2603:10b6:510:28e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 16:50:18 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 16:50:16 +0000
Content-Type: multipart/alternative;
 boundary="------------7r90dWLBy5YduKDJoTZN6TxT"
Message-ID: <8e3905f4-bae0-454d-a52e-45db148d0caa@amd.com>
Date: Thu, 17 Dec 2026 11:50:14 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] drm/amdkfd: allocate the CWSR buffer in contiguous
 CPU visible VRAM
To: James Zhu <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, philip.yang@amd.com,
 Harish.Kasiviswanathan@amd.com, vladimir.indic@amd.com, Heng.Zhou@amd.com,
 Felix.Kuehling@amd.com, jamesz@amd.com
References: <20261216152906.417388-1-James.Zhu@amd.com>
 <20261216152906.417388-3-James.Zhu@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261216152906.417388-3-James.Zhu@amd.com>
X-ClientProxiedBy: YT4PR01CA0173.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:110::14) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|PH0PR12MB8823:EE_
X-MS-Office365-Filtering-Correlation-Id: f3487e5c-23b4-4483-ad6f-08df5c5dd390
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|4143699003|11063799006|261026140227099003|261021121427099003|261009223027099003|261022105027099003|8096899003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: lek+nHjA4rGoNHD9izPRxiFX1y7Wc5gl9gb+kkU2iZfM43+WORPxM/x+ctlinihVbkiRt/Y5QduT8vdXU6g1iBtYx+TJw5hhGXXBy7MJoMfhE9GwMkKCgABBYJY7jvTZcHjbMWVzjg1aOYJBcoMsrVCvVdlYXnsjbpFZIPfAJyWExGCtnTIjV10Ka15SrHqDBAOfsLp0XfpzBa2YuVL4CYm3aIy3ayMrFfpvnGtQ0qYhiQcXWnuQQU4EPBoAdN6v2erwGU6/Z4fhNZkq24Nv6ToKFivEl8ARGENcebjfBrldrduzutrhke7XkJ9ygGNthdEf6MkNRmRYBexj1VHFSWOhxFLL6bp6YHPpehmg/BE4dB/Bi9PHM5WMsGxSAkqk9qDQmBGmysBZtZ1hUwr4hcw5o+PdHdyq0JKjiYHanuvah1F+0HChkJbgVJxSdhVAmTuHlClVTAJ7vleA2XjkVqmxlx+W5+MYdUbqPj4cFndHkYCnHe7k7ng5Aw3Dsj6JphxOkd8zpCyMOc6V0b49vFB8rNTPfjtgYs4nawMkytRKoc4GnfgwcMkSLgHE/Gi7bp4slo9ExzTM4NUYzFEA5/Nk4UhdlquqHe7iH5VTbq9WKTw8CwKQv1INRigeyNVk/ceAzl1j557XZc/ImAQLP3AwFBPaszkcRBxpB3Q4hg4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(11063799006)(261026140227099003)(261021121427099003)(261009223027099003)(261022105027099003)(8096899003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHZObncwcU9JcG5qTW1DZEdtUnZGMDZHOGdiYzdkdlBKRnl3cVNkQ3RNa2FS?=
 =?utf-8?B?MDlOYlRVUGQwMlpsWElLNkFPeWFHbEE0ZmpwcllBQ3JjTXgwczhIWjZTdTJ2?=
 =?utf-8?B?aURMV2xBOUg2dHBMazdvTFoxZ2k5NmNwVjlmYUhGSmNxUmErbVVEM2VaNlhU?=
 =?utf-8?B?enkvRCtQVnZReVdjbFpFY1BINWFMb242OFFpdHBQUExDQmhiVTg2L2svWmx4?=
 =?utf-8?B?SEM1ME9FS1c0ZW55ZzF0TjZNOFl0NkUxLzlSeUtRcGlsSUlBdzdaM2hvUWJa?=
 =?utf-8?B?K2syRlZNaWNlVUovNUNicHNVMjltK0NtNEtMbXh6NllIdkttYzFSL1hTNXps?=
 =?utf-8?B?aTNvWVlLWDRjM0FZRGNLRW9lUUNmRjNkUUdpcVg1SFA2M1dFYzV0eUJia295?=
 =?utf-8?B?R2wvYW0yVThMWUdwdklRcXFnQVdkZnZNM0lhcml4SG41Wm5TUDJFQVdEZFpn?=
 =?utf-8?B?dVJnUFkwT1BweEt0bDg0dGo4bUdpV1hQUTZ3aGM3MVV1QS9UWCsrOGZnbUxy?=
 =?utf-8?B?NDRVUndubDdkY282SDAwQ3cvemZyckh6T3VUOEFyMCsyY1dpTTE1T2hia2xV?=
 =?utf-8?B?TVFXbXZJeUlIcDg1dnFoQkdvQXhxY2VlQ1NhRkI3RmVJRTZ5SHpVK25nYnhK?=
 =?utf-8?B?ZExpREs3NnFid1Q0MUM1STFDU0tOVnMrT0JZZnF3dm5HcVd6Y2RKSEs1K1B3?=
 =?utf-8?B?SkpyRmh4MFZtLy9qSTZHM1BXNjBCQ3lpRVNRZ3RXdU41WHJhdzF5MUNxaUZB?=
 =?utf-8?B?ZlFKbVovY0dWYi94VFhVbGQ1eHk0WjZxdThCQjZocms4dVpXWkp5RitWbGtP?=
 =?utf-8?B?cE42YnpzOU14Rm1YRnpaeXM3d0tmTzNpSTg0djRrNUhCYVEybU9hMzhwcnFk?=
 =?utf-8?B?VkRJOXdxR2VmTExqdWZrUzhmYkx3NkFaL2podWV5Vi9Rdis4U0NpWEc5RlUx?=
 =?utf-8?B?WS9Jam5IdVVCS0RYM0IzRXpjYTB1OHRFSDhyMW0wL3JiZVdmQ1U1bVQzSFcv?=
 =?utf-8?B?OUxBRzQrK2w4aDl0V3JqeFZnL2NiNjFNOU5yQkFXbzI0cVFmT2RFQTJIRjhp?=
 =?utf-8?B?emlncTBvK0dMaWdHbGxqTmY0N1RZSUNPQm9VNlJCK3ZxanVvYUdjam9qb2Mv?=
 =?utf-8?B?L3RVRC9DdGRsdy9yQVJxTDdSUGZpLzgwZ2trMWw1N3BNL2pIQndMeEFDWVds?=
 =?utf-8?B?Z3kyNnVRaDJFdm1jYzZaZklzVlY4VEZnejJrZFRzRGtOdjNIVEhJdWZEU1Mz?=
 =?utf-8?B?MWd4OWl2UFdTOUtOc0NZL0JZRDdvanZvSnlIUVZjaTlhTzJ0MjdHeVJ4UGtX?=
 =?utf-8?B?NnNTL08rbnZrSDNSM0lFUU94TEFmWk5iUVBUSzBrQlFVaE1qS0lDN3B5Zitk?=
 =?utf-8?B?TW10RUIvSGxiTkhtVndTSnEzanNsRmk5Q1dXUGpxL2pLeGh6SU1RTzhxb3BO?=
 =?utf-8?B?QlNWdmY3cWM0Z0lOb1c4cmZHY3Qvci9VdFhXS05uYjdFcWJ6eHBpMTJnY3lE?=
 =?utf-8?B?aXhtQzNEMXpyN0F3V3h1TEVpOUxiZS8raktlcXRNTTI2Mm1zMzV6NElGbEMv?=
 =?utf-8?B?a0tjNFN1MWFqYTRmbDR2TENBTGlOcS95eUtnYlZFVkc1d09FbGJnYlFFU3BL?=
 =?utf-8?B?SFZSOUpGVzRjYlJwK2g3VjhYbzZvSkg5MS9VZWx0bVZoS2Z6Tjd4UHlTTTAy?=
 =?utf-8?B?c05ra0pHcHJ4enBORklSL2UvK1lxcVhjNHYvRGNIRE5zaUw3UG1scitJR3VQ?=
 =?utf-8?B?ZmRxdGcrZVE5UkhjdXQ0K1NGRHo3eUlKMW5TWitHSFZpUHU5YjlGeHJySDNv?=
 =?utf-8?B?SFVyYmlxNHBURVJldDBXVW4rSTIwS01JWG9IbkZGU3lNa3NBYldab0hvcmMw?=
 =?utf-8?B?aER5dkRQVmdHUkQvSDFKNDNtM2JZZDg0aEkxKytpSGZEaXFIL09lc3JXZ3lu?=
 =?utf-8?B?U1UrRlhQNFhjTzBXcjNiTXpFOXNyVUpYaEkyRWZrYmpRVHpJZmJycDNmaUpK?=
 =?utf-8?B?T283ckd5eFBpSmhWdmRmZGtWQURldG9aZTUyS0trOG13UXZNc01DdzVsejBP?=
 =?utf-8?B?TS83M0NlTllnMnNDaDRicnJCcGF4aTVMVnpVT3hnVE9vSmNIQVZPOFNWMlA4?=
 =?utf-8?B?L0NaYkVXUkVRZ3JHSU1uOVB2RXYrNXdJQTB3dGRGU2FETWVXVTNBa1Q4dnhW?=
 =?utf-8?B?dVZ2RVU5UUFMbGJGZU9qR21iMW15VDB0WGFqdXVOdEdzcjN1Qk5LYzJDY2dk?=
 =?utf-8?B?WHYyVXFJK0JRN0paZE1FTHg5em05TnI4R2ZFRmo0a25qMjJlbnQyc3JEajNa?=
 =?utf-8?Q?zwbPQoal6UI4xhMkdk?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3487e5c-23b4-4483-ad6f-08df5c5dd390
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:50:16.3065 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0KBiq26QVlyYm3c1i7dRUJJ2Ti5khd5mRI1BOmvTN4+mKDYu7KNb+/LnjxV5RXHo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8823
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------7r90dWLBy5YduKDJoTZN6TxT
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2026-12-16 10:29, James Zhu wrote:
> kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
> VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
> visible the buffer is placed outside of the visible part and the GPU
> mapping is set up for that location. amdgpu_bo_pin(), called to map the
> buffer into the kernel, then moves it into visible VRAM, and the process
> has to be evicted and restored to fix up the GPU mapping.
>
> The kernel also maps the buffer linearly from its first block through
> the BAR. When VRAM is too fragmented for one 8 KB block the VRAM manager
> splits the buffer into two separate pages, and the mapping then covers an
> unrelated page: the trap handler can be written over other VRAM, and one
> page of the buffer is never initialized.
>
> The kernel always writes this buffer, so ask for CPU visible and
> contiguous VRAM from the start. For a device BO the VRAM manager still
> falls back to separate pages when no contiguous range is free, but
> amdgpu_bo_pin(), which runs before the kernel mapping is made, then moves
> the buffer to a contiguous range, evicting other buffers if needed, or
> fails.
>
> v2: new patch (sashiko-bot)
> v6: also ask for a contiguous buffer, without a fallback to system
>      memory, squashed from v5 3/4 (Philip Yang)
>
> Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
> Signed-off-by: James Zhu<James.Zhu@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> index 0e41b9f566d6..ed0d840d2a7f 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1677,6 +1677,16 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>   	else
>   		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
>   
> +	/*
> +	 * The kernel writes this buffer through a mapping that is linear from
> +	 * its first block. Ask for CPU visible VRAM, or pinning it for the
> +	 * kernel mapping moves it after the GPU mapping was set up, and for a
> +	 * contiguous buffer, the pin makes it contiguous if VRAM is fragmented.
> +	 */
> +	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)
> +		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
> +			 KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
> +
I suggest removing the additional if statement and setting all three 
flags together in the existing VRAM allocation branch. The explanatory 
comment can be moved above the existing conditional.

         flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
              KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
              KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;

with this fixed, this patch is

Reviewed-by: Philip Yang <philip.yang@amd.com>

>   	/* Allocate CWSR TBA/TMA buffers */
>   	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>   				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);

--------------7r90dWLBy5YduKDJoTZN6TxT
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-16 10:29, James Zhu wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261216152906.417388-3-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
visible the buffer is placed outside of the visible part and the GPU
mapping is set up for that location. amdgpu_bo_pin(), called to map the
buffer into the kernel, then moves it into visible VRAM, and the process
has to be evicted and restored to fix up the GPU mapping.

The kernel also maps the buffer linearly from its first block through
the BAR. When VRAM is too fragmented for one 8 KB block the VRAM manager
splits the buffer into two separate pages, and the mapping then covers an
unrelated page: the trap handler can be written over other VRAM, and one
page of the buffer is never initialized.

The kernel always writes this buffer, so ask for CPU visible and
contiguous VRAM from the start. For a device BO the VRAM manager still
falls back to separate pages when no contiguous range is free, but
amdgpu_bo_pin(), which runs before the kernel mapping is made, then moves
the buffer to a contiguous range, evicting other buffers if needed, or
fails.

v2: new patch (sashiko-bot)
v6: also ask for a contiguous buffer, without a fallback to system
    memory, squashed from v5 3/4 (Philip Yang)

Fixes: fe5966d4fdcb (&quot;drm/amdkfd: move TBA/TMA from system to device memory&quot;)
Signed-off-by: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com">&lt;James.Zhu@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 0e41b9f566d6..ed0d840d2a7f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1677,6 +1677,16 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
 
+	/*
+	 * The kernel writes this buffer through a mapping that is linear from
+	 * its first block. Ask for CPU visible VRAM, or pinning it for the
+	 * kernel mapping moves it after the GPU mapping was set up, and for a
+	 * contiguous buffer, the pin makes it contiguous if VRAM is fragmented.
+	 */
+	if (flags &amp; KFD_IOC_ALLOC_MEM_FLAGS_VRAM)
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
+			 KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
+</pre>
    </blockquote>
    I suggest removing the additional if statement and setting all three
    flags together in the existing VRAM allocation branch. The
    explanatory comment can be moved above the existing conditional.<br>
    <br>
    &nbsp; &nbsp; &nbsp; &nbsp; flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM |<br>
    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |<br>
    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;<br>
    <br>
    with this fixed, this patch is<br>
    <br>
    Reviewed-by: Philip Yang <a class="moz-txt-link-rfc2396E" href="mailto:philip.yang@amd.com">&lt;philip.yang@amd.com&gt;</a><br>
    <br>
    <blockquote type="cite" cite="mid:20261216152906.417388-3-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">
 	/* Allocate CWSR TBA/TMA buffers */
 	ret = kfd_process_alloc_gpuvm(pdd, qpd-&gt;cwsr_base,
 				      KFD_CWSR_TBA_TMA_SIZE, flags, &amp;mem, &amp;kaddr);
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------7r90dWLBy5YduKDJoTZN6TxT--
