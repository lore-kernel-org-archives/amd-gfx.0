Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A2C606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 10:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nSGDhRlL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADD4010E03A;
	Tue,  1 Dec 2026 10:19:17 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010059.outbound.protection.outlook.com
 [40.93.198.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3EFB10E03A
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 10:19:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zozj7pE04bvnxBN+n2bizRhrK6uj+R6FTfNFB/2JwXV2CxVBkyuFtZ9PWHYYhuSzRjVPAPqLJo8Eyho4iXwSfd39z+ZOy+InBWOOcGooqoz0fmDTm5CKNK6VUwFoeT0eW22n+KpvWOZlqBkN3tkSBzwMpR8ipYj8nI7CeWY2tONRpnD51aJ5mOdlWd70s7x22kwaRNwTGCmyUz4/Yix27xHtlIIuy5MW64/FZqBX13Oixi6VtW9kKYiEwBcVve1AFo4l+ejKGaNdlm8WenkNDLzM+babVXMqSS4yvG3GBJf7/M4316Shc+YCGqiiXxBtCKiJN1OtDP6Zk7KZ2qcevg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ql/SJohSHEq3Jv6MHZBwO10eZWjyy/OvPfnx7u7+5lM=;
 b=aoK1CF7Z+55TLREYZZYVAz/JtvRbeidcatpq1yDUNx3h4M0epEiWBZL0DqOOwl4zXeAs7Sr5aYLfxhkTVjpes3F2D3K6hn21lgN5E7coSY1qfztnHCGYCNga9mlVqamXb9j/huFzaSX7ASsfZXCw30exBJm9RZdKbBEnvaMz+qMJ5dDvtSGqu2CioeMIZ+haLBo1Rw1CpIgRZ7avzF4SfoaU35RtVggJe0AwYfAGBx19u9+6/bxnoC/N8RgEm1OoHRzqoczsZgSQNQg1xKN+8U+g7a5uX3mpfni+IcFFOa5rf+0rBxAQ7vRQbhKghSgq71kK7E7GzfwUfN0vxOdvHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ql/SJohSHEq3Jv6MHZBwO10eZWjyy/OvPfnx7u7+5lM=;
 b=nSGDhRlLbpyXgTd9OtLp0MlgRObt52smL3wHGYdwIRc2PLXjJd9AONuXer4YO2LrtOlymzhQNvyffusKkrcCCKpRLc0g3Mq71+sm6J/5w2fkxwXz+IbEMg4O28l2Ol/l4zKSlblr5yU6HKK/uQHqH24EVqcnKuLzGaQcWRKnvTw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA3PR12MB121967.namprd12.prod.outlook.com (2603:10b6:806:58a::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:19:09 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 10:19:09 +0000
Message-ID: <54c2264e-a29e-441b-9d8f-56960ac9f0b4@amd.com>
Date: Tue, 1 Dec 2026 11:19:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] drm/amdgpu: defer amdgpu_vm_pt_clear() to
 validation
To: Shahyan Soltani <shahyan.soltani@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com
References: <20261130204127.95599-1-shahyan.soltani@amd.com>
 <20261130204127.95599-3-shahyan.soltani@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261130204127.95599-3-shahyan.soltani@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0192.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ab::11) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA3PR12MB121967:EE_
