Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B018C606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 12:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Enobje8f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 479C4112FD1;
	Thu, 17 Dec 2026 12:38:25 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011003.outbound.protection.outlook.com [52.101.57.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED561112FD1;
 Thu, 17 Dec 2026 12:38:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cawXYtlPOW8lAoSOSZeWsVdo5ihstMwRy9M5rJPOnLQ8k+vVIzqrAEYOn1n1rvFcdRIgwCYlnW0BXZThj1F5TCv4jutxMYQg1+fdS0C43ATAa7djgVeSsuAWUWZno17keD3vQuRRsUI6BDHuZlJ6oT76YI7OemFRwH9Aj+ahi+IwDU3Ix4TrjDG7F67FwDwhO5z8w6muymvHJ5l6Kfygq23lyQzD3oSocP+ZEeVi9N+zwJYZafv3r4vExM0dXVspcCpJEfFRgPtGw6l8trhYzX7zmwEeoD9erJuvS9F/SoJKJG+mRsR88/U2ziwFvGQRNs3UCABd7ksdp8aDAp0HMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZEjd70QCpF/+ctlSLu4q8Ycw6lVysjb2/h5e/cqzCS8=;
 b=uHfg+PFYIs7B3JGRjSRpGY6QkOrKwJ4zeVOjqqgsTIyFSoJ/dJiJQMEZ4C0jZP/oXgUrUmTKo9rdZuA5VF1/5Mm9fgCTLFHQUTVci8xo07+C2vQswYCq+92/jUPrEvT0NaNXf0PAjiscceeajlU+rtNoHqeZv5VBup4XwSpy1ww/w4OtSVmy8HkpJ6QDkwtRGDmWK7GWLOSWN6DHxw5N14LFurg7Z+DlXoEA7Tv8WIF4RtDEsLMe62HNZ8Kkc4VLgV4a5mG41tHs0mcp/NES0aLdYToaG1oQN3bqCxqpgnAvCWIPl7xg1lNO2xtIOiLUa1DAuuhw3xBtALit6Ay3Og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZEjd70QCpF/+ctlSLu4q8Ycw6lVysjb2/h5e/cqzCS8=;
 b=Enobje8fhQS1sGnhqw5/9M5+jvX8ErJDBdpP/d/ms8FOCSDpUZ7uv+HPVVPvb9Fc9ZhDtpAyb8OHHt7lSoggsG6OWR4XuJgI/36ZsQsJuldDcvRTpxfkawYKksJ9CIpxix8QF0Sm49QdVO71P0PujhTjUCvIHxLOfPX/+c2UX6g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by MN0PR12MB6055.namprd12.prod.outlook.com (2603:10b6:208:3cd::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:38:13 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 12:38:12 +0000
Message-ID: <fbda975b-815b-40b4-a4fb-b20dfdc7631e@amd.com>
Date: Thu, 17 Dec 2026 13:38:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] drm/amdgpu: split eviction fence allocation and
 installation
To: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261217104745.583789-1-wirsbf@gmail.com>
 <20261217104745.583789-2-wirsbf@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217104745.583789-2-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0215.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|MN0PR12MB6055:EE_
X-MS-Office365-Filtering-Correlation-Id: b0c6313c-cd01-40ac-5eaa-08df5c3a9d1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|261009221227099003|261022105027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: WrPebVfDqShSNbWqrp7C8A2aCYdG5Iwcn4UjH1dNQ8TgpXox+gR8MX/ckybBJrO5tQWq6igJDvqgdZ6BsyO+wJ6rjTxgGZBa55IHjP6F41hJFKa+q86jGlPt5ria6LfTujVqo2j739IE/4krMWX5XtEmCenCTuZKNqlSssMlQUdV8h9L1PBtUKR7zCtf3I7XTYM9gcz+eKyoRWKTvQAw6xiG950cgX1hcCRbcnSFrJ3Z53oZhn+UWc32th4cv5VywT9IMYSepiXwGDjLZc3oKazQ1Dv9kF4pdshzlgnpvdary1gpDevlYvrabFyJu+jgpVy6uRkx3BU6gB6A6gzl9kuZosFSxB7W9/02Liqf2V7qxbHHqhKsukUgo7ZtKLDEr3JKRktZPCd5zRSV6sUzHebL1n36FrW6ItIYfAn4xT7bRLDcXJnAR+88COG12uXW2tllPAIp8YPW82/weSdhhuQTgoyW6v3I7gBjhs9ELJNeMnfyQJeRCVVffMnjZzxOy+8XhnJ6io8LRbWFPoRKEvNxMldriqeadygLaRR7coHA0eiy1jrey+V12FihBvBQ1p6zBBRWj5u58Gzhxdf4J7uaHFnLcprResPDZSc1uS/iURLZespP9ptcUvNB3dVJ6TOHoYds17p5HTXaDDy4QvgljhB+Ix/0GengTTLEq30=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(261009221227099003)(261022105027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UDBqRjdyR2dpZzA0V1NpOERTSGUvN1NoNG02bFBCeFAvaUNua0grWkFxQ2cy?=
 =?utf-8?B?L1hBVDdVd0NHamJxcTJOTDJMVWRmck9hZm1uM0oyWEEvWUg1dnp5d2lhK3RT?=
 =?utf-8?B?U1F6SnA0dXovUXBUUXRCankzK2JaTTRtVkFacFNxVTI5bHRnVyt5cWVmdW04?=
 =?utf-8?B?STRQbTVSM2svU2dxVUJSakVkZTJNTTdaM1JabVY2S3MrWkN2UE11L3ZQWkVZ?=
 =?utf-8?B?bDNkUkZoVit4Ni9xRjlIUjZpTktIQ1dmR0RtcTE1VG5lOHF1VmMzWTFzUWpv?=
 =?utf-8?B?SHNSTVJ5VWFXbUdEd1MvZEpieEhGaXFKcUd3aUJwdW5UUVhMU2lZVWxCYi9z?=
 =?utf-8?B?b2l0YTB2UDVaMWpWQmtyeHpNaHI0TllpRWFFZzFJSmhoYVdUK3FqUXhBN1RU?=
 =?utf-8?B?M3ZmV0ZLMnVYdzcwdE9OYXdiWUE0RkVoR2VXU09XYVFrSVRpN3llY0d3Z2FU?=
 =?utf-8?B?aFFET3RaR3c3OHV1cUJuN3hrTSs3alBlTlIrNklVcFluTEtja2g2eDNyQU9s?=
 =?utf-8?B?U3llcVFrTFI0alpkUWN1b2dyN2lxQnlUV1RNeVBLai9pSzMrak80SGI3ei95?=
 =?utf-8?B?eTJER3BDWmJLN1NOVkVhN2lVK2p3NTczQ0ZFUWN1MUJuVHFUTW5BMFdKd1ps?=
 =?utf-8?B?OTZqM1ZvKzQrVjI4RThNQitNZDVLeFlCTEt2UG1JU1pxb0xzVmRNbnZoaFdw?=
 =?utf-8?B?T3BFYy9OdXJQV3lSaVBEUkFUK0VZS2UrYUlJK0JUaTYyN3huNWgxZ2NCNHpJ?=
 =?utf-8?B?WEVwVnRqRjAzZWVMczV5bHhDVWV3UGhyNTExakdNVnpjcWNVTGhsUytzZS9o?=
 =?utf-8?B?aUpacG5vNjlTMlF3eHpFRVNIZ3BUNjROSFNHZjFTamtySzFhOFVoVWdYK1Ni?=
 =?utf-8?B?dFQ3SVVtRHk2ekozNWlxenpUaDNZckZienZFblVIckoxRzQ4YmI2TnhIaHdl?=
 =?utf-8?B?WHVIQWVMemh1aWVlQVA5bUxKc09sekFrSE9rSHdKK0hmYW84MXlzZnFNUkhF?=
 =?utf-8?B?Z0pzT0hKVjNRT0VVd1FBR2NEelFtald0anc3dnhMZnAwSGl5Z0JjUlhyc3Zt?=
 =?utf-8?B?ZFd0dCs4OVBsV3ZxdE5FRkF3SXRBNHBjbEgwVlFNZVdTK2lFdFk5ZG50NUhp?=
 =?utf-8?B?VnliY1BTV1pudmVHZktvYllWaHQxcDRTT1VtLzdEbTVPNy80YnEyUUt4SG8x?=
 =?utf-8?B?UGtsRjQ3bUNoSVhZNFBkRlk5R2dIUU5reDJ0WUUrR2pLZGU4S2VWZ1NoM0tz?=
 =?utf-8?B?eTQ0QUZ4NXZ4eWdxSm54S3FDUjJRL1oyUEVUTzh6OTNZVHFEQkUxRVErZURp?=
 =?utf-8?B?NFNKbG9ub0dadVh5YktvZmhEMk5iSS9JdGdTcm1UM2RXSXVmRUNDTmFjZm1v?=
 =?utf-8?B?MnFCTEtjcDlZNWJHMGg1U3ljelc4OVBpMnhVZi80ZHZJV2JHK21zK2tyVXlU?=
 =?utf-8?B?c1lUWGZJeVBvTTJxcFkzSkRXZ1lDdVY1akRtRExjajNZMEYyVjFJd1UrV3E3?=
 =?utf-8?B?dVpJam5NalovRlJ2OTYzNzg2VkpkS3Fna1UzbHh0L0p0MndKaXFPVVVaaUFI?=
 =?utf-8?B?NC9TT2J4MjMvRmtpbldwaGpZNUQxWjE2NlFPSldvaXBRb2RxRGEyZVB1bDFI?=
 =?utf-8?B?VnpTVFJ0WlRBUzNWbmpGMDZpd0haeVRIS05wM1hmTlJTb3pFQm5Fb0s3aVRE?=
 =?utf-8?B?UDJwUGEzdHlwN2sybDVjZGUxWC9YNzRmNWFLQ240cmV2RHJnTzNhTGNQWUJx?=
 =?utf-8?B?dzJpNXlNcFpkZTlqTmwxV1A0UkZEY3JkYkpnRk0xYmR1OWRDaTNJMUM4QytW?=
 =?utf-8?B?RUVJUGVOdU9NTWVQZEloNktIVVI2TGRPSkpnM0gvZHN4K3NjN1RBV0w3Wmcv?=
 =?utf-8?B?NWhHV24yU0RNMS9OZWdwMFJ4WGtac0VQT1hDcHJiZDZEZzh0ZUJweHRPUXlN?=
 =?utf-8?B?TkNnbFIyazltVFNRbWdTQm1BQVA4dGJFOVc5RzlPMWpERWJoaVR5SjFpMGxP?=
 =?utf-8?B?ZnM1TVI1ZURZRktOeVVnd1BydXdOcXAxRVRjYmoyYWo5SC9KRlVGU0lQbktv?=
 =?utf-8?B?cmp2VUhuNVJObXZKVUJNLzBkWkgxdzRNSmFTTkVsQzBoMldodlhJZWhFRWFv?=
 =?utf-8?B?aEVHU3VTNFVXRjVMSVlDTCtCSkxSNWZBWlUxQmZKQ0s1cS9qc0w3b1BKZmhl?=
 =?utf-8?B?d0JZNGdhTEQyaEt3N3hPWHM0SmhSaiswcnJmckJ2dDVPc1h6T0xwNWVtTE1h?=
 =?utf-8?B?d0V1U0RnRGsyYnkyeGl3RWdtVG5VaVRNeEJaUjFOSTlHd0VLMFA4Z2trN1lU?=
 =?utf-8?Q?96TZl/BeiVehtCPIqw?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0c6313c-cd01-40ac-5eaa-08df5c3a9d1e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:38:12.5795 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uiqrv4KPKkMoBiU4gdcYEBZL3ioEo9yK5WI4TN8ndrd/akBIfkEGOLZkcTwut9dj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6055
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

On 12/17/26 11:47, Li Sheng wrote:
> amdgpu_evf_mgr_rearm() allocates the new eviction fence, publishes it on
> evf_mgr, and validates each locked BO inside drm_exec before attaching
> the fence. To let the userq restore path check userptr MMU notifier
> validity and install the new eviction fence atomically under
> adev->notifier_lock without allocating memory or sleeping under that
> lock, factor allocation into amdgpu_evf_mgr_alloc_fence() and fence
> publication/attachment into amdgpu_evf_mgr_install_fence().

Yeah the final sequence checking is not implemented yet either.

Userptrs on userqueues are not fully functional yet.

> 
> Also annotate accesses to evf_mgr->shutdown with WRITE_ONCE()/READ_ONCE()

Well that sounds like nonsense to me, we cleanly handle that by flush_work() and/or cancel_work_sync().

> since shutdown runs without holding uq_mgr->userq_mutex. Keep
> amdgpu_evf_mgr_rearm() working for existing callers until userq restore
> switches over in the next patch.
> 
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
>  .../drm/amd/amdgpu/amdgpu_eviction_fence.c    | 73 ++++++++++++++++---
>  .../drm/amd/amdgpu/amdgpu_eviction_fence.h    |  5 ++
>  2 files changed, 69 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> index f8652fd..3e891a6 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> @@ -90,7 +90,7 @@ amdgpu_eviction_fence_suspend_worker(struct work_struct *work)
>         dma_fence_end_signalling(cookie);
>         dma_fence_put(ev_fence);
> 
> -       if (!evf_mgr->shutdown)
> +       if (!READ_ONCE(evf_mgr->shutdown))

Please drop that, this doesn't make any sense at all.

>                 schedule_delayed_work(&uq_mgr->resume_work, 0);
> 
>         mutex_unlock(&uq_mgr->userq_mutex);
> @@ -119,16 +119,24 @@ int amdgpu_evf_mgr_attach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
>         return ret;
>  }
> 
> -int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
> -                        struct drm_exec *exec)
> +/**
> + * amdgpu_evf_mgr_alloc_fence - allocate and initialize a new eviction fence
> + * @evf_mgr: eviction fence manager
> + *
> + * Allocates and initializes an eviction fence without publishing it on
> + * @evf_mgr. Callers that do not hand the returned fence to
> + * amdgpu_evf_mgr_install_fence() must drop it via dma_fence_put().
> + *
> + * Return: pointer to the allocated eviction fence, or NULL on failure.
> + */
> +struct amdgpu_eviction_fence *
> +amdgpu_evf_mgr_alloc_fence(struct amdgpu_eviction_fence_mgr *evf_mgr)
>  {
>         struct amdgpu_eviction_fence *ev_fence;
> -       struct drm_gem_object *obj;
> 
> -       /* Create and initialize a new eviction fence */
>         ev_fence = kzalloc_obj(*ev_fence);
>         if (!ev_fence)
> -               return -ENOMEM;
> +               return NULL;
> waited on in the MMU n
>         ev_fence->evf_mgr = evf_mgr;
>         get_task_comm(ev_fence->timeline_name, current);
> @@ -137,9 +145,56 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
>                          &ev_fence->lock, evf_mgr->ev_fence_ctx,
>                          atomic_inc_return(&evf_mgr->ev_fence_seq));
> 
> +       return ev_fence;
> +}
> +
> +/**
> + * amdgpu_evf_mgr_install_fence - publish and attach a preallocated fence
> + * @evf_mgr: eviction fence manager
> + * @exec: drm execution context holding all target BO reservation locks
> + * @ev_fence: preallocated eviction fence from amdgpu_evf_mgr_alloc_fence()
> + *
> + * Replaces @evf_mgr->ev_fence and attaches @ev_fence as a BOOKKEEP fence to
> + * every object locked in @exec. Callers must reserve one fence slot on each
> + * locked object before calling this function, so installation never allocates
> + * memory or sleeps and may be called while holding locks such as
> + * adev->notifier_lock.

That is to much detail, drop most of it.

> + */
> +void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
> +                                 struct drm_exec *exec,
> +                                 struct amdgpu_eviction_fence *ev_fence)
> +{
> +       struct drm_gem_object *obj;
> +       struct dma_fence *old;
> +
> +       old = rcu_dereference_protected(evf_mgr->ev_fence, true);
> +       rcu_assign_pointer(evf_mgr->ev_fence, &ev_fence->base);
> +       dma_fence_put(old);

That is a good catch, please separate that out in it's own patch.

> +
> +       drm_exec_for_each_locked_object(exec, obj)
> +               dma_resv_add_fence(obj->resv, &ev_fence->base,
> +                                  DMA_RESV_USAGE_BOOKKEEP);
> +}
> +
> +int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
> +                        struct drm_exec *exec)
> +{
> +       struct amdgpu_eviction_fence *ev_fence;
> +       struct drm_gem_object *obj;
> +
> +       /* Create and initialize a new eviction fence */
> +       ev_fence = amdgpu_evf_mgr_alloc_fence(evf_mgr);
> +       if (!ev_fence)
> +               return -ENOMEM;
> +
>         /* Remember it for newly added BOs */
> -       dma_fence_put(evf_mgr->ev_fence);
> -       evf_mgr->ev_fence = &ev_fence->base;
> +       {
> +               struct dma_fence *old =
> +                       rcu_dereference_protected(evf_mgr->ev_fence, true);
> +
> +               rcu_assign_pointer(evf_mgr->ev_fence, &ev_fence->base);
> +               dma_fence_put(old);
> +       }

Completely drop that.

> 
>         /* And add it to all existing BOs */
>         drm_exec_for_each_locked_object(exec, obj) {
> @@ -171,7 +226,7 @@ void amdgpu_evf_mgr_init(struct amdgpu_eviction_fence_mgr *evf_mgr)
> 
>  void amdgpu_evf_mgr_shutdown(struct amdgpu_eviction_fence_mgr *evf_mgr)
>  {
> -       evf_mgr->shutdown = true;
> +       WRITE_ONCE(evf_mgr->shutdown, true);

Drop that as well.

Regards,
Christian.

>         /* Make sure that the shutdown is visible to the suspend work */
>         flush_work(&evf_mgr->suspend_work);
>  }
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
> index 2a750ad..5828da2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
> @@ -58,6 +58,11 @@ amdgpu_evf_mgr_get_fence(struct amdgpu_eviction_fence_mgr *evf_mgr)
>         return ev_fence;
>  }
> 
> +struct amdgpu_eviction_fence *
> +amdgpu_evf_mgr_alloc_fence(struct amdgpu_eviction_fence_mgr *evf_mgr);
> +void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
> +                                 struct drm_exec *exec,
> +                                 struct amdgpu_eviction_fence *ev_fence);
>  int amdgpu_evf_mgr_attach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
>                                 struct amdgpu_bo *bo);
>  int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
> --
> 2.56.1
> 

