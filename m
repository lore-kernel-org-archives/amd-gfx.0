Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E61B606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 04:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S61rabZC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA56E10E172;
	Tue,  1 Dec 2026 04:33:11 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012024.outbound.protection.outlook.com [40.107.209.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E45F10E193
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 04:33:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dD9puCNyWoPFLMme4QNFMgdYA4k5hoPFCWhBZrnC5lZKgvu+ndAvUZKPTP/AHjs0Wzui1eQ4G7HlgVzIPCcPKXzg2ffyEoLNoHYBn8jJl/PQv4lBlXnmZ+UT9qcgH34thFvaKK3NQxSZ57kq0ji4fzxMo6bcPC0p9cVU1zDmZvRYmTEm+xNLPVmd5Zq6N7t50ZdgIUwL1hb6k7USsC1RUfX8CeSvyMRW84N1dtuReFuojqB4uTAI74x85jEdgEajm5XkoEneB6DW6SC3QqEdEEMEbLFv4WNXhZ/qiMRQp2sutj4+ujbfGtpn1pcbD95UyldUsJd1uFiwzD3keaqFPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CZoIKBjvkj1+1Iez2IQg6V6p3KHNEIB718TQqjzZuOc=;
 b=G7hEmNkeZT7spgC1CUVUA41TMeRrlpa8x9TFWmZGgbq1wpZakOm6MPYZGTn1YX/OpzJV+HRTs8JOhIeSVvLZNeiknlt1oEUT6LBnb/TJIPsbaWIjrMX/lhYEOmBVJpAmWXHzB83/DAWnswALxefJAsvbhx/USwHNmwjG0NJ3YXYunZleqG3YsEOOaFOQStlB24sGtYZ0DvwByZccjlcSU0bURCUNjc7yfBEu2R48lzNUNHjDdN1/c1WNEV+LsQl5wac9Tdy0MEPKCdMyNY2vUnda4v1wSyQyVCeXEvHqPWf5eE/5IcEiAA4hf5qRl5gjOQFsdzPPVzAYNOpcCXADbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CZoIKBjvkj1+1Iez2IQg6V6p3KHNEIB718TQqjzZuOc=;
 b=S61rabZCrsyuceGBtqOErcMwuUKX7JFSNBFcZTQ+Amq1bgFkm9c7TntU755ob2c8R33jVTU718+vQK1tUpIoRigmMGbuOCDA6/v558Ej+ea4ZtpeZjKOdIdtyXirqL4FkgcrMynHOWtguxc80l0fDC01sSy8b1AomCmpWqeq8xs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by IA0PR12MB8931.namprd12.prod.outlook.com (2603:10b6:208:48a::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 04:33:02 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 04:33:02 +0000
Message-ID: <2709ed1e-1dbd-4fc0-9c02-c9e770d0f6f6@amd.com>
Date: Mon, 30 Nov 2026 22:33:00 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] fix TTM device_list use-after-free on failed probe
Content-Language: en-US
To: Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org
References: <20261118-superm1-amdgpu-memory-leak-v2-0-38365f37bd5a@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261118-superm1-amdgpu-memory-leak-v2-0-38365f37bd5a@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA1P222CA0066.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:806:2c1::21) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|IA0PR12MB8931:EE_
X-MS-Office365-Filtering-Correlation-Id: 1742f8b4-da75-4393-72fa-08df4f642f3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|56012099006|10067099003|11063799006|261102123227099003|261022105027099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: sDkonCQs6Lb59Pi96XLvyZYgQrm9/2FGOW2ctZfVuwzDdLAPn2uAFgX/fzDaHtdofvVtcVh8IWPQmShI33AdGguuGwBLRbkLXZY7oi586c3E2v19DT0x2zYkHXbSRpawJ5tltmuNzG/SVA1u49Bnnfp0Kfp5mWANMiwddeeAOCBFkiYtD+WcKbYOi3umoB2ht3THlBWd5vX71gTOJrfLpedxloYrYmptOYiFvg8yeEcwUFf/01teLKQVUqJ0d3euo5TPtkMrUkG+0sVC9uusO1GzTMHCuIH5mHt3zA+uDMZhK7W9AXkHbQuYlZmyRnLXS85idl/CHrVBatu/E/kzqhj9+Gqx+wGWNHGeBq6oyImG3GGho0jhU+egdwRHKiroo1zUahRA4VIWKe4ZM/xLrbJQ465woToATJVUZG9vIM9eVv/UXPNNK7KVorsSzgv3oHqUzfzIqvk02lX8ekAW9rRrhARd9iPeDwcxtreiamYL5P7wKOPJRuF8r3Rd4/r1DpeeCdPKkh055TpLcf2EqkWEBZL0xk9jcLKfiSNjFK9crrA88/H9FJk4ld6RJ7siqqqSANDknV43TBzmvaKQAolPFQpbru+61c0BjbyuSPuGGwhDCu56YhpO7EzvlWcA
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB9174.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VkpJYzk0RmNUL2IwaXFybTBrM2M5K2ZGeUgvU0JScmdSOUV6OFE4Ri9YNHpI?=
 =?utf-8?B?djRubTR5c0Ezclc2WTNpR1hMOC9IR1VCdjRvMzB4dW5zTS93Z29nNVJlZWtX?=
 =?utf-8?B?dFFyL2llYjl6OWJDcTV5OWhkaEVLbXVxZXRQbjdZVldXU2dmRWcreHFJUkhQ?=
 =?utf-8?B?M0lWa1E5VHlTQTFvQWxVSm1KTlBrdjNYSXY2QmxadGZLZDg2b3I3R1JkaDN5?=
 =?utf-8?B?WjYrd0NHbk8vZTMzTndkZFlQQkQyKzFzelVPZ092ZmJrZjMrMCt4bXJEdlF0?=
 =?utf-8?B?Q3lpVlMzV3orNXhjQTl0bDVxWE5EL2hWRFJMaEg2ZnY1UjNycVhCVzJmbVFz?=
 =?utf-8?B?QlN2c2hXUlFTZElqb3JKc3JMdTd2MEhXVHpoeXJRTEdjK1p4Rmc5RDIrTUEw?=
 =?utf-8?B?bms3ZHhrRTNmZms5WXlzVnpLS1l4d25IZXdlWDhmRFhIRm5jODlPMnBiU2FD?=
 =?utf-8?B?emVJSWpiWnVsMmordjZCZ0NpdGFaRWtLUDY0TVhaTTdoU09yQmJkd0xuUnZZ?=
 =?utf-8?B?enZFeGRPd3F0VThlZ1JDcWxQUlVvZ1BJMTVndEdPZ0RIZEZraXNTZkhnMDd0?=
 =?utf-8?B?VTJXUjFkQ2NENFVRSnhlblpIMHg4NWNXZU4wdmx2eThSSjh5QTBKQitaYU14?=
 =?utf-8?B?Y3VaeXBxdnM1cXNjcDJTRTRJVWtHRFZML2Z5Wk1ZeVc3aDRpY2hmSkpMUnV5?=
 =?utf-8?B?ZEJiRjdwUkhnQWpDK3JvZWVoY0FDQ3dMazZXeisvKzdoRHpxbHFldVNvRzZs?=
 =?utf-8?B?Q2xpdVpZa0VpOTYwRzJoS2RYdmNERU5iQTlPS3NpVlRLWmNlQXNoMVJqbkVP?=
 =?utf-8?B?aFBLMnA1OC9yREZhWmxjWG03aUtSZFhBOStWTnpOSi9rMExUZG1OSjdCZ2tZ?=
 =?utf-8?B?VG1ESGdHSjUzTkFaVTlGNGRtMHFmZWhnYWVFeHUzSWxxYnNxM1BZMk5INytI?=
 =?utf-8?B?L3A2aHM5eDRaMU5WZ2RIZUd1QUJWZmlGQUZvT2p2Qkw2MmgzN0pvZDhBNDQw?=
 =?utf-8?B?U2I3WU5uVVdmdHI1NWtSMGFDR3R2aXFaRzRSMVZTQWlWV3R2Y3NSSC85ZUd5?=
 =?utf-8?B?OUdheDBxQlg2eEhxQW1wb1AwVWQyRm8wRmlpdm5KYjFhNExZNVBnWC9INXZB?=
 =?utf-8?B?OWdOallwdVhnSkFwUHJ2TkhjNGpodnJyRG1wNE5FVTcyMmFwbUxiNENURk13?=
 =?utf-8?B?OVV5WS8rbHI3anVVWFptY0JUUjY4bVQ2QmY4NGw2clhmaE4vdVFMWDBpSTVj?=
 =?utf-8?B?RWpERSs0MkxZNUp6bkxsM2Q3eVk4eGw2S055SGN3dXpTWnhoVmFaMDVabzdw?=
 =?utf-8?B?NmhXbUxqZHBjM1ZUN1RuOVBzS0ZsTDEvSWhkL0VVNVVCQk5wOFlBcGlJSkR2?=
 =?utf-8?B?Z1lxcCt1M1labjc1cjErTlczZTFrMGFjZVExMVpCWTlpcnRQRXF1WjhIOW5z?=
 =?utf-8?B?Zk1pTGxvcFZrY0RDT1M1NlNGNzQxcWhvUjVrTnhZa2pxQk9FR1M0OWRUV2tq?=
 =?utf-8?B?SzAwN0Y5UkFNRDJ3dy9ic1ZIN1VEdFo4RFhHMVNsZlFtbnhCaVJjbGdEOEhn?=
 =?utf-8?B?ckk5VklhZVdwclRlM2F3Umptc2kxWlQ2RHI2VmxKMnVxUnJKUVJnYitQdHlt?=
 =?utf-8?B?bXFlRSt0enFtSU9nVmFRTXpEVytDWXJnNE9ISmVWNXZyY2J0d3ZqYXhYRUp6?=
 =?utf-8?B?MVF1TWhJQkFRT3RaOVA1NVg1QmNDaU1mZU1vVFpwdk44SHRiaWRkblNGWUMw?=
 =?utf-8?B?aWtPRTIvTkp1eXVaMVQ2UEJSaW9lMFBROXhnYVgxazFkenhRbWJ5MXRoQ0Uw?=
 =?utf-8?B?eXJncGZVck5vMVZNcVd0aVZ3R0ZxRkZSQ3hvRURuSTRjb1NTdXRZcklSNGY0?=
 =?utf-8?B?NmpwakdRYXg0MGNHOG1zUzVwck51VUM5K0E5YUdPaXpGcFR4TkNqaDYvSy9q?=
 =?utf-8?B?dGdwb1UvMzhNUEVLUHZUNFVGQ2ZIcWg3S2tCSllKL2tVb01pOWljY0Z6NGI4?=
 =?utf-8?B?T1llRXMydUtrVXNZSTFjRkl1MmJsb3lQRk92TGtGaGZZaXpVa3ZSNUdkdmVp?=
 =?utf-8?B?VlVGMzRDM0xJWFBwQlRMdG54ZXhjY21Gdm1NUE5uRndrWTZmRys0Um8vZndF?=
 =?utf-8?B?NDlmcGtFSS85bHRQY1BPNlZrZjBUZE81NEt6N1NvQ0VQVTNscVpXeEd2R05G?=
 =?utf-8?B?Y29yeG9sNSt1MzBFYlA1OTIyc0R4bWRwc25CN3hnd2NFOXZjV1FCeHU3MkZ2?=
 =?utf-8?B?SExxUUdpeXRnRk5BNDVtREV4Rjg2QVVVbzlZeTQ2Vm95bElOVThhUFRZTWhr?=
 =?utf-8?B?YndrQU5FaDNLbDRNSkVyRGZ6YmdXaUdEWmgwS2EwZU9jb1RGUTd5UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1742f8b4-da75-4393-72fa-08df4f642f3d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 04:33:01.9074 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JchnIls061UI1jFtVAj4tJriHcSiB1WaFXGcAa9GebGQeQJf5CzxsHfMzG0Wr3jqOptDWYQahFR5WqdNl3OH+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8931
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



