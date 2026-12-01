Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A188D606A322
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U/f9vxrl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4414E10F987;
	Tue,  1 Dec 2026 14:27:37 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012042.outbound.protection.outlook.com
 [40.107.200.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4452F10F985
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 14:27:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ce6SCG/8l7TUVSrz6SknTfbekXOhTk/xaGOmwE1ve9kYmVAnXEXCoh7gcI1gXoYTQXrFEWqfL/1uiu1F6nxBD3m1ZHUpLdhWIJhap/xbhtlrLb6xYl67WbxpibZD5RyUflbbExZYigEvfvkM4fg9AgeyENNFalelUmjUazneiMiouIlcfJGyaDePv1c24/Ioi1dWZ6ODu/I91xZq5vEakaXjNG5J3n6bPyIyaqE3w/w70iBopq820D9jgTuEQD51C3ODpZAseyu5vvXUK8Qhr6v0Plc4LASwuCSIEpPOLRQk6F2YwuddLLjKuUpqQ28P7NH7JpGf6OZ03HdhmlbhvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7NS3RskTdSDhtZLcwzMZPoJ1E2JdwECdnFR/uEwV5x4=;
 b=zK8L/+z4b2VUwaT/oefT/g/bkK2qwJuBGuK1FdiZG5YK769Jf5ThsTfZblxjZ8xVk+DG1H/0DS32DRYOMtRW3O8B3gqUMRHYuUeBGf4c0m6HtE2Ka7SJGinCyALEx6w/ZQkF6G3yHOiR9bHHRw+wE1Sa7eZen7czUUgA2AiY5lKOt3iTrOR/QuRBHHQA5icGVNCiHa//Vl9KiCduzvVJRi7ibTOj5NdhQdpc5vtwYyV1l6aAceChXoaQMlXW+UHQsbAwX54/ZMi+Mg75sHoA7E064Q4vRFQbOrIqB73VOG9P2RShR1JXtRAvlC1E5/msWbpM1XjjEXk4qq+dudGOEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7NS3RskTdSDhtZLcwzMZPoJ1E2JdwECdnFR/uEwV5x4=;
 b=U/f9vxrluiApCyjsVuM+xr4Qh6tfPOxtONco1fpJHplrBIYLfJ5UY9JwojuED0aWcmqiJMXOMh+hseYtX1H2CV1gsjhnjnMMK54Eho97bdrFiMH5EqHOWTNXlPzB/MIgbdo33qdsM2a0iLGrADqY7h9h+zfxitnVd44LAcmIkqU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::99a) by SJ2PR12MB9008.namprd12.prod.outlook.com
 (2603:10b6:a03:543::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:27:26 +0000
Received: from SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 ([fe80::a63:c537:f76a:675b]) by SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 ([fe80::a63:c537:f76a:675b%4]) with mapi id 15.21.0615.007; Tue, 1 Dec 2026
 14:27:26 +0000
Message-ID: <5d9fb4e8-9812-45d0-9ef0-253709f0bd26@amd.com>
Date: Tue, 1 Dec 2026 09:27:24 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] drm/amdgpu: defer amdgpu_vm_pt_clear() to
 validation
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com
References: <20261130204127.95599-1-shahyan.soltani@amd.com>
 <20261130204127.95599-3-shahyan.soltani@amd.com>
 <54c2264e-a29e-441b-9d8f-56960ac9f0b4@amd.com>
