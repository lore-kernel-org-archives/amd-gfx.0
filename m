Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34034606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wYQCqudu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC4E310ED88;
	Tue,  1 Dec 2026 06:16:24 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011003.outbound.protection.outlook.com [40.107.208.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C667810ED56
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:16:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VpfskRnBT/kdLAqsgBFixMWtHg73St5ozlHirzcKYUjX0SpjKB7C5OKqI0xtz4FJB6YDUsIJhy5vy5psVhTGreCc4gvNlB2GRf2KAY7zme01gHG9tPsk/uvKPtEFW04MvYnG+GyeShs5qXBK4ES+j8jrR/Z2XgVX8KkzwiKhrOVVRj3BoYfgruDBoMbgryzzuum/4g6ft0yYPFL810HD8sZ0AymWz3cEzgQM5eHLa+IMUeG0ItVWkX4+7t3WFrYjBecyX1dJe7O7IDK14IAfQ8LYKkAyhygG2ITF+3SQ64gYOFK8J1mH3oGVGEBZkekl0+yv7s/OGPZZKlRgMo4IOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TRC0ZGNGRH36vC9GZawPTwSK+j4mOD06jiAuGeirKnY=;
 b=mLteuHCx6PHcJWwr/lBjkEze1qYwyE/gnimR2Snfz9i8wd+zkz697waS8Js0qew01/1yOxQ5SL95QHRYvaXpptCbabwtbcDtJeEMH0ueKEPnxVvazkIDzjIpd6dUgYuHCRCHpfIfDy6MqbLnTaXELAvRFf/XfL6qABAN6eFhxPZAThf1c1wOCP5OVJ6N140/hswLAynINLLEkNMXim/OQQ1JjnKwdKA68D4V40Y1jHQUaejdlpDCgPCaPReGN/BUgVavEvK2j1e0k92BYFCXzx1VfXT9ask8wHVIRVmIdPlGttbsN7lxtgGwh9ErLAi+geueOGaL4qg7v1oyHxC2nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TRC0ZGNGRH36vC9GZawPTwSK+j4mOD06jiAuGeirKnY=;
 b=wYQCqudubFoyZOrc2mQo1OoZZCRR5e62ou+jc8ZWCh2cG6hRsDu/4bix0i18sepC5TNtz2Os/Y3SeLb0tpSMMAcgWgk3tLE9N9vvgxgZiy6EWY4zhdDKoxYe4SC71/+K2S/SyKDGu1iVtQTDWkB++I0wWomwkYpw+GnoM7Rb1NM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN6PR12MB8471.namprd12.prod.outlook.com (2603:10b6:208:473::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 06:16:14 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:16:12 +0000
Message-ID: <7cf453c6-be85-4b91-912f-d0f2a94fca4f@amd.com>
Date: Tue, 1 Dec 2026 14:16:05 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/9] drm/amdgpu: add amdgpu_vm_pt_leaves() v2
To: christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, natalie.vock@gmx.de,
 Alexander.Deucher@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 timur.kristof@gmail.com, cascardo@igalia.com, tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
 <20260928151041.1857-4-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-4-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TY4P286CA0047.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e::16) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN6PR12MB8471:EE_
