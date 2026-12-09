Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705AC606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 09:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4g6SJxhm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C5071120C2;
	Wed,  9 Dec 2026 09:19:49 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012060.outbound.protection.outlook.com
 [40.93.195.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B36E51120C2
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:19:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HfyZS9nfatLNXhst1xV2o/k6cJqyGWZO6MudmdQYfWobK+iVZcY/sIc9KlN+9WH6DfG3Wu9tsMBi2WKIXLne1accfHGrh86hE0LAJzEV4fouxxEjrgOhxZh7+qhFwc73AU4hcCKW/VTc6onmDF7y0BKbg5E/EhYVAuJZ/m3tdwSAUm3Nxqgkgc//EnHJxJjQRXRBDkVXxo2mCFv71SR3G7NL620AZ0ZYyQYv6JGWcEgXkmp4nYk41GVeybgtCZQeCepg/53i1oe0pNkIF6QpHwY/LzgvDUPYfAcYnJfVv5Laie9bxw22oCnHjZQoLP2AkqcU/9WETup9Sshlt16KOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uzVTuB5iXRyjXaIbTjuhtULwHT81oN9B85ONNvVL/6A=;
 b=OIGXDckfv3n9LHAua+uDKHV+rpLhbtsq+DTAEZybxYdjR4EJn4VsOAwYyFcY5qICtdRhUYVQh2ThUE5ADJfHI4xrz+IrLayLoNG0rNxZssxQ+CO1bj17zjchqpFjfBXnC22YDyrqo6tQIQT2mbYcK2KGZO/7AqovEtTXoBBzxINhjAbi1PpzktEg+y7PQwe6XYb4Fr9glgB207d5jEvNuhnTmRN57XoLYZL3glGKVk5hZqwShZAjgpQRhrJkTW7RRnMzIq8QDLF7UTkbW2jBuW/YGyTwl+z3wZdL9yK5hHdOFqWtWvj5/1wjNV8rw3tE4E0VOPqcNihX44YOtLjvfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uzVTuB5iXRyjXaIbTjuhtULwHT81oN9B85ONNvVL/6A=;
 b=4g6SJxhmIN8ahT3NLrUkGSZzTboOU6ianc3xk7AYDm+M84ifp2gSjX/s+YgiCS4+ymwjLraKdZye14WPcazLVyyrmzxOuYkcPYq2trcSJ8AWt3/JAkTZ+B0GhblpqnmhDfNLXnhwWQeWl4il+5MBVAl1glp7WYiYyUhoMvOV7Tk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS2PR12MB413088.namprd12.prod.outlook.com (2603:10b6:8:400::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:19:40 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:19:37 +0000
Message-ID: <3e80d6e9-0643-457a-9f00-23fe8c1c815b@amd.com>
Date: Wed, 9 Dec 2026 10:19:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 5/7] drm/amdgpu: Add a new ioctl for listing client
 contexts
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 "Prosyak, Vitaly" <Vitaly.Prosyak@amd.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-6-tvrtko.ursulin@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261208150920.40443-6-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0124.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::18) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS2PR12MB413088:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b421e52-67cb-466a-9361-08df55d58be5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|261009221227099003|261021123027099003|261021121427099003|3023799007|18002099003|22082099003|260925021311599003|261102123227099003|260925021911599003|56012099006|260925022911599003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: j7sWWRC7FF8C/VMjhGYJgy9o6JmYRVy+zE6rlWBGJH4eYM4dNxP45S9oUVxIbPFUb8rJcDYeznG3DUu679vwFWvP/U042yht5CsB5Gra6dHaEjQaA7ek7FExMEWIbivnFRUYCyOWHsF+EiPEjXnWiSb2gNsDwSf54+Bw9FlUMNhfeOWYSL3OKYewI2tt3fQfxEqJnD4JKm72VAmUotEDkkVJryveQGas4DE2KX2JGBHSP9QSoITYteXMCUk1AnH6eAPnV4iOYVTT1EF3A+8yNJZ3du+yhs0AldqoFcxgOcQsHodi3yeEMsEn7OkrCN4N9+POc8C6/mHzzxlyw6BdsxYHQ0wWtG59G7egEBGKfPUIB+kFhTcycN7y9cQj5mjsZhSVCUgvh9tD4PNEhc9zdGnEgQ+t4/K6lFVYnizxe7Vb+a+Fyyq0DvGvrJmNZjMTvP2RHOYzAcI5p50bQ/J+10liIjV973wrbQoP0IAEkPRW4ackmqJ/hsWeyz29cYmti3v9ehoN0C1iFHhJjv3wg36qoMNoPpLbynn2blLhqmBY2ChhZiBoa2MmsJM752ijEiamHzmD/jGp4ikdbtDtE2cSAV+nhDBfNoQZgl62wLeygYlNsgI6sIcquEuZGTx5Z27TbbKMtiTtzxoigf11o6puu692wgGKW+UBgilJjNg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(261009221227099003)(261021123027099003)(261021121427099003)(3023799007)(18002099003)(22082099003)(260925021311599003)(261102123227099003)(260925021911599003)(56012099006)(260925022911599003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cXZzVUNpb3JKQnFkaDI5aE15UnZYVTVLSm5TVk9qNWdzbmFNbzFkOGVlVFZM?=
 =?utf-8?B?bElqR0kvSEwrUU93UXhUSHk5blJoL0xVNWRuaThGTmY4MTNYcmM5aUdVV1pS?=
 =?utf-8?B?My9qNTVLQUJHKytQaklnQ3dtWkFWM2c0aFV4UHBtYXBhZHlGUHdocFlDcXVY?=
 =?utf-8?B?SXh6aXFVQWVsSXFZKzlKYmo1ZXA3WVVkYnNTT3F5TXNaSXpzUUphM1o3d3A4?=
 =?utf-8?B?c3FrY2UyeENuMlZZalhDaGdST2VOdXFlMTBUbnRnYkh0ZFJQN2orVkcrZWZw?=
 =?utf-8?B?RzVxcUtEUjVJNUpjajdnVjJIQVN1TEdKcW50TEJ6VFJXaUlQUm1MU0hENW1n?=
 =?utf-8?B?ZzMxSG1KOHhzMGxLMi9wRUZnUGJYOUY4MVdCYko5OUsxbnVGbUVGcm1BS0tS?=
 =?utf-8?B?UnNTM09sQjQwbHZOUmIrQ2RkN3FnSDliQ1BnbEtYeGErdDE1YVRNeWthUjNL?=
 =?utf-8?B?TDBYTFBOKzRBbTFpdHY3T3J1enZWcVRBcGFtQzd0djdXWFpMOW1JYm96QkRp?=
 =?utf-8?B?aEI2NFF6aG9DK1BvRjVlamp1NUhBQWgwWHFNNjZwSnVEbU5iS1ZpTTJaazhQ?=
 =?utf-8?B?ZDdHVlZQSXVaODJrR3RhVEJaSmJCMS8xSDl1dmJnM1VXSUhpbmJhUjM5TC9C?=
 =?utf-8?B?QUtpekZOWjZ5VTYwLzdJOUFjdm5uQkJyNWVLeTRGU3g5MEtNR3RhbWRUd0JU?=
 =?utf-8?B?M1VtbzBrOWVieXpPa2xCajdqNmVTcXo5RUd2YTErUXBLR2xnNGRBWGs2aFNH?=
 =?utf-8?B?RWNWMHQ1UUJsTjF2emRESURXdlhGYXFIT2pCeG1FUndjS0NMdWcvYS9yNG1v?=
 =?utf-8?B?L1VrQklFdHZSSWE5TzJZRGpvZ3VDZUZzTzMrYkJ2VkViOUIvbTVNNUlqWVpy?=
 =?utf-8?B?QjZjcVgyTnBkeHpiNDdUVnU3aDN5M2RlaXJLMnZzcXdtL0NjRUNyNlBya3BL?=
 =?utf-8?B?Q25YYTg0NkZ0UFdMeFZTNDJMUHdWcE8rSU5LdVEybmxMWHVVL1pIdVo4RmFM?=
 =?utf-8?B?OFhtcHlqTmZudWlCTUN6ajUwV05kZFpNSStiRGp4NmlFK2t0TEk3S2ljY21w?=
 =?utf-8?B?cXZpMkJsSWR2am9RZW9hd2Nyb0thcVZhei9Qa0RJQ1ZoTzljNytDZ3dMOWhS?=
 =?utf-8?B?RkpYbXd1dkhWK1d5dDVtUUk1YnhEN25HY3ZDN2hwZGVaTHpmUzRpMWRBMWdu?=
 =?utf-8?B?dW5GbUhRWlZVT2gxWGtrKzZOenN0bFovaWFScFk4a0E5WHRtakN6QS9tTjQ3?=
 =?utf-8?B?Wkk2OWR5cTN4QXczL2ptTXkwSm1DdlZBbGRZbmd4Nks1LzlDNU1yRk9SMHg4?=
 =?utf-8?B?WXJEVndXL24zMnJ1Y2ZSRlZVQW01QjBqRDd4NGh4TlFNWE0yZkM1Ym91U3Ry?=
 =?utf-8?B?QzgrOXN4cnNSZmlXU0p3Rm5CN1RlczFXL043bytpT29ncUVTeDk0KzRycmZQ?=
 =?utf-8?B?UmZxNUVDT2FFSENkMTgwOGdXMWsxQnZLZ3VtUVdqMWFTOFNHSVZQejV4NjlV?=
 =?utf-8?B?cVQyUUY1SVlNMGxLeVBPQ205YjF4eXFrVk5VU0tRVkFqczA3MnRsaVF3Zlp2?=
 =?utf-8?B?bTA3aEhlSlRBakZWS1p1Q3pGT1ljb3lhR2pmVm9oQjhPVTJER0E4dG8yZmhH?=
 =?utf-8?B?cndTMjQ4T0hyZjB5Ymx3dXdJa005WWJFcGJWVk9GRVBybTVOL1gxYkorUnQz?=
 =?utf-8?B?MERsc1l3dDJ3bXFnSjh0dDcyUWwwUXBBOXZpTFFIcjlta3ZLTjRFMXBTd2VC?=
 =?utf-8?B?ZFh6NmNmY3BPL0ZKWkVBUEs5ZnFuT0lXMTFKS2E2Y0UvYnY1N1pLUVhJUnpU?=
 =?utf-8?B?NitBWkNXdndCR0YwNEZrNHJCdlNXRUt3cUdsNWd6WW1VZUJYc0pldjByZTEr?=
 =?utf-8?B?UUxjTmFISW9KWUswRElGdEpVYlg0WFFxQUtaTWlVdmk0bEQ3YXNjNWg3aGRM?=
 =?utf-8?B?d2cva0dQUjh0Q2p3S0F4NmxsNGdGcWZtb1AxLzJTNkdSUGtYTWdtYjZHQjRE?=
 =?utf-8?B?dGxENmNiNkQzV2YxVXAzc2FEVVQzYlc1SytOZ3VNL3FqTnBZelhXMmpHOUZR?=
 =?utf-8?B?YkNSczhwZG14VWJnMVk5M2JFbGxuR0pLNmx5Mjh0dW5PL3UrbjVwMTFlOU11?=
 =?utf-8?B?aW1ONnlIZDVqOExoQzNiUEVCWm5UaERDQWdRNUdqOUJ4Kzg1Nm1NRGpIRVpw?=
 =?utf-8?B?Mi94WDFWUkI4U1B0d3pMZEd2cUFFTUZTRnU3MDZ2azVvZmRXcll3c3hQQU9q?=
 =?utf-8?B?QXc3MkVjZWZSSHZxamdCZTl0QW0weXRWZWdCQmMrNUFoUTRKc0Y3T1htTzdW?=
 =?utf-8?Q?MGuQHVZZD9sZZ6RMVm?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b421e52-67cb-466a-9361-08df55d58be5
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:19:37.4745 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HGrw87z2Nau/Pau4/iL5hJv7D4z6blKmZ+U0OmxZ2zO/zHKAT5iCpgOWidI5S7yR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB413088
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 16:09, Tvrtko Ursulin wrote:
> Similar in principle to DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES, we need a new
> ioctl to list any contexts created by the client.
> 
> Lets add it as DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS, and the respective uapi
> data structures.
> 
> Structures contain all information required to re-create the context,
> modulo the handle id replication, which will be handled in a following
> patch.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: David Francis <David.Francis@amd.com>

This patch and #7 look good to me while skimming over them, but please work together with Vitaly to come up with IGT test cases for the new uAPI.

After the problems with the DRM GEM handle patch I think that this is a must have.

Regards,
Christian.

> ---
> v2:
>  * Use correct total when copying out entries.
>  * Clarify flags in uapi kerneldoc.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 103 ++++++++++++++++++++++++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |   3 +-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h |   2 +
>  include/uapi/drm/amdgpu_drm.h           |  31 +++++++
>  4 files changed, 138 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> index 1a6985283acc..9273dc4639e3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -722,6 +722,109 @@ int amdgpu_ctx_ioctl(struct drm_device *dev, void *data,
>  	return r;
>  }
>  
> +/**
> + * amdgpu_gem_list_contexts_ioctl - get information about clients contexts
> + *
> + * @dev: drm device pointer
> + * @data: drm_amdgpu_gem_list_handles
> + * @filp: drm file pointer
> + *
> + * Returns:
> + * 0 for success, -errno for errors.
> + */
> +int amdgpu_gem_list_contexts_ioctl(struct drm_device *dev, void *data,
> +				   struct drm_file *filp)
> +{
> +	struct drm_amdgpu_gem_list_contexts *args = data;
> +	struct drm_amdgpu_gem_list_contexts_entry *contexts;
> +	struct amdgpu_fpriv *fpriv = filp->driver_priv;
> +	struct amdgpu_ctx_mgr *mgr = &fpriv->ctx_mgr;
> +	struct amdgpu_device *adev = mgr->adev;
> +	unsigned long id, idx = 0, num = 0;
> +	struct amdgpu_ctx *ctx;
> +	int ret = 0;
> +
> +	if (args->padding)
> +		return -EINVAL;
> +
> +	xa_for_each(&mgr->ctx_handles, id, ctx)
> +		num++;
> +
> +	if (num == 0 || args->num_contexts < num) {
> +		args->num_contexts = num;
> +		return 0;
> +	}
> +
> +	contexts = kvzalloc_objs(*contexts, num);
> +	if (!contexts)
> +		return -ENOMEM;
> +
> +	xa_lock(&mgr->ctx_handles);
> +	xa_for_each(&mgr->ctx_handles, id, ctx) {
> +		struct drm_amdgpu_gem_list_contexts_entry *context;
> +		enum amd_dpm_forced_level level;
> +
> +		if (idx >= num) {
> +			ret = -EAGAIN;
> +			break;
> +		}
> +
> +		kref_get(&ctx->refcount);
> +		xa_unlock(&mgr->ctx_handles);
> +
> +		context = &contexts[idx];
> +
> +		context->handle = id;
> +		context->flags = 0;
> +		context->init_priority = ctx->init_priority;
> +		context->override_priority = ctx->override_priority;
> +
> +		mutex_lock(&adev->pm.stable_pstate_ctx_lock);
> +		if (ctx == adev->pm.stable_pstate_ctx) {
> +			level = amdgpu_dpm_get_performance_level(adev);
> +
> +			switch (level) {
> +			case AMD_DPM_FORCED_LEVEL_AUTO:
> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_NONE;
> +				break;
> +			case AMD_DPM_FORCED_LEVEL_PROFILE_STANDARD:
> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_STANDARD;
> +				break;
> +			case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_SCLK:
> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_MIN_SCLK;
> +				break;
> +			case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_MCLK:
> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_MIN_MCLK;
> +				break;
> +			case AMD_DPM_FORCED_LEVEL_PROFILE_PEAK:
> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_PEAK;
> +				break;
> +			default:
> +				ret = -EIO;
> +				break;
> +			};
> +
> +		}
> +		mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
> +
> +		idx++;
> +		amdgpu_ctx_put(ctx);
> +		xa_lock(&mgr->ctx_handles);
> +	}
> +	xa_unlock(&mgr->ctx_handles);
> +
> +	args->num_contexts = idx;
> +
> +	if (!ret)
> +		if (copy_to_user(u64_to_user_ptr(args->contexts), contexts,
> +				 idx * sizeof(*contexts)))
> +			ret = -EFAULT;
> +
> +	kvfree(contexts);
> +
> +	return ret;
> +}
> +
>  struct amdgpu_ctx *amdgpu_ctx_get(struct amdgpu_fpriv *fpriv, uint32_t id)
>  {
>  	struct amdgpu_ctx *ctx;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> index 9c1400872006..467e3a005c75 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -3205,7 +3205,8 @@ const struct drm_ioctl_desc amdgpu_ioctls_kms[] = {
>  	DRM_IOCTL_DEF_DRV(AMDGPU_USERQ_WAIT, amdgpu_userq_wait_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>  	DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_HANDLES, amdgpu_gem_list_handles_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>  	DRM_IOCTL_DEF_DRV(AMDGPU_PROC_OPTIONS, amdgpu_proc_options_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
> -	DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW)
> +	DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
> +	DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_CONTEXTS, amdgpu_gem_list_contexts_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>  };
>  
>  static const struct drm_driver amdgpu_kms_driver = {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> index 718ffe2290f2..811893872da0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> @@ -66,6 +66,8 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
>  			struct drm_file *filp);
>  int amdgpu_gem_list_handles_ioctl(struct drm_device *dev, void *data,
>  				  struct drm_file *filp);
> +int amdgpu_gem_list_contexts_ioctl(struct drm_device *dev, void *data,
> +				   struct drm_file *filp);
>  
>  int amdgpu_gem_metadata_ioctl(struct drm_device *dev, void *data,
>  				struct drm_file *filp);
> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
> index cf2f78f3878d..fd057ba94029 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -60,6 +60,7 @@ extern "C" {
>  #define DRM_AMDGPU_GEM_LIST_HANDLES	0x19
>  #define DRM_AMDGPU_PROC_OPTIONS		0x1A
>  #define DRM_AMDGPU_UALINK_HANDLE	0x1B
> +#define DRM_AMDGPU_GEM_LIST_CONTEXTS	0x1C
>  
>  #define DRM_IOCTL_AMDGPU_GEM_CREATE	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_CREATE, union drm_amdgpu_gem_create)
>  #define DRM_IOCTL_AMDGPU_GEM_MMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_MMAP, union drm_amdgpu_gem_mmap)
> @@ -83,6 +84,7 @@ extern "C" {
>  #define DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_LIST_HANDLES, struct drm_amdgpu_gem_list_handles)
>  #define DRM_IOCTL_AMDGPU_PROC_OPTIONS	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_PROC_OPTIONS, struct drm_amdgpu_proc_options)
>  #define DRM_IOCTL_AMDGPU_UALINK_HANDLE DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_UALINK_HANDLE, union drm_amdgpu_ualink_handle)
> +#define DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_LIST_CONTEXTS, struct drm_amdgpu_gem_list_contexts)
>  
>  /**
>   * DOC: memory domains
> @@ -888,6 +890,35 @@ struct drm_amdgpu_gem_list_handles_entry {
>  	};
>  };
>  
> +struct drm_amdgpu_gem_list_contexts {
> +	/* User pointer to array of drm_amdgpu_gem_list_contexts_entry */
> +	__u64 contexts;
> +
> +	/* Size of the contexts buffer / Number of contexts in the client (if larger than size of buffer, must retry) */
> +	__u32 num_contexts;
> +
> +	__u32 padding;
> +};
> +
> +struct drm_amdgpu_gem_list_contexts_entry {
> +	/* gem context handle */
> +	__u32 handle;
> +
> +	/* struct drm_amdgpu_ctx_in.flags needed to recreate the context */
> +	__u32 flags;
> +
> +	/* context initial priority */
> +	__s32 init_priority;
> +
> +	/* context override priority */
> +	__s32 override_priority;
> +
> +	/* pstate flags */
> +	__u32 pstate_flags;
> +
> +	__u32 padding;
> +};
> +
>  #define AMDGPU_VA_OP_MAP			1
>  #define AMDGPU_VA_OP_UNMAP			2
>  #define AMDGPU_VA_OP_CLEAR			3

