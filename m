Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCE8606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=24BZ8QI5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CF3D10E60C;
	Fri, 18 Dec 2026 15:02:49 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011065.outbound.protection.outlook.com
 [40.93.194.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8669910E60C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:02:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xPuYp4xCPaa8XXbmMXr0x0TD7PDRzAVFmA/NunUViwqR2wPFTrrBB7f6EA8dKqD4pyV4cyah/l2YUIGGthr4Mj+22EQdktCOxhbgUdhs/jywSmhe3eZNkS2nxIyGYx1UovkhG2gYAbFuzHZ1Wi4oZmr8d7/O1BctVuSvYaihPdyBAeTioelAkrzxaSqtnUX5EtKR99A20zkqq6BhnifCP5peF+9fPATZ1UpYgHHjOfDAqCGKz0XY8XuNKJxA8tUQ/+NkwkV2Zgs3/xKQpVt6gi5yqRUzvi9NZP1WusaOOrUY6EAcOwY2c5dqdOmKf7YhuWv3893Ii8TiPGDIXf5EoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wG0FQ5Qjz7covJaY26mFbmylX1rE4qIlUW6bETUr8Ew=;
 b=AjHlrYZUrG1Cxcsej2Gq3V0r0o3uEGykUt5tZdKGVnaPhOkpLAFulVgfVWgipd7/sMTkWItl5eAgaDWmw6BOWTrTve8REp9XNtFH4pRqMGrHxgwWL5QjQwisg6uNIoEpBmmfxbsS55teDsdjL9N/NXNWqQYc+Z6A/NsFEkJSqJ+fJwniLUqOVE7WoKO4f9hzzL8q0x2rXKnzgkBmSTDy1vhwdGni1hVBMCJEn1fKrJDIEjW4Ue1VCPCb3/b82MZ+dznPSiU/1Io1T6XDFIEeuZBrvvBLdBIz9vx85XnuDGxnFlL9j7NF/0wrk4aSXr9++QJ4D7CTnoYV38fD1eYD+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wG0FQ5Qjz7covJaY26mFbmylX1rE4qIlUW6bETUr8Ew=;
 b=24BZ8QI5Vqtw/3BGKG36xM0LgZR53gLHquOlIrs+XSj/45PndM/H/YWtaajOXk2HvFGvtt1nk13+bjy96ZZZnr/i7h7JvhkKd9v7O2WLLuiBg4q7HPNAmEd3EdkFKLstlYtf7AbKh2pdNcczTHEE/bCmL+sOdhMV5hwYhu0kEqI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CY8PR12MB7612.namprd12.prod.outlook.com (2603:10b6:930:9c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 15:02:28 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 15:02:28 +0000
Message-ID: <4f2ad5a9-51d2-4839-95ec-d29a4c493ce1@amd.com>
Date: Fri, 18 Dec 2026 16:02:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] drm/amdgpu: Remove unused
 AMDGPU_AMDKFD_CREATE_USERPTR_BO
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
References: <20261218142442.53824-1-tvrtko.ursulin@igalia.com>
 <20261218142442.53824-2-tvrtko.ursulin@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218142442.53824-2-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0401.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cf::7) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CY8PR12MB7612:EE_
