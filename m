Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E6B606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1PhAJWb2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 595FA10ED9A;
	Tue,  1 Dec 2026 06:16:54 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011049.outbound.protection.outlook.com [52.101.57.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB43710ED9A
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:16:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Le861NMSxVr9IB1JPDqEuxRxlo9Xs9DWl/uxROXA2YToXzfQPQNjh7vv70XOPaRSM0hFKCv91LhF8ZtXN0rUWWFZJ2ypzjPFP8jbqwuHHiuPEeFB8BBO5i1bQzQR0Wk5FsNBSw47i98ywzQ3IOU5o0H8cbOE9g55D0izUmbIbHa1nsuKNGgBWEVlq83yS57gFsrAHTMc52qtNAIMes/CZ49C1yR4rZmpQNi5z1uU8Y5QMJQpL61+ArjrP8MXYNXdQ0oSSgjkaVaisHZfSySldAb3SFR+TCs2wp/QMecPutKI8ZJ5S4+YNO3EzS8WQrx09dw01MiyuRzUodxrZNj5LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=56qdPwXGO13WcAOo9FJxLfTaUtxGAMMtc9ntUzjRMG4=;
 b=cxoQCJMaucuD7TKBKrqVdyfPrmqHrcGfXtiNkhxthf1gadbSNrj4ZFU4tmJ+j5iP/ccu8CXtFlyhBdBV0lwnC25rC/aGV5kZkVCo/daWLaQwzeLzSjjXEBHKmlcDdccjRJsoe+OIOp4eoGN+d98X5KXJ/bdkXFvYEiGsIRejZjlvakiqoWBj6NE11oDIJtFe/U/e47DBICb1C7BP4t8JgsioU/9xH2gyD9jqe4uX13T/HqjW1fb2ADRooxcgQZEhLbhVEKQZGjK+DmNHgVmdM3BfpbMrUlLlgWr1B/n57g3vSF3knpLdHmjpHiqVeawgaut+2/qRwaBCFGER/graFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=56qdPwXGO13WcAOo9FJxLfTaUtxGAMMtc9ntUzjRMG4=;
 b=1PhAJWb26fh3PLGGpsoQmQnXDqLgeWWfd6unJBOpr912QfF5SN/KOiYGMOK12bC3sLIHUSG/O7jurmHgpnXGKol38wtd1eIgIOTncFVHreLXySuVdwz9U68r+sIxEDhfDk7hVsJCDTN2PF0OQAC0/FWLRTymGHhMXjEQfqiJfSw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN6PR12MB8471.namprd12.prod.outlook.com (2603:10b6:208:473::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 06:16:44 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:16:44 +0000
Message-ID: <12850fc9-2d6a-45d9-bd9e-90d775a62672@amd.com>
Date: Tue, 1 Dec 2026 14:16:37 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/9] drm/amdgpu: drop immediate updates from
 amdgpu_vm_update_pdes
To: christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, natalie.vock@gmx.de,
 Alexander.Deucher@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 timur.kristof@gmail.com, cascardo@igalia.com, tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
 <20260928151041.1857-6-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-6-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0029.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:a::6)
 To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN6PR12MB8471:EE_
