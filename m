Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999DE606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 22:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XfoYVLP8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B57010EF82;
	Fri, 11 Dec 2026 22:19:00 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010054.outbound.protection.outlook.com
 [40.93.198.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7C7410E3E9
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 22:18:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B20WbigJMNr6BhtxxavR6q9a8tjw9G/GRb81zHY9C0MdbH9u9lqNuzw+kHgW+BJa/TU+i29lV5EHfgfBx0/JVPgN5sNjaEaHzbYFIvkNhNAXwS9I+jWhWJ74LqlvVmikd2iWYpmrFhxYdhLIN6oB2abFS3qJ+i2VpjHB14YaJ786P3FDaz8vFiAsEOSHDXLAjplSOVo6PqMEtiE5uAUPl/iFVm+Vm7BLZKPrs/aKyNC6ntleljru8uIzBQRRgV45HZDXzuWcHSYi+aNpMPmkA6xMhKl1/drGDq2+9rAt/yU8RgFMchM4a9L7fH66I4WOtu9AjHE13RdPxhT2WQYquQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SEldQ5t+wyArSAZnoBtiTpMLZjYQLBWDD7pM7V0wCG8=;
 b=tQXpu4YCLIKw3jIIGI/evYVS4daekppHJRDTHtHJ3+X90UzG6u/5bnhfnreWtMnACyIJODQufESld4o4mrS6d/fbM0F2McNXWmFp4HX2fMNs0vGGg8AN+e6t05XU4bstiuyf7Vfa5D1vUQLA3rk5nyzYbTraRNRCZ68Zn7V3yWv+8UrRi/BCeQ6QOEmffhxd46gPMmxDCgCp5UDJjOyPr4PxhjJVsSmAOcIa+TiWFsFcgbiBk1x2YUFOf7ibee1Cbf8DJ7seuVimfGHQTud9H/GTRdab4QBVMdY4g7y8ZqeKgt9vkdnSS3nc2NNeO0qr4KFP2fOgVJrvci5dtXx4fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SEldQ5t+wyArSAZnoBtiTpMLZjYQLBWDD7pM7V0wCG8=;
 b=XfoYVLP8XemQWyz/rZKzNeN/4amOXLxHM6AmU/CEA0ZVdcojBbXK6SI6pmWBGS0ITsF4precBI07iYrlHWTqsQi/z3w7gfsOYLFSrLcHgTQfwGvcfE34+0Kdu7UGZP/KrXYeaZ05SQ4XIU+kBMKiWgMXl1X6YTiHNxascnwAcSw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by DS3PR12MB999241.namprd12.prod.outlook.com (2603:10b6:8:38e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:18:51 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:18:51 +0000
Content-Type: multipart/alternative;
 boundary="------------t7dhuzG2ztnRc4S0WGhSGffl"
Message-ID: <af0d6cb1-f6eb-4498-a4d4-66b0274ee9b9@amd.com>
Date: Fri, 11 Dec 2026 17:18:50 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] Revert "drm/amdkfd: move TBA/TMA back to system
 memory"
To: James Zhu <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, philip.yang@amd.com,
 Harish.Kasiviswanathan@amd.com, vladimir.indic@amd.com, Heng.Zhou@amd.com,
 Felix.Kuehling@amd.com, jamesz@amd.com
References: <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261207181319.4089368-5-James.Zhu@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261207181319.4089368-5-James.Zhu@amd.com>
X-ClientProxiedBy: YT4P288CA0085.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::16) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|DS3PR12MB999241:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e4cd7a3-87d7-4374-b7d1-08df57d4bc78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|261009223027099003|261021121427099003|261021123027099003|8096899003|13003099007|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 63IPvmJtJBsP1upOloAWBBEsxcXoMiJbUqKP/JRxgBFVwSVUUi6+cOgN1melx+J3+iM8Y77kDyKvVRRa/Tu0Skem+s5j3bk61DP8HaIMGv7oLcKNoOfcVYUDaxtnc+ZPMomvVNNXN+Tt9+9uVP1QbP85rU6JwM0nFDRt+5mDz4vpNreiIrr4d9JgsJQnE+uaFEWaDS6zgcJlA7s1myW7DW8LlIpSSJgJH5nPseLQnwPJU2dMsG2DLSIQovi8BVTlMJSZUQ5XNgYbL9xCsHclfXnk2I0djUmVXR0VEz6RotxeelNBoG4+mvDXr0E/Uz9D01YcQsPzA+BfEq2rG4U3nmJkPrCU1Svu+abDDpO+SzZ2nc5Tc5yBWYzq8W0ob+MEzkszQsc7I1XoN4ycheWB4embAopuMZ5Zz+IWVMTKxBwfOkUouE/pkPBfFmWT5NySTdFbIKGGtSCswNbTaBWZvgd70u6uQKVhaAfAcKIo1d3J40pzyirPlbWxgewE191r+HWI0r9ubwrucb4EODHFmXSd3UmfC/Wqm4GmcTKDyi2IzdT/WhZQjwYEcuqv8MFW+xRBoSfvk4PGW2zWEqQcYENuxeIymyxXB75TdeIZJhwcU179yOt4sMWJxEzjv/8g
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(261021123027099003)(8096899003)(13003099007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WU1qQlN1eTVKaVZYa1hBRGtway9XZjdvNlpWNzQySEJ5TmFVbm9sTFpEazBD?=
 =?utf-8?B?Vkw4QlJocHQ0WXZtTVFnRGdjWVArU05RSldDbEU2TSs5SlFVL2lpSEs4OW50?=
 =?utf-8?B?RDcvSEVteU53R0RkUDNUOEswT1lGNjJDcWxwRkdQdjZhUGoyWHpXaEYzNGY5?=
 =?utf-8?B?SE9teGlEWWkxSi84UEFadktZY3JUVG1oMkhNL3J6K1FmZjlOVVVKMTA5RGxX?=
 =?utf-8?B?QjhYbnZWWGdPWTVvOUF3MnZVa2NyZnZvYWVIM3NjVFZmbGt4eHRDeTN5TlhY?=
 =?utf-8?B?MmNtU3FLbnhFK3RNV25iS2RzYXNkTFRCWU1IVFQ5RjJXdFZ2NHg4WlZQL3NR?=
 =?utf-8?B?OUNoSU9NWGhMTnp4TXJsRFpVVEZsdzBOcXozRExOUWIzUVAzb1d4YW9zNVp2?=
 =?utf-8?B?SGlLalFUVlZCdnlLMExWR243dnJ2SkRuVFZjZmdTZDdMMlNCbDcrZ2lnZGRm?=
 =?utf-8?B?RzYrWVNhczh2YW1aSmxPaGp4OFdqQ3BCYS9lbERQV1J3eWhHYVR0NlZQY3FG?=
 =?utf-8?B?OUYwOVJRL3JPU0ZyczBqZExRbTN4NlBaQVBvQVZUOWRualVpL0h6YzRXMWVB?=
 =?utf-8?B?OVhGRnE5b0puMmRBLzVjTSs4SEpnc3huVkhkTGNLa3ZUdzZQUlRRaGpRS0px?=
 =?utf-8?B?V2dleStiSHc0eTZPZEpxbVpvSDFXby8rZnV6OEJHUHkyMmwxQlAycm5WeVdU?=
 =?utf-8?B?YVRsZXNQK3BRSmc3akpMbXV1Mk9aeDg0dGljcHE0U09QNXpLekJTSmdsTHQ4?=
 =?utf-8?B?R3A2MXJvZGpDc3Mwb2xXNGF2OWpOSTV5azJUTEw3ZlFsSTQxcUsydjN6dTZm?=
 =?utf-8?B?NW1rZElua0VTT3MyZXVNdUlKQm5vendyd25ObWxiR2xVLzVGeExyNGlZUFRl?=
 =?utf-8?B?cDRTN3AybnR5ZzJSN2ltNGsrWFFvbFRKZElGenRpbkV0MHlBTHByZHRkYnBo?=
 =?utf-8?B?VlhEbmx6SFZZaDU4a3BQK05iZ01oK29hajNzM1BWVldWVVJHTkhxdzhiMVNV?=
 =?utf-8?B?YS84aHVBT1lUbitJc1ZWRHdRcFFXWmU0R2dmUXVKOFhxcVRXV1NjaTF0dXRQ?=
 =?utf-8?B?UnlSaHJjeHdMSFhUb0xXdVBSMi93ZEJvQ2VET25HNFhSZWk2VXRaRFVoYWY0?=
 =?utf-8?B?NEUvK255cEZGMmgvRmpySlJCdTV1dVFES0RyaDJKRFhUOWorU3FubmpkcWhv?=
 =?utf-8?B?U0QrSTRJT3BnMUphUFhNcnNhRXpqeWY3cm5KeHNRTHZsV3ZSbUFPa0hnT0cz?=
 =?utf-8?B?NUM5dno2YkpnU3BOOEdYQjVCakhXT2tYWmZQTlgrUDBLcVF1T25kTElHNVlX?=
 =?utf-8?B?b1JuL3ZQQTRZeXVLY1JtRmFyNVF2VEg4TDc2OHhsZ1dDdEVWWDd4WDZCeExF?=
 =?utf-8?B?OEZqMjd2SlZ2a0dGREcrWTNCVmViNzU3Y1BEeFVjRStZMUJhWFcxZWo4NVJB?=
 =?utf-8?B?S1kvZnFaN0F4R2pOYnlkV1l0TXlHbGtpWXdxTzBMcVJaV2JPWHBid2xYQWZr?=
 =?utf-8?B?T0FRUGY3RVNSOHZoWlYvK3hWUmdjd3l3L09oNTFLYU5jTmt0WkxqVHBrYnVL?=
 =?utf-8?B?SmdrUEc0SktsUjgwSTdzYTBGVGJvcmVWa1RHbEdWL3ROQ1FPTFIzbW8wc2I5?=
 =?utf-8?B?aHNQYkw5c1QyaGw3cUZzdzdmVXEwaC9mNjQwTHd0RS85dERKaDVhVHlOdWx3?=
 =?utf-8?B?QjNBOGp5Y0swUzhuUGNYT1ZvZ1pLdW9BdG9pamJGbGNzNHNFa3diYlI0UjVX?=
 =?utf-8?B?ZHV3eEtERHMrTE5EZExGanR4M0d1YVlZUlhuQ3JBV2ZqU1F4MkJ2cmIzRmVO?=
 =?utf-8?B?RXZjcVJHL1ZGRkZjS3hFNE9hby85OXVRcUJyeDRBb05DYldQRGRHT3pxQ1NV?=
 =?utf-8?B?MzhiaE12ZjVCNEQvSVFHSVcvN2NmbTk4bzJ5VTcxNFJ5U202TjBQcXVEQnI0?=
 =?utf-8?B?ZHVoTkdYSlVFQzk5ajNiSmd2Y2MweWlYczJYWXIwaUNRYmpkS1Zjd1hhN29B?=
 =?utf-8?B?dUdrY01LTnh5NmVES1NrZ2p4UkIyRC9UU1I2SnZYMkJNR0NaU1I4WjA4bzFi?=
 =?utf-8?B?RmFTMDNCM1g2cithLzVyd2JINzVKZDgzTXRhSnJGbHdJRERGZWw5M1Iwb3VL?=
 =?utf-8?B?WG9CbEp1MytUWVY5V1dYNUtLOGg4K0w0K1p2Snd4cVg5VU5yZWh2T25hWmxK?=
 =?utf-8?B?RlNaRDkxcEpzMTdGZlVLMlR0d3BadnJPdXEwR1VYWHRFSnFUKy96bmtLcThn?=
 =?utf-8?B?VkVHYU5JZ3pQWXk2Qk0xWWp4d3NkVVloZzBvZFlMdVJhQkdHcUpLVlVRL0l4?=
 =?utf-8?Q?+0ooq8T/cIpB0lUlI9?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e4cd7a3-87d7-4374-b7d1-08df57d4bc78
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:18:51.8005 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i99Rd/ADTHyH8ZZ433pFN0HLGXIRSlBswUHdftEGepRa7qfcLarjFGFGUhM3xXYG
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

--------------t7dhuzG2ztnRc4S0WGhSGffl
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-12-07 13:13, James Zhu wrote:
> This reverts commit e5e12a10e817.
>
> That commit moved TBA/TMA back to system memory on most parts to work
> around GPU hangs after suspend, at a performance cost. The buffer is now
> rebuilt on system resume, so keep it in VRAM again for GFX 9.4.2 and
> above, unless apu_prefer_gtt is set.
>
> Link:https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
> Signed-off-by: James Zhu<James.Zhu@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +------
>   1 file changed, 1 insertion(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> index b9a94237d3c9..4e99e804dc8b 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1667,12 +1667,7 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>   	if (!dev->kfd->cwsr_enabled || !iosys_map_is_null(&qpd->cwsr_map) || !qpd->cwsr_base)
>   		return 0;
>   
> -	if ((KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 2) ||
> -	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 3) ||
> -	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 4) ||
> -	     KFD_GC_VERSION(dev) == IP_VERSION(9, 5, 0) ||
> -	     KFD_GC_VERSION(dev) == IP_VERSION(12, 1, 0)) &&
> -	    !dev->adev->apu_prefer_gtt)
> +	if (KFD_GC_VERSION(dev) >= IP_VERSION(9, 4, 2) && !dev->adev->apu_prefer_gtt)
>   		flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
>   	else
>   		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;