On 11/18/26 13:02, Mario Limonciello wrote:
> When amdgpu probe fails after ttm_device_init() has succeeded, the freed
> amdgpu_device stays linked on ttm_glob.device_list. The next
> ttm_device_init() or ttm_global_swapout() then touches freed memory
> (list_add corruption on the following bind).
> 
> Failure points are any error return in amdgpu_ttm_init() after
> ttm_device_init(), and gmc_v*_sw_init() failing after amdgpu_bo_init().
> In the latter case GMC's status.sw stays false, so amdgpu_device_ip_fini()
> skips its sw_fini, which is the only path to amdgpu_bo_fini() ->
> amdgpu_ttm_fini() -> ttm_device_fini(). The leaked MMIO_REMAP BO also
> shows up as "Memory manager not clean" on the next bind.
> 
> Patch 1 unwinds amdgpu_ttm_init() through amdgpu_ttm_fini() and makes
> that function safe on a partially initialized device.
> Patch 2 unwinds amdgpu_bo_init() in the GMC sw_init paths (v6-v12),
> including freeing the pinned GART table and pdb0 BOs first.
> Patch 3 releases the WC memtype and MTRR when amdgpu_bo_init() fails
> after reserving them.
> 
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> ---
> Changes in v2:
> - Patch 2: free the pinned GART table BO (and pdb0_bo on v9/v12) before
>    amdgpu_bo_fini() on the error paths, as sw_fini does; use the RAM
>    variant on v9 without VRAM (reported by Sashiko)
> - Link to v1: https://patch.msgid.link/20261113-superm1-amdgpu-memory-leak-v1-0-4a495cfc2c92@amd.com
> 
> To: Alex Deucher <alexander.deucher@amd.com>
> Cc: amd-gfx@lists.freedesktop.org
> 
> ---
> Mario Limonciello (3):
>        drm/amdgpu: unwind TTM on amdgpu_ttm_init() failure
>        drm/amdgpu: unwind bo_init on GMC sw_init failure
>        drm/amdgpu: release WC memtype and MTRR when amdgpu_bo_init() fails
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_object.c | 20 +++++++++++---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c    | 43 ++++++++++++++++++------------
>   drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c     | 11 ++++++--
>   drivers/gpu/drm/amd/amdgpu/gmc_v11_0.c     | 11 ++++++--
>   drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c     | 12 +++++++--
>   drivers/gpu/drm/amd/amdgpu/gmc_v6_0.c      |  7 ++++-
>   drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c      | 15 ++++++++---
>   drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c      | 15 ++++++++---
>   drivers/gpu/drm/amd/amdgpu/gmc_v9_0.c      | 17 ++++++++++--
>   9 files changed, 116 insertions(+), 35 deletions(-)
> ---
> base-commit: bd703c23ae1dea86795e99d510fb9196566baa01
> change-id: 20261118-superm1-amdgpu-memory-leak-f22abeab3189
> 
> Best regards,
> --
> Mario Limonciello <mario.limonciello@amd.com>

Ping?
