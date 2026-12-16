Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB50606A332
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LypwTnvm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1084112A1D;
	Wed, 16 Dec 2026 15:23:58 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013014.outbound.protection.outlook.com
 [40.93.196.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F6E0112A29;
 Wed, 16 Dec 2026 15:23:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uZlLcmNCcd1A9RQEtOBsUXDhKBaPol892bGjUoWh+Yh9htsmbIIwkFH7ZWd925MZ2UJMFUhb9J/NqME9/ogoVtKujEJPAzsK8Z2j7xBt4HBoKklXDYi+XenCx3L0mO8zdiEw2NycFI3X79FYioOeQJwLzdOO0mvbR+cOd+icR0i1a+8neFfu3QzTATjvcpklxI/TnBW761ncM1zlNuaAimcKLXceeXb3/VbWZgs9inkiPPvbkjdQ5qj1RD6fhPO9VUEpOHxgXzm1W8QwUoTMcrl1lEOhsS5jS+wsmPbBUMOUutKva/tU9OgR02f4GbOFK+J7KJblYsdpsZbsv3zzRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k0gay2lCKL7Qz7pH1w2r/oZMFzgJqB93KHamJld88y4=;
 b=ss+TsH96qPcspkC30ceCJSWGBPwM037B9Zu80z4/MlDHWiVEowV22KFWyYBV5dNT+I1JwVPE3oV/GZGTRcbf3PeN8e1kowN9O43v6kIkOb3K1KGnBd7WH7WGtnY8K6U2kWgsDoHS8SSwOXig6nMw4kRj4/ItJkanQu9Wa9xZ/Rkqz9anxkvzjoJvf7fCUAyBQcnOtoBR9iUYX9EiyL7wV6j26vTRWOV7E19/iUVV4S0umh41JBsFu5yMLrNo9npDSz/5vUycqTg+ErInaN7hllUKDinWWFS7/MqcXiWL1qoTE8spf9Pf++w+FN8BwCrk8HOkxjw9pHTXzSm0hGbKdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k0gay2lCKL7Qz7pH1w2r/oZMFzgJqB93KHamJld88y4=;
 b=LypwTnvmTHsS70aAFw7a5Wtobt0gZrshEdBaB5VJAZJ+vzAq+27NsJi0IvBXJTB6zGKNGmFo/D74Yu95axZLvQT6HF5eS/0OGueAi+WGtebpnMJFThFgOGv78ZUUDB/Nb0jnqjdtil5/XwJCs3g3CALFghKroDz0B5G6fyVYt+w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by LY0PR12MB331121.namprd12.prod.outlook.com (2603:10b6:404:226::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 15:23:49 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:23:49 +0000
Message-ID: <36cf1f42-9ef0-4e69-9579-0994f257fa3c@amd.com>
Date: Wed, 16 Dec 2026 16:23:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/amdgpu: remove unused doorbell_ida
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261216151801.418652-1-ekffu200098@gmail.com>
 <20261216151801.418652-2-ekffu200098@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216151801.418652-2-ekffu200098@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1P221CA0031.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:5b5::10) To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|LY0PR12MB331121:EE_
X-MS-Office365-Filtering-Correlation-Id: 7271363f-6792-457d-545e-08df5b88955a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|4143699003|22082099003|18002099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: cguLsKr8XoCxnwktRY3PYt5p3liZqCN+k8tW3qaxlmIx0d/N2G+Dqw6OIzTPvx01Tm8I3Mo3oX1Pej9uA6UFJbT8b28PIsR8qoWvv+5DtP8zpF3zkD6b4IdYzmGhuWzfpywIVKYWxYTcx/wSZZU2URMlSOTkBRyI2xj0TM4cDBp98dEaILp75vVq5cSc5oz4h+2rrJqG+qWjjMjKN/cCUrHrYxhqJuYUK1Qz1ut136AK5Ohx8nyPh02F0CDtc4O8nlcnViUt12ZbLkor+zkp1jFbIO5yeFRxU4EXS2n/m4e9coyVEXPb+KyDJv/KMJeaIZvEca174KouDkwbHMlFAWw5kfraERHCuOe0S+j2PhlMln3aMYO7Vlh4URc7EtQZ6Yf//+v4VyOuh+riK6pfNjPCZyKvZvTUaOSo6nIaEeDRdBZxJWVsBch6D42BT24OO8VsTpQD6I/qWhULXEUvjhFUR26kBqsP7H8bS0tzGejv/UIRyaQadrMKehXVoJ3ojbvqgfVQmOB6xSaFFLkZKuVA6umcDXTcSYxjB3sXUy5uucvuLVDs/8yvPByHc6yGygtmy9D+MvRJmMi9aNaWf9hs4MekYob5iqHsyM+rfpqOKbfcQnJlWPSYdm6Er/0CNRpLp4q3BtSPDYryfpitgsrt7h4BnYIVHhMMfCLEjRA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(4143699003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFlmRi9hWjRhbEhFemtlOW1MaHpjUXJWK2RLb3NIdTFQemx4RWtDdXdDRzJs?=
 =?utf-8?B?dlAxQ09aT1ZjclBFWjJxQ0NaMFNaSnFMY3Jnb2J5UHhETFJXL2ZZOXQxVlN5?=
 =?utf-8?B?M042Mmx1T1ZrMUQ0YTBKUVlmdEl6dFhucGtlMVkwYXo1RVNRSGFRdHpQMk1y?=
 =?utf-8?B?eVhqbFpnemppSnBJamk3Q3VCMWxpZWRWeld4Um9UT09zd0R2aHBZa2QyK3k2?=
 =?utf-8?B?UnpicU9QR3BYQUc0QnlFcU1WUlo2Y2xTZDY2WW9DQTI2MjErSkxWL3lsQzJ0?=
 =?utf-8?B?ZCtUazlRd3g5a01iRXRCOVcrd3Q0bnJ6dlQwcjVZNzU3QUdmMkxQeTNQSW5p?=
 =?utf-8?B?TkNZUXIxOHpSQVZTQ1RMdkdndUdjbVpDc25NQit3MkxQZUdGM25iWFVtN2J1?=
 =?utf-8?B?RzhNRTRrMWYvMGZGaEhYUFRVSFFJWUJpMGV6TWMyVGFVbFVvOGZwZlp3QkFz?=
 =?utf-8?B?VXR5N0ZrektkMlR3RVpkK3kwd0ptV0szZStrOHBXN2NBcVhNSDUxblBSYWYr?=
 =?utf-8?B?UldNMGpKMGdOemxQQksyTkZXME8yMUNMWWpSWk05TytPdmxUS2hMUmFJV05z?=
 =?utf-8?B?elBOeFZGMVRHRUdSTTRDanFNSzd6bXA4V2JQY202WVZ5RVVSYmVSVy9KVml3?=
 =?utf-8?B?WWxPWFY1NU5zODhGdGdYSFZockV4dFNUalRKZlY4Skc4aE1ydFliczFUSWNK?=
 =?utf-8?B?V1M3VmFscXp3aG5HYWlQbURrSjA3MkNQMDQyWXlmTWxtL1U5U1ZlN1lTOU5N?=
 =?utf-8?B?UVVNa0RQaXVZeDdsZkxaWFFXS0VvQVl4YVVacGpPZjNNMFd4Q2RFUis2RFFx?=
 =?utf-8?B?MjVRTGZOcFBCbnFmV0llajFYTGF6Ti94YUsyZkZHWmdhdzZKQmhNYjhibVpB?=
 =?utf-8?B?Vk5TeksxTTJwOGtEcDRjUS9FZFg0RjVqdzA5S1kyYldiN1pBZ2dveVlKcHZR?=
 =?utf-8?B?TVRmZVRmSUxTbm51ZEgrWXRKcHlzZUNSZWl3RzZWVGxjRURoVGFiNU5NcWpW?=
 =?utf-8?B?a2l5UXRaMURlZUZITU5vdFFTNFNJeHZLbHFXSmlEYjdueTJDTTBTUGNjcWxo?=
 =?utf-8?B?ZFVlOXpxVkV3SGs5TkRWYzdtNC9FUlFFWHBwR3A1TWtQb2VlS3ZZTWxxbGFS?=
 =?utf-8?B?VGVMZ0R0RkE1T09VNEZGRWdWZnhmcCtmdUpvbzgwVHFxcEYxdFp6cXc5TDVO?=
 =?utf-8?B?MDE0WkVyZmZtVHlGdFJXMGt0anBTTWcvS2FGdUdURWsvUStmYTlYM2c3VWIv?=
 =?utf-8?B?cGZPbTczRzh1dWsyeTZ5N2JGblB5MlY0OVY1UlpxditVQXREVzJNdWNmb3Qx?=
 =?utf-8?B?dUhQRGhTNk8wb0FYZDRqMXRYa01qdWhZTWM1SnA0aDVSanA4V2JHSDdTOXFa?=
 =?utf-8?B?MWVmUjlMN1FOcHk3VzBxR2xtOHhvY2p4TTNobmozemx3QVlkdjBoNmRtc2o0?=
 =?utf-8?B?QkhRVlFyK1cxVVNwTGs0TERJUlQ4Ym1LRTZWRVBNVEZmQWhnK0tHaDVqdFF2?=
 =?utf-8?B?UHhzckNmaXoxbXhnTS8rL1IxcTNmekhVR2NCQ2t6SWhlTTNxQjRLZklmeXE0?=
 =?utf-8?B?WHBoeklMRGpZaEF1eDRXRTd3QldQOXdjemtLbHlhNUtwazA2MUpHcFIzR2tx?=
 =?utf-8?B?WUdRbFoweEpTUUYvMWtjbm4xenpKL3lNZFNvMVE1SWU2VHhNZmFMSnhDeDdj?=
 =?utf-8?B?ajdLbzI3UDRLckF1ZWxrUzc4bHFER2hVVnh0L2xrWHJpNUtEMnFubUhkSExJ?=
 =?utf-8?B?Y2lOU3E1L1FqeFVRSDVCSG9rUzF1WkVGZ3dadElRMUIrN0xjc2RQR0tETEl0?=
 =?utf-8?B?eWtkRm8vY1lkRGliNlo5aHZuMWk0WmlJKzM1Z0lCamlTOTVzaHhqaTdQU3ly?=
 =?utf-8?B?Vk1JbW5ndDRtYlkxQkNjdkVERXJLYURjbCtVVmNSS2ExK3pUcXA2TW90OUZz?=
 =?utf-8?B?bGVENlBnYjJQaFBORytrZ3R6dytrZjBndWZzbm1hR01WMGdkZ3BjcjFDcjBs?=
 =?utf-8?B?NWpDUFVxWXdKa0F4YmZEaFZtQmFDbExuMk93YUNoRUdwcm5OTjVva3JVMks0?=
 =?utf-8?B?d1lUSFpCaHp3V3pNczdtZkN0QjRSaWt6emhVbllCaEJMRFRKSGpCR0pVVWlM?=
 =?utf-8?B?bXFYc2x4azd4cHkxME9DbVMzcUQ5ck5BNW1BR0ZuV0dpNGVFUmZGM0ZMUGJw?=
 =?utf-8?B?dk9YNGNpUC8xY0tIcFFCNkpLaVpkWCtTZjZHY3hBVHUrR1BqRk1jWE9YL1Zx?=
 =?utf-8?B?WXVDVHBCTFFPNnNSWUI4K1NSWWhQSFh1blVnTi90ZUQzYU8yTWoxN3RiT1R5?=
 =?utf-8?Q?wvadFtPXVpmTPtPQdS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7271363f-6792-457d-545e-08df5b88955a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:23:49.1101 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qQeCv7o3ZZ/qXONNgSf9EZ47Ea1VMSb1VUEeH8xfVyUGMtVFgcJv1w4xXweo1Dmk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB331121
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 16:17, Sang-Heon Jeon wrote:
> Since commit 664c3b03f9ca ("drm/amdgpu: cleanup MES process level
> doorbells") and commit 2105a15a2046 ("drm/amdgpu: use doorbell mgr for kfd
> process doorbells"), doorbell_ida and max_doorbell_slices in struct
> amdgpu_mes and struct kfd_dev are unused.
> 
> So remove them.
> 
> No functional change.
> 
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

Reviewed-by: Christian König <christian.koenig@amd.com> for both patches.

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 3 ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 3 ---
>  drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
>  drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
>  4 files changed, 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> index 9ff3c1dd4842..f9379029d9a1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> @@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
>  
>  	adev->mes.adev = adev;
>  
> -	ida_init(&adev->mes.doorbell_ida);
>  	spin_lock_init(&adev->mes.queue_id_lock);
>  	mutex_init(&adev->mes.mutex_hidden);
>  	mutex_init(&adev->mes.dbgext_lock);
> @@ -302,7 +301,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
>  				      &adev->mes.hung_queue_db_array_gpu_addr,
>  				      &adev->mes.hung_queue_db_array_cpu_addr);
>  
> -	ida_destroy(&adev->mes.doorbell_ida);
>  	mutex_destroy(&adev->mes.mutex_hidden);
>  	return r;
>  }
> @@ -338,7 +336,6 @@ void amdgpu_mes_fini(struct amdgpu_device *adev)
>  	if (adev->mes.use_rs64mem)
>  		amdgpu_mes_rs64mem_fini(&adev->mes);
>  
> -	ida_destroy(&adev->mes.doorbell_ida);
>  	mutex_destroy(&adev->mes.mutex_hidden);
>  	mutex_destroy(&adev->mes.dbgext_lock);
>  	mutex_destroy(&adev->mes.dbgext_drain_lock);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> index b29633ede051..d87315f6a153 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> @@ -79,8 +79,6 @@ struct amdgpu_mes {
>  
>  	struct mutex                    mutex_hidden;
>  
> -	struct ida                      doorbell_ida;
> -
>  	spinlock_t                      queue_id_lock;
>  
>  	uint32_t			sched_version;
> @@ -89,7 +87,6 @@ struct amdgpu_mes {
>  	bool                            enable_legacy_queue_map;
>  
>  	uint32_t                        total_max_queue;
> -	uint32_t                        max_doorbell_slices;
>  
>  	/* GFX11 usermode queue oversubscription notify timer */
>  	atomic_t                        userq_hw_queue_count;
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> index 2200f5c7c38d..b418c2f3c65c 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> @@ -515,7 +515,6 @@ struct kfd_dev *kgd2kfd_probe(struct amdgpu_device *adev, bool vf)
>  
>  	mutex_init(&kfd->doorbell_mutex);
>  
> -	ida_init(&kfd->doorbell_ida);
>  	atomic_set(&kfd->kfd_processes_count, 0);
>  
>  	return kfd;
> @@ -1008,7 +1007,6 @@ void kgd2kfd_device_fini(struct kfd_dev *kfd)
>  		kfd_cleanup_nodes(kfd, kfd->num_nodes);
>  		/* Cleanup common/shared resources */
>  		kfd_doorbell_fini(kfd);
> -		ida_destroy(&kfd->doorbell_ida);
>  		kfd_gtt_sa_fini(kfd);
>  		amdgpu_amdkfd_free_kernel_mem(kfd->adev, &kfd->gtt_mem);
>  		mutex_destroy(&kfd->profiler_lock);
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> index 4950a8b9d162..59a67a35870f 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> @@ -371,9 +371,6 @@ struct kfd_dev {
>  	/* Compute Profile ref. count */
>  	atomic_t compute_profile;
>  
> -	struct ida doorbell_ida;
> -	unsigned int max_doorbell_slices;
> -
>  	int noretry;
>  
>  	struct kfd_node *nodes[MAX_KFD_NODES];