--------------t7dhuzG2ztnRc4S0WGhSGffl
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
    <blockquote type="cite" cite="mid:20261207181319.4089368-5-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">This reverts commit e5e12a10e817.

That commit moved TBA/TMA back to system memory on most parts to work
around GPU hangs after suspend, at a performance cost. The buffer is now
rebuilt on system resume, so keep it in VRAM again for GFX 9.4.2 and
above, unless apu_prefer_gtt is set.

Link: <a class="moz-txt-link-freetext" href="https://gitlab.freedesktop.org/drm/amd/-/work_items/6116">https://gitlab.freedesktop.org/drm/amd/-/work_items/6116</a>
Signed-off-by: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com">&lt;James.Zhu@amd.com&gt;</a></pre>
    </blockquote>
    Reviewed-by: Philip Yang <a class="moz-txt-link-rfc2396E" href="mailto:philip.yang@amd.com">&lt;philip.yang@amd.com&gt;</a>
    <blockquote type="cite" cite="mid:20261207181319.4089368-5-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index b9a94237d3c9..4e99e804dc8b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1667,12 +1667,7 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	if (!dev-&gt;kfd-&gt;cwsr_enabled || !iosys_map_is_null(&amp;qpd-&gt;cwsr_map) || !qpd-&gt;cwsr_base)
 		return 0;
 
-	if ((KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 2) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 3) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 4) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 5, 0) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(12, 1, 0)) &amp;&amp;
-	    !dev-&gt;adev-&gt;apu_prefer_gtt)
+	if (KFD_GC_VERSION(dev) &gt;= IP_VERSION(9, 4, 2) &amp;&amp; !dev-&gt;adev-&gt;apu_prefer_gtt)
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------t7dhuzG2ztnRc4S0WGhSGffl--