Content-Language: en-US
From: Shahyan Soltani <shahyan.soltani@amd.com>
In-Reply-To: <54c2264e-a29e-441b-9d8f-56960ac9f0b4@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0153.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ac::12) To SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::99a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PPF7B9E98CB6:EE_|SJ2PR12MB9008:EE_
X-MS-Office365-Filtering-Correlation-Id: e1170899-f7d0-4e0a-315a-08df4fb738ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|10067099003|261028144727099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: SDXu9k1/n+v9WE/CgOZSrWBrhK4Yka+LFi+16OmdZSPRYHaS60+vMeTAR7apfGEUmLwBqwHNFGTlrP60LLJtYLQoUJFdsdu98ne90IckqjwSByMj9dtwimUshhn2LFHr/Pge3KM/dHk8AZi/a7ZY8t+nfNzgahUzZ+vlNDC+C9EsfEtLE/LMJWVek3GQ1HTlIXrYzMWpQT34eKHQfM9v3nij8axy8VARnS2Wyq3bKS15oEGy2N1CMkXJ52PL3JMvdNWgG5ResMyBwP2AQTHb+TPt2K16/MFFGWMPaSSuji0ARWc8ujAU64wcIMcN+nE9UjVBtI2jKpYLuVrw3Z8xkScCLmgq5Q1QRmbExt+SWRCjWdaiimyEiB9O4GqgZST3+FokVf2wfqqzNZnAsyjAKajaSRW2P+rwqYh72hWOdkPCEyks/Ut5kJMOEvB9d9pZrs0Au8zFGDRS7OsTjsB6mJQIYU6SPoJHs7FcNsK8wMzPSSVLN9zNlkogS3QI+Q66uvG7efYJKDyEJ9WuUQ8rRYvvuaaVDa4nD/wX50b0lp402XJklHuk/10YK8Pw4ydlbsboU3zACAFdvrgyVymNFFxDnN+DkArBdKY2rzgpMpIdNENbq1gFCtgrh3/3O8o7rE9gkXJVN2wWK0tChRfqeX8gEpQpTdA5ctLAmEYFi2Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ5PPF7B9E98CB6.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWFyWG1nc1JMRysxUVlaSE8yYWxPUU5URk1jU0locnhZWjJjZitJSzJYYjEz?=
 =?utf-8?B?L2ErN042VTZFU0tkdjhvRjU0RVZsbVBYOWlUVDBaSXRVY1hjQmxrRXZWZVVD?=
 =?utf-8?B?TnFOY0lYaUFRUzloeFdHdjY1eHFOSU45dk02S0VoQmhmeTh0S3E2RWVJbU1L?=
 =?utf-8?B?OWZCUmF5SVljVFZFR2o5Q2ZyVGhnaHUxTC9VWTVydXE5UkhNUnl4MmFHZVRk?=
 =?utf-8?B?UCtBTnN1Qm1lWldFRk1pQ2FWeWxURmE0bmx2cGpjMTI2eU1iek5qSmdid2lt?=
 =?utf-8?B?THdiWXp2b1grY1dCTFM0NDJPRnFJMzR4WjJwT0xYR3E2MCsxeFdzaFU2UCs4?=
 =?utf-8?B?dEtRc1loaGJDNFNrcENHRkhuMnEzQUMxM2JubFFreTZvOWo0bksvODV0MmtI?=
 =?utf-8?B?QW5GUHJieElOd1NpdkVLbGxWLzJ1MFp6MFlualdBK1ZWaFg3Wmx6Znloa3lG?=
 =?utf-8?B?TlZKTXdDM0hVQmtUUjRMWkFqV0J3Y1I3ME9oSkRRR1JxdGtmVVFmS2FtU1Br?=
 =?utf-8?B?WitQM2RBK3dyRCtkcDUwNnNPMkdNVS9HQ2hFSVkxaHNBaUtRTVpRT0lrT3R6?=
 =?utf-8?B?TGF5TWVYSkIwbGVlSkprMmNlRUdWL3FLajd4eWl2OGYxMjM1aXZZa2RtbUdt?=
 =?utf-8?B?MDJ2U3hwZlFiRGZEdHJXY1ZBUjJUcEJyYWlEaWtFUXhDSjh0NlBybGM3SE1F?=
 =?utf-8?B?ekkvVU9xV1haMkY4TFBwd2VNL0Frc0E5WnpLRXpxaUx3cjFoaXJ2VThxZVBk?=
 =?utf-8?B?dVViRTBlTUMvRm9mNmcxQkY4bkRuOFhNN3YxZUNuaE05WkY3dVhBZnNKTjlB?=
 =?utf-8?B?ZXp1a1pQbUFaOXpzL0oyQWpzUkhxKzZyZ3NobHpqNG5JNlA0cXBPNG5sWisz?=
 =?utf-8?B?UjlTWVlDSCtETTBYRkJENTBLNU5YeldJRkZiWUVnNWdBczJxdkxFRnVDRi9I?=
 =?utf-8?B?NkROUnM1Yk1aS1p6dnB4Nlc2ZDJ4RFdBckVycWpJUkNJb2ovVkF4TFo5aWd0?=
 =?utf-8?B?dllDbUtNY0RhQ08rbFZwbXBLdkQ1bkR5RWdZUFUvSEhsbnkxWWlxT20wNVdN?=
 =?utf-8?B?eStqSnF1ZzZEV3ByeFpoVFdZdkRRUWN2c0hQZm52dzNWUUllRzRvNzl2eGlk?=
 =?utf-8?B?UUxXWDBxTm1ldERaWXU4QUpCQVhOM3laQWhucnpXNWdrWUx0U1g3dU5MbzdQ?=
 =?utf-8?B?cTNmc05ubVYzblZ2RFVFcDhiWmdwSVhTNzVJWEMzZDBuUG0xZEwrUkNrMmJj?=
 =?utf-8?B?UkgvSGxJOHd6a3dxV1hSZG9ENUJuSWNZTklnbUViMElIbm9uWlZKRS9sTkNi?=
 =?utf-8?B?emxBWnNoOFpNN1VTZmhkdEFMZjQ2VlBuV1lsRG9kbXhaODVnVVpjSWpyVEh2?=
 =?utf-8?B?azFmT3kxZFdvaE1TaGdoOGF2U0l3bk5Udk01YXUrWHNXdFFNRkdiU2JxZ25F?=
 =?utf-8?B?RDNIVE1ZS3RTVHQwVTlWN3BaVWszY3I0OGF0eWRnUWc0clhWTTQ5Wm04N0Nj?=
 =?utf-8?B?ZkJ6a0pybHVwN1RuODNvS2owMENSem54bzA3SlVOZjdVUjNLTW9iSDBrOGtI?=
 =?utf-8?B?Ymwwc3JZUDRrbWNoS0NQODg1WUYrUFIvZUlWZVdRU2hPWDNKYlNCVFdPblgz?=
 =?utf-8?B?MGFRTHZPTmYrYVZXVDRDMDVHKy9nRGwvdHltK1J3UkNKY1M2dHkrODllNjhp?=
 =?utf-8?B?Q3NHNWljS2lBREg1OXlWTUl2RnNjc0s2dkN2U1VZVnM2dmNGeFJUcEl1Y28x?=
 =?utf-8?B?Z1EzTlpRRjBLSDJyY1pQZEJPNFZnelMyU0NvaXk2RnlJcXgvU0cwZ0xtZkY0?=
 =?utf-8?B?SVUzWExyQUsxUnN0MmJEcEhKNm5mL2JDOVRlRFN6aExsa0RVdE5wd2xzV0hR?=
 =?utf-8?B?dVBzOWw2SVdqQjEzYzN1TXVqZm51SWY0WXFDMDdXMzlGaTY3WkgxOS9Cc1lV?=
 =?utf-8?B?aUdIcmhnaDJpRmZKMUJIck5CRnBFS0FXKzhveUJhL2NXemJjRUVVRjVJOURS?=
 =?utf-8?B?aTJ1S0EwVlNiRWZrQkw4enhLdXZ4Vm5rLzVCVkxYQ291d2lzU1l2V3NOYnNs?=
 =?utf-8?B?RFlNWEZ4bTZpVjNWOHg3S3NjdUlZbWI3SVlrK2lBeVJvSlpjL0Vvc21Rc3NK?=
 =?utf-8?B?a0V5em9qRmQ3NW1CUENEbEVrQUlaeU1ad04yQ2lkdVRURjN4ckthakNQSUlN?=
 =?utf-8?B?Qmg0ckNNQTlEc0Ntb1RDTmw4SStwekI0RGlnNEFwY0lKaWMwa1o1S05xZTF5?=
 =?utf-8?B?WDFTMnFvSXVyYjFuVmdqellNRkFQN3pxUVZVVXFwY0pJaEVnYVdSTmc0bWg2?=
 =?utf-8?B?M1dRZ3ROT0FOdFgzYi9DS2g4MVJOMDJJbFB3NS9rVmpuaVUyWWd1UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1170899-f7d0-4e0a-315a-08df4fb738ba
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF7B9E98CB6.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:27:26.1951 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RUwgdF64wAt4GqvkOibZfBcbipR10MhIrsP7W7v9k0eJy8gbqtITK5FxcRVHEknnFdMK3V81i5uVLuUxOlUarw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9008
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

