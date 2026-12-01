Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BAC606A32F
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 07:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e6HYl4IP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71EE310E147;
	Tue,  1 Dec 2026 07:57:43 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012025.outbound.protection.outlook.com [52.101.43.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACEFC10E147;
 Tue,  1 Dec 2026 07:57:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LUhIo8Bq8IL1pp7iUBW4/tqVMTZbTvGBi0Ri2GYePEb3sKh8G0m2vhmBdaALOAYChCRSQ5EEfjhg8784gydgMN0Qbq5T6YFyEPmPVnRQVFuIvilE99NvzY4D917L8wMylSwqOSEalJd6IiXzpmlInHsSJK4Kq1R0CzDu0c6+UUtgZSs9+s7okNWcbCSR4sCZ2P3ZYKuxkjJaboqm2jKCpoc3uiOu5RDqzgIi4JUdHJrdqcbOSvV/gr4LgI3y3xIhfphSCWhx8cpcy5w03BBQbFSCL6b3g2j3Ulgc73Aq50JGdav158rOrPcCtnVAHwUi+AP5BXSC4YGv376KLDn9dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=akHW/+S+S4obxkFWplASuLzqMRTnI3DHGqo7Rz2UI2k=;
 b=CNp9+82Sn4MHZgndma00B6AIhYgRkvtin2ZtfEFL01F1UNwIAgXqmYYN193yLosl3Prcw4yZzYwhnpDgLuiOcJfvRtkolmkuWP8XY0GWK+aE3+5804LuZCJkkDnCEcX2UAiOkP5/bDVIeXsIuoxEaGsRJc1H1oiCvHCXM0Q5gP+ok0RzhnjGOgRTYzRYEO+au3RyQxLIXQXYqHigTItyz+uHlk5QyeGYjW0IJm6Kn9CC92w5vxlMX+p3H27gamRBDpDaTXpKEPGF4yXR/XLbNapj+P062lEy9mBqABZBd77BQkyZy4NfQlhT12eug5wUNYQzE0wHqYMxYltCsn97nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=akHW/+S+S4obxkFWplASuLzqMRTnI3DHGqo7Rz2UI2k=;
 b=e6HYl4IPg9f8/DxgP4FhvS73LjsJOApXxeXndyOEPAWUGfLLJGeFe0noS1B5Hsjie2hnuDn6yh9ZoTlvr+uv4OFIJ4kKe8mEfImEEjCsxKLYEA8jCWKkPmept2iIQ0mVXTaicB9C5pUH5SR3cMUGpTmRd0HwlMl5fZvrRnTPslE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by CH3PR12MB9022.namprd12.prod.outlook.com (2603:10b6:610:171::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 07:57:34 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:57:34 +0000
Message-ID: <405bd9d4-7832-402d-8afa-e30aac18a003@amd.com>
Date: Tue, 1 Dec 2026 13:27:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
To: Lin Huiyi <xinghui79@qq.com>, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <tencent_90933440D34FACA121875E13683CE1BC3309@qq.com>
 <tencent_7718C8C3D75F9A68389BCC4B8DDC74216B07@qq.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <tencent_7718C8C3D75F9A68389BCC4B8DDC74216B07@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0118.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a7::8) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|CH3PR12MB9022:EE_
X-MS-Office365-Filtering-Correlation-Id: 722eb374-0d64-451a-fbd9-08df4f80c229
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|261021130227099003|261102123227099003|261021123027099003|261026130827099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261021135927099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261022113327099003|261021133027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: v/QDx5+NMW6fsMA6Gl0JHwac7ZryG8nw97lUYiRpNSeIm2bm4AhBx/J241Opk34xGFteR27051/VKI6DK9P+h7e9zkonILtyQn3aHR/e1ah9hfERyPYd/f+y2e1RdpEvnq8CmvlAkMA1dFnT4aIKXsLP55mbmyoLEyI8G6YSSmsd8z24A76yvxr9jQ0nMECigbJYlsr63IMExSHfmy771ZDvqi4l9Qnp6IFpt5T+mv5Fk3T98nHfY9ASLzR7m2ZZ1ZsFq4DqP9y1SIZJHqIy7/NJHvcz3me30NsVQPbhCSQZgRJMjfjAoGWMvCOU/M8ZGFPUFVIOfmbnsGRIYPgGjswjMjp2XWA9XgQb7OQ97PoZVJffVzjO7U6xegJmgRnGiAgnAshY2axhZaU5asYlwiLoHThQuNahFJ/2bmNOP8kvOz1BT3pZGHlwm+hqvoaW6elsfSAK3cZ9KOQzP81IfIwjBVbevCWdoKUYpATfon7CW0DNoL9TQWwlzHq5bcL9kazEalZrRkTxg/hgSITOvzqMqO+CgOUKVstRW34m1sKvlJKAvcptAYAe6dM8UqLnjOC2mE1sbw0jEP843WWnkks9p/AuHDOeLR3MDUR7F7NB9JOsYBO/4GPPqs3ezkNciTXufHKg49WlBbKZQmPQZzcCDW6rt23mYwBN2CxheLM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021130227099003)(261102123227099003)(261021123027099003)(261026130827099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261021135927099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261022113327099003)(261021133027099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b09mY3QvbTJJeGI5WTRzeVRyYUJsUlgzTFRmMWZaeTRTanp0dlRKYzBTN21q?=
 =?utf-8?B?akhUNFUzeGlDS0w4TVdaUW1vTWdUUWdpREZGUlFWa0FkQTVua3ZMeGpkNXo0?=
 =?utf-8?B?b2VMTjRPN1I2WWlhbEFSUjE3Q0NDa1RNcERSTS85a0Q5VTNXeVFVckJHODA5?=
 =?utf-8?B?L1ZwRy9xbWtnRzR6TEZVQm85NzNqSzQxMDNMblprNkZPUTlpSDJlK2JaaEx5?=
 =?utf-8?B?U0tTSW92SGQrWHdIV1o2ZUd2UE12UUQzTFk2cU9jb3R5Q0x3U014MWUycW5i?=
 =?utf-8?B?ekx2NDluSHpVZ3UyVTBmWEdrR2ZuSmMyMmxMcitGTm5rL1p6cVZXaUJ0UVZQ?=
 =?utf-8?B?ZjR6Rk9heklUUzJnWk81VEJHdWdXSHMzSFJvWnNUQW4xaEpVcXJhYkQwVUZn?=
 =?utf-8?B?ZzBodGxucCt6OHpDRGE4dDg5RWNLT0ozcFhXS1RzSXh0NnQwK3BLM0t1Ym9k?=
 =?utf-8?B?S2hWdHRCTU85Q0xzaTEyWnExQVlQRlJTbVAvUzAzbTROZVBsc0VZS05yS3Ba?=
 =?utf-8?B?dkRubHc1WmNTdU1nMHZnMEJDSnV2clgyME5tbUZldlBQWEtxcmQ4RG5KTU1a?=
 =?utf-8?B?YllnaUs3enNGdGJJY21zSjhWbHJNUTZsVmxOeVhSL0NzcFhnVVRMaENrSG55?=
 =?utf-8?B?UDRKaSt6d0NmYllkaW00T3hoaVJkYlVUZnBUUTlYbldBZ3JmVkdKMWZFeEZI?=
 =?utf-8?B?bkxIOTFXempiSTI5ZTB1aTlHY1NrVU5QNnZCV3IxYUY0dVZIOU05RHQyQXo1?=
 =?utf-8?B?aEZLMFZORjBaSzByOEFaVUM5UU1UTUZnTC8xM0JvV2JHelVScnIvTmxwZ1Fq?=
 =?utf-8?B?bHAwMC9mbit3WXhXa3BKSHhvZlMzZlo3Y2RyTTBYRjQ2Qk82eGZKWW5hL2V0?=
 =?utf-8?B?R2lxcVcvYXJSVUtCRFplSGhueERrMDJOYkVWcmRIcWFDUDdsUTlMVVd3dUxH?=
 =?utf-8?B?aVp0WlJvTy9KUG9aKzNHZE9hQ1RCbUdvUHZqTU11RDNwVTJmU1pzckdzb1hw?=
 =?utf-8?B?U2RYbEZrSVg5ZUtmMzJNb214S2NDaU5GWWVHbFNmM3M1L1lWQWV2cjVCd3JQ?=
 =?utf-8?B?REtrUDNHeGRnOXM3dXlYY3RWaTJPRlhUUWVmcHAzeTFVV3RXemM1cEVnK0tM?=
 =?utf-8?B?cGVpSUJabVdIU3RxeDVkR1lhZHVGY0NRSnR5MFZERkZ6L25XMHlrV25iOVFI?=
 =?utf-8?B?MlJXb1NNay90TG9Oa3FDOWF5UmtKVG5nNjNLWU1LNWdvdXBVYVFWZzY4SXNm?=
 =?utf-8?B?d3JxWHZPczNBNDhUL2JHanFwQmo4YW9nTjJzV2dBOTRtVWVObnl0M29VVW1l?=
 =?utf-8?B?Mm5BcVR6Syszdk1GTlZYU0NkcEhHRkdpYVF3Mlp4NCtzdGYzWjAzK3pFWkpq?=
 =?utf-8?B?RFRGOStSc2FWV0lqaXJMV254R0E3SjgzdG5jOW5iL2g0SXlVSDJHaTltVGpv?=
 =?utf-8?B?RlJDeEsrRlB3R1ZRMmp1a3ZQbFQySGdxS3A5THpSaXB4b045cTNPQUV5YXBR?=
 =?utf-8?B?SGdTTmlGWGxHUStpcWZXTnc2VDA2YlhKZm9HQ1hCNk8xa3gvYW1uQmhMb25m?=
 =?utf-8?B?TVkySldnV09tTEpGMnpvd1hPR2RrQm9McWU3RE9TenA5ZktEQ2NHOUNmZXRU?=
 =?utf-8?B?Mk54UGZ6bDhLN0wreTNSUm1KenlQSXZabHRkLzd0Ly9zOVdHc0NhY20zbHZM?=
 =?utf-8?B?K2svVjUvNklMa04wc0pTazluUi9Wank2N3BqYlVsa1Y0MEVOWXlzdWpNZjlq?=
 =?utf-8?B?eWFBak5yWXpZakpjOHorclJubTJSeXhxRzVmV2c3dTVGSHlqUUJaTGNDalFh?=
 =?utf-8?B?M29OYzZMeUZtM2k3UWJaUm5FN1BKckt0dE4zNmlqR2JxOHhiY2M5SHJqUjVa?=
 =?utf-8?B?RnBNUWRyOWdWTHRmYXdJWXdvRzNpb3Q2L3pWd253aHBqUGhuUkQ4aEptUWMy?=
 =?utf-8?B?NnEzMGlKdmhZN2hqa1c5cDRyaFdlY3RaOTc2Z1JrYlYzVUh5VmJYcWRKNnY5?=
 =?utf-8?B?N0RrVDFhZlAxQTJ1emF4dmtBTk5BQzNJTG1HOC9qUCtRWG9pUnlPMHZ5d29Y?=
 =?utf-8?B?M3ZoVVR5Zk1vd1VyVFZEakNvVmhNM2NHZHEwNDZwVzFZR2orZTNoaUhSMU5E?=
 =?utf-8?B?MDNaeHgyd2tVVWMwdHZsSkpSTC9JNkNvV1lUc0pLZkdkOTR3cmZBeFNZc09U?=
 =?utf-8?B?cDBpb3NGZDZROE4yZ1R0OU1ocSs2VSs3OS8vbkJvL21jeXFrcUIzemtxWm9O?=
 =?utf-8?B?cHlsWlRYcWJZWjVRaVlFY2kwTVZHSEpCYWZSRjJDOWtadFo0cW5IR0V3Z1Bi?=
 =?utf-8?Q?2vOuH+uOtPp3iT7PNc?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 722eb374-0d64-451a-fbd9-08df4f80c229
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:57:34.3550 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NC2uMGmBQqFPOu6zA3nBl2KQ9b93e3GLcU4Npj1EpTygKuAeY8l9w3ZplmmZWUQJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9022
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



On 01-Dec-26 11:47 AM, Lin Huiyi wrote:
> __check_local_vpod_integrity() collects the accelerator IDs of all local
> GPUs that belong to the vPod into a fixed-size local_accels[] array.  The
> loop is bounded by mgpu_info.num_gpu (up to MAX_GPU_INSTANCE, i.e. 64)
> and only filters peers by vPod membership, so every matching peer is
> appended unconditionally:
> 
> 		local_accels[n_local_accels++] = accel_id;
> 
> There is no check that n_local_accels stays below
> AMDGPU_UALINK_LOCAL_ACCELS_MAX, so a pod with more local GPUs than the
> array can hold writes past the end of a stack array.  The oversized
> count is then propagated to peer_info->n_local_accels, and the
> downstream loops in amdgpu_ualink_is_local_accel() and
> activate_local_vpod() walk past the end of the peer's local_accels[]
> array as well.
> 
> Reject a pod that reports more local peers than the array can hold, and
> only copy the entries that were filled in.
> 
> Changes since v3:
> - Move the bounds check back into the loop.  Testing mgpu_info.num_gpu
>    before the loop is not equivalent: that counter includes non-UALink
>    GPUs and GPUs in other vPods, so valid configurations would be
>    rejected; and it misses the overflow when adev was already removed
>    from mgpu_info.gpu_ins[] by amdgpu_unregister_gpu_instance() during
>    reset or unload, where n_local_accels still reaches 9 with 8
>    remaining peers.
> 

Sashiko analysis is a theoretical possibility.

The actual intention of the code and the actual platform configuration is -

AMDGPU_UALINK_LOCAL_ACCELS_MAX represents the maximum possible local 
GPUs which are part of a physical pod (not VPOD). The number of GPUs 
that are registered in mgpu_info.num_gpu will also be restricted to the 
same number because of the way platform is configured.

Thanks,
Lijo

> Changes since v1:
> - Keep AMDGPU_UALINK_LOCAL_ACCELS_MAX at 8 as the current limit is
>    sufficient (Lijo Lazar).
> 
> Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP config")
> Signed-off-by: Lin Huiyi <xinghui79@qq.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index d025b4183b..b4fac5ecab 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -1243,6 +1243,12 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
>   				 accel_id);
>   			return -EINVAL;
>   		}
> +		if (n_local_accels >= AMDGPU_UALINK_LOCAL_ACCELS_MAX) {
> +			dev_warn(adev->dev,
> +				 "UALINK: integrity fail: too many local vpod peers: %u (max %u)\n",
> +				 n_local_accels + 1, AMDGPU_UALINK_LOCAL_ACCELS_MAX);
> +			return -EINVAL;
> +		}
>   		local_accels[n_local_accels++] = accel_id;
>   	}
>   
> @@ -1257,7 +1263,7 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
>   
>   		peer_info->n_local_accels = n_local_accels;
>   		memcpy(peer_info->local_accels, local_accels,
> -		       sizeof(local_accels));
> +		       n_local_accels * sizeof(*local_accels));
>   	}
>   
>   	return 0;

