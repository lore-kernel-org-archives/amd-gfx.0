Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B42606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 22:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z8VU0+CX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E166F10EE7C;
	Fri, 11 Dec 2026 22:18:12 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013070.outbound.protection.outlook.com
 [40.93.201.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D01910EE7C
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 22:18:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P43plvdxx9fJp1prAufzdqMzFI6RHuEoS6wT+qMAw7qwSAg+3ayAKTj+1YNkHBhUP0GwVL4NcKpDb60ujwZzYPaZkQHgfBVyz21Vra2nX8MWbGX7KCAD03OiIy286ra4LvHoKEfbqBN4BYLHB6o498GPjFeXIZp9SQAgEPwYka+6o2OWQ4KofnGgG089veLDtkxLH4DJUP/UPH/5oCMojKep4jz7a9TVKB9zKENYE5McJkIOHfNxzOP8vOYXme+miuxMMQojn+C+iJvf6QqyesF/deyHfB5iFB81kkHvlFbivUKutVcEyLPurh/7dc9rJEREj4BXju+62622EY2e2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NANCRNEB86wQK/tXF8WbOCE8LdB3MuK+s8Hyek9DO84=;
 b=H40zm/febGbR0ZwKqgbhpJYFi9BDwvcQcgcTwVcWNCCWMUOJCs4sRm9smX6CoQrf/uGTmiTPL92AL9pKNyMXMFIlpdS29R2xR6haG99HIo4i/CzfaWRXuI3HXQJhtOslY/e4MNlmTHYitlN9UivSbEqXXrqSUJe5+2uRyZHMexEfm0RYctkILzsqlpW4M4X/+x7firRch1MFDP3F7e8U9SkoOnBUl09ude6BwaATsfbHspEPo/tr59RNQkxjsk59tzsMBps35vq9V6TmuzT6AO0eoEk2O0NNWRHkiD9neIYWJMPFk8cn08ad1dxwzdzAWasZmcqUYjLbDjdntH3IxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NANCRNEB86wQK/tXF8WbOCE8LdB3MuK+s8Hyek9DO84=;
 b=Z8VU0+CX7t7F8a0tFYQ88nbyMDIPnNZ41+6iPDAVwpjiwhkmNxmsncftcQU0LDKBByMJ387uYa2IpcLVy5itPay98si+4n3+6BrPwPAGBbVu7oKPIUL6g0MM6HOksvUvBFVMllhUkowxnWmQOb0dwRkUmeZyhbU/OzSqzzPvYzQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by DS3PR12MB999241.namprd12.prod.outlook.com (2603:10b6:8:38e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:18:03 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:18:03 +0000
Content-Type: multipart/alternative;
 boundary="------------z07vVWG0V5rH9223BVJZjk2X"
Message-ID: <da28903c-1835-4546-848b-19c9020e7e20@amd.com>
Date: Fri, 11 Dec 2026 17:18:02 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/4] drm/amdkfd: allocate the CWSR buffer in CPU
 visible VRAM
To: James Zhu <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, philip.yang@amd.com,
 Harish.Kasiviswanathan@amd.com, vladimir.indic@amd.com, Heng.Zhou@amd.com,
 Felix.Kuehling@amd.com, jamesz@amd.com
References: <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261207181319.4089368-4-James.Zhu@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261207181319.4089368-4-James.Zhu@amd.com>
X-ClientProxiedBy: YT4P288CA0078.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::11) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|DS3PR12MB999241:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e8bf8fd-c0ca-45a9-75a0-08df57d49f9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|261009223027099003|261021121427099003|8096899003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: iJkmEIVPus9hbwsTX3MV95cIMUI83C3Z2ZqV2sQsx1AjJeSdnvgEvrv5N0hJFgjULdsrFzdIDf2RKECidzEUE77fbMewMTtGbXRER0dp2tgoAOZ6dD0Wp27KBC0WgHBIgr4IaNxYBxKIpzK4bsLM8wF3kFE1infjIz7BIEdUQ3emYKrTjVD9x/6aiVB8dDHg+XD9/HJIbeDjqmHJJeqz4HjoIHgkMq7FPo2Nc2EKrQ4bEFvZwZKd74qIsbk4sxr2RBpGiyisvelMSkXSoUhkHkZiy7BAShRx/8vxxvzT6IgdFM75sq34wGNUF4Jo7CPpeQze6W6azp6A9Al8SJqY8b73RlQ1Soo3lN68bE4m4MWDp1vIUbM/ChN0CsxhJpR0pw+XFhGgaJb9dED7+uK/SqwYMLAhdnGEWDMROG9Pf23VU8Pre7JHfERuNAoWKsM8z0XYuUN4/FSrsOmJ7n9aKxaL1n3ZqUBeYIz0/m2CCWm1hpoEOJ0ffduX8oEreBZpovtDpk86CWHbfpZqmtPZ8ZADzeBQ1LBvDo9tJOh155SrzZ6/33mhEbw9dfetPe02K9tAcbyIsrv7cxO7D0zFkEStR8WO+k/wNRyREjqrFlDkiteGerpkqCjkp6P8N8HyvFAEHpE/Ai9miHSu3It8dMRg2AaBQezSZuLWPEoi4SE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(8096899003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0ZYcU9kQ3M5bWYvUXFGZDFjN1hiZTJjaDJrYUNVVm81MTlnUHFucDBvNW54?=
 =?utf-8?B?Mkg0KzFIUVl2eWVsSEhlbGUzeTRjSk0yMGRkUXk5SFRSdFg1THVWSktOeisx?=
 =?utf-8?B?S3g2S3NReGhLeDFmUkM3bmlpZFBqTHNuZlk0cGlURVp2S1dkWWdaOFBvbWxy?=
 =?utf-8?B?Q2gzZHlscG5JTzI5ZU1nUGVjMW1TRzVlbGNmek00dTFjTlprZnVzbU9ENlZX?=
 =?utf-8?B?N2Y5YzdHTHJ4QW1kQWRaQVVUSDg0RjhUVGxnOGFOZTIyYWUxaTBwU0ZZZkJs?=
 =?utf-8?B?c2k1UTdaOVFCRW1RTVpxTVE1bVk0cVNGMWZqcnBxTkpSVWdycGFockxYYTRI?=
 =?utf-8?B?ajNRMTZhUHhVOGxIL2tUM1NGa3MvRC96THppS01lN1E3cUdiV0gxcXpqMjJk?=
 =?utf-8?B?bENnUk8vWG1IOEl3WmYzWmlkR05TUmk3QWpLM3VBb3BudlNWc2VZaXhsUExx?=
 =?utf-8?B?U3MwOGs5T1RsT0JZNDlINTI2S21iT0Y1bTN6NVVqMUpmZ1F1Y2lGZFVFMTBx?=
 =?utf-8?B?QlVwYTIrWUY5amt2SFVOR2pPRVoyQUlsODVubmJTT0pESElVYVo5YWFuZDBa?=
 =?utf-8?B?clhCNk9xaHUxaVd5R1VWZm5vY3lxUmczVzZENVo0NmdtV3FuZ09uZ2prOUZE?=
 =?utf-8?B?SlpnbjAydWk2eXA3S2liaTZ5T3djbXdDQmczK0tPUGh3MUJ3blROR3VXalY4?=
 =?utf-8?B?Sm0rNDhITHVNVy9SSVVzV3IvT2xXSDJvMWZIdVVsb2Nrd0FsUUhhdmIyaWls?=
 =?utf-8?B?NkgwNEFuTHd1dW9wQTR6akF0cGhtRUJJaEt0Tis3UHByUFBPZlRtU0hmR1c1?=
 =?utf-8?B?d1BtaEtWUTg1TFZ1N0xKWFJvaFZmcm9FQUxxRUNERzhPN1NrZnJkaXNzajEz?=
 =?utf-8?B?Wm9sZGxrcGxHU1VTeUIzS0pxQklWSEFTUzhYcGphTGkwWktya1o1UzRCdTVX?=
 =?utf-8?B?VlpCamJiRk4wcEVUVUZqenVBcEZqOThRUjBxRVNITnRobFM3Y0EvYUUzTVlM?=
 =?utf-8?B?VEFzeUNUdTNUYkhVRjdiT1Vvbld6Ui9vYUZ5UGl6aHAyeG9jdzRudVVvTzQv?=
 =?utf-8?B?YitkYXVFTlBESUZ0NkxQWWwzS0NwMWRFK2lhbzJwZ0RDR2Y0LytYUENkOXRx?=
 =?utf-8?B?VkxnRGNxZDBZYjdZNjVNemFrelVTb3NxQldScUFtYTU3dFBScEZvWlJoZ3V3?=
 =?utf-8?B?bFZqN0VDUkwxSDhrVzlkL1BSeTN0WFM5MlhBZkd3Yk1iZG56K0EwREJscWhF?=
 =?utf-8?B?SUdFc0xrMVppUTFjdWxSS2Y5aHBoaTVYTkp4QmhrRWJUR0ZjTUFoa1ZoS0R5?=
 =?utf-8?B?SzJxYVVNUXdsdEdWTzFJMXVqeTI4RGxzQ1I3L1NWM2NFQ1FBQTFqM2VKRHRy?=
 =?utf-8?B?ZTdoeUZYNXZhblFKc2Jsd1Z3QXo0c21yT3pRV2g0UzBvUThkd1k3c3d2Q1BE?=
 =?utf-8?B?VG9lSjgwRFpZZmRYbC9QbjhlWlM1dHg3dzkvOWdZWE9QbDExa05YVEJHTnQv?=
 =?utf-8?B?bytDczlFc2pwTWpvTWxzbFlTd2JDc1pkSlk2R2pMZGJ4cHpsdTd6RGgralBM?=
 =?utf-8?B?UGhjZ29jaE5Hb0loc1JFU2VxVUxUK2tQRDVqWXdmVU5qY0piSjlCaDBQYmFR?=
 =?utf-8?B?UHlXUUkvOEFuVmlqMytxcDNDQ0k2bk1wTGZ1SEVnVU0vcHJGeWdvNmx5K3Vy?=
 =?utf-8?B?YWFjaDVTZkRvM1pNa2ZUUEFIZEJFdG9RbTIwclI1LzI1MEdmcHAvekR3VDNO?=
 =?utf-8?B?N2h1TDNFWXAxOUQzaVcrQmNhRUhxVUgzQ3hWZUdBKzdDc21WRVdTSlhjbE5N?=
 =?utf-8?B?dGVGckdic1hmLzRmU1lDZHowcmtNWkpsVzRBM0Y5M0VSQU5pNnRlM0hlWEo5?=
 =?utf-8?B?aEExQzB1Z3hjYjN2djBVZkF0NHZ4T3FGN1JlMldXdG5lUU5kcTJraElaZVFp?=
 =?utf-8?B?Q1NWRXJrTGN5b1BMTlRXQWU4S0N5REFRSkxxWTkvbEtvVGJXTnI1dTBweW5w?=
 =?utf-8?B?QzBrTUVwS0pNallSSWRsMzFEaWpXTmNQL1pZSzRvRlZKMStSUHd3cTVPSlB0?=
 =?utf-8?B?WEZDQ1BpVzJSSlZNSkRzWE5vSjhnMjhrTElqNHdtbGRaK2EydEh1ejc5MWdL?=
 =?utf-8?B?akx0blk0UjdsTUw3NTJMT3ZXV1djaTllSm5nV0hiMHlqdkRtK3Bwa0x4Mnov?=
 =?utf-8?B?WjJTZDZiNmQraHRxWER6c0l0Q1hBMzdIWXl5MmRtOTFpMHM2cUxTK2gxbHVk?=
 =?utf-8?B?aE5CdXBzNDFPYmpSczdnNFl2TGViQWI1UzlaV1gxZ0YyUWJiWnRKRFVuOEEw?=
 =?utf-8?Q?uIn75xXdz8Ub3PtdEk?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e8bf8fd-c0ca-45a9-75a0-08df57d49f9c
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:18:03.3734 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jDDob8B8qHBJ4ySvKKruSJWSY47THyNxOVtls6HhP2953n2QwylY189aLCWiis44
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB999241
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------z07vVWG0V5rH9223BVJZjk2X
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-12-07 13:13, James Zhu wrote:
> kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
> VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
> visible the buffer is placed outside of the visible part and the GPU
> mapping is set up for that location. amdgpu_bo_pin(), called to map the
> buffer into the kernel, then moves it into visible VRAM, and the process
> has to be evicted and restored to fix up the GPU mapping.
>
> The kernel always writes this buffer, so ask for CPU visible VRAM from
> the start.
>
> v2: new patch (sashiko-bot)
>
> Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
> Signed-off-by: James Zhu<James.Zhu@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> index 0f1a132ade3b..b9a94237d3c9 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1686,6 +1686,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>   		ret = kfd_process_device_runtime_get(pdd);
>   		if (ret)
>   			return ret;
> +
> +		/*
> +		 * The kernel writes this buffer. Ask for CPU visible VRAM, or
> +		 * pinning it for the kernel mapping moves it after the GPU
> +		 * mapping was set up.
> +		 */
> +		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
>   	}
>   
>   	/* Allocate CWSR TBA/TMA buffers */