X-MS-Office365-Filtering-Correlation-Id: ea6e9e52-2a45-439d-a7c7-08df4f7298b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261022105027099003|261022075727099003|261102123227099003|56012099006|11063799006|10067099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261021121427099003|18002099003|261009223027099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: A0kP/0lAc6rytYJoyae1W++ssdXFtyLExiWG4onrQcVTe7VOlzC8M4j0lyWXGeXOI01unG7MGw6t19GrZrTv/X6kj4AoXNxZ0uQDs4FwMy4QgxtxVsf5MSguZkDpvI8znlNoEwTPG4ydMl8N/WTEOcCP6TH1T0gBd2zRQMGNU5dZMpeWWVxwy4InZ9Rk6Z2zfvq1I+RKGmL479ruFimKCHy7AEiCT9Ii5UQQvhliI5zGt8u+fJM/Lslhgibkj59KV4+XNsIJ2EOnpq7yLdRYDzOKoB2E7RoVG6k61hOLhYX8YyppIJJk3gWt2746Qu72I1jBhqqwXGLxA0o2uoN1mTExm+aAMVmas77Q9ZpjiD3nHAihC5ax/FJ2LetcVXlMOAxfaxKjDDUnImfqmazLJCQeXd5Luaqc8uJWuKtihUzKSVe6TNJns7qFUq4M/AxNke24gX9p7bStIorWYo3ogHGZwuf78R2omlF2EcJ5CmXJCkrpgDakt8o/KQ7uTJYPbt+6442XZL+QeGfxLk25cEm2mmbmXACofV9Uf5Mkp/qBpolUnCYtQfTOg09/RD3WKvqFzVvq4uXTENTxKVB+0gOlsMxq+TRwza2qPf79G52XGJtGOajpkoK4ai/HGRSuT2tfIQSXR4rFvsN63oaqhIfAJjYVPYfqI45vbqP5zV4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261022105027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006)(10067099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261021121427099003)(18002099003)(261009223027099003)(22082099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UWRzQ3N6SllUczI3WkNBYXNQM05jajMwQ2ZMSHlFLzljajRTMkhOOHhWeVZi?=
 =?utf-8?B?NWxvV1ZoemtJWDgrUWRpSkJDU0tUcGFPVjlGYWNRcThxV1cvdjNudUxVNlJJ?=
 =?utf-8?B?R0hHMDl3ZFBNNHdyRGdGdWgxVW5yUTBiZVUraXBBL0dDY09vYTBTS1lZeFVh?=
 =?utf-8?B?QWNZa09SVGFtRVJFS2tXSDh3THl3eGR2MXFyc1U0Qmh5cGJnMk5hUEJ0WEwv?=
 =?utf-8?B?Q0NaWHR2SnNORVpEU0c2bVVETFVDODFNQjA5enBpZ3VnRTJ6c0NCM2REWk82?=
 =?utf-8?B?VGhrbmlPOXd5eHRHWmd0c2ZzakRWenQ3cm1UeFJ4UTJjZXozWUdCTDdEZUNa?=
 =?utf-8?B?WGU5VE45aEZRWEsrczY5UGN1OVAxdlA3RWFySFc4eEpERGxPZUlYLzJzYmlJ?=
 =?utf-8?B?UHozMmE4R1hwS3JCMDlJUjRod3BZVS92QWxaWElhUUJib215dFNGbEJsWm9R?=
 =?utf-8?B?Q2NxRVoxeTNYYlB4eTduU3UydFNuR05CRENrS08rRXQ1N1Z3VmcxV3k5Ny9X?=
 =?utf-8?B?UlNONlgvcXlWN1lXU1RPdFZ0Ni9NakNQOE1yaFV1blFDbXA1ZlRieG8xcEVz?=
 =?utf-8?B?Z1EvYkVSUWI0UHRadk10SWp3dE95MDVqdjR5NHZhbExzSkJReWpqSmJRSElE?=
 =?utf-8?B?blVTNGxwZ0tjVjA3YnNJMkdqVDdLSjVqM0hwbDgrcUx6clN4ZU9FV3lBT0lT?=
 =?utf-8?B?K241QkJTYnMvSzA3QXJseXErTkZvdnU5d0xEdENaWXZqMGo2YjlCK3B0dGIw?=
 =?utf-8?B?UStLZStqMjZ2am0vK3AvaUhxakJjZmdwelJKQ0JCM1VxSmxvWUJBZXdKRzk3?=
 =?utf-8?B?L29CWXZ2alhGbkVWTng0YlpiaUJocEZPZmpmZGNzS0lvN1pLM0NTZm5FcFcx?=
 =?utf-8?B?UzV0cVQ5NmVyVUUyWWtHc1JsMGd4RityOFZXSkFjRS9iTkszaWVKakVnUkx1?=
 =?utf-8?B?R1hqUGUvMTJiZUx4WFIvYTVtSlUzSEVQVzdSeVkxRCtjR1JBeGZwZGpDLzN6?=
 =?utf-8?B?Vk5JOE1SZlBlMFFnMFE3ODhIaHVFbEVTYitRSWVVYTZKK2hCcW9aV0RiYXFK?=
 =?utf-8?B?SlpaQ3Y1MmdJdG5SMU1aSkVDNlUxZC83SmxWTE5jNEZYMjFBMkJQeEx3Rnph?=
 =?utf-8?B?dzBHejU1Z0VSbHc2Ykpza3pLUW95NFFGM0wzZ2JTaUJQaHRvOVBTVW9OLytC?=
 =?utf-8?B?dld6VUtwSThWSDJDekloNmE2NnRjaGd4S0ZpWmdCMjFqdHZSUWtNWUYxUGhF?=
 =?utf-8?B?Ri9SOWNRR2tLV1lYME9hYmdwdnJ5TEd5UzFDVmUwWTRRMFZ3ZGc4eFU1RDhF?=
 =?utf-8?B?YnlicXQxV0VvZDdoTUN0NnE0TlhRR3VSVWVXcFM1N0xKOVFidTRrOUhiUkR4?=
 =?utf-8?B?VkpNdkhsc1BTMEFHcEZTdkwrTnJzQVVYWXpWU2ZscWtrTEFKaEFOVHBDQWU2?=
 =?utf-8?B?OUlVNE41eEREZytuc1VxQzVDWUFNZFNLcnptcGYwWkJ4cE1ia1MzRXlHVFFq?=
 =?utf-8?B?czQ4cTBmbTlQZm50NVEyWStDQ2lSVmlsaXFuT2dUZFhqczN3d3B4bUR2MGlI?=
 =?utf-8?B?cWtobkhjREo1V1U2dXlEdnRwV2RhMjh4MDdzSDg5am9UR1RRdzNkNFBQNE9m?=
 =?utf-8?B?L0R2cWZ3UG1DaGRBYkxuYW10V3JNZjBZZ3VlZWJ5NTRSVmlQOTEvampxZ0U4?=
 =?utf-8?B?VjRBcU1rNzIzR0tnc0RBbFppcEZySG9iY3JUSGx0cXZVR29iaG96ckZjNzlu?=
 =?utf-8?B?emk2ejVqRys1V05zeDU4QmZMRy9FWlhvL0F4T0VBTEk5ci80a0oyVjZ4Znps?=
 =?utf-8?B?cHVzTnR3dmVqc21Na2I1TUNON3JyRytaTDU2TVVnT1N1UkpoOEZ2dklNbXg1?=
 =?utf-8?B?MGtRai8xRUhZK3FleDkrQWVGYlpUZ2lxVXV2MTgyZU5VRjdYS3BiZkhmWTQ4?=
 =?utf-8?B?UFhFZXJ1RmNsMXl1by9LcmtrVjQycUd4VW9GSGFWcVBBWmh0Q3NFSktZd0th?=
 =?utf-8?B?c0ZZRXpaOWVadGxWU2FBYXZWbmVaSXpDRGxuTXhXZVpnL0hORkxiczJITWpL?=
 =?utf-8?B?OTN4dFFjSWZMMUdGU094OFFGRDdpWitSZ3pLWnA3YjV2MTRSV2k5Wm5Ca0Zi?=
 =?utf-8?B?djJZMXRIVHVyWEhKT3U0Y2tqNU9TenQzWUUzVkJLVkwwc1JCM2oyNUdOZ0NN?=
 =?utf-8?B?Y1Z0c2ozQkpnYjlYMDFSOE02MUt5YVhXS2ZEbWRVOWFOaXdGRlI2K20xSDdW?=
 =?utf-8?B?VFFXY1FwNk5BVG5MYUxIVkMvUU1pQTF2aC9pYWoxSk1SZ1lhenIzUXpyMW9R?=
 =?utf-8?B?dUluN2JuQlNZNGthZCttRWNKTnZYQ3ZZOW1GYU9jK2xRN1BWYmsxQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea6e9e52-2a45-439d-a7c7-08df4f7298b2
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:16:11.8811 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BHOvkBeKfzStmO4icZK9znMjweNghrSkAwzzidW7/z2T01VdjmYe7k/wJQh+SN902hbR/SKz2agGcpS2aOL+rQ==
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
> Add a new function amdgpu_vm_update_leaves() to avoid memory allocation
> on page faults.
> 
> The idea is to only update the leave PDEs/PTEs to let them point to the
> dummy page.
> 
> v2: fix of by one, rework the function to work correctly on PTB as well.
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        | 54 ++++++++++----
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        |  5 +-
>   .../gpu/drm/amd/amdgpu/amdgpu_vm_internal.h   |  3 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c     | 74 +++++++++++++++++++
>   4 files changed, 119 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index f02a99b753c22..d6358cbfcc9b1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -3078,10 +3078,12 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
>   			    u32 vmid, u32 node_id, uint64_t addr,
>   			    uint64_t ts, bool write_fault)
>   {
> +	struct amdgpu_vm_update_params params;
>   	bool is_compute_context = false;
> -	struct drm_exec exec;
> -	uint64_t value, flags;
> +	uint64_t *dst, flags[AMDGPU_VM_MAX_LEVEL];
>   	struct amdgpu_vm *vm;
> +	struct drm_exec exec;
> +	unsigned int idx;
>   	int r;
>   
>   	drm_exec_init(&exec, 0, 1);
> @@ -3125,24 +3127,24 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
>   	}
>   
>   	addr /= AMDGPU_GPU_PAGE_SIZE;
> -	flags = adev->gmc.init_pte_flags |
> -		AMDGPU_PTE_VALID | AMDGPU_PTE_SNOOPED |
> -		AMDGPU_PTE_SYSTEM;
> -
>   	if (is_compute_context) {
>   		/* Intentionally setting invalid PTE flag
>   		 * combination to force a no-retry-fault
>   		 */
> -		flags = AMDGPU_VM_NORETRY_FLAGS;
> -		value = 0;
> +		for (int i = 0; i < AMDGPU_VM_MAX_LEVEL; ++i)
> +			flags[i] = AMDGPU_VM_NORETRY_FLAGS;
> +		dst = NULL;
>   	} else if (amdgpu_vm_fault_stop == AMDGPU_VM_FAULT_STOP_NEVER) {
>   		/* Redirect the access to the dummy page */
> -		value = adev->dummy_page_addr;
> -		flags |= AMDGPU_PTE_EXECUTABLE | AMDGPU_PTE_READABLE |
> -			 AMDGPU_PTE_WRITEABLE;
> +		for (int i = 0; i < AMDGPU_VM_MAX_LEVEL; ++i)
> +			flags[i] = 0;
> +		dst = adev->vm_manager.dummy_dst;
>   	} else {
>   		/* Let the hw retry silently on the PTE */
> -		value = 0;
> +		for (int i = 0; i < AMDGPU_VM_MAX_LEVEL; ++i)
> +			flags[i] = AMDGPU_PTE_VALID | AMDGPU_PTE_SNOOPED |
> +				AMDGPU_PTE_SYSTEM;
> +		dst = NULL;
>   	}
>   
>   	r = dma_resv_reserve_fences(vm->root.bo->tbo.base.resv, 1);
> @@ -3151,12 +3153,32 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
>   		goto error_unlock;
>   	}
>   
> -	r = amdgpu_vm_update_range(adev, vm, true, false, false, false,
> -				   NULL, addr, addr, flags, value, 0, NULL, NULL, NULL);
> -	if (r)
> +	if (!drm_dev_enter(adev_to_drm(adev), &idx)) {
> +		r = -ENODEV;
>   		goto error_unlock;
> +	}
> +
> +	memset(&params, 0, sizeof(params));
> +	params.adev = adev;
> +	params.vm = vm;
> +	params.immediate = true;
> +
> +	r = amdgpu_vm_begin_critical(&params);
> +	if (r)
> +		goto error_end_critical;
> +
> +	r = vm->update_funcs->prepare(&params, NULL,
> +				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES);
> +	if (r)
> +		goto error_end_critical;
>   
> -	r = amdgpu_vm_update_pdes(adev, vm, true);
> +	amdgpu_vm_pt_leaves(&params, addr, addr + 1, dst, flags);
> +
> +	r = vm->update_funcs->commit(&params, &vm->last_update);
> +
> +error_end_critical:
> +	amdgpu_vm_end_critical(&params);
> +	drm_dev_exit(idx);
>   
>   error_unlock:
>   	drm_exec_fini(&exec);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> index c59647554b416..ec5cd38fe4e34 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> @@ -195,7 +195,10 @@ enum amdgpu_vm_level {
>   	AMDGPU_VM_PDB2,
>   	AMDGPU_VM_PDB1,
>   	AMDGPU_VM_PDB0,
> -	AMDGPU_VM_PTB
> +	AMDGPU_VM_PTB,
> +
> +	/* Not HW level, but for array sizing */
> +	AMDGPU_VM_MAX_LEVEL
>   };
>   
>   /* base structure for tracking BO usage in a VM */
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index 3c48a3401e2a4..dafdb3a001b8e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -126,6 +126,9 @@ int amdgpu_vm_pde_update(struct amdgpu_vm_update_params *params,
>   int amdgpu_vm_ptes_update(struct amdgpu_vm_update_params *params,
>   			  uint64_t start, uint64_t end,
>   			  uint64_t dst, uint64_t flags);
> +void amdgpu_vm_pt_leaves(struct amdgpu_vm_update_params *params,
> +			 uint64_t start, uint64_t end,
> +			 int64_t *dst, uint64_t *flags);
>   void amdgpu_vm_pt_free_work(struct work_struct *work);
>   void amdgpu_vm_pt_free_list(struct amdgpu_device *adev,
>   			    struct amdgpu_vm_update_params *params);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 285f17c7705b4..27003b03b5fdb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -963,6 +963,80 @@ int amdgpu_vm_ptes_update(struct amdgpu_vm_update_params *params,
>   	return 0;
>   }
>   
> +/**
> + * amdgpu_vm_pt_leaves - update leaf PDEs/PTEs
> + *
> + * @params: see amdgpu_vm_update_params definition
> + * @start: start of GPU address range
> + * @end: end of GPU address range
> + * @dst: optional array with one dst addr per layer
> + * @flags: array of mapping flags per layer
> + *
> + * Update the leaf PDEs/PTEs in the range @start - @end without allocating or
> + * freeing page tables.
> + *
> + * Returns:
> + * 0 for success, negative error code for failure.
> + */
> +void amdgpu_vm_pt_leaves(struct amdgpu_vm_update_params *params,
> +			 uint64_t start, uint64_t end,
> +			 int64_t *dst, uint64_t *flags)
> +{
> +	struct amdgpu_device *adev = params->adev;
> +	struct amdgpu_vm_pt_cursor cursor;
> +
> +	amdgpu_vm_pt_start(adev, params->vm, start, &cursor);
> +	while (cursor.pfn < end) {
> +		unsigned int level, shift, mask, nptes;
> +		uint64_t pe_start, entry_start, entry_end, d, f;
> +		struct amdgpu_bo *pt;
> +
> +		/* Walk to the leave entries */
> +		if (amdgpu_vm_pt_descendant(adev, &cursor))
> +			continue;
> +
> +		if (cursor.entry->bo) {
> +			level = cursor.level;
> +			pt = cursor.entry->bo;
> +		} else {
> +			level = cursor.level - 1;
> +			pt = cursor.parent->bo;
> +		}
> +
> +		shift = amdgpu_vm_pt_level_shift(adev, level);
> +		mask = amdgpu_vm_pt_entries_mask(adev, level);
> +
> +		/* Looks good so far, calculate parameters for the update */
> +		pe_start = ((cursor.pfn >> shift) & mask) * 8;
> +
> +		entry_start = cursor.pfn;
> +		if (cursor.entry->bo) {
> +			entry_end = ((uint64_t)mask + 1) << shift;
> +			entry_end += cursor.pfn & ~(entry_end - 1);
> +			entry_end = min(entry_end, end);
> +
> +			nptes = (entry_end - cursor.pfn) >> shift;
> +			amdgpu_vm_pt_next(adev, &cursor);
> +		} else {
> +			nptes = 0;
> +			entry_end = cursor.pfn;
> +			do {
> +				nptes += 1;
> +				entry_end += 1 << shift;
> +				amdgpu_vm_pt_next(adev, &cursor);
> +			} while (cursor.parent && cursor.parent->bo == pt &&
> +				 cursor.pfn < end && !cursor.entry->bo);
> +		}
> +
> +		d = dst ? dst[level] : 0;
> +		f = flags[level];
> +		trace_amdgpu_vm_update_ptes(params, entry_start, entry_end,
> +					    min(nptes, 32u), d, 0, f);
> +		params->vm->update_funcs->update(params, to_amdgpu_bo_vm(pt),
> +						 pe_start, d, nptes, 0, f);
> +	}
> +}
> +
>   /**
>    * amdgpu_vm_pt_map_tables - have bo of root PD cpu accessible
>    * @adev: amdgpu device structure

Tested-by: Honglei Huang <honghuan@amd.com>