On 12/1/26 5:19 AM, Christian König wrote:
> On 11/30/26 21:41, Shahyan Soltani wrote:
>> Currently amdgpu_vm_pt_clear() is called at open time in
>> amdgpu_vm_init(). It submits an SDMA job, which needs the GPU to be
>> awake and adds complications when it comes to preventing the GPU from
>> resuming when direct hardware access isn't required. Instead,
>> amdgpu_vm_pt_clear() can be moved out of amdgpu_vm_init() to run later
>> on when it's required, such as when amdgpu_vm_validate() is called.
>>
>> Introduce delayed virtual memory hardware initialization by changing the
>> vm->generation assignment on amdgpu_vm_init() to ~0ULL. By setting
>> vm->generation to this value, it will force a mismatch to occur on init,
>> processing the amdgpu_vm_validate() logic, and clearing the root PT much
>> later on in the stack.
>>
>> Set the initial domain of vm->root.bo to 0, this will allow all contents
>> of the root PT to exist in system memory without requiring the GPU to be
>> active. The vm->root.bo is then put on the evicted list, which will then
>> migrate the PT to its preferred/allowed domain at the best possible
>> time (usually through amdgpu_vm_validate() on the CS path).
>>
>> Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c    |  5 +----
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c | 13 +++++++++++--
>>   2 files changed, 12 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
>> index 2f47a9c29c5f..437018c95683 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
>> @@ -2678,6 +2678,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>>   
>>   	vm->is_compute_context = false;
>>   	vm->need_tlb_fence = amdgpu_userq_enabled(&adev->ddev);
>> +	vm->generation = ~0ULL;
>>   
>>   	vm->use_cpu_for_update = !!(adev->vm_manager.vm_update_mode &
>>   				    AMDGPU_VM_USE_CPU_FOR_GFX);
>> @@ -2720,10 +2721,6 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>>   	if (r)
>>   		goto error_free_root;
>>   
>> -	r = amdgpu_vm_pt_clear(adev, vm, root, false);
>> -	if (r)
>> -		goto error_free_root;
>> -
>>   	r = amdgpu_vm_create_task_info(vm);
>>   	if (r)
>>   		dev_dbg(adev->dev, "Failed to create task info for VM\n");
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
>> index 8f1e0bc7d65a..7c835545419d 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
>> @@ -453,6 +453,7 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>>   {
>>   	struct amdgpu_bo_param bp;
>>   	unsigned int num_entries;
>> +	u32 set_domain;
>>   	int r;
>>   
>>   	memset(&bp, 0, sizeof(bp));
>> @@ -461,9 +462,11 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>>   	bp.byte_align = AMDGPU_GPU_PAGE_SIZE;
>>   
>>   	if (!adev->gmc.is_app_apu)
>> -		bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
>> +		set_domain = AMDGPU_GEM_DOMAIN_VRAM;
>>   	else
>> -		bp.domain = AMDGPU_GEM_DOMAIN_GTT;
>> +		set_domain = AMDGPU_GEM_DOMAIN_GTT;
>> +
>> +	bp.domain = (!vm->root.bo) ? 0 : set_domain;
>>   
>>   	bp.domain = amdgpu_bo_get_preferred_domain(adev, bp.domain);
>>   	bp.flags = AMDGPU_GEM_CREATE_VRAM_CONTIGUOUS |
>> @@ -490,6 +493,12 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>>   	if (r)
>>   		return r;
>>   
>> +	if (!vm->root.bo) {
>> +		(*vmbo)->bo.preferred_domains = set_domain;
>> +		(*vmbo)->bo.allowed_domains = (set_domain == AMDGPU_GEM_DOMAIN_VRAM) ?
>> +			AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT : set_domain;
> 
> That's actually not correct. This should be VRAM only on dGPUs. E.g. just set_domain.
> 
> Where have you seen that?
> 
> Regards,
> Christian.
> 

Hi Christian,

I read that within amdgpu_bo_create(), more specifically the part that 
sets "bo->allowed_domains |= AMDGPU_GEM_DOMAIN_GTT;". However, it seems 
that I completely missed/misread the conditional checks for it that 
requires the ttm bo type to be of kernel and of the discardable flag not 
being set.

I'll fix that in v5 as well as update the commit description for patch 3 
to match the UVD/VCN pm_runtime_get_if_active() addition.

Thanks,
Shahyan
>> +	}
>> +
>>   	/* Assumes that reservation is shared with the VM root and that the
>>   	 * reservation is locked
>>   	 */
> 

