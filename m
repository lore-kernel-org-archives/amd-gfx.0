Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E64606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 14:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3oGrUcOK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC41B113146;
	Thu, 17 Dec 2026 14:52:11 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010023.outbound.protection.outlook.com [52.101.85.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D49B811314A;
 Thu, 17 Dec 2026 14:52:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GsRiwO72WBeYJCI62Nw/KDpxs+bZZpuOhgz15NliUJhWmBl0T20ccCkLJqK2XxmdVAfigkMmrX7P/SeCy94qYU8rbhKR6mxMk11E1DZuX2ixAN+zKCwTxGaQeUpg48/AmU8PkvdqNDL3FNhJdOn8hOHZraLaa/FcVZwdXuszNiNzhucroyfYCeKMcwum/YTi0NoelZypV/RpeEkxYvCdrEldxt4UpY9pT8+DUuou251WMDqpt9p9g9XR+CVQyuqZ2wC3pbOlQHPGFl6l19h69HFJb2WCmEICpMKXiVi52+ozNjVdJgnf5lbI8q67MTHWf9XWqVE4FFpNk8SKB3Hkdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cD65z1uBScWGx0ihzmpbB8eVC0BuU3a6iAqZU/PKEr4=;
 b=x9Nz8XgWGV3shzC4SSFheAiBYPfXedWrIv6MvF3jbEHkdaSyI2F8vBYhc8H+JrEgQ6ci+foHIdxSsO9keUTXDgmiZXGpCJi1+foPFdGRQqjJDRsdSeuKdDSk9u64U0mJxfk8bnTNU/OdHsVhBTK6HwnRREaR0Rl1CCEjj8huzKj45GfafkCcQ0nkTbJB3LKoiua4kzn3qELlAeAPWt9sw6lGmT+QkVEitq8CL3yvsMEbVHQRceQAy8WDtLAGl9U0bOMmL6OMXlbz1gG7K88XTrRrs5ZRex/F2tac7IzD/4qNKpb5IrvlKi9+YBvEuKvcgwPogp/vLDGE0M1uBrZCvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cD65z1uBScWGx0ihzmpbB8eVC0BuU3a6iAqZU/PKEr4=;
 b=3oGrUcOKqrUH/tnxCMbxEu62UAvZezXzBH0h6V2a5j7HJ0ec/etQaY9YjV7d6PNra6FMYLKzSX4QVfP3W2iPm5TslXFhy/RqCF0xYzOXjbz8nFHjFw4MAF5u9h1V9IqVj1a4VQqjHBBDG8vnEaoA22u52k1z196mo9s/JvL4dmU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ2PR12MB7961.namprd12.prod.outlook.com (2603:10b6:a03:4c0::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 14:52:01 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 14:52:01 +0000
Message-ID: <455c3afa-9cb3-45d4-8760-9af5c33aa2d1@amd.com>
Date: Thu, 17 Dec 2026 15:51:56 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: fix RCU update in amdgpu_evf_mgr_rearm()
To: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261217141613.806602-1-wirsbf@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217141613.806602-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR0P281CA0175.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b4::9) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ2PR12MB7961:EE_
X-MS-Office365-Filtering-Correlation-Id: af0b54f7-3407-485f-8150-08df5c4d4e31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|6133799003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: qLPo4gzcZgGwemweMt0ED4V8yl5oXbKrzrlq5hb0riRmQ3ZWeg2H5+04Z7BAM2st3VMeZyjVyY9MzR7Sg3xfqpFxwnmWw2PnfUOYS+Y9c/V3Lu7n5hHUa0/HDTKshuCVEug8oa1PN8+5jS0/R5/aYEqyyIhURItmP2nD3+KN04MDQxKpPazyMxDud9E8AyFIKNA/XDtB3NW8NaHwUfMr4LY6JS+F4G56TCt7rKZXMEhw032/AcoWEs2LzKplD/l3hpzq0sATOb6WTYOlro3/qIUnTwO1KOtJpo1+W73NQVCIECWt3srg513EIA81PPdA0L7Ftpsb5nYZgqtw6++12Bs1Sdn5xX9jGB4YHsphyGGgY0l9im69ULJuJZLzljS2iwHPu81OQUs149Hh6Udhdyl/49p8QdnUZCShUX7KtOS6s9sotQlXqw/Aeya3Rlfltkz6S6ueE0mC/riYnZWYgGSikNoebCiv/j2dbjf+JGO8B4FRvvOdmdmuodmQ0xhnSceiyoNsisC1Knn0G/m4GB1G8etplI2AvxDDXd6nnRC3pyVLrgg6xggCzx34jg6fy/YnHb9bQm8mEX9R1xzdi4h+BTgaf2hwHVonsvkj3hUiR38uarnzppN9lZyLNot8kSIrOtQfNzHq+RNGEmj1dZOtdyx7NMrJTmfZC0TZdfM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(6133799003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QWRTZkFGcllBdS9LbFpzR25MWmllUWkvZWFHbkxVQVZpTUU2TjBieStvemRK?=
 =?utf-8?B?bDBmVExpd1BybkpDUXhBV0JoSzNtQ3NMUUdlNFdYWWNoaUdGTmhYRS9QZ2pJ?=
 =?utf-8?B?Sm1ucXVTMWhmSStEZElLSmJiYldDdEV5dzJ6dDVhUEdqTk51R1pvQnQ0VjdP?=
 =?utf-8?B?eXB5SWltNDdpYTI4ZmplYjMra2RhdGZNbVBXdktKOVVXc25OTjhEVzhzandM?=
 =?utf-8?B?VjFkRHNLbVhzT1dnOEwrRHh1QzVIVCtzZzVMdW1EL3FBaWs5K0kzYnhyZXNE?=
 =?utf-8?B?N3FHZE5hbTVxSnJjR293YW9MWTNxQjl3Z1lTSGNGSk9GUmM3Y1dsRDkyVVVZ?=
 =?utf-8?B?OVZvZG5uaUFrOVhUZkU1Y0Fyd1cza1o2NU8yYUpWL3dBUlV4clRJTGJFdVB6?=
 =?utf-8?B?a3Erb1lIUEVja29YbFFnVGpzOTl2MXltbGNkYWUwbjJPcVVrbkVJa0RxL1ZQ?=
 =?utf-8?B?d1VvaUlodlhsTDdxL2pPOFExT1VWck84UEFXaVkvUGdxR3oyTy9XcFh5YmFa?=
 =?utf-8?B?U2NpQkNiMHNHKzdLWndnSkRnT2FEQWNWeXZvMHJqZTNJcGJLMk1uOURsMGVs?=
 =?utf-8?B?aXN3VU51UE9HVjdCbE1rRnJ0RDJVZ2RWZUNwMVI3blZpT3cyZDBsSGFJdktB?=
 =?utf-8?B?VG5HSlVNaFdtaHdZd3dtaktxN2ZwbDBsS01MVWpqSUtVeW50VURMZzFkTzlJ?=
 =?utf-8?B?MUhqUFdqR280dEY5QXhKTDh1Z0VoNHVlU0c0VlZBRkdBWWRNTFBlSnBhbS9m?=
 =?utf-8?B?N3AzczhFc1RQUnhnOU5sRjVpeVh4MUlJem5oZEkvRDV5WmV0RkVUTWZ4c25M?=
 =?utf-8?B?UlpRY24rSG40OEdWeEhZaDVhbUZidW50UjBGejdRdHB1OVdTdC9ERHp5OGhZ?=
 =?utf-8?B?Qk1HQnJzNGMzdzlJM2srM0MzdlNBb1RKendZQ3hMaDBSSFRpMzFSVFB2dFM2?=
 =?utf-8?B?dHdpZFVLbUZ1V3hPM2VQVE03Y0dLeS9Pa2ZHSERnOGVJbkVFNnIrZUZoMHd4?=
 =?utf-8?B?WjVHWGpnTjlvbzVkSHVJZUJ6aUJuYkZ3dmV5MlFEcFNvdXRHaW9WR0ZxODQ4?=
 =?utf-8?B?YnlNQzBQOGoweDR4K0w1N0NQQ3BWWkQ2S2xwWmE5aHkwS2tKL1h3VXdTSGh3?=
 =?utf-8?B?WlBIcVBvRlFFbmhTR2dSKzkxY0c4dzd3VFd4cXMydENXeUgyK2VHVXBsamRL?=
 =?utf-8?B?c2FQK1ZNbXUxU0hZeHlVMGFIa0hzb3FkdVVRVGhscmxMcXdCaE80RXlad1Jx?=
 =?utf-8?B?UkNSZDVnem82V2pvS282aitVZEMvYXhHc0ZMVUVlQVBmR3FhaUl1eTAxUUdG?=
 =?utf-8?B?L1lZNkpkMFEwaFpoSTVOODBZL2Q0WTErZEJGaXh3d1VVYVpLcUo1eWJMWEJ5?=
 =?utf-8?B?TWY5ekZMZVBMV2RoZmRybzNxd2hkTVRyZlhVZXZVSkRDUG44UEtXcUhWYm1U?=
 =?utf-8?B?Nkc5dDZEbDlXMjhWMjFEWDlLelFYWTE2MmVDdGxJZU84b2tlM0h3cW0ya2Qw?=
 =?utf-8?B?QVZzTVkrbHdjWlZjMXYxQjRiZXFwNFY4WXhRemRsT2E3dTZoWVFZaUhvb2FE?=
 =?utf-8?B?OFRnWFZ3dklFdEtaODNQSk1wQTZja3FFa2V6SHc0R0hJb3haMmxOWENzY3pT?=
 =?utf-8?B?SjFyd3N1UjkrWmE1SkR5ZkI2K1ByR0FQSm5TdGlIbmNLdGg1ZGtRTkZobkxM?=
 =?utf-8?B?RjVzYW5WVXROTDZTeEU3MmhLUEZ2WUttMWtuQVR4VTNIMVZFY2pqb1o1clZu?=
 =?utf-8?B?anZIWDA3NDJRWU9CN1lKaU5sWDNQWG05Z2dQamtSdFFBSlJWZTk0d2tmRUxp?=
 =?utf-8?B?QkNYRFVaRlhsaUk3VHQwSmplS1VBS044ZHoxVlA3OHBVN1AyazJjSWZmejhL?=
 =?utf-8?B?Zk9rbmpncmRCVzZUWGMwQUtnSG9BTkVRSWZkVlJsbGhWM3hheHJST1V0VVZm?=
 =?utf-8?B?L21PUlI3d2pMdzZhUXFxSFhXWjJ0LzFPSldybU94TUkxRk9tK1FZbGRiWElU?=
 =?utf-8?B?VCtOSndZRG9GTmNjbFg0bXY3ajYyTXEwNjZGQ1V5ekU2SEdTWWVYZkIrVnlG?=
 =?utf-8?B?R0tkMlRKc1ZVTm5EbU1yYzZ0UEdZNGVHREcySEhSODR6aDh3RzN3ZnFSYUw1?=
 =?utf-8?B?UFhZc1lSb0lKc2RWcVZVQ3BmNTNydXR4bnJZMU1kWlZRWEZpL04wRHpMWnA5?=
 =?utf-8?B?V01sM3JSR1gxRCszWlg5TUU1RVVWUFc1SmpPMlJqU1JlL2hxZU5PTnJjVVpw?=
 =?utf-8?B?aFpWK2h2NUpjSnRMbWZKY2xCRFg3WTFBNjhZMU5yVzVBZ09lems5NDdnWS8x?=
 =?utf-8?Q?g9hGLaaa2BTh3cj/Y5?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af0b54f7-3407-485f-8150-08df5c4d4e31
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:52:00.9160 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LRizfCVSRub2pIUxa71/OtZ2rknllACsK/H4bpQG68sZssXSAuSRNm+O2X0G7yVk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7961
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

On 12/17/26 15:15, Li Sheng wrote:
> evf_mgr->ev_fence is an __rcu pointer read concurrently via
> dma_fence_get_rcu_safe() in amdgpu_evf_mgr_get_fence().
> 
> In amdgpu_evf_mgr_rearm(), dma_fence_put() is called on the old fence
> before evf_mgr->ev_fence is updated, and the pointer is assigned directly
> without rcu_assign_pointer(). Concurrent readers can therefore observe a
> zero-refcount fence still published in evf_mgr->ev_fence or observe the
> new fence pointer before its initialization is visible.
> 
> Use rcu_replace_pointer() to publish the new eviction fence before
> dropping the reference to the old one.
> 
> Fixes: 2cd7284ba54b ("drm/amdgpu: completely rework eviction fence handling v2")
> Signed-off-by: Li Sheng <wirsbf@gmail.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
> Notes:
> - Split out from the earlier userq v2 series as requested by Christian König.
> - Compile-tested drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.o (x86_64, W=1) with 0 warnings.
> 
>  drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> index f8652fd05..fd298fc22 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
> @@ -123,6 +123,7 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
>  			 struct drm_exec *exec)
>  {
>  	struct amdgpu_eviction_fence *ev_fence;
> +	struct dma_fence *old;
>  	struct drm_gem_object *obj;
>  
>  	/* Create and initialize a new eviction fence */
> @@ -138,8 +139,8 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
>  			 atomic_inc_return(&evf_mgr->ev_fence_seq));
>  
>  	/* Remember it for newly added BOs */
> -	dma_fence_put(evf_mgr->ev_fence);
> -	evf_mgr->ev_fence = &ev_fence->base;
> +	old = rcu_replace_pointer(evf_mgr->ev_fence, &ev_fence->base, true);
> +	dma_fence_put(old);
>  
>  	/* And add it to all existing BOs */
>  	drm_exec_for_each_locked_object(exec, obj) {

