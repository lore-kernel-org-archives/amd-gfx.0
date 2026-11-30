Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0820D606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 15:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=omLJ5e1Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1E1210F212;
	Mon, 30 Nov 2026 15:51:19 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010064.outbound.protection.outlook.com [52.101.61.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83B5910F1F4;
 Mon, 30 Nov 2026 15:51:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UCTOLA53bZRRBUFPXnbSNiljOlf5emQFH07mHEQL4qoLTruvPp3GIKzoB++ZNMyPcOA7czisOQkgc0DcjupofeZlUI25QWL+dekSCHzVg2FQyBBXXDdlubQhD91hzAJxylXZSDyXLvd0/tDOvSQEkaMt0cwTXKOjCvQgQPSzrM8L0by+MteUarBm29EYk9KFLE8p3MH4dhBmBpKxOQbeRS+bpE6/bGRAMMJ32eZAUSQhWzFUX57PcdxzZ9V9jw8viOtziOUWtH/uqezUMXRkk81seJJrNLW4Zt4ZmiS8PazufgLUDCIJjs948pGeuHUSqPK/PkqCaOV38Yr/VkzWmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aO5x9+3whkzMSwDbRBPC1wS1U99f/Ji+m3hQjPCGRC4=;
 b=mtoCuRx/CAyK7raCypa5Zt21Lm5JgLeJ0nElbk8ahGI275rJrVUfuBRhVs1W9Q9Vxnl0CD4AuyQfbmzWtbk5G89fwy/oeQTOP0TCkkeXeoP3zus1k945YhMxbNv8F3B6QaaTgDp2kxRsZG4GjGKj2FKFIsoe+f+g8TmVEFm78wmitVkTn0bXpb2fgBxqOY0rs/SEmVYUeyFb8ptCfPfeLD6zIj7fjg9xOoTw539C4ZPV31y7fIK/cfoRA2t/FpHvEv3STBz4naSGKhIrPofzIm7Ue51LyHvsiTRDU+Bpfaf4x0a8y4YsyGzgm2c4ng5zUkg35YDnp8Kp+hFtWcICKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aO5x9+3whkzMSwDbRBPC1wS1U99f/Ji+m3hQjPCGRC4=;
 b=omLJ5e1QfLwN048IgcqNXTo0sOhctibClhA/SHU1NLSGEbJ56GDEuYxXSrm7sO6q4bapTqpP0HiOpAusrPlC9KUSaAi8LljZk8P4OJDNVo20ou+EvM9Z0jLju/b4iCNJcNo9emKmZwlLoc5YttPV3GhKaEyUJ8NW4We/Nf+wlEk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by BN5PR12MB9537.namprd12.prod.outlook.com (2603:10b6:408:2a9::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 15:51:07 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:51:06 +0000
Message-ID: <c91ef770-e8f1-4100-a9a7-ec59864cf749@amd.com>
Date: Mon, 30 Nov 2026 16:51:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/10] drm/amdgpu: Add new AMDGPU_GEM_VA2 ioctl
To: Dave Airlie <airlied@gmail.com>, Natalie Vock <nat@pixelcluster.dev>
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261117-prt-explicit-sync-v2-0-bb3851cb6a0c@pixelcluster.dev>
 <20261117-prt-explicit-sync-v2-9-bb3851cb6a0c@pixelcluster.dev>
 <CAPM=9tzeLEgavoAwjp2H0Y55STxRr6P8_LHHM5YWLkr9qJ2Lwg@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <CAPM=9tzeLEgavoAwjp2H0Y55STxRr6P8_LHHM5YWLkr9qJ2Lwg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0027.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::8) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|BN5PR12MB9537:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e050742-f84e-4946-a8d0-08df4ef9beda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|260925021911599003|56012099006|10067099003|260925022911599003|260925021311599003|11063799006|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261026140227099003|261009223027099003|261009221227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: IgwwC8wP7i+L5skcU30S24v6dS2aP9GkDI8rnxwWbBvQua9BB01C5EAiG/dtGCx6mjbyxZxk1GqOliXlMB1vCL2x0xvl7mRzj961snklm0hGq/J4Cnv5FQjeHZpS1CPBUFs0CC1hCSqYM5fPnD4Z3OfWO8hlz9VZDf+1ywCK7rxkxZiuskkG129cs3NPLLo2gSryY2+wLGPMvmedOVSO6Wd5KhJ3u33m+zIGLTqg3VBUXEmaWl7a1wYSpO+iIdEdJYXhVvMpJxgVw9KymiCS2PZK8qVNB8fWqQ80dMYpDYSqs9GUBod7socGHQ/EqO38LtHpyLn4WaDTaxjMs9wwbdsYSXCF6L3bU455DnoQzDXlCVltVRVyfqO7bmyFZlP8WpH1z2LUwinskwurKkBH/XyGgeLBnTyzM1U9lkZxYUYvKCKZj/Ebe3xLwvyzcxKT90D31c4qorX/t7B8z0JA8AttuXAwwla401hqilLdmOcFXZ7FeuRJJek2fWbtzpo4T6pHRXF9heYx6BVtDwmUdm4GTcWqeNYfnODd0DW/8qxZXhgjhboJBXLN6UucCiSwP8m7XfmIskIX3I+R30BiwicNq+QKqmxtzzH4pL6a49qbwFxPKau7qpNLqTzXIGv/BSARddM6XmbJnqvLgnQoWAoYWsq2jQ4CGjollaZiFHw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(260925021911599003)(56012099006)(10067099003)(260925022911599003)(260925021311599003)(11063799006)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261026140227099003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bGZIR2ZxOHNnZU50bU1xK3M2U3RwSnhnQ2hDUVNrR3NxT3k0VWd0TVJOVzNT?=
 =?utf-8?B?bENDQU5tUzFZSVJhSEZQS1E2S2xlTE1qRTE5M2l0UlZ0d2RJMy9tOGl4cldY?=
 =?utf-8?B?UWYwMGQrNTVlZ1JyVjFIOFlvNjFvdG5vN0NVN05JeUhZNi9VYmIzdGtVTndy?=
 =?utf-8?B?dXNuU3k3R05Gd3VQZmllb3RxV2JxazE1bGhncEd1b2wvck5zL3FYNFEzeisw?=
 =?utf-8?B?V3ByQlJJeXdrYnVXWUtpQ21pbzRsRGtxQUxoNTVDWWZScXNTS21BVjhKN2dP?=
 =?utf-8?B?cTBqek16cytRZFpqNkVybEdQRFNvcGd1UUJnR2Zwdjd0NHl3bFlvb1RvWXZI?=
 =?utf-8?B?T3loWS9XdW1SNldyVlF5Q1FtZlhOVzVvUUlxYzU0aW5zZUo0dFM1NW5hRkVV?=
 =?utf-8?B?TGRJb2NPd0c0Nm9WNmo5SDZ4MjlXOGozbFF0dE00MmgvM05DWTQ3NFVHbEYw?=
 =?utf-8?B?TDlBQ0tvczdNMUd1VDJNZ1lkL0dYeDI3Q0poZGlDRUFEWUE1VXcxNDY2YVpk?=
 =?utf-8?B?RmE5VEZvVWJQM1lrY203VnY5aEJmRWNNS2N4SHp4NkxnWVRXRmxkeWg5ZktS?=
 =?utf-8?B?d3d5K3JjZlY4Q0g2ZzdwWXpXWDh2VzcxMU9tem43emdIZTRIMDJqZk8rSjNT?=
 =?utf-8?B?MTA3bmNGNXNLcHUwOEZtNUplYW9HaEdZNVR0UUxuVVZQQlZBTmk4SDA2MG56?=
 =?utf-8?B?K3lPOXZGcVFOeFZFalNQUlczQm5QbXZVdGVlV3lUT01iMGRLZ0JMRUJJaGZS?=
 =?utf-8?B?NVAvSThKWU9seEJaTHl2WUx5U2xTL1Q0cUZ5a1JLQlRnVHRjWnNDK3JCUkQ2?=
 =?utf-8?B?aGdJT2F0Y212M3ZPSjMxK1pUcGpmbU1FTzlaSWgyWjM3clEzWjBqbjcrQ25H?=
 =?utf-8?B?SDdocEliWW1OSEJYNk9FU25INXFnVFZBeVlhOG1uUXBtaE94MHczYkR1UlM3?=
 =?utf-8?B?U09jWlZkbUxYc3NsN29KM3d3NVBRY015dGhKRUUyWUY5dCtmano0WUVqMnAx?=
 =?utf-8?B?STNBVTRQemdUcy9sM3Z5emZOTjMxSk8ybnFtRXd0K3R0Qnk2bmdZUmVSTndv?=
 =?utf-8?B?ai9pc1NId0c4MHJKWDZZL2Ird2d3TzAwcm1GWjlwRlppSGJtRFQ4VVpLL3I2?=
 =?utf-8?B?K3ZLaTZNeVQ1ZTRyOThBSE5UNWRJSk5yK3hOOWI1S3lVR0JNdWJJYlk2UTJz?=
 =?utf-8?B?Nkc2QjByNVJrWFhKYVIvTi85c1VvWEZ0M2JrVFB4OFMxZk1RVkY2Z0pkKzJl?=
 =?utf-8?B?WXo4dGhIWHZsa2Y1dUl2ZWp2aW94dVhjMzRiRUN6TVRDYW01ZGlvVGhMQW50?=
 =?utf-8?B?S1p6dFJZNmZ1TmZuOGM4dTlFQ1JEanNNMEEvNkNlNWxrdFNmdW1KWTQyUENN?=
 =?utf-8?B?Vkloc1psb0ZiRHM1MHNCQzlMVStzYlFSOXVQUDNUZ254WFd1T3NyWWVBWWpm?=
 =?utf-8?B?WnhzWUpxbWhVdytqcS9FUGxqbkI1WFN6WE1HUTByS3ZRWXlqUkJxRWltNE9Y?=
 =?utf-8?B?NG1MdENiU3NzUzNUY2MyY3E0WjQwdkl6UmtYQXVaNnlNZjYrQUoyU1pJQk9k?=
 =?utf-8?B?aGlrWHQ1cGlpVG5DL1RqeGNvaFdmZktqN3RzTWtCVVJkUzZYSEdOa3BxUk1v?=
 =?utf-8?B?WEVTbnhoRUl4VXNSWUhIK2gydlJoRHZzSlcyWnNqWGY2d21sVGFvUncyZWht?=
 =?utf-8?B?VEFZaThjam9oZGRwUTZOc3NCSVE3SEZUVnRKcXVoV3Irb24xSmp1ZWt5WDlQ?=
 =?utf-8?B?Q2JFUU1UeXdHemJERHBnRGZtbTBXYjVkT2FKajZzV0N5RkhoSWIzZUtZUmRI?=
 =?utf-8?B?all5NDdtYm9nTUcxNkNqUmltQjUxT2hWcm14dmRKSkwzSjFrSys1QjdBWWNV?=
 =?utf-8?B?VmEyam5iSi9CWHMxaXRzNGhrbDRTV0s5RytORk1ZZ0ZFL1RWTnZqd0w1a3hG?=
 =?utf-8?B?Q09WUXEvTFl0ZXVWYjU4RUk5alVaVnV1dzVCalR2NXBZVlczb0tKbUVTQjhv?=
 =?utf-8?B?enh1ZlQvYkxKR3hyRXlVclZ3Slh1UzdJMDZSc25Xb0FOcCswWG9reEp1UTBr?=
 =?utf-8?B?UFJBcE8zYm9qSEpUSVBZMTFGMGI1WHl2WWdySkU4OURyL3hxZ0lnTVBCbGgv?=
 =?utf-8?B?ZTMvL1JYSGVSOW1ReC8wQTZRSUs5RFhGajByaE1xSGpGb0RiR3ptS0t5VWE2?=
 =?utf-8?B?V2ZwTHlEZ2RLeFBlVHBsSm9WclNzUmpPeW8yQmpZV2hicDB4TC9BN1JVbzV2?=
 =?utf-8?B?b0ZxUFV2Y3JWZGc2MUJRbkZQM1FPWm9BTWJxMTBYcXFHVmpXWjJiSTUwU003?=
 =?utf-8?Q?w0Mfjws08yxEvDcTuF?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e050742-f84e-4946-a8d0-08df4ef9beda
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:51:06.7699 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +hd7i4GW8NqwDCWpP3f9UVKGP9K3M0Y+Z3WtnKY2uJLTXELa9g+hCCbmS0q16W7o
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9537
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