--------------z07vVWG0V5rH9223BVJZjk2X
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-07 13:13, James Zhu wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261207181319.4089368-4-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
visible the buffer is placed outside of the visible part and the GPU
mapping is set up for that location. amdgpu_bo_pin(), called to map the
buffer into the kernel, then moves it into visible VRAM, and the process
has to be evicted and restored to fix up the GPU mapping.

The kernel always writes this buffer, so ask for CPU visible VRAM from
the start.

v2: new patch (sashiko-bot)

Fixes: fe5966d4fdcb (&quot;drm/amdkfd: move TBA/TMA from system to device memory&quot;)
Signed-off-by: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com">&lt;James.Zhu@amd.com&gt;</a></pre>
    </blockquote>
    Reviewed-by: Philip Yang <a class="moz-txt-link-rfc2396E" href="mailto:philip.yang@amd.com">&lt;philip.yang@amd.com&gt;</a>
    <blockquote type="cite" cite="mid:20261207181319.4089368-4-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 0f1a132ade3b..b9a94237d3c9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1686,6 +1686,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 		ret = kfd_process_device_runtime_get(pdd);
 		if (ret)
 			return ret;
+
+		/*
+		 * The kernel writes this buffer. Ask for CPU visible VRAM, or
+		 * pinning it for the kernel mapping moves it after the GPU
+		 * mapping was set up.
+		 */
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
 	}
 
 	/* Allocate CWSR TBA/TMA buffers */
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------z07vVWG0V5rH9223BVJZjk2X--
