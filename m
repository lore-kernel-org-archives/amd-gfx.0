Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6B7606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lTeEgS/k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 803D2112054;
	Wed,  2 Dec 2026 09:51:20 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011062.outbound.protection.outlook.com [52.101.52.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8161211205A
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:51:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQemABOXQTCqh3mt9qmNmMaFlVBxxX8w9FWXoVijVcSFl/Yo0OA8SkTmDguIR48HQBle51cXeicI/Cd2bJQL1Un88SyOkfn6oLYA71iesp1vNuTYKzZJMvBB2evoSMKfWvdtkrs/7UEF6o/M8/Ohq+8EB+y/mcdkbVRYKf4XTjhaKn1Gvz7RiPVbk9cvjvOo6alWCtkMYyB5Pp+0JXPL8nCcjW1RZF9dWufdOxicBxhdJLTJCmDeRot4y+LJFl2SM5C93TQmYVQT5zs/2gSSiLZtjRasZ3jTGkzQtIgT61RFDgOEo2IuiONu+N/mS20ct4j7YnPaygPR5PrYQvR/uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I8tOAyuaSWhLTqF+UmYrpowIwaRXlkFmWOE5QJ72qpk=;
 b=FrhI5TYKlQbxcJ1wexZCjbcXrYKHGsr4DhAz4GOZaA/YEu/WmLyD95eBWLfNYyI4ZUqLBaLvoQWK7yhtrftgzFfKOowrQaptrHAehJLpztvV+4g90OOkYWNBEumF84bvWbE3c8BL7XJ9PGmD2PmwcDCYsEaCN9Ofec0R9iU417SRh/Vvl8ama1sFZasTbOnMUObXvsdDAov+eA3qsgCnq41ZbBdoSbdJpzeo+nicMkTZafiYwGZL0F5iVXhyFgAq026C3Hjqu5ybZZa73PY0ciEgYjuNvXeeyhrkAm53xiVOQKVsi1DDzUq0pnUHZ55Pu4EPRyo8QZzg6BRujR+iMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I8tOAyuaSWhLTqF+UmYrpowIwaRXlkFmWOE5QJ72qpk=;
 b=lTeEgS/kCbPWWHkCZ5e5wwS/Ss1zC+HKmTnVdIjIStVblAmRy2HZTPDyMMnLlrPR2lNevuAaeVYU149acbbLjuqBwgGUGVGhLBHxQ85euS0W45A4FYYyNsV6Q22XTJt43iqWeXtaN+Vy/9aDHjoXF3pnq3+8zIu0PozOiqXs+v4=
Received: from SJ0PR03CA0348.namprd03.prod.outlook.com (2603:10b6:a03:39c::23)
 by IA0PPFFEC453979.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::beb) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.10; Wed, 2 Dec
 2026 09:51:00 +0000
