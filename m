Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A744E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 22:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NebD3tlQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E23C10EDEC;
	Tue, 15 Dec 2026 22:15:28 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012016.outbound.protection.outlook.com [52.101.48.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E967110EDED
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 22:15:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PykxJevFCCMQWDZWVL3+eCw9ZcZeM1QxFWAaDxYHD8g1K3RPcM+gG6ZEmCMLdpTs1x/tZFW79S2SxkBHmJx5NbxwU67BVDVCvhS7xg+sX9RGOKqpfz4eOjBKSHbQ8iyCqolzD5k/zXKEdGtPvSinMLhsiCg7knBhkzFM2otoLnih9R8VeFRQ/4q1KeIPYEp1jOe7iivamyx52SbEV3wfLUPCeu82cjeZONqd0I6eE3BifCF4Ct9i5zlF8FgZT4Wc2wOj8QWZuYprInB5jO6y2ZUvMezv3jyAYyMafk6k59W11c4mc9c5hDrcOdipN4rGZS9RYitVIiLZgquHFzkIHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yWHBCY+J3BRvr8WoTIxObVCq+DMJOmpP53HLiBwQrTk=;
 b=oTTO3LSIxs2E4BnL+MowOy9EnXUcGQmq9SDpx4Fc4c69CafJxQm4B8sPzzvhY5pidtpctyMFYSrprVXYj/rn8wg5Dgs6TQ2s2xsso1sv2aH52ufgj3+844htNWOymY+Q0XBbjOh/83E9r8LFSGuY8Lruoq6/EcxS3o/fPCamJWeYiqW8UW0gGDCuhDrScEsPP18eUpTq4D7jpNIEub8b6Q3sIND6yF05g8GJ5Z+PpquRhxWj7XwDCiFP17O853RDQoTJe1qdhagSsK2mv+dTVdipkNN7QrMBDrC4c1n6gZi0nSte6E6csTEzOVLIhgGnY/C/DzrA809zFaNwlboxEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yWHBCY+J3BRvr8WoTIxObVCq+DMJOmpP53HLiBwQrTk=;
 b=NebD3tlQ6hl1EkBx9hVJJnefKr0F1jD67OJFXxUYsrrHOv0Hl7SmtwqPH2Z5ot/Qm7IlW3fCFjO0ZP8XLa+8so62/VwVBk1k4iU0Domt/bs+4x7AS0F4hlct88F1FrhKs+rovcksqISRxPHfGPOsWCmDlN66GY2XRLHo8V/YwAw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MN6PR12MB8567.namprd12.prod.outlook.com (2603:10b6:208:478::12)
 by SN7PR12MB6958.namprd12.prod.outlook.com (2603:10b6:806:262::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 22:15:17 +0000
Received: from MN6PR12MB8567.namprd12.prod.outlook.com
 ([fe80::5875:b3ab:e23d:e146]) by MN6PR12MB8567.namprd12.prod.outlook.com
 ([fe80::5875:b3ab:e23d:e146%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 22:15:17 +0000
Message-ID: <6c24697c-ed11-4418-a9c1-4f8941b804d9@amd.com>
Date: Tue, 15 Dec 2026 17:15:15 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/4] drm/amdkfd: ask for a contiguous CWSR buffer in
 VRAM
To: Philip Yang <yangp@amd.com>, James Zhu <James.Zhu@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, philip.yang@amd.com,
 Harish.Kasiviswanathan@amd.com, vladimir.indic@amd.com, Heng.Zhou@amd.com,
 Felix.Kuehling@amd.com
References: <20261214185027.390012-1-James.Zhu@amd.com>
 <20261214185027.390012-4-James.Zhu@amd.com>
 <0300442e-70ca-49fe-af33-6e1dcaf63d20@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <0300442e-70ca-49fe-af33-6e1dcaf63d20@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQ1P288CA0018.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::20) To MN6PR12MB8567.namprd12.prod.outlook.com
 (2603:10b6:208:478::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN6PR12MB8567:EE_|SN7PR12MB6958:EE_
X-MS-Office365-Filtering-Correlation-Id: 4281540a-47dc-4d29-299c-08df5af8e616
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|56012099006|4143699003|11063799006|22082099003|18002099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: dQv4e6wRtt0IeS+/lixzKiEdZHIk6zfStm563htBrqVX4dqFvu2ZMvxmjPX2+Eah1aPIYnYa+hwKZtE3K2U2X9h2+08WRNu46xsnreP/kHkF1P3zbKCeSduhtvBXd1F1ab/uwPwWs6ILS9fjz6fvgwIoSX55rYgH1my8Z2bl4ANVoP1T5qgFWYjv4s96I0i8jDctrGQdOP7UVygHzd0hrcHmpz58fK60aNgdcC/b/sRjlYuoQkyJEwB46wSnfh1w6BvjMyOwZs3PcBK5xaQCjWoxAnJd7VVrhXc44ZkGV8Dn84rE8OlZKkmsMs8kaeczVkYt6sfdkx4bS2z8BVmWr/5g1P27Q4vLIAW1yiPM/QxBm+AYDNSryqQro2Tqq1e9Ph/pggxvZHNShL3ejAsmX/4Rlezrjtgj9wBeL3lqgJRzvYAnCzxXcF8EjMCB7ennnHt6MAB6WbYBZVWvYW2iAJRH79jZ+t65U4fOr+SD9eApdmViT9iUrqi0kIdoUOt9yxXcy1LHweh8iPcirehiy4EkRtH9zE9CjcZan87uQn4c7d5QCvhEtWJCPiXYqN5GAm36BcGID9zV3uiFjVtq22TAU+UORsPJbj9r58Cs8Za54lBJTt/yULZiBWfX5CKTRBd6jrG66iFU4v9Mh8R5fwUu4dOh/DjN7luJ5uNRYUo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR12MB8567.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SzRXZkt3ZHg1RWFMV0IzeVRTUzE0cFdpOWZWRlF0cUtBc2oyRVdXRlJ2eVVs?=
 =?utf-8?B?a0o0elJBRmMra2pKaGJIdmdQcS8xSlF1YllXUVEyU29aTFlKbUc2ZW8xUSta?=
 =?utf-8?B?QlpoTWxvODBLaThnaW0yTUNIcjN4a1ZlWThMeFNGVVNKT0JsaGhOTFlNNXZ4?=
 =?utf-8?B?Mk5DQ05uN1FjV0FhQmgxMEZjRllqOFhFdklPRlVkRkZRQitpbDhhUU95MlRU?=
 =?utf-8?B?bnBXdlJnU21EVk42akdwbGVtSDQ1OUNETVdraTVnaWtQd0NyZWNqZ0JFSWZW?=
 =?utf-8?B?RG10ZVYrc0hWQXlTOS9NdTJmWmc4NnNSOEZKaGlzWThtZFJKTytZNjdlNjM2?=
 =?utf-8?B?cDhPMkpOcisxM1J0dmVsWlFoWW9wam9NMm5ndmNPWDlLdmMyZ1hYTmVMa1ZZ?=
 =?utf-8?B?WWlpdmpnTGQvYVJBSEFYbHBETFlRWlV6NEdRQkhmQ2p2dm40cWNhUW1TdVZF?=
 =?utf-8?B?aEJLU2tVZjY0OU5Bb0FvSGhuSE1rYlJmdVJ2YnBadlllOVBFUVlnRFRlVmNj?=
 =?utf-8?B?U0U1b2ZqajRGRU10c2h6TSt1OFlUaVpjZTNZRThVZ1pvMFhiSHVRM1RCQ1hO?=
 =?utf-8?B?eHR0azBWclRPNTdWQklRT0VSK3VxbGdNL0YyZFh1clI1bWFQVFRzeFdHNk9I?=
 =?utf-8?B?NnZ3ZjR4NmNlZG11UFJJWGpLcExBdU5hYUpZTEcvK3pZMHdUYUV4SkZXN29v?=
 =?utf-8?B?R0ZONFU3RjBWYWlZeXhaZHdZUi91Y3d6MEF2OS9YajM3K2pGaGx5RnFtMExh?=
 =?utf-8?B?L1dYclB5Snh2b3BZRUlDd1FQYzNVaE44blRzcU8yTmFGRmFRUHU4WWFSZEpC?=
 =?utf-8?B?TkZoYUNwamVZNys2SHR5dUFnMDk0WVkvVlBYOWZFVkxkTmtiQkZNcTd4Y2tx?=
 =?utf-8?B?bDc3ZWtOcjVlUDRpUUtXMEhZbVJpZm45M1g2Y3JveEtHcWx0VmRpMUU4NkpL?=
 =?utf-8?B?bXRDMUIxWGpEeDVYRUEvOUlXWG5CVHV3cERRQTRnVVJGTnpoSDlySUI5Vzgw?=
 =?utf-8?B?UnJRSDJYZmFnV0VxeEdkYlFvU0RQWDZ6VFZ0WFZJb2tRaTQ3cUlFUUhtRW5B?=
 =?utf-8?B?YW80bEd1VlpsWndEbXlZcmlnWDdRVnJlMUVhR1NySElKWjlHTkJqN1BlTkEy?=
 =?utf-8?B?MC9kVnI3K0Y4MmI5WTVtZjVTNkkreUZiMUVHWm5Va2ZHaS93SkQrSnhlYVpU?=
 =?utf-8?B?T05uOW5ERk9Hd3VHcHNXRUQ3d2J3b3VkbXkzaVk1KzFlR24vVCt1a3phK3JR?=
 =?utf-8?B?aFhkdmYvb0Nab2VpemVjRGEwRlVXWWlSVWRITGl4di85a3BEVEg0WGZ6U21s?=
 =?utf-8?B?ZmFOVXUzSlNqeWdZZ2FGaWhPTENjYlRwdWVtWURQUlRpTzM5MHZ5OFYrYjBR?=
 =?utf-8?B?MkNnL0VvU0twU3o4RmRmSy9VNGxiUktCNHVFMVVEdXFWOElEcVlZTnQ0UkRF?=
 =?utf-8?B?SVF3V1dEbk9lUW9ERlRkTTZ1bm9tTmdSOEwxUnU4RENTS2RsT0hITXVNSHZ5?=
 =?utf-8?B?cXlsVVZreHFJT2dkYzNNNHI3VXRLZjFUMVZqTzNKUTBlaVdzQ0M2aVRSWEVz?=
 =?utf-8?B?TFRkSlBmZm45VThoNnpLekxBV3BnSXFack1aVjFYTHJqUysySFcweGlKc1Zh?=
 =?utf-8?B?QnJsWDhFY3pJYXpMR3pXRHBqdHFaT2pGRzFIS3IyUGlPVEtQNURSRUlFSVlO?=
 =?utf-8?B?QnpMcExGN014ZndnYXVKWmRmdjExS0t1T2Z2aERLQmFld1NCL3dxMHZENjlr?=
 =?utf-8?B?T05CcFFxejZCanVPV2RJY2Vob2ltRTNlQ3hyb1FDUHlZLzNaZXF4YVFYM05j?=
 =?utf-8?B?bjNOdzJTRlV3UnpCbmhCR0ZYZ291dFB2S3M5R1pjV1lMdVRrMjU4dVRxek00?=
 =?utf-8?B?VlA2dzJqYUg3blVxT2pvVzFnM1pxS01vcE9ZRzZJOGVlR1orc0VlQzZ0TW1Y?=
 =?utf-8?B?UUp1aW9mVHBYd0djN0p0Z09lVGZMU015VTJtS1d6Rk4rUGM3d1ZYRzlla1No?=
 =?utf-8?B?a1BXV1NMQlRUL0ZmaUdjSlY5V0pVUVJ2amYvKzE0QXJPNnlrVEQwK0IrajFQ?=
 =?utf-8?B?UXU2c3V1c1dFa2NyODNxOUcvandGT2JTQ2NnUkROTXl2T2lNb0w3R2VZdzhq?=
 =?utf-8?B?YnBUQ1JJTzFNVHMxbGtHTzlJSEFNMEFFWkUzRk1BVUx1Yzg1OXo1UWh0TG5T?=
 =?utf-8?B?RU1MenBXajFwcjdsYmpKUnFhTC9RaVlacjRGVitKVmZGTHFKVWlDQWpmZEIw?=
 =?utf-8?B?T1MyQkZ2Yms4OFVJeHUrVkhsLytpZ0lnVVk0UC8yYlhOczNGTEVjY25ld1h0?=
 =?utf-8?Q?moi9XN8WK/G5n/Vi/0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4281540a-47dc-4d29-299c-08df5af8e616
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8567.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:15:17.0478 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OIRwdeAeeJQ3R7Cvmw+d1P4lwBPd6XSBc+5Alts5WalZdKn5ruS1HyfUQ2xz1xCz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6958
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026-12-15 15:43, Philip Yang wrote:
>
>
> On 2026-12-14 13:50, James Zhu wrote:
>> The kernel maps the CWSR TBA/TMA buffer in VRAM linearly from its first
>> block through the BAR. When VRAM is too fragmented for one 8 KB block the
>> VRAM manager splits the buffer into two separate pages, and the mapping
>> then covers an unrelated page: the trap handler can be written over
>> other VRAM, and one page of the buffer is never initialized.
>>
>> Ask for a contiguous buffer. For a device BO the VRAM manager still
>> falls back to separate pages when no contiguous range is free, but
>> amdgpu_bo_pin(), which runs before the kernel mapping is made, then
>> moves the buffer to a contiguous range and evicts other buffers if
>> needed. The process has to be evicted and restored to fix up the GPU
>> mapping, as for a buffer that is moved into CPU visible VRAM.
>>
>> If VRAM cannot give a contiguous range even then, the pin fails and the
>> buffer is placed in system memory instead of failing the process setup.
>>
>> v4: new patch (sashiko-bot)
>> v5: ask for a contiguous buffer, instead of checking the result after
>>      the pin and always using system memory
>>
>> Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
>> Signed-off-by: James Zhu<James.Zhu@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 18 ++++++++++++++++++
>>   1 file changed, 18 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> index c7296a0b284a..13aa33d5a0a5 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> @@ -1693,11 +1693,29 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>>   		 * mapping was set up.
>>   		 */
>>   		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
>> +
>> +		/*
>> +		 * The kernel maps a VRAM buffer linearly from its first block,
>> +		 * so it must be one contiguous block. The pin for the kernel
>> +		 * mapping makes it contiguous if VRAM was too fragmented.
>> +		 */
>> +		flags |= KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
>>   	}
>>   
>>   	/* Allocate CWSR TBA/TMA buffers */
>>   	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>>   				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
>> +	if (ret && ret != -ERESTARTSYS &&
>> +	    (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)) {
>> +		/* VRAM cannot give a contiguous buffer, use system memory */
>> +		flags &= ~(KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
>> +			   KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
>> +			   KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS);
>> +		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
>> +		ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>> +					      KFD_CWSR_TBA_TMA_SIZE, flags,
>> +					      &mem, &kaddr);
>> +	}
> I suggest removing the GTT fallback from this patch. The primary 
> purpose is to ensure contiguous VRAM allocation for CWSR, not to 
> change the existing allocation failure handling.
>
> CWSR requires only 8 KB of contiguous VRAM. If VRAM is full or 
> fragmented, TTM can evict other BOs to satisfy the allocation. If 
> eviction fails, we may have more serious memory pressure issues that 
> could also affect subsequent operations, such as updating GPU page tables.
>
> Perhaps we could squash this patch into the previous one, since both 
> modify the CWSR allocation flags.
[JZ] sure.
>
> Regards,
> Philip
>
>>   	if (ret)
>>   		return ret;
>>   
>