X-MS-Office365-Filtering-Correlation-Id: 459f9f7a-0d34-4633-39c0-08df4f948949
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: b56F7iMjPbNPi29HsJzdoSTRGF7qwmGh6WEgJDusrI1PturMPffdHn1eGuev6CaQGcQ2DqpeOM9TMoG6JfaCgpQ2YcXupU0lQuj0cR2l66Ea2LM/D54zGuahbKLHn1AmkexWKYptcV9YCOKC0O0z8MzzExM4ORvYCp/p8xS6od+3WVpj0vzAjH8X/iv7zyjsTntFOF3aSEHzYYsBwS7XanJL7hRlihXRycEiDNk+zKVYE95o9+jSy/10n8+w6Hcgz5IuofQyCT9cX8zgIcs95anF+Hx8FydT4Z2GGL2M6jOSRAtqsjyqxGYLLQDbjHFRnoU/o4iJeivugXYmSWrHJaoIenegWHd7bMxbFyCC4NbdUkMKVt3Qg29gdovlc/2TtVAgowCHREzxUzv+CFWfVvXNAsllEYJuEC9ZGM0FIbIS3/X1PiPrJDVxSLRTNrfwNYHh/UusfqjMsgDblt9OnJ1q+netlC+ybVoVkWZPjDnrGVxu8yW9K3cB1yDlbotjxuHkN1VK1RMazbS+ozEUd398K05S2Gl61zWV8igzi9J/vcPulZ91d0dJvH6TyqSDdIa4eZjPLReJvMrJX4BPxawkGod/uVDU3WOrZHbem7SOYdck6cbC+wOiHn8FSn435UzJtYf9rqVHg0oFwe6+a5/WxjPh+1lbJKUxWBOOwgc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TEtXYmNRZFZ2cHdiWlhTVnFsWm44U2JHeHpoekFGdm00SFBjNHpuVW9VeEVE?=
 =?utf-8?B?NUVzWUJIaCszdHR1czd6L2V0YVNUcmZjc3VYMlZsK1VSaVdVV1NFSU9TeE82?=
 =?utf-8?B?WVc4aDVRc0lFbnMxRktXeHpVdzRkSDNaVnRkWm84NE9vc2JBRWo3eUtGa09V?=
 =?utf-8?B?YTl6ZUJXWVBzUlBPc1dsUmt4NHFjcnNaZ09nenp5MER4T0lRbWdyREtvdFk3?=
 =?utf-8?B?bUcxOVVNSnV3Q1o0YlpsaWl0RlIyRFU4OTVIQlpxSHNzc1BhT3c5eE03MCtp?=
 =?utf-8?B?Y3RLcU1QM0VYK3hKWmxVZDhGQUFtUWNvWGN3OFRuWG45dGRsdUViZW9YUExi?=
 =?utf-8?B?aDRRdlZkeUR0R3YxZDBNNjRtZGdPMUZMNS9sNlprTXNvV2FMT2FwYnNuUzNY?=
 =?utf-8?B?c0IyM1RrRGtjb2wzaUZEVk9TSW9CVEJKMjNhczRqRC9jWThXZ2ZGSnFwOCsz?=
 =?utf-8?B?TU53VCtYWURJRGNIaDVobVJRZkU3akMvcFAvV1A0NWVvZjdjaWxpSUN0QnhR?=
 =?utf-8?B?T20yY1JvMnVWOTZZRFpwTGFHUjI4Qkt1Nm1GNUkyZVlweGlNVjNtVDFaRWN2?=
 =?utf-8?B?T3ovQTJ6bWdrZzZUakJCU3p4TE90VTVhRUJob0hQcCsyM1N0R0pFVHdrT21O?=
 =?utf-8?B?V3B0L0JKVWpxUlJVTkJwTTVmTDJXOWFvd3dQcHpOdkFsUHk0eVRaTHJETFlj?=
 =?utf-8?B?UUNWWGQrSk9RKzBGUWh3dFh5U1ZGc096Y29mNU5VeitpSk1nZzRWL08xUXMw?=
 =?utf-8?B?clVURDZrQVl6dmlTYnB4eVpSNTVyc3pWc2hqbytrYTJUZ25NVzhVc2ZUaFNP?=
 =?utf-8?B?c0RtN1hQdGcrNUNmL21MbWczZGtIUkptUGM3TGlJRjhpUXpTRmM4azhqdElR?=
 =?utf-8?B?U1RqcVQ5SzFnOVR5UjM4TE15RUcyaWZlWDlVZmlyMjU5THVNVlZhSzRILzBX?=
 =?utf-8?B?RGF6Q2NZYjEzYzA4RVlKeUEycU5pV3lmMjNQMjB2aCtYVThkK3ZMSldwWTVi?=
 =?utf-8?B?VVYyZVNmaThqUGp2Zm5sZEdCOUN2aFgxZ3kvZlZEWjUvTjBmZnpoUitsTEkx?=
 =?utf-8?B?VW1RUWNnSjdJVFRHZVBmZlhzbXFOMVVOMzhZNWQ2ckFJU3hUUnErZGNCZG5Y?=
 =?utf-8?B?RG11dVg2cXBsMHBock5ZVkRxS3ZqbWhEbzRhUDJEYVRXRk5scWRYcEE4cTVX?=
 =?utf-8?B?WnV4TDFNZ0JNQzdBR2hYMy9NS3FnWVdxKzFaQWZoRG1OTW5sOGVwNlBzaTlO?=
 =?utf-8?B?ZThEYkVNL0VXNEtVNHJuWHA3TmJ1SnVQbE5jb0lGcjB3ZzI1NnZySG1LVGQv?=
 =?utf-8?B?d21GU0FubmJQaTdkL1FNMCtUWkVGMTB4Tmc4MGVtZ3RjMzdBNVd1MWYySlVl?=
 =?utf-8?B?cytPMm03Ylg3dzNzVmpnblNQbUV1dThwdlZsVVZQd200YXM2Mkw5MHh1THJP?=
 =?utf-8?B?TjZ5aE15bTBoMVljWUpDcGNqQkVHbklWeWJzRjdtdnpUU0UraWpVNmVrVnhE?=
 =?utf-8?B?dVFEK3NWTzM2U2pjMXlZLzV3Vk85U2pYUUlISkNINkFnNHlrNmxqbUtNNXBH?=
 =?utf-8?B?bGFxeEtaL28xWXA0NVFjNmRWYmhBVzhnVy81N2dkYVo1RVoxV1Zoa3RiL0lV?=
 =?utf-8?B?VUs5N0JVN251Q0lxZXVnd3FwU3JPdGJYZ0pIa2JZb3MwdlgyTXRSZ2l3MFdt?=
 =?utf-8?B?dXR1OXpmejBydERRQjEra2ZyU0xxb1BkZGFYWXlaQzVWNStkdjBUaTBLSEJk?=
 =?utf-8?B?RWdsMll5VnFNR21HS1pMV1pDb092WDEyQ3JHd0M1K0pJUmRJSW9SRDhCK0Vi?=
 =?utf-8?B?RGtjeXdOSmVpLzcxL1FpYUE1VkkvL1dpMHM4SDJ6NjdCSDBFaGdNMWswdzNw?=
 =?utf-8?B?SEJ4eUpja3BLWkEvQldYVjJoOGRibWk4dFhVUkFmUWRVR3NBTm90akJpUHA0?=
 =?utf-8?B?ZTFKbGdaZmhQelVMbkl5dWpUQ2lDUGtLTzkvRkJDTUNVbEJnYXR4Y2dPS2tR?=
 =?utf-8?B?d215bXdES2RCQy94Um1vYlo0WHMwY0dhbkFjZ1dmUmlLZHhNTzdWcWpMcllK?=
 =?utf-8?B?S1JmVUhsVlBiT0dZYmRjM3VaNW5YbVpLMXFldk53dldqUFkwZFd3dWJ4ZDVn?=
 =?utf-8?B?MEplV1JHZm8vS0EzbXM4OUJGYzBQa3lNdDBLREQ5aTIrd2x3TW9OTE9YV0Iy?=
 =?utf-8?B?blRpTXhiMkFtdU1WQXdzVmtvOU9yMzJDOERkTHU5ZVlhTnZWK2dPNFY0WS9B?=
 =?utf-8?B?Tzl2YU5lMzNzVElDMGJtQWpwYyt5bHNjckdYT25JcVBNU3BLcUhKUFJGWS9B?=
 =?utf-8?Q?6zAqRzoYEarkxsQgi8?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 459f9f7a-0d34-4633-39c0-08df4f948949
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:19:08.8936 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qe/KqlqvTbdT0Hyj51kHqGcZW/RvnWehR3kuddgorW+LMD8y7AVq8WtuDPS/Jgru
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB121967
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