Received: from MW3PEPF00001659.namprd21.prod.outlook.com
 (2603:10b6:a03:39c:cafe::16) by SJ0PR03CA0348.outlook.office365.com
 (2603:10b6:a03:39c::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:51:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW3PEPF00001659.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:50:59 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:58 -0600
Received: from junhua-NucBox-EVO-X2.amd.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Wed, 2 Dec 2026 03:50:55 -0600
From: Junhua Shen <Junhua.Shen@amd.com>
To: Felix Kuehling <felix.kuehling@amd.com>, ?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Philip Yang <Philip.Yang@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>, Chris Freehill
 <Chris.Freehill@amd.com>, Kent Russell <Kent.Russell@amd.com>, Maneesh Gupta
 <Maneesh.Gupta@amd.com>, Denny Iriawan <Denny.Iriawan@amd.com>, David Yat Sin
 <David.YatSin@amd.com>, Huang Rui <ray.huang@amd.com>, Jenny Liu
 <Jenny-Jing.Liu@amd.com>, "Zhu Lingshan" <lingshan.zhu@amd.com>, Honglei
 Huang <honglei1.huang@amd.com>, "Yiru Ma" <yiru.ma@amd.com>
Subject: Re: [PATCH] drm/amdkfd: add in-place userptr write access upgrade
Date: Wed, 2 Dec 2026 17:50:40 +0800
Message-ID: <20261202095040.94859-1-Junhua.Shen@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6e6abe45-b6d6-4647-8de2-3401800c5f30@amd.com>
References: <20261201112332.44784-1-Junhua.Shen@amd.com>
 <98d1d9f9-7e34-4d53-b419-7ef534093d1c@amd.com>
 <6e6abe45-b6d6-4647-8de2-3401800c5f30@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001659:EE_|IA0PPFFEC453979:EE_
X-MS-Office365-Filtering-Correlation-Id: be45cac1-afe5-431a-a7cb-08df5059c538
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|261009223327099003|261026140227099003|11063799006|10067099003|261021123027099003|261022105027099003|4143699003|261028144727099003|56012099006|5023799004|261026121527099003|261102123227099003|261009221727099003|261009220027099003|261009221227099003|261021121427099003|261022075727099003|261009223027099003|22082099003|18002099003|13003099007|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: koibLe3FymBZRDRl7ZX5yacYfdKhpvdzH8afOxOHeEvdRqgy/Nf9t0ltH7iE+k2UwuPmGlVpcMJG17iktT8p95Te3vwmwRZ6+RUrSrHriAcA0AELhPe+FxYJPzsJjK2w2SPuPkCh9uY5zfpaL9tx8aPuaboiefhYwEqtYsGKIlv54hyeJWr1M8NUh5aT9BfoNLGOPBUA627NqoZT9IkkLgTKOim79MwK22h70U6YO+W4xTm2/lIJMq69G2/pa8CxNhK3WE3W7FCqfTVsy+LfGHAdSZ0Do8F0qYVSHgPoDypGeKtDzI/0bjUl+kNjg/VyQFyAMMDUMz5PNBWA0JTd5Bl0EJMqvVvx0TG+2G9cl7Z+RgPTqV8qpkoOEjSBv7rUoXg7Edsium6q9WXXT8mY6Jhcpp/41o6UiD3BXfBa4WCwdzUUiqkW3ACMdPbf5SXiWrCLoIvaLf7uKgqtamTjXA6wCmfr6KraGtLmQKVIquhfJzcSl3QssjEJLXA1AybI+xq4wVOW502MHXivWG+UNPloKpUfSgd0WFN1TAeXxkvd17Q5Z6M2it2+VGEI7gadrQI/zaGu0Ud2RdE3Jx6yRu4d9CU4mqXvHO/cYJCRNj8dFet58YHix7DHu9ZnbGmcoeiuXM66WO0Q3V03iBOnkWElAiy4WSzJ0TVposNDWuo=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(261009223327099003)(261026140227099003)(11063799006)(10067099003)(261021123027099003)(261022105027099003)(4143699003)(261028144727099003)(56012099006)(5023799004)(261026121527099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009221227099003)(261021121427099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(13003099007)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Nm+ht07J+FXISsC+gkT8p+sRw7HTLu+LbAWyoCr0V3x4zjpMvmu+TreCCKUOl/6mVzGKt5rBb+ks5CBSCRCljaXRUJPVz6LScvUBMwSisGRZ5Mt9nQTi6nYna6JaQvP54lUSWnHF4OABurW2bs+x/R2n+HC1MY2y4pfMoswMHBjLFB0ExWoqOjTrXG8lPLDAFT8NQkbLjqMz5WnTy2LxewzkjEqtp1h18ADz/xE8MPVRNmhcQuEA3GlGIWMIglR0+veSW0TAMBai1vwA5Lv7NasplIrntAS4ggN+2b9q+eEaA1wKIZ/BzKeZqku+6SXiLZxiyugX4NWdIKV81JwpZ+wMzTA51lD0y9hzXuLfKclRN4S6wt2ezYvwQ2fv3ZstD1mU3W4lWw7o2AwzrhIbnmvjz5gclSChZqkQEQc+WepnORq+S4b0GQ3RsNrKdjp6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:59.9704 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be45cac1-afe5-431a-a7cb-08df5059c538
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001659.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFFEC453979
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
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,PP_MIME_FAKE_ASCII_TEXT,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:04:02 -0500, Felix Kuehling <felix.kuehling@amd.com> wrote:
>
> On 2026-12-01 09:16, Christian König wrote:
>> On 12/1/26 12:23, Junhua Shen wrote:
>>> Userptr BOs can be registered read-only so that pinning host memory for
>>> device access does not request write permission, which would, for
>>> example, break the copy-on-write sharing of a private file mapping.
>>> When the same host range later needs write access, the only option today
>>> is to unregister and re-register it, which recreates the BO and can move
>>> its GPU virtual address.
>>>
>>> Add AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE to upgrade an existing read-only
>>> userptr BO to read/write in place, without changing its VA or recreating
>>> the BO. On failure the BO keeps its original read-only state.
>> Yeah that is clearly not somethign we can do.
>>
>>> Signed-off-by: Junhua Shen <Junhua.Shen@amd.com>
>>> ---
>>> Background:
>>> In ROCm rocm-systems PR #15545 [1], the runtime changes host-to-device
>>> source pins from writable to read-only. Previously, those writable pins
>>> requested write permission even though the device only reads the buffer.
>>> On a MAP_PRIVATE file mapping, e.g. mmapped model weights, this breaks
>>> copy-on-write: every page is copied into anonymous memory, and for
>>> userptr the resulting MMU notifier evicts the process queues, repeatedly
>>> during a single model load.
>>>
>>> These read-only pins will be made internally by the runtime and avoid
>>> the COW copies, their memory overhead and the resulting queue evictions.
>>> However, the same host range can concurrently be registered writable by
>>> another user, such as hipHostRegister() or a device-to-host staging pin.
>> That is an illegal operation and needs to be rejected somehow.
>>
>>> User space shares one BO per range and reference-counts it. With SVM, a
>>> writable request just clears GPU_RO on the existing range. With
>>> userptr, the read-only BO can only be freed and re-allocated, which
>>> recreates the BO and can move its GPU VA while other registrants still
>>> use it, so user space has to fail the writable request. This ioctl lets
>>> userptr behave like SVM.
>> That this doesn't work is perfectly intentional behavior, mappings must be made either readonly or read/write but not mixed by the application.
>>
>> I think we rather need to fix the SVM side to return an error when a read-only range is made read-write without unmapping it in between.
>
> AFAICT this has nothing to do with SVM. This is about the legacy userptr 
> API. ROCr shouldn't even use this on GPU+kernel combinations that 
> support SVM. Therefore I strongly suspect that this kind of hack isn't 
> needed in the upstream driver in the first place.
>
>
>>
>> So clear NAK from my side to this approach here.
>
> I agree.
>
Thanks Christian and Felix.

Understood, I will focus on SVM path instead.

Regards,
Junhua

> Regards,
>    Felix
>
>
>>
>> Regards,
>> Christian.
>>
>>> This builds on the read-only userptr registration series:
>>> https://lore.kernel.org/all/20261117042051.768201-1-Junhua.Shen@amd.com/
>>> Without it no KFD userptr is registered read-only and this ioctl is a no-op.
>>>
>>> Upgrade flow:
>>> - Reject non-writable or unmapped VMAs up front, before touching queues.
>>> - Evict the process queues, unmap the BO on every GPU where it is mapped,
>>>    sync, flush TLBs and drop peer DMA mappings (still DMA_TO_DEVICE).
>>> - Re-fault the pages for write, unbind the old read-only GTT binding and
>>>    rebind with DMA_BIDIRECTIONAL, then publish WRITABLE and refresh the
>>>    cached attachment PTE flags.
>>> - Remap on the same GPUs, sync, flush TLBs and restore the queues.
>>> On any failure the BO keeps its read-only state and its original mappings
>>> are restored. -EAGAIN is propagated and retried by libhsakmt.
>>>
>>> User space and tests (ROCm rocm-systems [1]):
>>> - libhsakmt: use the ioctl when a read-only registered range is
>>>    re-registered writable (fmm.c).
>>> - kfdtest: KFDMemoryTest.MemoryRegisterReadOnly and
>>>    MemoryRegisterUserPtrUpgrade{,Unmapped,ProtReadFail,CowZeroPage,
>>>    RemapAfterUnmap,ActiveQueue,MultiGPU}.
>>>
>>> [1] https://github.com/ROCm/rocm-systems/pull/15545
>>>
>>> Tested on gfx1151 (single GPU): all of the above pass with HSA_USE_SVM=0;
>>> MultiGPU is skipped on single-GPU systems, so the multi-GPU path has not
>>> been exercised on hardware.
>>>
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   3 +
>>>   .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 200 ++++++++++++++++++
>>>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      | 130 ++++++++++++
>>>   include/uapi/linux/kfd_ioctl.h                |  17 +-
>>>   4 files changed, 348 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>>> index 74dc307e5140..f1b899c18505 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>>> @@ -337,6 +337,9 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(struct amdgpu_device *adev,
>>>   					  struct kgd_mem *mem, void *drm_priv);
>>>   int amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
>>>   		struct amdgpu_device *adev, struct kgd_mem *mem, void *drm_priv);
>>> +int amdgpu_amdkfd_gpuvm_check_userptr_writable(struct kgd_mem *mem);
>>> +int amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(struct amdgpu_device *adev,
>>> +						 struct kgd_mem *mem);
>>>   int amdgpu_amdkfd_gpuvm_dmaunmap_mem(struct kgd_mem *mem, void *drm_priv);
>>>   int amdgpu_amdkfd_gpuvm_sync_memory(
>>>   		struct amdgpu_device *adev, struct kgd_mem *mem, bool intr);
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>>> index 342a7cefaacd..51de1ba19d60 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>>> @@ -1937,6 +1937,206 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
>>>   	return ret;
>>>   }
>>>   
>>> +/**
>>> + * amdgpu_amdkfd_gpuvm_check_userptr_writable - Fast pre-check that all VMAs
>>> + * backing a userptr BO are currently mapped and writable.
>>> + * @mem: KFD userptr BO to check
>>> + *
>>> + * Allows callers to reject non-writable (e.g. PROT_READ) or unmapped ranges
>>> + * before evicting user queues and tearing down GPU mappings.
>>> + *
>>> + * Return: 0 if the whole range is writable, -EPERM if a VMA is not writable,
>>> + * -EFAULT if part of the range is unmapped, or another negative error code.
>>> + */
>>> +int amdgpu_amdkfd_gpuvm_check_userptr_writable(struct kgd_mem *mem)
>>> +{
>>> +	struct amdgpu_bo *bo = mem->bo;
>>> +	struct vm_area_struct *vma;
>>> +	struct mm_struct *mm;
>>> +	unsigned long start, end, addr;
>>> +	u64 user_addr = 0;
>>> +	int ret;
>>> +
>>> +	if (!bo || !amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>>> +		return -EINVAL;
>>> +
>>> +	ret = amdgpu_ttm_tt_get_userptr(&bo->tbo, &user_addr);
>>> +	if (ret)
>>> +		return ret;
>>> +
>>> +	mm = bo->notifier.mm;
>>> +	if (unlikely(!mm))
>>> +		return -EFAULT;
>>> +
>>> +	if (!mmget_not_zero(mm))
>>> +		return -ESRCH;
>>> +
>>> +	start = user_addr;
>>> +	if (check_add_overflow(start,
>>> +			       (unsigned long)bo->tbo.ttm->num_pages << PAGE_SHIFT,
>>> +			       &end)) {
>>> +		mmput(mm);
>>> +		return -EFAULT;
>>> +	}
>>> +
>>> +	mmap_read_lock(mm);
>>> +	addr = start;
>>> +	do {
>>> +		vma = vma_lookup(mm, addr);
>>> +		if (!vma) {
>>> +			ret = -EFAULT;
>>> +			break;
>>> +		}
>>> +		if (!(vma->vm_flags & VM_WRITE)) {
>>> +			ret = -EPERM;
>>> +			break;
>>> +		}
>>> +		addr = min(end, vma->vm_end);
>>> +	} while (addr < end);
>>> +	mmap_read_unlock(mm);
>>> +	mmput(mm);
>>> +
>>> +	return ret;
>>> +}
>>> +
>>> +/**
>>> + * amdgpu_amdkfd_gpuvm_upgrade_userptr_writable - In-place read-only -> read/write
>>> + * upgrade of a userptr BO.
>>> + * @adev: amdgpu device
>>> + * @mem: KFD BO to upgrade (must be an unmapped userptr BO)
>>> + *
>>> + * Caller must have quiesced user queues, unmapped and DMA-unmapped all GPU
>>> + * mappings of @mem, and will remap them after this returns. On failure, the
>>> + * BO's read-only state is preserved so the caller can restore the original
>>> + * read-only mappings.
>>> + *
>>> + * Return: 0 on success or if the BO is already writable, negative error code
>>> + * on failure.
>>> + */
>>> +int amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(struct amdgpu_device *adev,
>>> +						 struct kgd_mem *mem)
>>> +{
>>> +	struct amdkfd_process_info *process_info = mem->process_info;
>>> +	struct amdgpu_bo *bo = mem->bo;
>>> +	struct ttm_operation_ctx ctx = {
>>> +		.interruptible = false,
>>> +		.no_wait_gpu = false,
>>> +	};
>>> +	struct kfd_mem_attachment *entry;
>>> +	struct amdgpu_hmm_range *range;
>>> +	u64 user_addr = 0;
>>> +	bool unbound = false;
>>> +	int ret = 0;
>>> +
>>> +	if (!bo || !amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>>> +		return -EINVAL;
>>> +
>>> +	/* Already writable: nothing to do. */
>>> +	if (!amdgpu_ttm_tt_is_readonly(bo->tbo.ttm))
>>> +		return 0;
>>> +
>>> +	ret = amdgpu_ttm_tt_get_userptr(&bo->tbo, &user_addr);
>>> +	if (ret)
>>> +		return ret;
>>> +
>>> +	mutex_lock(&process_info->lock);
>>> +
>>> +	/* Clear the read-only flag and re-fault the user pages for write
>>> +	 * before touching the BO's placement, so a failure (e.g. -EPERM on a
>>> +	 * PROT_READ VMA or -EFAULT) leaves the existing read-only BO intact.
>>> +	 */
>>> +	ret = amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr, 0);
>>> +	if (ret)
>>> +		goto out_unlock;
>>> +
>>> +	range = amdgpu_hmm_range_alloc(NULL);
>>> +	if (unlikely(!range)) {
>>> +		ret = -ENOMEM;
>>> +		goto out_restore_ro;
>>> +	}
>>> +
>>> +	ret = amdgpu_ttm_tt_get_user_pages(bo, range);
>>> +	if (ret) {
>>> +		if (ret == -EAGAIN || ret == -EPERM || ret == -EFAULT)
>>> +			pr_debug("%s: Failed to get user pages: %d\n",
>>> +				 __func__, ret);
>>> +		else
>>> +			pr_err("%s: Failed to get user pages: %d\n",
>>> +			       __func__, ret);
>>> +		goto out_free_range;
>>> +	}
>>> +
>>> +	ret = amdgpu_bo_reserve(bo, true);
>>> +	if (ret) {
>>> +		pr_err("%s: Failed to reserve BO\n", __func__);
>>> +		goto out_free_range;
>>> +	}
>>> +
>>> +	/* Unbind the old GTT mapping with READONLY still set so TTM unmaps
>>> +	 * the SG table with its original DMA_TO_DEVICE direction, then rebind
>>> +	 * the writable pages with DMA_BIDIRECTIONAL.
>>> +	 */
>>> +	if (bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
>>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>>> +					  AMDGPU_GEM_USERPTR_READONLY);
>>> +		amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
>>> +		ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>>> +		if (ret) {
>>> +			pr_err("%s: failed to unbind RO userptr BO\n", __func__);
>>> +			amdgpu_bo_unreserve(bo);
>>> +			amdgpu_hmm_range_free(range);
>>> +			goto out_unlock;
>>> +		}
>>> +		unbound = true;
>>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr, 0);
>>> +	}
>>> +
>>> +	amdgpu_ttm_tt_set_user_pages(bo->tbo.ttm, range);
>>> +	amdgpu_bo_placement_from_domain(bo, mem->domain);
>>> +	ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>>> +	if (ret) {
>>> +		pr_err("%s: failed to validate BO: %d\n", __func__, ret);
>>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>>> +					  AMDGPU_GEM_USERPTR_READONLY);
>>> +		if (unbound) {
>>> +			/* Re-bind read-only so the BO is not stranded in
>>> +			 * TTM_PL_SYSTEM when the caller remaps it.
>>> +			 */
>>> +			amdgpu_bo_placement_from_domain(bo, mem->domain);
>>> +			if (ttm_bo_validate(&bo->tbo, &bo->placement, &ctx))
>>> +				pr_err("%s: failed to restore RO userptr BO\n",
>>> +				       __func__);
>>> +		}
>>> +		amdgpu_bo_unreserve(bo);
>>> +		amdgpu_hmm_range_free(range);
>>> +		goto out_unlock;
>>> +	}
>>> +	amdgpu_bo_unreserve(bo);
>>> +	amdgpu_hmm_range_free(range);
>>> +
>>> +	/* Publish the writable state and refresh cached attachment PTE flags
>>> +	 * so the caller's remap installs writable PTEs.
>>> +	 */
>>> +	mutex_lock(&mem->lock);
>>> +	mem->alloc_flags |= KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE;
>>> +	list_for_each_entry(entry, &mem->attachments, list)
>>> +		entry->pte_flags = get_pte_flags(entry->adev,
>>> +						 entry->bo_va->base.vm, mem);
>>> +	mutex_unlock(&mem->lock);
>>> +
>>> +	mutex_unlock(&process_info->lock);
>>> +	return 0;
>>> +
>>> +out_free_range:
>>> +	amdgpu_hmm_range_free(range);
>>> +out_restore_ro:
>>> +	amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>>> +				  AMDGPU_GEM_USERPTR_READONLY);
>>> +out_unlock:
>>> +	mutex_unlock(&process_info->lock);
>>> +	return ret;
>>> +}
>>> +
>>>   int amdgpu_amdkfd_gpuvm_free_memory_of_gpu(
>>>   		struct amdgpu_device *adev, struct kgd_mem *mem, void *drm_priv,
>>>   		uint64_t *size)
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>> index 3d2136adb62b..05898e8b5064 100644
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>> @@ -1277,6 +1277,133 @@ static int kfd_ioctl_alloc_memory_of_gpu(struct file *filep,
>>>   	return err;
>>>   }
>>>   
>>> +/* Upgrade an already registered userptr BO from read-only to read/write in
>>> + * place.
>>> + */
>>> +static int kfd_ioctl_upgrade_userptr_writable(struct file *filep,
>>> +		struct kfd_process *p, void *data)
>>> +{
>>> +	struct kfd_ioctl_upgrade_userptr_writable_args *args = data;
>>> +	struct kfd_process_device *pdd, *peer_pdd;
>>> +	DECLARE_BITMAP(bitmap_mapped, MAX_GPU_INSTANCE);
>>> +	DECLARE_BITMAP(bitmap_unmapped, MAX_GPU_INSTANCE);
>>> +	bool has_mapped = false;
>>> +	struct kgd_mem *mem;
>>> +	long err = 0;
>>> +	int i;
>>> +
>>> +	mutex_lock(&p->mutex);
>>> +
>>> +	pdd = kfd_process_device_data_by_id(p, GET_GPU_ID(args->handle));
>>> +	if (!pdd) {
>>> +		err = -EINVAL;
>>> +		goto err_unlock;
>>> +	}
>>> +
>>> +	mem = kfd_process_device_translate_handle(pdd, GET_IDR_HANDLE(args->handle));
>>> +	if (!mem) {
>>> +		err = -EINVAL;
>>> +		goto err_unlock;
>>> +	}
>>> +
>>> +	if (!(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_USERPTR)) {
>>> +		err = -EINVAL;
>>> +		goto err_unlock;
>>> +	}
>>> +
>>> +	if (mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE)
>>> +		goto err_unlock;
>>> +
>>> +	/* Fast pre-check: reject non-writable or unmapped VMAs before
>>> +	 * evicting user queues and tearing down GPU mappings.
>>> +	 */
>>> +	err = amdgpu_amdkfd_gpuvm_check_userptr_writable(mem);
>>> +	if (err)
>>> +		goto err_unlock;
>>> +
>>> +	bitmap_zero(bitmap_mapped, MAX_GPU_INSTANCE);
>>> +	bitmap_zero(bitmap_unmapped, MAX_GPU_INSTANCE);
>>> +	if (mem->mapped_to_gpu_memory) {
>>> +		for (i = 0; i < p->n_pdds; i++) {
>>> +			if (p->pdds[i]->drm_priv &&
>>> +			    amdgpu_amdkfd_bo_mapped_to_dev(p->pdds[i]->drm_priv,
>>> +							   mem))
>>> +				set_bit(i, bitmap_mapped);
>>> +		}
>>> +		has_mapped = !bitmap_empty(bitmap_mapped, p->n_pdds);
>>> +	}
>>> +
>>> +	if (has_mapped) {
>>> +		/* Stop all user queues before tearing down the read-only
>>> +		 * mappings so no in-flight GPU access faults on unmapped PTEs.
>>> +		 */
>>> +		err = kfd_process_evict_queues(p, KFD_QUEUE_EVICTION_TRIGGER_USERPTR);
>>> +		if (err)
>>> +			goto err_unlock;
>>> +
>>> +		for_each_set_bit(i, bitmap_mapped, p->n_pdds) {
>>> +			peer_pdd = p->pdds[i];
>>> +			err = amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(peer_pdd->dev->adev,
>>> +									mem, peer_pdd->drm_priv);
>>> +			if (err)
>>> +				break;
>>> +			set_bit(i, bitmap_unmapped);
>>> +		}
>>> +
>>> +		/* Sync, flush TLBs, and drop peer DMA mappings for every GPU
>>> +		 * actually unmapped above before either upgrading or remapping,
>>> +		 * so dmaunmap uses the original DMA_TO_DEVICE direction and
>>> +		 * remap will not leak an existing peer SG table.
>>> +		 */
>>> +		if (!bitmap_empty(bitmap_unmapped, p->n_pdds)) {
>>> +			long sync_err;
>>> +
>>> +			sync_err = amdgpu_amdkfd_gpuvm_sync_memory(pdd->dev->adev, mem, false);
>>> +			if (sync_err && !err)
>>> +				err = sync_err;
>>> +
>>> +			for_each_set_bit(i, bitmap_unmapped, p->n_pdds) {
>>> +				peer_pdd = p->pdds[i];
>>> +				kfd_flush_tlb(peer_pdd);
>>> +				amdgpu_amdkfd_gpuvm_dmaunmap_mem(mem, peer_pdd->drm_priv);
>>> +			}
>>> +		}
>>> +	}
>>> +
>>> +	if (!err)
>>> +		err = amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(pdd->dev->adev, mem);
>>> +
>>> +	if (has_mapped) {
>>> +		long map_err;
>>> +
>>> +		/* Restore mappings on every GPU that was unmapped: writable
>>> +		 * PTEs on success, or the original read-only PTEs on rollback.
>>> +		 */
>>> +		for_each_set_bit(i, bitmap_unmapped, p->n_pdds) {
>>> +			peer_pdd = p->pdds[i];
>>> +			map_err = amdgpu_amdkfd_gpuvm_map_memory_to_gpu(peer_pdd->dev->adev,
>>> +									mem, peer_pdd->drm_priv);
>>> +			if (map_err && !err)
>>> +				err = map_err;
>>> +		}
>>> +
>>> +		if (!bitmap_empty(bitmap_unmapped, p->n_pdds)) {
>>> +			map_err = amdgpu_amdkfd_gpuvm_sync_memory(pdd->dev->adev, mem, false);
>>> +			if (map_err && !err)
>>> +				err = map_err;
>>> +
>>> +			for_each_set_bit(i, bitmap_unmapped, p->n_pdds)
>>> +				kfd_flush_tlb(p->pdds[i]);
>>> +		}
>>> +
>>> +		kfd_process_restore_queues(p);
>>> +	}
>>> +
>>> +err_unlock:
>>> +	mutex_unlock(&p->mutex);
>>> +	return err;
>>> +}
>>> +
>>>   static int kfd_ioctl_free_memory_of_gpu(struct file *filep,
>>>   					struct kfd_process *p, void *data)
>>>   {
>>> @@ -3682,6 +3809,9 @@ static const struct amdkfd_ioctl_desc amdkfd_ioctls[] = {
>>>   
>>>   	AMDKFD_IOCTL_DEF(AMDKFD_IOC_PROFILER,
>>>   			kfd_ioctl_profiler, 0),
>>> +
>>> +	AMDKFD_IOCTL_DEF(AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE,
>>> +			kfd_ioctl_upgrade_userptr_writable, 0),
>>>   };
>>>   
>>>   #define AMDKFD_CORE_IOCTL_COUNT	ARRAY_SIZE(amdkfd_ioctls)
>>> diff --git a/include/uapi/linux/kfd_ioctl.h b/include/uapi/linux/kfd_ioctl.h
>>> index 3d608d6b0ab8..d08166fe98fd 100644
>>> --- a/include/uapi/linux/kfd_ioctl.h
>>> +++ b/include/uapi/linux/kfd_ioctl.h
>>> @@ -50,9 +50,10 @@
>>>    * - 1.22 - Add queue creation with metadata ring base address
>>>    * - 1.23 - Add profiler control ioctl to enable/disable profiler on a process
>>>    * - 1.24 - Enable SVM no-access attributes
>>> + * - 1.25 - Add userptr read-only -> read/write upgrade ioctl
>>>    */
>>>   #define KFD_IOCTL_MAJOR_VERSION 1
>>> -#define KFD_IOCTL_MINOR_VERSION 24
>>> +#define KFD_IOCTL_MINOR_VERSION 25
>>>   
>>>   struct kfd_ioctl_get_version_args {
>>>   	__u32 major_version;	/* from KFD */
>>> @@ -449,6 +450,15 @@ struct kfd_ioctl_alloc_memory_of_gpu_args {
>>>   	__u32 flags;
>>>   };
>>>   
>>> +/* Upgrade an already registered userptr BO from read-only to read/write in place
>>> + *
>>> + * Rebuilds the GPU mapping with write permission without a free/re-alloc; user
>>> + * space does not unmap. Only the read-only -> read/write direction is supported.
>>> + */
>>> +struct kfd_ioctl_upgrade_userptr_writable_args {
>>> +	__u64 handle;			/* to KFD */
>>> +};
>>> +
>>>   /* Free memory allocated with kfd_ioctl_alloc_memory_of_gpu
>>>    *
>>>    * @handle: memory handle returned by alloc
>>> @@ -1723,7 +1733,10 @@ struct kfd_ioctl_profiler_args {
>>>   #define AMDKFD_IOC_PROFILER			\
>>>   		AMDKFD_IOWR(0x28, struct kfd_ioctl_profiler_args)
>>>   
>>> +#define AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE	\
>>> +		AMDKFD_IOW(0x29, struct kfd_ioctl_upgrade_userptr_writable_args)
>>> +
>>>   #define AMDKFD_COMMAND_START		0x01
>>> -#define AMDKFD_COMMAND_END		0x29
>>> +#define AMDKFD_COMMAND_END		0x2A
>>>   
>>>   #endif