X-MS-Office365-Filtering-Correlation-Id: b4d7f01c-056e-4046-4cdf-08df5d17eeda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: u0lbjI/8Sk7J7EbkvWLxYyH6xckR65b2T+G6XkxPYSsAEtZnn/oed1PMocLkUtquqzEFrTDY/bRDirwuKxTbDVMVax8maZ8Lca0hbG3E5ceqCGw1+jI/qXYfaoNfKdyTZbGHYgIOqMV56D+VdCg3JKr1tao7DmMog6P45CT9Ta5yPPB1Ch+CDr+up0JaVHcmfaNzz5qRREWxnoZM6MWUUtPD84xuG83qRBXDdW9xJVwuIT2UajFs1K+RzkADmmYJaapkE+aPZQHjyWPjvQl5GeCgrME99pRh/R9YL4oXs4CO3nQL6CbcPq1MRw63hNRVP0A8+zVMrQMmVIgtM3GwG58xW6xZdIjekZfp8e9qiVHBh6RyZcMHjz71xk7Q84FcRKlh0S9G9V3STPTYpATrMjQ5h75AUgd1dauXJMFhACvrHiF8OrkuTq4LVB6jV9b5JT0URyEfTw/AaWQ2J/njL9SmNx9lP5nsDbswaV7TECB9Kv6XKmQufWLAHeQkZAHmshpiKAYTsd/JDB3yrqeytesePSylyTno4GpP8MDxLB/KGBqLePeBTRpulSUM1TedQIQPDjwRbS8bVJrA/CJTLMxGUGMq3rMjCI5/8JYTj5sKpAf3Lq3EwATOsFsVCC5/ea87j86WAA2E0aVgipUPFWvvFKa3ZffTbQBW3xp8QdI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2lQc0JFZGFjc09JSTEvL2Q5aENTZTk1TDhqUkl1eXIvV2kyOUJUazJPYlBB?=
 =?utf-8?B?R01FNjVUMG9xa1FMVmVUV2Zqb0V1bDlZa2dYSm52TW5Ld1htT2w4Rnd3bEhj?=
 =?utf-8?B?SHpSN0d4bERRZnNkdGswTGdKamxwK1pJSlpvVGpXUmExQU1jZG5HejhGUFYv?=
 =?utf-8?B?Zlp3dmk1YmxxTnVtQ0h3TUY0bmUxenVKcUpyeHN4aEhwcDhZMERUYzY2aUd5?=
 =?utf-8?B?NlBXNEd0dE9FSmJqb0VITFI2WEtBeUlzWWh1RE4wR3Z2ZzB6MHR0ZXFxZ25j?=
 =?utf-8?B?VVdJZTZwWitDZXNraWhMaGhtTmRpWGZtUDBlak5sUWQ4aGYwRW4wTWZhTU5R?=
 =?utf-8?B?LzZtRkFzOXQvekRWc2hoWEhvUkV1azd5aVczVVFsejBSdDE1M2wwSHdmbGNk?=
 =?utf-8?B?c1VCWGtvbGNnUUI4Y0oyeGgrbmt0RlVIWjdoOE4zbSttT0gwQWRXWXF1YnFW?=
 =?utf-8?B?UmNCekhrQXF4Z1pXazFJTW1oUlY4KzJGTWhSeE04UWpBOS93RGpWNlFRamxp?=
 =?utf-8?B?R203alRHSTlmUnp3MEFra2IwRjFTODZ1K1dOamZqR2JMOEFVTjFHRVlkdTVS?=
 =?utf-8?B?eXpPVFRrMWdTV1p5VEpkckFlbjlNbnpmU0F1Y3dTVUkwVzlsVXFVcGIzSmxH?=
 =?utf-8?B?TzJDNXZDcUQvOExxQ2ErZHU1K1hGenBiUlczUmtTakFQRnJsTmpSNm1KU2FZ?=
 =?utf-8?B?K2dxSEs4Ym5YRDVXbGI0Tjh6VDBROENib2ZqSjNRQ0wwK3Eyc2U4V3A0TzMy?=
 =?utf-8?B?ZkdhR1Fqc2hSWkJXd3hMOGxDRHVKZzlIYVNTVXFTSnViK3NSR1hmdnpHVndi?=
 =?utf-8?B?LzhoNkhPdWZuTUZDUnB5WTNwZEpKWVM3cjVTYVNiZmg1TFc3OS9UbVRVUmhY?=
 =?utf-8?B?eWhaYnFMNkQ1eEt5T3VPU1JVVklxdTd3OVJJalJ4WGN6U3lVTUZYZGo3Vm1E?=
 =?utf-8?B?bDFYb3dWbGM2a29zeVZjdkZzTFVLdGhQWWF6eXFYbmgzc3c5bHN3cm9mOGM2?=
 =?utf-8?B?QS9JWXdTSWJvU2FyWmtUOFhKenh3MUdKdXlJUlZ0c1R2RjhzUDRhK2RRRnZM?=
 =?utf-8?B?RFdvL2p5M1I3Y1VpTlhDK0NxYUlIRTBZaUczL1ZFT1pkS1lVeWxkQ1ZXbjBy?=
 =?utf-8?B?R2tXWE15akZ3dU56ZGNJNHFkZXFGTXVmVkxPWVJKY09tbWdKTWZCemhpNUMy?=
 =?utf-8?B?bUhhZEFOeDVBYkU3RmRBWm15VzVLRitsNFAzMEErL1MvMU11cmlBVnNRUC9a?=
 =?utf-8?B?UU90WWs2UTEzekMvR2dJNmw4NWlUNUl3RnorMnNmckhVNFRMU1gxL1BUenJT?=
 =?utf-8?B?R2ZFU3ZXK1BBWko1RUVrVUFMdDh4SlpNd2FId2VMRzFmd2ZDaHEyVDZ1bGR2?=
 =?utf-8?B?UTFpSmxYUGJMcVlGWDBSRFUzUmwrWG1sZVlBRDZSSlhnRkN1NlJGVDUxaGww?=
 =?utf-8?B?T1BmcHdjRFNvb2NDQlhFQ1BGQVFpSUNtWkJ2VEhMZmYvMllreElQeW56U2l4?=
 =?utf-8?B?Q2Fzbmd2WkEzb3lHSXJmUUd3S1NIL0puM25mYUNHMXBZSTdoZVAyeHNjVTdR?=
 =?utf-8?B?Mm5UcVZmTkh1ZG9CTHhuWk5laTRUOW9SUnRUbDV5MlI4VG9mWTdGRExSajR3?=
 =?utf-8?B?UE5jUmp3MTc5SHQxOE9ZaVI1SCsvUTlWNUQvNExvajZUZC92ZTFoU095Zi9E?=
 =?utf-8?B?ODFiTGtSVW5BNFk2dUxjamt4U3Bia2FKcVJyTmJ6cWtFVjA4bmF2L1E2cUJk?=
 =?utf-8?B?V2ZCeTRBZmVrMlFxai9TNEVtOW5HZFNjSUYzUjRzR1hjcEJkeEFyTHpBVmp0?=
 =?utf-8?B?NmR1d3BYQkFMQnJ0dHF0d2JDNWxObzRzN1hLSmFkMzViOGNvQmNNbTFBNWlj?=
 =?utf-8?B?SWNwNXRqWGJmaHZjckpxL1hSeFo4NFBLYUY2V3dWUlNDbzQ0aWJUZ2ZPZWRp?=
 =?utf-8?B?ejlPMlVQQ2JBZXlmRzNIS1lqNW5KSDE4OWpUdTlxaDhDcWNpRHdvQmwvNktR?=
 =?utf-8?B?MWQ4WGl2bFhDSlN6WTBYaFBGalRhM0NPNUU0elRlQkQrOTRQZFY3c2hHcVRt?=
 =?utf-8?B?VEd1Zm95T0IwTXh0UG5pdzlKUUxhMENkbzNRK3h6T3JoVzdqMU1FV3FSU1FN?=
 =?utf-8?B?Szk4cGZXc0VTZE9teHlQRHFwc0tqbXdHZENaL21RTnM5aHBkTzhwaFYweElv?=
 =?utf-8?B?a0R0SHZwZXZybnVJWnFDakZFL29xMzRFYy9SblFFNU1FeElxRVlkajZ6V2hK?=
 =?utf-8?B?U1VNZUNGUmhrZ2pmWDIxeVpscjFCZHo4RTZnNVdLK0NEeDNvdzV3eVpic0lG?=
 =?utf-8?Q?RvRAhTzz1qrksLZasZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4d7f01c-056e-4046-4cdf-08df5d17eeda
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:02:28.4891 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: miHYQ9xQAVS0zE/BpscshXr6MexJs67sTHTeRs+agoVz8MTdSa+MywZhSESMcnPn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7612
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 15:24, Tvrtko Ursulin wrote:
> AMDGPU_AMDKFD_CREATE_USERPTR_BO is not used any more so lets remove it.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: Christian König <christian.koenig@amd.com>
> Cc: Felix Kuehling <felix.kuehling@amd.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 3 ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_object.h       | 3 ---
>  2 files changed, 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index 105feec705f5..5555b44f8c20 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1890,9 +1890,6 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
>  	}
>  	bo->kfd_bo = *mem;
>  	(*mem)->bo = bo;
> -	if (user_addr)
> -		bo->flags |= AMDGPU_AMDKFD_CREATE_USERPTR_BO;
> -
>  	(*mem)->va = va;
>  	(*mem)->domain = domain;
>  	(*mem)->mapped_to_gpu_memory = 0;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> index 33a1bfce79e1..94c9d1f0f089 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
> @@ -39,9 +39,6 @@
>  #define AMDGPU_BO_INVALID_OFFSET	LONG_MAX
>  #define AMDGPU_BO_MAX_PLACEMENTS	3
>  
> -/* BO flag to indicate a KFD userptr BO */
> -#define AMDGPU_AMDKFD_CREATE_USERPTR_BO	(1ULL << 63)
> -
>  #define to_amdgpu_bo_user(abo) container_of((abo), struct amdgpu_bo_user, bo)
>  #define to_amdgpu_bo_vm(abo) container_of((abo), struct amdgpu_bo_vm, bo)
>  