On 11/30/26 21:41, Shahyan Soltani wrote:
> Currently amdgpu_vm_pt_clear() is called at open time in
> amdgpu_vm_init(). It submits an SDMA job, which needs the GPU to be
> awake and adds complications when it comes to preventing the GPU from
> resuming when direct hardware access isn't required. Instead,
> amdgpu_vm_pt_clear() can be moved out of amdgpu_vm_init() to run later
> on when it's required, such as when amdgpu_vm_validate() is called.
> 
> Introduce delayed virtual memory hardware initialization by changing the
> vm->generation assignment on amdgpu_vm_init() to ~0ULL. By setting
> vm->generation to this value, it will force a mismatch to occur on init,
> processing the amdgpu_vm_validate() logic, and clearing the root PT much
> later on in the stack.
> 
> Set the initial domain of vm->root.bo to 0, this will allow all contents
> of the root PT to exist in system memory without requiring the GPU to be
> active. The vm->root.bo is then put on the evicted list, which will then
> migrate the PT to its preferred/allowed domain at the best possible
> time (usually through amdgpu_vm_validate() on the CS path).
> 
> Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c    |  5 +----
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c | 13 +++++++++++--
>  2 files changed, 12 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 2f47a9c29c5f..437018c95683 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -2678,6 +2678,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  
>  	vm->is_compute_context = false;
>  	vm->need_tlb_fence = amdgpu_userq_enabled(&adev->ddev);
> +	vm->generation = ~0ULL;
>  
>  	vm->use_cpu_for_update = !!(adev->vm_manager.vm_update_mode &
>  				    AMDGPU_VM_USE_CPU_FOR_GFX);
> @@ -2720,10 +2721,6 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  	if (r)
>  		goto error_free_root;
>  
> -	r = amdgpu_vm_pt_clear(adev, vm, root, false);
> -	if (r)
> -		goto error_free_root;
> -
>  	r = amdgpu_vm_create_task_info(vm);
>  	if (r)
>  		dev_dbg(adev->dev, "Failed to create task info for VM\n");
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 8f1e0bc7d65a..7c835545419d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -453,6 +453,7 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  {
>  	struct amdgpu_bo_param bp;
>  	unsigned int num_entries;
> +	u32 set_domain;
>  	int r;
>  
>  	memset(&bp, 0, sizeof(bp));
> @@ -461,9 +462,11 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  	bp.byte_align = AMDGPU_GPU_PAGE_SIZE;
>  
>  	if (!adev->gmc.is_app_apu)
> -		bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
> +		set_domain = AMDGPU_GEM_DOMAIN_VRAM;
>  	else
> -		bp.domain = AMDGPU_GEM_DOMAIN_GTT;
> +		set_domain = AMDGPU_GEM_DOMAIN_GTT;
> +
> +	bp.domain = (!vm->root.bo) ? 0 : set_domain;
>  
>  	bp.domain = amdgpu_bo_get_preferred_domain(adev, bp.domain);
>  	bp.flags = AMDGPU_GEM_CREATE_VRAM_CONTIGUOUS |
> @@ -490,6 +493,12 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  	if (r)
>  		return r;
>  
> +	if (!vm->root.bo) {
> +		(*vmbo)->bo.preferred_domains = set_domain;
> +		(*vmbo)->bo.allowed_domains = (set_domain == AMDGPU_GEM_DOMAIN_VRAM) ?
> +			AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT : set_domain;

That's actually not correct. This should be VRAM only on dGPUs. E.g. just set_domain.

Where have you seen that?

Regards,
Christian.

> +	}
> +
>  	/* Assumes that reservation is shared with the VM root and that the
>  	 * reservation is locked
>  	 */