X-MS-Office365-Filtering-Correlation-Id: 5672c371-9e57-4ced-b387-08df4f72ac12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261022105027099003|261022075727099003|261102123227099003|56012099006|11063799006|10067099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|18002099003|261009223027099003|22082099003|6133799003|4143699003;
X-Microsoft-Antispam-Message-Info: 436tw+TL4//QW5aeHEwh3bsohGrdE/hbQqxj7r+yddj8b4okGYLCl4SHUMB59+d36S/hghV9aAMSN09i5NU586Qpu4i2dFKua/ycATDy+B9dzxf/Q/242SoklnUZXllwl34clH7xp62dOa4NxGaLstaeA57TauPZKzzWVG84Pzmqf6rdzAwnKg6wWxeLmXQuhjA3Xnm1NIPgZ8PW9qC7uS7AGFaaURc6lP9M31Je8SB2Qot9K1Jwj1xrReqOXjCdB3+3mC/jdPo4rhMchibo+v2VraxAfZTdoMdRtWZO6Ojh9g4GERSi7b/dbWes+clI6N/At+QwypQC4B/B+RMPuLu6GVXAoicYv4H+kSyHdi3cDrqKNzqRRnBfMkjjgvRPHcb7aPBEye9kgJpwM8e6JbfNuANirV1bYKqvZ4Cc/ShsYPa0Y9/5zkznjxFJy0gov0+OVERhuZ7zZMJ5cEQD2KnuKcs6xoEolEh4MafMn/D+cQhDMoyQoUNErJLk4SM95KIdfFQYMw2sjUbPrqKwG++JtQ9cwiq5FPUavBcR7ZRDoJDKhuElo/IZJTR9oGc61fmyJW3DhrrEr3ZjyVmgmaYoacwXTIRRxVuzOm5TJbrWxyavM+Sa+37mjuBm9xEkftq3gpEiSIJO8vm8I85/H6RWcU2fSMOsimGylEuijpA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261022105027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006)(10067099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(18002099003)(261009223027099003)(22082099003)(6133799003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ejlKQ0Nic2dkb0hhOWJSeEhzTjBWUUR1OTMxektzY2JzRWRhSVorNmJSSEpR?=
 =?utf-8?B?RWlNRjY2eExlQnV0VHd5c3JYQVFEV0FIdGFqZkVsWURxMWxNSmpzN09nWXF6?=
 =?utf-8?B?RExMNk5lUlVsUXlUQVNINENxdzZXR0Q0Z3JkNDJwamZKVnlyVG4wRmVTdGdr?=
 =?utf-8?B?aElrUlRqKzdDK2hqTGFkQmJESEwyOTdLNlpjcjZNbW1qMStxYWNLZzEzNU0z?=
 =?utf-8?B?Tys3b3BIS0lvWFprTXJPUEVPYVBGQy9OdGJmdUFSRTRIT2VNZGk1WVc0WG1V?=
 =?utf-8?B?SGpJVWt1VVMxZXpqT0xoT090NEh0RTNHMTRlWWFOZm9HS0d5ZTNjYVJqSWNp?=
 =?utf-8?B?b1BsWHVOVnVucHhzRHhsVlVoakdYK2haTTlSNE9DTU1MTXdXa0NVRlpLMWVM?=
 =?utf-8?B?MW5JK3djcUpWUE94KzNGdmJNU0ZaVUtRQXJXQTY0ZmU0UEpXYXdQdFJqUmpx?=
 =?utf-8?B?ZlBYaUY5cE02TFlONGZpM2F5Mlh2THpBVHUwbHIvNW04TjVYUDJ1amE2QmtM?=
 =?utf-8?B?QWIyeGdXNlhxQlh1ajFxSURLaEpwYnhvR2VXOFd3UU05TXFvKzZlbjBnVFVU?=
 =?utf-8?B?NTl6QmJDMWhCTnFkVmt5dC9PVDFWbGh0OTFFMXRsaXFMUXJVa1ZSNEJ4b2R4?=
 =?utf-8?B?OVZ1aUhETXk1TE10RENUaFdGdzBiWThRUGd3amZEejlrSXcvcE9icEZCSllk?=
 =?utf-8?B?R05vaXpTRWhLY0NJZHQrZ29jbEZQSFVtcTN3Wjduc3p2bEpwU3o1RjNUZ253?=
 =?utf-8?B?UTNDYWlCZ2F2NE40WkU4bkVtUDQvemVpL2NBUTUrMWhDZjB3UU1QSHplZmps?=
 =?utf-8?B?ZkU2Yk1ZOFErT3pXZzJSeHNGenNNM0tBY0lXMU9GSFNjekg1Y3hqNU9aN2RX?=
 =?utf-8?B?djZPVUhOY1paUHJnN1lhdGxsbEdJZlI4bTdyQkJxalVJTDZqeWZHMHdnQitL?=
 =?utf-8?B?ZlJUL3FqNUM1Zlp5UmYyNExiejZibWRXc1FRY1RjZFJWdmpvUjJYWmNIUzI1?=
 =?utf-8?B?Tzg2V3lzTVAvV05kcGFieUFIdmxzWEVnK2VhQ1EybmVkNnZoV2EvOHArenli?=
 =?utf-8?B?QjBEeXQyMjJlRXdwUDZ0QkhvVWRlblFZVjBmR1ZFQWZkS1ZLTWRLUmdyWm5Y?=
 =?utf-8?B?YTFPcElrdThzLzdwdzBGSmk3dTcwSFZFb2Z4TkVXZmliTjlqRDRKbWlPREVo?=
 =?utf-8?B?RmphL0VsSC8vWWRBYjFZK3VXL2R2WXFiMHRtUTJ2OGZxMHF0N1dwN1JlTWdW?=
 =?utf-8?B?VEVYeXk4WEJiNERDNUl6ZjI1UnBYTkVqdmUvVy9ZQ2hHb0JjSEViYXdHNXlB?=
 =?utf-8?B?Q1E3VnZ1WWZRbjBkUkt0WUNKcFZ6MjNBUXRtdXZiUnZOekxlblhFc1NkdkhI?=
 =?utf-8?B?ck0rbFRLL1YweWZaWkNieGUwQkVJK1cyY1k0YkdOVzFWaWZuQ09sK1BnQ2V3?=
 =?utf-8?B?ZEFqUGR4QTUzUkhqdFhVcGhaZ1JGaXVqc1JJdnI0NHM3NitnWGJpaFZXVW1J?=
 =?utf-8?B?aURrbHZmSEc0cURGTStJU0EvNkwrWjFOOHVBMnBqTVJ1amthUWx5MURSVjFr?=
 =?utf-8?B?ZFRtQnErV1Y5NHM5b2IzMTdWMEVkTEZLQk1SUkNuOFEwMTI1c2thTmo2dnVW?=
 =?utf-8?B?N0NIV1VJUExuUnBCZG82dm9GenpGWCtrbW9rRHV4TXIweXhGNHJmWnd5TVRV?=
 =?utf-8?B?eGpoTUJVLytNTHBaZjQ4SzI4NVZMTkxQVS9JYmk2MFV4emJuUGNjc2Z4VWNy?=
 =?utf-8?B?Q0hiNTZ4c01LWndUMUM3U0QvNUYveW9wNnFRWlNmMlU3Zjl1aXJWanRSN2hz?=
 =?utf-8?B?bGV2K1dtV0xaNXJxZlVDRXRVcGF4YWREWXR3cW5LVHJsamphdlhQNWlZZUtx?=
 =?utf-8?B?MHFHeC9TZXVxZzd2RTd5NzhXZ1VBSG91OU5tdVdvdXVrSnV6R3FaU0FiRXBU?=
 =?utf-8?B?RjRUTmxzUDgzY3d5cFN5cElCY1daMktrd0lrOHF6NXNoMHdRUTdrZStyUWdU?=
 =?utf-8?B?Y1hMb0JPY1JpU3Jua3l1b3V5YlowR1RxbEN1eTVSbTV4aGQweHcyelBuejZ5?=
 =?utf-8?B?SE1HaitFWXJJS2hodHg0NVRoWERldS9DR1V5aFg1aWZHTWdDZms0TGZpdUFU?=
 =?utf-8?B?NFFKcTh5dkMyaWwvdG9pTVl3SGYxMTFRK3NoWTJIazh0VWZpd0R1ZWJhVGRn?=
 =?utf-8?B?MXFScWVkVDBMN0RQTExuUEJjdmt4cUNVbFBpOVhLYUpkU3IyeXdHcXUzT3VU?=
 =?utf-8?B?U01yNVhoSEJvTTBpTXUvLzFUQ1lEZUVheFZLRDQ5YS93MmlGZ1dBeEwycFI5?=
 =?utf-8?B?M0k3ODYrT2dDRFVudW9wdVZMSmV4ekU4SWNsMmcyQ3U2Tm9iUzZ1Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5672c371-9e57-4ced-b387-08df4f72ac12
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:16:44.5108 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6EsOCETn46zENDf8O+gWu/6Py9tR2E8bGO/cKJf5Hu8PS6UuKHLemZhxeWvCaeuO8YiAw/mgck3MQXHo0Kp6eg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8471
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