On 11/17/26 23:46, Dave Airlie wrote:
> On Tue, 17 Nov 2026 at 22:50, Natalie Vock <nat@pixelcluster.dev> wrote:
>>
>> This new ioctl is a modernized version of AMDGPU_GEM_VA, with the
>> main changes being support for many operations batched in one ioctl,
>> and a better sync model that allows passing multiple syncobjs for
>> both wait and signal. Timeline syncobj are now properly supported in
>> both wait and signal cases.
>>
>> One breaking change compared to AMDGPU_GEM_VA is that
>> synchronization is now explicit (where possible), meaning that
>> previous submissions are not necessarily waited on.
>>
>> Using this ioctl allows applications that hammer lots of sparse
>> operations, particularly some games running under Proton, to see
>> significant reductions in stuttering.
>>
>> Signed-off-by: Natalie Vock <nat@pixelcluster.dev>
>> ---
>>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |   3 +-
>>  drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 348 +++++++++++++++++++++++++++++++-
>>  drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h |   2 +
>>  include/uapi/drm/amdgpu_drm.h           |  46 +++++
>>  4 files changed, 396 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> index 72b3710462824..188c8ec234c02 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> @@ -3124,7 +3124,8 @@ const struct drm_ioctl_desc amdgpu_ioctls_kms[] = {
>>         DRM_IOCTL_DEF_DRV(AMDGPU_USERQ_WAIT, amdgpu_userq_wait_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>         DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_HANDLES, amdgpu_gem_list_handles_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>         DRM_IOCTL_DEF_DRV(AMDGPU_PROC_OPTIONS, amdgpu_proc_options_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>> -       DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW)
>> +       DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>> +       DRM_IOCTL_DEF_DRV(AMDGPU_GEM_VA2, amdgpu_gem_va2_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>  };
> 
> Can we just call it VM_BIND for consistency with xe and nouveau?
> 
> Ideally of course we'd use gpuvm for amd, but even without that it
> would be good to at least have somewhat consistent naming just so
> grepping find things.

Completely agree.

I'm still hugely in favor to have a driver independent VM_BIND. That would have avoided quite a lot of the mess we have.

I mean there is a huge part of the interface which is vendor specific but at least to me it looks like that should be abstract able.

Christian.

> 
> Dave.

