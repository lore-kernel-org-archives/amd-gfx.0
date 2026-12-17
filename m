Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0A3606A32C
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 12:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xYeaDxA6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91EC5112FE8;
	Thu, 17 Dec 2026 12:40:34 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010054.outbound.protection.outlook.com [52.101.85.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D962112FE7;
 Thu, 17 Dec 2026 12:40:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J3cbaEMmLtsj3eD/SdZY9tNLApUOaXX4WXsBXM9C+zITPDHKDPY6bLLNtkYoV/YGJQJhptQo2T74KR1X0iy/SUdzgE7beQt1kNF72nTn2yzH8sc7gzf0Xyvi+0tqcwSE0wt4yeX695aHixQr9iDcexhacf3xQf9TdioNQc632eLMZUCUMOvxoUg8swz2XYP206oBvAf+9pGOFiiY6p2SNHNovTjDFuOSwIOY3SvBnn31ESCkxrmtNHyxhDqjJW82g0dISjcAcVmzIuj34gE8lRzQyg5dO2Uu6hnlqb3Ieotl9ciF6HhG0L6SAtSc2iNrOQGa1/mif1sAUJdfwE669w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JNd9yB+Z2acbuZbnUDFZOPHg4J86mlYiC/EfXDr3n0Y=;
 b=HTQgVhbWqL5bMYkAaxRdDRx35FIs9jANXrx4MHjMfsVS65PtId2dXC/FyD7JqNFKL8xUDMHqoM9DgUjD7PcBEXlgbwI10SmF+5jlm0iBbKfv6dPk3BG1MuhFg6vt0uKUv8YKiqQe3vq6qDcqSNeHDbPegQ+MzEH/WESOsWHdskJyQ+9i3AMuddMZSkjLUD1PscXy+LzJ/ISfXLrFBABUg+J9OLXRHLjG+lE3Q7qRVLzNDfXhyxK+zR6P9gWYvW+qmJiQ/+qglu2OUOH0Y7nmKJUkSE7eIJpDovc75Tv+Dt/eyAA1BSHr0x7sSN7KKQsLS8yXyrPpti2xWi92htE0HQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JNd9yB+Z2acbuZbnUDFZOPHg4J86mlYiC/EfXDr3n0Y=;
 b=xYeaDxA6NX3TXP/lww1ci5U7V1MgeHXdXeI9/V3qQNXRX6d0cJCzjz6QM1ujlu+RDR0YHUb6jLdVyLX+h1CnCIFA3kfXPl9c2hWyz0GNNH8Nft7zRl/HTJLvz4yPp3ZeFq297NobGYgOEBhAXbOW9T/Nkr6L1RUlJ6EqSqgNXBs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by MN0PR12MB6055.namprd12.prod.outlook.com (2603:10b6:208:3cd::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:40:24 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 12:40:24 +0000
Message-ID: <3c9e5203-4e3d-44c1-949e-19daa3f10dd1@amd.com>
Date: Thu, 17 Dec 2026 13:40:20 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drm/amdgpu/userq: revalidate userptr BOs from
 individual VM list on restore
To: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261217104745.583789-1-wirsbf@gmail.com>
 <20261217104745.583789-3-wirsbf@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217104745.583789-3-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0216.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::20) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|MN0PR12MB6055:EE_
X-MS-Office365-Filtering-Correlation-Id: b66261fa-7e74-4da4-bfcb-08df5c3aeb4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|261009221227099003|261022105027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 77mb8hMGmuDziKcP81fzvMbOD+z3kZTpDjmBZ9zVImkfHfHumHYUlsJQv+5JRodwWkzHwDDgIDTixUHA0mZquVdxG1idFeqMe8/fE+1dvBqS/FVVsiO8Dstet2sUrqxi4QeTorAH0n4zCPkno73+pE3MLwWYOx5/3uydPJGX+krsNqf8DzAxzy8RCvMc0Rfd7fPW5BScvmfnmpge5XwmT5k7YNrMZauJG6GCfNcLyydsHLLPInTqsxmTx+7873NVWuVH9OhFJVytXqBVlyMFT5i6OClE2DiXJE+oxrQYQOoN+I19PkDsWZ4grgLaIeTOR2LWApBxZrWAQm70IVfBYWPMnCQ0l0olAe9JbRhiApXSUIL7b0mxKoKiYVmsiaakTJzYsHcLrem6WGpRTAkY+G0ENY2gwmBzUQCK0JwpoO/so6OT1yr8Mumog5qZemm83NxafYxXHzsHOSRbOCsPQ+itjm8hShn8KFt/nt2XM/+SI2D9qpbXFO48FYmHQ3hejIhxqJ7gS6TqWtakMZghICHZ3Ok9s3Rvm+9NAowJx2yRXK12xWFhp60XpfKXF6vA8jQkoB41fRivdur3pXXpF573aNYT1P6BwRdN1rDb1J5wa7oLKKFt/yLuK8rD5dr5Dzvi9cLv4GC/hSH3+TQo3SdVeKZfyCr7blhgmYiZKZA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(261009221227099003)(261022105027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SnZIb25zZ3VxQ3BmMXRTbmhFQkU0QlRYNDQ4L0kwSTdXcHpQWTVrTGNzMC9p?=
 =?utf-8?B?RFB5TkVpdnpJTzN6bGlwczdxODlLc2d6dHZ1ZFFyMm9wZm8xekxJWVE0bEFj?=
 =?utf-8?B?VzkvSGtzRm5GOGhSSm4zd3ptT1RVVWZFZ2NUcUZlT1FkNW1xWmFTemxiZG0y?=
 =?utf-8?B?VHNtb3BXeE5MVXRoVFQxRmNlVjFvd0pDaWNCT2Nid244VXlGaWNISTc5dVVX?=
 =?utf-8?B?cHg3aC9OQ3hIM25XRk5RaE9qbGZXOVB6NFFPNFdYM3NnSGVkRkZPazlyaXlw?=
 =?utf-8?B?bmFWb2c0ZGhIUXBIKzc4T1J0VG96Z0hHNkNvMVhVRGpWeVVwbHFsbEZMaGky?=
 =?utf-8?B?QnROM1N4MHQyNERzM2tmOHNHN3RSREthVC80aERvd2ZxWTAwSGRIWFBPOG9l?=
 =?utf-8?B?QktpUTJKVm5CS0JwdGxWMFhCZU82aXZVc240Rjk0TjZQdDd1ZFZIMDN1Y1ND?=
 =?utf-8?B?blRCNjliSDBXaGYyNlJHZ3NMSkdTNWhDMTFsa0oxTWRmMmJIcHd4SnVsSTJt?=
 =?utf-8?B?TzJyL1NzZk5OSmRLRDVGek5PUGRKVFNSYU5uajhhOElGL0hXT2lGVlo3dWdB?=
 =?utf-8?B?eWhib2ppdFdXcGFQT0cveWljS0owaWJYMWF0MFY4QlNneWw5emcza3FPU0x6?=
 =?utf-8?B?b1hhNHRMaVY1WXoySWpXazR5M3R4c1NFSEVqYzZkY01lUDcrb2hpbmF3bWJp?=
 =?utf-8?B?Q3p3L2duVm0yWG83QVloekhqR3dvelp4d2VMSWtQeXRpVnhXdkRFNXRGV3Jm?=
 =?utf-8?B?V1BxSC91Y1NoMVo5VnhVTkgvTzhnc3IzZkk5RzR4eHJlTjQzOC9RL0FFMElX?=
 =?utf-8?B?bVF6R29IMFBpY1pZWmtoQTZjVE1ZMWEvNUlhV1ZhM05TY0NaWHY1b2M5ajc5?=
 =?utf-8?B?akl4MUlXMkdUYitxZGtIa1Mxa21PY1hXaEhKdlVSNGpKMUUyMFV2S3E3aldJ?=
 =?utf-8?B?anhNd3E5djdKTVBwNS9QRExBN0VldjA3YTFqOHA3ZHk4NFBNUlZpMTNHMXRI?=
 =?utf-8?B?WnFDUjMyYUVxRGo1a283UGZub09mN2V4Nkc0YlZNUHdnRnp2RXFVcExJNXBN?=
 =?utf-8?B?ZUVKRSs2ZlNlSi9BVkJhaks3djBSZjhPSGJYNGNlVVFRNFd0L3dBTUZ0UDIw?=
 =?utf-8?B?Z0h2RmFHTmVsNE9UdUtDbWQzYm1KbkRiaFlVcVR3U2tyTGtVTkw2QloyMkx5?=
 =?utf-8?B?ckd1cnpYWmJWem0rc3FBUEROejdWWmQyWTdZeGlQTTlhdEYyOUpleXVOdVFC?=
 =?utf-8?B?dHRjWTgrRmNqRlN0akNzWWxMLzdleXlPdGo1YiswR0tma3JDY21YblVDVnp3?=
 =?utf-8?B?d3ZXVkc2ZHUxRFNWaGt5S3Z2dU54SzNmVnFuYTR1YmxEbVJzNTF3K0gxcGVj?=
 =?utf-8?B?cnNlUzg2c2dLRDZqN1RXYSs2UVpZWTl4RGV5SnZPQU8zS3AxdjI3aEdmMVNJ?=
 =?utf-8?B?NEpJUExrNU1adDBNa0swWXJVSHkwemp6ZGxwVTFRWFR3ZXFhVEdSNlRPWVcr?=
 =?utf-8?B?NUdOK0dTVWFhV3MzSUVnQmpoSnhxNWFWRFBmUnlPM1VXT1I5bWZtV05FOVVV?=
 =?utf-8?B?UzJkTlR6NmFGZ1pjMUd3QWhzWURRV2M2ZUd3cFRrV25oWEh3bUxGZzcxYTQ4?=
 =?utf-8?B?ZXBLbEdOMjlhOERrZzBnMGhZdzJPdzkrOHhhTjJTZ1g3akR2ckF2b3hWOUR5?=
 =?utf-8?B?Ulg5enRJT0JYbEl5aE43YjlOeVJUNXYwN09MN2JORmpmYmx2QUs0SnNsclM1?=
 =?utf-8?B?NEE5c0JFREhnNC9HOU1NYjNRQmhGV2tKcmNOVVNxaGU5Y0JBbDZVelEvSlNz?=
 =?utf-8?B?RzgvTXVocXlrcHV5aHJNSUUvYlVsQm8wNlo3aFIybU1vV1Q2eHdNMys3MHdM?=
 =?utf-8?B?c0lSTGJuYnEvQkVMNHNrd0oxb3BaNXFXaEpJVmxiZ3R1TE0zei9ZMVpWOW02?=
 =?utf-8?B?YjAyMndKbkxWTEpUcm95bDBPTjhrRm1zSUhGckE5UW43SlZtRDd4dmR3QktE?=
 =?utf-8?B?UTRZWTBDY0pydlFnQjBRUHgrR3RDN1A2bGRhTTQzMmFJWjQwM2w0SllyODd5?=
 =?utf-8?B?NFlJZ01RaGFwRXV1aE1GVjdQeHpWUHRFcmZmei9LRythTXNseExtY2dPa1JD?=
 =?utf-8?B?RklUamRVRU84dGd6SEhhMHlIeUlPRHk3eFRGVWN0dVhGMk1saUsvMytZUDAv?=
 =?utf-8?B?SlhESHE5bEc3citMRnhyaDFHUEp4YWVIYy9VRk1BTXZXUE43c3JOSVNkVENG?=
 =?utf-8?B?amIrMG9RUUpnK2dtMVdZQ2VZcHliQlJjVVFEN3o4SVlqdW9mYkpQaDFaL0dD?=
 =?utf-8?Q?MqrdUX4k4VgIJDf//d?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b66261fa-7e74-4da4-bfcb-08df5c3aeb4e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:40:23.9864 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k5oPmG6j+uAV4mwFvZ1iWuH1XNOrEiOW/+vfWUyzFyyeqW1XBD8h8+Um+eYzVCsJ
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
> Commit 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
> switched the userptr revalidation and page-table fence wait loops in
> amdgpu_userq_vm_validate_and_restore_queue() from vm->done to
> vm->always_valid.idle. Because userptr BOs use private reservation
> objects, they live on vm->individual.*, never vm->always_valid.*.
> 
> Fix individual/userptr validation and close the MMU notifier race on
> userqueue VM restore:
> - Leave userptr BOs off ttm_bo_validate(allowed_domains) in
>   amdgpu_userq_bo_validate() and WPTR locking, and clear stale PTEs on
>   invalidated userptrs (ignoring KFD-managed userptr BOs whose HMM
>   notifiers are managed separately by KFD).
> - Walk locked objects in &exec for both DRM userptr revalidation and
>   individual last_pt_update waits (skipping always_valid, kernel, and
>   unbound/KFD BOs, plus BOs no longer present in the VM).
> - Track the validated MMU interval sequence on struct amdgpu_ttm_tt so
>   already-valid userptrs avoid redundant HMM faults, key the HMM xarray
>   by BO pointer, check xa_store() errors, free hmm_pfns early, and
>   handle -EFAULT/-EPERM/-ESRCH (leaving PTEs cleared) and bounded
>   -EAGAIN retries cleanly.
> - Lock tracked range->bo entries across retry passes, reserve one
>   BOOKKEEP fence slot per locked BO prior to acquiring
>   adev->notifier_lock, and verify all userptr BOs under
>   adev->notifier_lock before installing the eviction fence and calling
>   amdgpu_vm_handle_moved(adev, vm, &exec.ticket).
> 
> Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
> Cc: stable@vger.kernel.org

Userqueues is still a beta feature and userptr support for userqueues is not completely implemented yet.

So completely drop that, there is also quite a bit of sequence number checking missing.

> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
>  .../drm/amd/amdgpu/amdgpu_eviction_fence.c    |  29 --
>  .../drm/amd/amdgpu/amdgpu_eviction_fence.h    |   2 -
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |  36 +++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h       |   6 +
>  drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 281 +++++++++++++++---
>  5 files changed, 287 insertions(+), 67 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> index 3e891a6..e824e02 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> @@ -176,35 +176,6 @@ void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
>                                    DMA_RESV_USAGE_BOOKKEEP);
>  }
> 
> -int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
> -                        struct drm_exec *exec)
> -{
> -       struct amdgpu_eviction_fence *ev_fence;
> -       struct drm_gem_object *obj;
> -
> -       /* Create and initialize a new eviction fence */
> -       ev_fence = amdgpu_evf_mgr_alloc_fence(evf_mgr);
> -       if (!ev_fence)
> -               return -ENOMEM;
> -
> -       /* Remember it for newly added BOs */
> -       {
> -               struct dma_fence *old =
> -                       rcu_dereference_protected(evf_mgr->ev_fence, true);
> -
> -               rcu_assign_pointer(evf_mgr->ev_fence, &ev_fence->base);
> -               dma_fence_put(old);
> -       }
> -
> -       /* And add it to all existing BOs */
> -       drm_exec_for_each_locked_object(exec, obj) {
> -               struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
> -
> -               amdgpu_evf_mgr_attach_fence(evf_mgr, bo);
> -       }
> -       return 0;
> -}
> -
>  void amdgpu_evf_mgr_detach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
>                                  struct amdgpu_bo *bo)
>  {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
> index 5828da2..5335d39 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
> @@ -65,8 +65,6 @@ void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
>                                   struct amdgpu_eviction_fence *ev_fence);
>  int amdgpu_evf_mgr_attach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
>                                 struct amdgpu_bo *bo);
> -int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
> -                        struct drm_exec *exec);
>  void amdgpu_evf_mgr_detach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
>                                  struct amdgpu_bo *bo);
>  void amdgpu_evf_mgr_init(struct amdgpu_eviction_fence_mgr *evf_mgr);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index 642150d..f913832 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -743,6 +743,8 @@ struct amdgpu_ttm_tt {
>         uint64_t                userptr;
>         struct task_struct      *usertask;
>         uint32_t                userflags;
> +       unsigned long           notifier_seq;
> +       bool                    notifier_seq_valid;

That approach is nonsense. You need the sequence number checking in the VM code and not here.

Regards,
Christian.

>         bool                    bound;
>         int32_t                 pool_id;
>  };
> @@ -804,6 +806,32 @@ out_unlock:
>         return r;
>  }
> 
> +/**
> + * amdgpu_ttm_tt_userptr_valid - check if bound userptr pages match CPU mappings
> + * @bo: userptr buffer object to test
> + * @locked: true when caller holds @adev->notifier_lock
> + *
> + * Return: true if @bo has bound userptr pages whose recorded MMU interval
> + * sequence has not been invalidated, false otherwise.
> + */
> +bool amdgpu_ttm_tt_userptr_valid(struct amdgpu_bo *bo, bool locked)
> +{
> +       struct amdgpu_ttm_tt *gtt;
> +
> +       if (!bo || !bo->tbo.ttm)
> +               return false;
> +
> +       gtt = ttm_to_amdgpu_ttm_tt(bo->tbo.ttm);
> +       if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) || !gtt->notifier_seq_valid)
> +               return false;
> +
> +       if (locked)
> +               return !mmu_interval_read_retry(&bo->notifier,
> +                                               gtt->notifier_seq);
> +
> +       return !mmu_interval_check_retry(&bo->notifier, gtt->notifier_seq);
> +}
> +
>  #endif
> 
>  /*
> @@ -815,10 +843,18 @@ out_unlock:
>   */
>  void amdgpu_ttm_tt_set_user_pages(struct ttm_tt *ttm, struct amdgpu_hmm_range *range)
>  {
> +       struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
>         unsigned long i;
> 
>         for (i = 0; i < ttm->num_pages; ++i)
>                 ttm->pages[i] = range ? hmm_pfn_to_page(range->hmm_range.hmm_pfns[i]) : NULL;
> +
> +       if (range) {
> +               gtt->notifier_seq = range->hmm_range.notifier_seq;
> +               gtt->notifier_seq_valid = true;
> +       } else {
> +               gtt->notifier_seq_valid = false;
> +       }
>  }
> 
>  /*
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> index 19b2389..3752d84 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> @@ -214,12 +214,18 @@ uint64_t amdgpu_ttm_domain_start(struct amdgpu_device *adev, uint32_t type);
>  #if IS_ENABLED(CONFIG_DRM_AMDGPU_USERPTR)
>  int amdgpu_ttm_tt_get_user_pages(struct amdgpu_bo *bo,
>                                  struct amdgpu_hmm_range *range);
> +bool amdgpu_ttm_tt_userptr_valid(struct amdgpu_bo *bo, bool locked);
>  #else
>  static inline int amdgpu_ttm_tt_get_user_pages(struct amdgpu_bo *bo,
>                                                struct amdgpu_hmm_range *range)
>  {
>         return -EPERM;
>  }
> +
> +static inline bool amdgpu_ttm_tt_userptr_valid(struct amdgpu_bo *bo, bool locked)
> +{
> +       return false;
> +}
>  #endif
> 
>  #if IS_ENABLED(CONFIG_HMM_MIRROR)
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> index 783459f..4fbdf5a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -1063,6 +1063,8 @@ amdgpu_userq_bo_validate(struct amdgpu_device *adev, struct drm_exec *exec,
> 
>         spin_lock(&vm->individual_lock);
>         while (!list_empty(&vm->individual.needs_update)) {
> +               bool is_userptr, clear;
> +
>                 bo_va = list_first_entry(&vm->individual.needs_update,
>                                          struct amdgpu_bo_va,
>                                          base.vm_status);
> @@ -1076,13 +1078,22 @@ amdgpu_userq_bo_validate(struct amdgpu_device *adev, struct drm_exec *exec,
>                 if (unlikely(ret))
>                         return ret;
> 
> -               amdgpu_bo_placement_from_domain(bo, bo->allowed_domains);
> -               ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
> -               if (ret)
> -                       return ret;
> +               is_userptr = amdgpu_ttm_tt_is_userptr(bo->tbo.ttm);
> +               if (!is_userptr) {
> +                       amdgpu_bo_placement_from_domain(bo, bo->allowed_domains);
> +                       ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
> +                       if (ret)
> +                               return ret;
> +               }
> +
> +               clear = false;
> +               if (is_userptr)
> +                       clear = !bo->kfd_bo || !bo->tbo.resource ||
> +                               bo->tbo.resource->mem_type == TTM_PL_SYSTEM ||
> +                               READ_ONCE(bo->kfd_bo->invalid);
> 
>                 /* This moves the bo_va to the idle list */
> -               ret = amdgpu_vm_bo_update(adev, bo_va, false);
> +               ret = amdgpu_vm_bo_update(adev, bo_va, clear);
>                 if (ret)
>                         return ret;
> 
> @@ -1093,6 +1104,80 @@ amdgpu_userq_bo_validate(struct amdgpu_device *adev, struct drm_exec *exec,
>         return 0;
>  }
> 
> +#define AMDGPU_USERQ_MAX_RESTORE_RETRIES 8
> +#define AMDGPU_USERQ_RESTORE_DELAY_MS 1
> +#define AMDGPU_USERQ_XA_FETCH XA_MARK_0
> +#define AMDGPU_USERQ_XA_FAILED XA_MARK_1
> +
> +static bool amdgpu_userq_userptrs_valid_locked(struct amdgpu_vm *vm,
> +                                              struct drm_exec *exec,
> +                                              struct xarray *xa)
> +{
> +       struct amdgpu_hmm_range *range;
> +       struct drm_gem_object *obj;
> +       unsigned long tmp_key;
> +
> +       dma_resv_assert_held(vm->root.bo->tbo.base.resv);
> +
> +       xa_for_each(xa, tmp_key, range) {
> +               if (xa_get_mark(xa, tmp_key, AMDGPU_USERQ_XA_FAILED))
> +                       continue;
> +               if (!amdgpu_hmm_range_valid(range))
> +                       return false;
> +       }
> +
> +       drm_exec_for_each_locked_object(exec, obj) {
> +               struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
> +               struct amdgpu_bo_va *bo_va;
> +
> +               if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) || bo->kfd_bo)
> +                       continue;
> +               if (xa_load(xa, (unsigned long)bo))
> +                       continue;
> +
> +               bo_va = amdgpu_vm_bo_find(vm, bo);
> +               if (!bo_va)
> +                       continue;
> +
> +               if (!bo->tbo.resource ||
> +                   bo->tbo.resource->mem_type != TTM_PL_TT ||
> +                   !amdgpu_ttm_tt_userptr_valid(bo, true))
> +                       return false;
> +       }
> +
> +       return true;
> +}
> +
> +static void amdgpu_userq_unbind_invalid_userptrs(struct amdgpu_device *adev,
> +                                                struct amdgpu_vm *vm,
> +                                                struct xarray *xa)
> +{
> +       struct ttm_operation_ctx ctx = { false, false };
> +       struct amdgpu_hmm_range *range;
> +       unsigned long tmp_key;
> +
> +       xa_for_each(xa, tmp_key, range) {
> +               struct amdgpu_bo *bo = range->bo;
> +               struct amdgpu_bo_va *bo_va;
> +
> +               if (xa_get_mark(xa, tmp_key, AMDGPU_USERQ_XA_FAILED) ||
> +                   amdgpu_hmm_range_valid(range))
> +                       continue;
> +
> +               if (bo->tbo.resource &&
> +                   bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
> +                       amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
> +                       ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
> +               }
> +
> +               bo_va = amdgpu_vm_bo_find(vm, bo);
> +               if (bo_va)
> +                       amdgpu_vm_bo_update(adev, bo_va, true);
> +
> +               xa_set_mark(xa, tmp_key, AMDGPU_USERQ_XA_FETCH);
> +       }
> +}
> +
>  /* Make sure the whole VM is ready to be used */
>  static int
>  amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
> @@ -1101,11 +1186,14 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
>         bool invalidated = false, new_addition = false;
>         struct ttm_operation_ctx ctx = { true, false };
>         struct amdgpu_device *adev = uq_mgr->adev;
> +       struct amdgpu_eviction_fence *ev_fence = NULL;
>         struct amdgpu_hmm_range *range;
>         struct amdgpu_vm *vm = &fpriv->vm;
> -       unsigned long key, tmp_key;
> +       unsigned int retries = 0;
> +       unsigned long tmp_key;
>         struct amdgpu_bo_va *bo_va;
>         struct amdgpu_usermode_queue *queue;
> +       struct drm_gem_object *obj;
>         struct amdgpu_bo *bo;
>         struct drm_exec exec;
>         struct xarray xa;
> @@ -1150,6 +1238,14 @@ retry_lock:
>                 if (unlikely(ret))
>                         goto unlock_all;
> 
> +               xa_for_each(&xa, tmp_key, range) {
> +                       ret = drm_exec_prepare_obj(&exec, &range->bo->tbo.base,
> +                                                  TTM_NUM_MOVE_FENCES + 1);
> +                       drm_exec_retry_on_contention(&exec);
> +                       if (unlikely(ret))
> +                               goto unlock_all;
> +               }
> +
>                 /*
>                  * WPTR BOs are VM-mapped, but each BO has its own reservation
>                  * object. Lock them into this drm_exec ww context so the later
> @@ -1168,6 +1264,9 @@ retry_lock:
>                         if (unlikely(ret))
>                                 goto unlock_all;
> 
> +                       if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
> +                               continue;
> +
>                         amdgpu_bo_placement_from_domain(bo, bo->allowed_domains);
>                         ret = ttm_bo_validate(&bo->tbo, &bo->placement, &wptr_ctx);
>                         if (unlikely(ret))
> @@ -1178,22 +1277,53 @@ retry_lock:
>         if (invalidated) {
>                 xa_for_each(&xa, tmp_key, range) {
>                         bo = range->bo;
> -                       amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
> -                       ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
> -                       if (ret)
> -                               goto unlock_all;
> +                       bo_va = amdgpu_vm_bo_find(vm, bo);
> +                       if (!bo_va) {
> +                               xa_erase(&xa, tmp_key);
> +                               amdgpu_hmm_range_free(range);
> +                               continue;
> +                       }
> +
> +                       if (xa_get_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FAILED)) {
> +                               if (bo->tbo.resource &&
> +                                   bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
> +                                       amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
> +                                       ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
> +                               }
> +                               ret = amdgpu_vm_bo_update(adev, bo_va, true);
> +                               if (ret)
> +                                       goto unlock_all;
> +                               continue;
> +                       }
> +
> +                       if (xa_get_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FETCH))
> +                               continue;
> +
> +                       if (bo->tbo.resource &&
> +                           bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
> +                               amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
> +                               ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
> +                               if (ret)
> +                                       goto unlock_all;
> +                       }
> 
>                         amdgpu_ttm_tt_set_user_pages(bo->tbo.ttm, range);
> +                       kvfree(range->hmm_range.hmm_pfns);
> +                       range->hmm_range.hmm_pfns = NULL;
> 
>                         amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_GTT);
>                         ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>                         if (ret)
>                                 goto unlock_all;
> +
> +                       ret = amdgpu_vm_bo_update(adev, bo_va, false);
> +                       if (ret)
> +                               goto unlock_all;
>                 }
>                 invalidated = false;
>         }
> 
> -       ret = amdgpu_vm_handle_moved(adev, vm, NULL);
> +       ret = amdgpu_vm_handle_moved(adev, vm, &exec.ticket);
>         if (ret)
>                 goto unlock_all;
> 
> @@ -1207,45 +1337,73 @@ retry_lock:
>         if (ret)
>                 goto unlock_all;
> 
> -       key = 0;
>         /* Validate User Ptr BOs */
> -       list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status) {
> -               bo = bo_va->base.bo;
> -               if (!bo)
> +       drm_exec_for_each_locked_object(&exec, obj) {
> +               unsigned long bo_key;
> +
> +               bo = gem_to_amdgpu_bo(obj);
> +               if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) || bo->kfd_bo)
>                         continue;
> 
> -               if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
> +               bo_va = amdgpu_vm_bo_find(vm, bo);
> +               if (!bo_va)
>                         continue;
> 
> -               range = xa_load(&xa, key);
> -               if (range && range->bo != bo) {
> -                       xa_erase(&xa, key);
> -                       amdgpu_hmm_range_free(range);
> -                       range = NULL;
> +               bo_key = (unsigned long)bo;
> +               range = xa_load(&xa, bo_key);
> +               if (range) {
> +                       if (xa_get_mark(&xa, bo_key, AMDGPU_USERQ_XA_FETCH))
> +                               new_addition = true;
> +                       continue;
>                 }
> 
> +               if (bo->tbo.resource &&
> +                   bo->tbo.resource->mem_type == TTM_PL_TT &&
> +                   amdgpu_ttm_tt_userptr_valid(bo, false) &&
> +                   !bo_va->cleared && !bo_va->base.moved &&
> +                   list_empty(&bo_va->invalids))
> +                       continue;
> +
> +               range = amdgpu_hmm_range_alloc(bo);
>                 if (!range) {
> -                       range = amdgpu_hmm_range_alloc(bo);
> -                       if (!range) {
> -                               ret = -ENOMEM;
> -                               goto unlock_all;
> -                       }
> +                       ret = -ENOMEM;
> +                       goto unlock_all;
> +               }
> 
> -                       xa_store(&xa, key, range, GFP_KERNEL);
> -                       new_addition = true;
> +               ret = xa_err(xa_store(&xa, bo_key, range, GFP_KERNEL));
> +               if (ret) {
> +                       amdgpu_hmm_range_free(range);
> +                       goto unlock_all;
>                 }
> -               key++;
> +               xa_set_mark(&xa, bo_key, AMDGPU_USERQ_XA_FETCH);
> +               new_addition = true;
>         }
> 
>         if (new_addition) {
> +               if (++retries > AMDGPU_USERQ_MAX_RESTORE_RETRIES) {
> +                       ret = -EAGAIN;
> +                       goto unlock_all;
> +               }
> +
>                 drm_exec_fini(&exec);
> -               xa_for_each(&xa, tmp_key, range) {
> -                       if (!range)
> +               xa_for_each_marked(&xa, tmp_key, range, AMDGPU_USERQ_XA_FETCH) {
> +                       kvfree(range->hmm_range.hmm_pfns);
> +                       range->hmm_range.hmm_pfns = NULL;
> +                       ret = amdgpu_ttm_tt_get_user_pages(range->bo, range);
> +                       if (ret == -EFAULT || ret == -EPERM || ret == -ESRCH) {
> +                               xa_clear_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FETCH);
> +                               xa_set_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FAILED);
> +                               ret = 0;
>                                 continue;
> -                       bo = range->bo;
> -                       ret = amdgpu_ttm_tt_get_user_pages(bo, range);
> +                       }
> +                       if (ret == -EAGAIN) {
> +                               ret = 0;
> +                               continue;
> +                       }
>                         if (ret)
>                                 goto free_ranges;
> +
> +                       xa_clear_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FETCH);
>                 }
> 
>                 invalidated = true;
> @@ -1264,6 +1422,16 @@ retry_lock:
>          */
>         list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status)
>                 dma_fence_wait(bo_va->last_pt_update, false);
> +       drm_exec_for_each_locked_object(&exec, obj) {
> +               bo = gem_to_amdgpu_bo(obj);
> +               if (amdgpu_vm_is_bo_always_valid(vm, bo) ||
> +                   bo->tbo.type == ttm_bo_type_kernel)
> +                       continue;
> +
> +               bo_va = amdgpu_vm_bo_find(vm, bo);
> +               if (bo_va)
> +                       dma_fence_wait(bo_va->last_pt_update, false);
> +       }
>         /*
>          * The PRT bo_va is kept off the state lists, so its PTE update fence
>          * lands in prt_va->last_pt_update rather than vm->last_update; wait on
> @@ -1279,6 +1447,11 @@ retry_lock:
>                         goto unlock_all;
>                 }
> 
> +               if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) &&
> +                   (!bo->tbo.resource ||
> +                    bo->tbo.resource->mem_type != TTM_PL_TT))
> +                       continue;
> +
>                 ret = amdgpu_ttm_alloc_gart(&bo->tbo);
>                 if (unlikely(ret)) {
>                         drm_file_err(uq_mgr->file,
> @@ -1290,15 +1463,42 @@ retry_lock:
>                 queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(bo) + queue->wptr_offset;
>         }
> 
> -       ret = amdgpu_evf_mgr_rearm(&fpriv->evf_mgr, &exec);
> -       if (ret) {
> -               drm_file_err(uq_mgr->file, "Failed to replace eviction fence\n");
> +       ev_fence = amdgpu_evf_mgr_alloc_fence(&fpriv->evf_mgr);
> +       if (!ev_fence) {
> +               drm_file_err(uq_mgr->file, "Failed to allocate eviction fence\n");
> +               ret = -ENOMEM;
>                 goto unlock_all;
>         }
> 
> +       drm_exec_for_each_locked_object(&exec, obj) {
> +               ret = dma_resv_reserve_fences(obj->resv, 1);
> +               if (ret)
> +                       goto unlock_all;
> +       }
> +
> +       mutex_lock(&adev->notifier_lock);
> +       if (!amdgpu_userq_userptrs_valid_locked(vm, &exec, &xa)) {
> +               mutex_unlock(&adev->notifier_lock);
> +               dma_fence_put(&ev_fence->base);
> +               ev_fence = NULL;
> +               amdgpu_userq_unbind_invalid_userptrs(adev, vm, &xa);
> +               if (++retries > AMDGPU_USERQ_MAX_RESTORE_RETRIES) {
> +                       ret = -EAGAIN;
> +                       goto unlock_all;
> +               }
> +               drm_exec_fini(&exec);
> +               invalidated = false;
> +               goto retry_lock;
> +       }
> +       amdgpu_evf_mgr_install_fence(&fpriv->evf_mgr, &exec, ev_fence);
> +       ev_fence = NULL;
> +       mutex_unlock(&adev->notifier_lock);
> +
>         ret = amdgpu_userq_restore_all(uq_mgr);
> 
>  unlock_all:
> +       if (ev_fence)
> +               dma_fence_put(&ev_fence->base);
>         drm_exec_fini(&exec);
>  free_ranges:
>         xa_for_each(&xa, tmp_key, range) {
> @@ -1323,6 +1523,15 @@ static void amdgpu_userq_restore_worker(struct work_struct *work)
>                 goto put_fence;
> 
>         ret = amdgpu_userq_vm_validate_and_restore_queue(uq_mgr);
> +       if (ret == -EAGAIN) {
> +               if (!READ_ONCE(fpriv->evf_mgr.shutdown)) {
> +                       unsigned long delay =
> +                               msecs_to_jiffies(AMDGPU_USERQ_RESTORE_DELAY_MS);
> +
> +                       schedule_delayed_work(&uq_mgr->resume_work, delay);
> +               }
> +               goto put_fence;
> +       }
>         if (ret) {
>                 drm_file_err(uq_mgr->file, "Failed to validate BOs to restore ret=%d\n", ret);
>                 goto put_fence;
> --
> 2.56.1
> 