On 9/28/2026 11:10 PM, Christian König wrote:
> That case is handled by amdgpu_vm_update_leaves now.
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c |  2 +-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c           |  2 +-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c          |  2 +-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c       | 12 ++++++------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c        |  2 +-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           |  5 +----
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |  3 +--
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c             |  2 +-
>   8 files changed, 13 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index a5d1d83ee5d32..cb46111b2dc8c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -503,7 +503,7 @@ static int vm_update_pds(struct amdgpu_vm *vm, struct amdgpu_sync *sync)
>   	struct amdgpu_device *adev = amdgpu_ttm_adev(pd->tbo.bdev);
>   	int ret;
>   
> -	ret = amdgpu_vm_update_pdes(adev, vm, false);
> +	ret = amdgpu_vm_update_pdes(adev, vm);
>   	if (ret)
>   		return ret;
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> index e7a9c2de46131..eef3acfdb7c73 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -1182,7 +1182,7 @@ static int amdgpu_cs_vm_handling(struct amdgpu_cs_parser *p)
>   	if (r)
>   		return r;
>   
> -	r = amdgpu_vm_update_pdes(adev, vm, false);
> +	r = amdgpu_vm_update_pdes(adev, vm);
>   	if (r)
>   		return r;
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> index 4e4814caf61a9..86a1239e49149 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -811,7 +811,7 @@ amdgpu_gem_va_update_vm(struct amdgpu_device *adev,
>   	}
>   
>   	/* Always update PDEs after we touched the mappings. */
> -	r = amdgpu_vm_update_pdes(adev, vm, false);
> +	r = amdgpu_vm_update_pdes(adev, vm);
>   	if (r)
>   		goto error;
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index aac97dca36e33..899153716b7ef 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -2065,7 +2065,7 @@ static int amdgpu_ualink_unmap_npa_addr(struct amdgpu_device *adev,
>   		goto out;
>   	}
>   
> -	r = amdgpu_vm_update_pdes(adev, vm, false);
> +	r = amdgpu_vm_update_pdes(adev, vm);
>   	if (r) {
>   		dev_err(adev->dev,
>   			"Failed %d to update page directories during unmapping NPA: 0x%llx\n",
> @@ -2119,7 +2119,7 @@ static int amdgpu_ualink_map_npa_addr(struct amdgpu_device *adev, u64 npa_addr,
>   		goto out;
>   	}
>   
> -	r = amdgpu_vm_update_pdes(adev, vm, false);
> +	r = amdgpu_vm_update_pdes(adev, vm);
>   	if (r) {
>   		dev_err(adev->dev,
>   			"failed %d to update page directories for NPA: 0x%llx\n",
> @@ -2661,7 +2661,7 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
>   			break;
>   	}
>   
> -	r = amdgpu_vm_update_pdes(adev, vm, false);
> +	r = amdgpu_vm_update_pdes(adev, vm);
>   	if (r) {
>   		dev_err(adev->dev,
>   			"Failed %d to update page directories during force retry rpcs\n",
> @@ -2798,7 +2798,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>   			break;
>   	}
>   
> -	r = amdgpu_vm_update_pdes(adev, vm, false);
> +	r = amdgpu_vm_update_pdes(adev, vm);
>   	if (r) {
>   		dev_err(adev->dev,
>   			"Failed %d to update page directories during all NPA addresses unmapping\n",
> @@ -4873,7 +4873,7 @@ static void amdgpu_ualink_metadata_npa_unmapping(struct amdgpu_device *adev)
>   		}
>   	}
>   
> -	r = amdgpu_vm_update_pdes(adev, &adev->ualink.npa_vm, false);
> +	r = amdgpu_vm_update_pdes(adev, &adev->ualink.npa_vm);
>   	if (r) {
>   		dev_dbg(adev->dev, "failed %d to update directories\n", r);
>   		goto out_unreserve;
> @@ -5016,7 +5016,7 @@ static int amdgpu_ualink_metadata_npa_mapping(struct amdgpu_device *adev)
>   		}
>   	}
>   
> -	r = amdgpu_vm_update_pdes(adev, &adev->ualink.npa_vm, false);
> +	r = amdgpu_vm_update_pdes(adev, &adev->ualink.npa_vm);
>   	if (r) {
>   		dev_dbg(adev->dev, "failed %d to update directories\n", r);
>   		goto error_npa_mapping;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> index 75d5ceaa53c65..cf427037a8303 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -1173,7 +1173,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
>   		goto retry_lock;
>   	}
>   
> -	ret = amdgpu_vm_update_pdes(adev, vm, false);
> +	ret = amdgpu_vm_update_pdes(adev, vm);
>   	if (ret)
>   		goto unlock_all;
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 017ec0ac0870d..cc6c419ff6fa2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -985,15 +985,13 @@ uint64_t amdgpu_vm_map_gart(const dma_addr_t *pages_addr, uint64_t addr)
>    *
>    * @adev: amdgpu_device pointer
>    * @vm: requested vm
> - * @immediate: submit immediately to the paging queue
>    *
>    * Makes sure all directories are up to date.
>    *
>    * Returns:
>    * 0 for success, error for failure.
>    */
> -int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
> -			  struct amdgpu_vm *vm, bool immediate)
> +int amdgpu_vm_update_pdes(struct amdgpu_device *adev, struct amdgpu_vm *vm)
>   {
>   	struct amdgpu_vm_update_params params;
>   	struct amdgpu_vm_bo_base *entry, *tmp;
> @@ -1011,7 +1009,6 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
>   	memset(&params, 0, sizeof(params));
>   	params.adev = adev;
>   	params.vm = vm;
> -	params.immediate = immediate;
>   
>   	r = vm->update_funcs->prepare(&params, NULL,
>   				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> index 3ff17625a8c0c..a3556cf6dd525 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> @@ -451,8 +451,7 @@ int amdgpu_vm_validate(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   void amdgpu_vm_flush(struct amdgpu_ring *ring, struct amdgpu_job *job,
>   		     bool *need_pipe_sync, bool *emit_spm_needed,
>   		     bool *emit_gds_needed);
> -int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
> -			  struct amdgpu_vm *vm, bool immediate);
> +int amdgpu_vm_update_pdes(struct amdgpu_device *adev, struct amdgpu_vm *vm);
>   int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
>   			  struct amdgpu_vm *vm,
>   			  struct dma_fence **fence);
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index 411bd3394442a..af8d2ede183a1 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -1540,7 +1540,7 @@ svm_range_map_to_gpu(struct kfd_process_device *pdd, struct svm_range *prange,
>   		last_start = prange->start + i + 1;
>   	}
>   
> -	r = amdgpu_vm_update_pdes(adev, vm, false);
> +	r = amdgpu_vm_update_pdes(adev, vm);
>   	if (r) {
>   		pr_debug("failed %d to update directories 0x%lx\n", r,
>   			 prange->start);

Tested-by: Honglei Huang <honghuan@amd.com>

