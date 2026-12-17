Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA1E606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 14:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=COmhILy/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63DA8113160;
	Thu, 17 Dec 2026 14:55:08 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012004.outbound.protection.outlook.com
 [40.107.200.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0575711314D;
 Thu, 17 Dec 2026 14:55:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nwOXA7pNWnyLEE3QcCo2ReGadtksjEMoCZVSBxZp3YvoUplCWDnoz4u51iO8GYD6xZTU2wdoZDQjmy5HSQz/lKaBSUvNQi2CoggA892Gt8K5hWePJjVSYMIuGg+cOBb1K6QqAvLrg1wdnV0lL8+7blEk2LfL1wokwvg74bEpvu5+ezokUZM6UBAEKx/R+kXfqYWSfd6e2XddDH8XAwzSZ/g22I/+yflt3Gc8R3S29cN2StyAtOquQ85l+C2sQkVjekeNCfJVNh9op0TyQSyU0CfcoJ2Jcbom+d1Zfze9OFQ+kq8sBjv1+gyMZFQITFg+bxWoe9fVZacxAKNFHMCz+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/yMDE4F6q/2HL6IIHvGerGbanR0ngD0dfRIFRroPrMk=;
 b=nPvfZdm/ZVK2y4bBalZAS4u5Tuagkg2tiIlZMzkKCJeZrHf3GkBdia9mW+l5XiesQ7fEW2lzxmxP0bYWAgEHEMe54CRFgFxq9QJU58lc26WRdllzTx0bx6QRg46pi2LiuE55wpcyBgcl3nAU1dUcdKSHBPaebbeGw5gh6UysvCu+P63cGyXfTy7Y2NmQWc5cOT7tkBTxh6yfw5jpfPEYjr9mjHLGb2Gf63qcYfORNWdh0PNW7Pce5SVZAxBwQ7QSlDiyiofe21GnJ63Os1B3i2GVyWY048H/fCwtJ6zvdUuQXezPULrFiw6VwJpxCNcq8NVSiCDkSbfL11CNTJHjyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/yMDE4F6q/2HL6IIHvGerGbanR0ngD0dfRIFRroPrMk=;
 b=COmhILy/2c80UEQMmdhhj1/qSjUJk+8VYMY4Pmr4DJSYUTyWB7nRNLyUolB7bo4s/jJVXcIKggKvJDivmuLG1S3cf/nM1Si/brJidJBKX9YDkZuWPdr5633RGNxp/sTC+WYLmYxxxjRp7s8Y7UgAtkxjGhnRP1zeEEV25s6UAVo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ2PR12MB7961.namprd12.prod.outlook.com (2603:10b6:a03:4c0::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 14:54:58 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 14:54:58 +0000
Message-ID: <ff592797-0167-4773-8823-9701d38e2f56@amd.com>
Date: Thu, 17 Dec 2026 15:54:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
To: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261217144831.848999-1-wirsbf@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217144831.848999-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0174.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b4::7) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ2PR12MB7961:EE_
X-MS-Office365-Filtering-Correlation-Id: 4389ff34-d66e-4402-d8e2-08df5c4db878
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Dhiu2cbZOp8usDWtbpv+fJ9TLQzyHfwjnPMMsApopyQ75BJ4XvnuPRxdnA+2F0mi3dLUrRMERTXWgSBQuwZgJZ3GSuMQOUdOd7tbqyeAryuSZ2dPDyijg3QjPZ5n5dLCsOuSlUebBv7NE5s1yVxD2BAvL0Mdp3YJsWsYuSjNltNVuH9p4DDXSOj/7tZKjHgheGXDTr7lqWL2Qslb1VbCf4u4G5eEQkgTKTKjNzxIyYq5jQgodKgKZj65ViJp+sOLYYQSWxOOaRtkIpnXl/nYUbI9OEEI6jGU1xQ1oWNFIvV+sSU/k5DCfa5GQfHGsu+7aGopyoPHBKwNuURkgvYrgoiLcXlySq/Gp9GTR3w056WRjZ4EyIDZkNUdaKe1L8k7nyM61cmQerW5Giny3RTDzwncXtyv4uvrhHfqCs0KJ/6lYJUOqt+uALmjDhNhHhxF7WHqP8ZBVe6zhiK4wJSUtKT6dfiaKef95Vb+9+chLaRq762/qgvgESko+ElYOVy4AmxJauaF+UzppB3B/c9nM/iP2uj2CcMJ5JPHTMPNIczsWDN70YhcrOc+mP/oimNox3Yco7zpfj67oDzoPSOF2uvop1mjcwp+NQ7yF/Z+UrSU3R0qpHt/C9Al4TxOhhiwdxsWCnTI8zRYSNTeV+4YbWdjmPHwIGraFEVKP/qN2cM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vi9DWVBaWm1OeW81MUVoZlkxeitNU0FweVd5L3B2TWNGMk81U21ZNnNuZGpx?=
 =?utf-8?B?U2Fqa0xDS1gzc2hVR2kxcG10Y2kyVklab0c2U29lR1hHYzFuRnY1WVJoU05t?=
 =?utf-8?B?c2FFck9JNU8yOFJITm9QSmRvclFOS2dnWDI3cWlUMm1zRUNFbDBXLzlUeXJK?=
 =?utf-8?B?SU9US090WFBPdTVYOVBoUjZZV2VQR2dveW5HelFib3hoWE9jQ3pkRHZCRmt2?=
 =?utf-8?B?NHFhSkhyUlUxN1BpWXdTQ3FmRTZtaFFSM3o0SVJKQnBlTHZQNGRhdjliV0U1?=
 =?utf-8?B?WDhEeFpYZVNKZTkrYzVtRUZZSWJqdkVYbjhNM0h2RFcxL0M2WHJkN0RkQTN0?=
 =?utf-8?B?bGpWQ1daMGRNV3l6VGhFaEtTS25GcVhPUTlnVlBtb0xqV25LaUlhNitnZC9P?=
 =?utf-8?B?SlYzQjhRUWg2NzFhLzZJcWJrUHd0SFVNZExKT3hDRXJtTCsySzVHZkRkVzN0?=
 =?utf-8?B?R2NLMC9vS2JSdUNGMUdGb3lvd3VYZStYbUxaRk1qdkYvNEg0T01PdUNWSExF?=
 =?utf-8?B?S2VHbk1NSUZxR3oyV0h0YkEvV3hBTE1zbE02bEcwSi9za1h6RkZoa0hydk45?=
 =?utf-8?B?T2tQTnU2UVNTRGcxNWd1a0Rick0xZGFsQ3ozbEMwVTVFWG5zSXMxdFN0NkJY?=
 =?utf-8?B?SE1LVzhnaHJpZ0VaU1g0WENzaWxtTW4yWlUyVUxtVEIvdWZNWlh4WFZ2TE56?=
 =?utf-8?B?YllEUDczSGxCU2tLS2syZGxTUXdvd1dEYlZUdEMrVHh5cUhlRVB1bWFFNm82?=
 =?utf-8?B?T09VWUlTL3YzLzdENktxL0orWCtkOFJIV2xaOE9BbVV1bE92Z1hTb1owV1FX?=
 =?utf-8?B?UjVDdm9EV01wMFQ3WFdaSW1NMTVLbmtoRFRTcFJrd092Sno5NkRMNUppelp4?=
 =?utf-8?B?ZFhDcE15VDB5Mnl5SjhTLzhIeGo3Z1UxZVZja0QzQkJZaGNXdXlxcjNUc094?=
 =?utf-8?B?TStoMHltSGNRekNldEY0ekUwSzFwYmg2WlFiNGxOUEVmVUJlTFg4MStwTjFz?=
 =?utf-8?B?anQ5czBhNkV6K1hGc0FjQUJSdytsWFErYlRRZklWSWozWEtUbmE4NnFQOEpk?=
 =?utf-8?B?dU9lWm1Zb1B4S3V1d2lqNEI4dDFDU29KVGhMM25Fb0FoNmg4VFU2TjlYNVJy?=
 =?utf-8?B?Rk5GcDg3TTBINFIyTzB3WTNUV1pxUWcxU3FYSTJPclI2S1Z1S0d5TW5zQk5H?=
 =?utf-8?B?SXFVdHpKVENnYzVaUnJVVUNDekdrcmFqSk51bjJVQmFTS2YxSjYyWHViVnFK?=
 =?utf-8?B?NTRCejNNbW02ekY4YjBrcWJhblpyRHFodUhzTmxLWWtwUXdyb05kdXlFRkFH?=
 =?utf-8?B?UUtiaDRsb09SNFdydWNXUWxDWGZKbFRNUGZYSG1ISlI1RWpKcDk1VjIwNmtS?=
 =?utf-8?B?RFlaWVhuaHMvMlM3eTZ4NEkwbmthd0VQSXVmSWRTZGRUak84RlYxVlJ2SXd0?=
 =?utf-8?B?RDJwZVMvbTlvMDJDQXRVOVZVcEIvczZlakFtQkVLc0hoQnpLUVlRWDkrNFpG?=
 =?utf-8?B?bk4yM2psNmtnWElUN2RyZXRtcFZmSkJCZWF5UlE3QTdSRFZyUW0yWHplT1gw?=
 =?utf-8?B?QzJDcXluanYrVmNPc3FuMlI0NkZjeVV4SWhmeHQzb1RmQkpxamk3WTlVRHlR?=
 =?utf-8?B?bThoaVRDTm1rMHg4VENDMExENXR4TGNLMktLeHJiNjludlA4Y013T1NIeDhX?=
 =?utf-8?B?Rm1ReGowNU9lczFtOWQ0aW83L2l0TXRIb1ZUamRGV3VFSlphQlExVitVRFJz?=
 =?utf-8?B?L2x0Q21QZ3BPUHNaelROQzJFU1ZQMStDN1NhOHQ3dXJtRnZmeHJ5MUw1eWty?=
 =?utf-8?B?NmczbmZrUm0wd28ybklqRFZRN1QrYnp2dkNLa29XbThkWUxMVHBKUE13cUJa?=
 =?utf-8?B?eUFuOVNiWXFxM3VGaGdQTURhYW5TSWtGWktLKzlncE8ycHN0cllSMGZBVnV2?=
 =?utf-8?B?YjNjbmNGOXBidjZ4SjQ2SHdDRE9LQTMrMUpHb3hBNXF4WkJtK09HNGV4N092?=
 =?utf-8?B?MXN5ditoeWtNTVhCL00zaE5xdGhrT3QyVG4rbFNXYVJEMTNSRUJ0M3hBaGQ5?=
 =?utf-8?B?Nkk1YVBGQ3pnV2dDUW9sNnJVTjdxWWtUMkI0TjdmWEpuUG5rQy9IeDB4NzNn?=
 =?utf-8?B?ZHhmbUh4ZHRzbHhyallaNENEL3pXc3A0NjZMNG4zcGhjUlhIUHlrbThQUXlJ?=
 =?utf-8?B?aTB1OURIUm1WRC9wVDRUV3kwbzBQSWZVSFJXdmgzSG9BV3lxL2JDV3ZFbTBo?=
 =?utf-8?B?MTFaRGJONlJUbzA3dWIzMEFQdGg1TnJlNXdBOG9TM29mZHoycTdBdXpzcStE?=
 =?utf-8?Q?sJXwnJIAAaCFrLaHph?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4389ff34-d66e-4402-d8e2-08df5c4db878
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:54:58.8373 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WCS4LzMeIMstPuFuQilH80wBqzY3GLGz8Xr2rCjDCoZdD0RY/YvIgjfxkLD+kOfu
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

On 12/17/26 15:48, Li Sheng wrote:
> amdgpu_vm_lock_individual() tracks a list cursor (prev) across
> spin_unlock(&vm->individual_lock) while calling drm_exec_prepare_obj().
> While vm->individual_lock is dropped, a concurrent
> amdgpu_vm_bo_invalidate() (e.g., from a TTM move/eviction on a shared BO
> or an MMU notifier callback) can move prev or prev->next from
> vm->individual.idle to vm->individual.needs_update.

No it can't. That is the whole point of the algorithm used here.

Prev either points to the unchangeable list head or a buffer which is locked.

We still need to better handle userptrs, but that is WIP.

Regards,
Christian.

> 
> Advancing prev = prev->next after reacquiring vm->individual_lock can
> then skip subsequent BOs on vm->individual.idle, or follow prev onto
> vm->individual.needs_update where !list_is_head(prev->next,
> &vm->individual.idle) never matches and casts &vm->individual.needs_update
> as struct amdgpu_bo_va.
> 
> Move each entry from vm->individual.idle to a local list before dropping
> vm->individual_lock, and splice the remaining entries back onto
> vm->individual.idle before returning, including on error. Callers hold
> the root PD reservation lock so entries cannot be removed concurrently,
> while concurrent amdgpu_vm_bo_invalidate() calls safely unlink entries
> from the local list under vm->individual_lock via list_move().
> 
> Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> Notes:
> - Compile-tested drivers/gpu/drm/amd/amdgpu/amdgpu_vm.o (x86_64, W=1) with 0 warnings.
> 
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index a99c2ef14..9f3f4bee9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -478,15 +478,16 @@ int amdgpu_vm_lock_pd(struct amdgpu_vm *vm, struct drm_exec *exec,
>  int amdgpu_vm_lock_individual(struct amdgpu_vm *vm, struct drm_exec *exec,
>  			      unsigned int num_fences)
>  {
> -	struct list_head *prev = &vm->individual.idle;
>  	struct amdgpu_bo_va *bo_va;
>  	struct amdgpu_bo *bo;
> -	int ret;
> +	LIST_HEAD(locked);
> +	int ret = 0;
>  
> -	/* We can only trust prev->next while holding the lock */
>  	spin_lock(&vm->individual_lock);
> -	while (!list_is_head(prev->next, &vm->individual.idle)) {
> -		bo_va = list_entry(prev->next, typeof(*bo_va), base.vm_status);
> +	while (!list_empty(&vm->individual.idle)) {
> +		bo_va = list_first_entry(&vm->individual.idle,
> +					 typeof(*bo_va), base.vm_status);
> +		list_move_tail(&bo_va->base.vm_status, &locked);
>  
>  		bo = bo_va->base.bo;
>  		if (bo) {
> @@ -495,16 +496,15 @@ int amdgpu_vm_lock_individual(struct amdgpu_vm *vm, struct drm_exec *exec,
>  
>  			ret = drm_exec_prepare_obj(exec, &bo->tbo.base, num_fences);
>  			amdgpu_bo_unref(&bo);
> -			if (unlikely(ret))
> -				return ret;
> -
>  			spin_lock(&vm->individual_lock);
> +			if (unlikely(ret))
> +				break;
>  		}
> -		prev = prev->next;
>  	}
> +	list_splice(&locked, &vm->individual.idle);
>  	spin_unlock(&vm->individual_lock);
>  
> -	return 0;
> +	return ret;
>  }
>  
>  /**

