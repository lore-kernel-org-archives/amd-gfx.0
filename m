Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9392606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gOt3wRX8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7793010E6FA;
	Fri, 18 Dec 2026 15:49:46 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27B1B113836
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=P2ZO7u/fj+cH2owsrTPL3Jpdb8I8/+02rwBzPbkzKxo=; t=1797608980; x=2112968980; 
 b=gOt3wRX8vBe849p8VTyW0AW9g59qlvkRNBpXXRfh/iL9i24ldTOArAnQ/2/i0yP01UfrFD7jarw
 dQEfTpH7pD/zxHHzthPQoWWH2bsj3qUYOMyy0yR6o7+oMT3htQBN2FpF3FG86Dj22EHq3yNjam+mj
 U+WYlVjnN+2BjS3lrnUWvMYNR6EO9CmyTGv8eksBVR6ZnjsMTYkB0JCxvS/KFwXHZPJnoqZskXrot
 BSkc6s3KiErxV59hXtYPCKFCtMDUQgNMIyEi3f8ElqffytTwkI1FpbOC7shmHYIpCCxPYgvBZUsQc
 rRSX8sxcSW8lCivw2M6elXaTL/5n4LZ2+m6g==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xeaDC-00000007pXF-1siP; Fri, 18 Dec 2026 16:49:38 +0100
Message-ID: <37cd51da-43b8-49ca-be38-7abc3da42bf6@igalia.com>
Date: Fri, 18 Dec 2026 15:49:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] drm/amdgpu: Add immutable bo is userptr flag
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Zakaria <zakaria.belkadi@inria.fr>
References: <20261218142442.53824-1-tvrtko.ursulin@igalia.com>
 <20261218142442.53824-4-tvrtko.ursulin@igalia.com>
 <f0a0d948-a12b-4f52-80ff-3ceba16d0415@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <f0a0d948-a12b-4f52-80ff-3ceba16d0415@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 18/12/2026 15:11, Christian König wrote:
> On 12/18/26 15:24, Tvrtko Ursulin wrote:
>> Track whether a buffer object has been created as userptr in an immutable
>> flag set at object creation and convert many current checks to use the
>> newly added amdgpu_bo_is_userptr() helper. This is immutable and therefore
>> better than inferring the type from the TTM layer.
> 
> Yeah clear NAK, that is intentionally not done this way.
> 
> If a BO is an userptr or not is a property of the tt object backing it and not the BO itself.

Why this would be so bad I don't get it? Are there use cases where the 
object can transition away from being an userptr?

It's just annoying for the list handles userptr support. One has to walk 
the list (spinlock) and dma_resv_lock to safely get to the ttm_tt.

Plus, as the recent security fixes have shown, making the property 
immutable stops needing to think about anything like that ever again.

Tvrtko

>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>> Cc: Alex Deucher <alexander.deucher@amd.com>
>> Cc: Christian König <christian.koenig@amd.com>
>> Cc: Timur Kristóf <timur.kristof@gmail.com>
>> Cc: Zakaria <zakaria.belkadi@inria.fr>
>> ---
>>   .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 13 ++++++------
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c        | 21 +++++++++----------
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c   |  2 +-
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c       |  9 ++++----
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_object.c    |  2 +-
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_object.h    | 17 +++++++++++++++
>>   6 files changed, 40 insertions(+), 24 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>> index 5555b44f8c20..4458c053b199 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>> @@ -440,8 +440,7 @@ static int amdgpu_amdkfd_bo_validate(struct amdgpu_bo *bo, uint32_t domain,
>>   	struct ttm_operation_ctx ctx = { false, false };
>>   	int ret;
>>   
>> -	if (WARN(amdgpu_ttm_tt_get_usermm(bo->tbo.ttm),
>> -		 "Called with userptr BO"))
>> +	if (WARN(amdgpu_bo_is_userptr(bo), "Called with userptr BO"))
>>   		return -EINVAL;
>>   
>>   	/* bo has been pinned, not need validate it */
>> @@ -935,7 +934,7 @@ static int kfd_mem_attach(struct amdgpu_device *adev, struct kgd_mem *mem,
>>   			 va + bo_size, vm);
>>   
>>   		if ((adev == bo_adev && !(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP)) ||
>> -		    (amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm) && reuse_dmamap(adev, bo_adev)) ||
>> +		    (amdgpu_bo_is_userptr(mem->bo) && reuse_dmamap(adev, bo_adev)) ||
>>   		    (mem->domain == AMDGPU_GEM_DOMAIN_GTT && reuse_dmamap(adev, bo_adev)) ||
>>   		    same_hive) {
>>   			/* Mappings on the local GPU, or VRAM mappings in the
>> @@ -950,7 +949,7 @@ static int kfd_mem_attach(struct amdgpu_device *adev, struct kgd_mem *mem,
>>   			attachment[i]->type = KFD_MEM_ATT_SHARED;
>>   			bo[i] = bo[0];
>>   			drm_gem_object_get(&bo[i]->tbo.base);
>> -		} else if (amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm)) {
>> +		} else if (amdgpu_bo_is_userptr(mem->bo)) {
>>   			/* Create an SG BO to DMA-map userptrs on other GPUs */
>>   			attachment[i]->type = KFD_MEM_ATT_USERPTR;
>>   			ret = create_dmamap_sg_bo(adev, mem, &bo[i]);
>> @@ -2100,7 +2099,7 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
>>   	 * sure that the MMU notifier is no longer running
>>   	 * concurrently and the queues are actually stopped
>>   	 */
>> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm)) {
>> +	if (amdgpu_bo_is_userptr(bo)) {
>>   		mutex_lock(&mem->process_info->notifier_lock);
>>   		is_invalid_userptr = !!mem->invalid;
>>   		mutex_unlock(&mem->process_info->notifier_lock);
>> @@ -2131,7 +2130,7 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
>>   	 * the queues are still stopped and we can leave mapping for
>>   	 * the next restore worker
>>   	 */
>> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm) &&
>> +	if (amdgpu_bo_is_userptr(bo) &&
>>   	    bo->tbo.resource->mem_type == TTM_PL_SYSTEM)
>>   		is_invalid_userptr = true;
>>   
>> @@ -2351,7 +2350,7 @@ int amdgpu_amdkfd_gpuvm_map_bo_to_kernel(struct kgd_mem *mem, void **kptr,
>>   	int ret;
>>   	struct amdgpu_bo *bo = mem->bo;
>>   
>> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm)) {
>> +	if (amdgpu_bo_is_userptr(bo)) {
>>   		pr_err("userptr can't be mapped to kernel\n");
>>   		return -EINVAL;
>>   	}
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
>> index 71e2b83faa12..f1c5565a062c 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
>> @@ -967,24 +967,23 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
>>   	amdgpu_bo_list_for_each_userptr_entry(e, list) {
>>   		struct mm_struct *usermm;
>>   
>> +		if (WARN_ON_ONCE(!amdgpu_bo_is_userptr(e->bo)))
>> +			continue;
>> +		else if (!e->user_invalidated)
>> +			continue;
>> +
>>   		usermm = amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
>>   		if (usermm && usermm != current->mm) {
>>   			r = -EPERM;
>>   			goto out_free_user_pages;
>>   		}
>>   
>> -		if (amdgpu_ttm_tt_is_userptr(e->bo->tbo.ttm) &&
>> -		    e->user_invalidated) {
>> -			amdgpu_bo_placement_from_domain(e->bo,
>> -							AMDGPU_GEM_DOMAIN_CPU);
>> -			r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement,
>> -					    &ctx);
>> -			if (r)
>> -				goto out_free_user_pages;
>> +		amdgpu_bo_placement_from_domain(e->bo, AMDGPU_GEM_DOMAIN_CPU);
>> +		r = ttm_bo_validate(&e->bo->tbo, &e->bo->placement, &ctx);
>> +		if (r)
>> +			goto out_free_user_pages;
>>   
>> -			amdgpu_ttm_tt_set_user_pages(e->bo->tbo.ttm,
>> -						     e->range);
>> -		}
>> +		amdgpu_ttm_tt_set_user_pages(e->bo->tbo.ttm, e->range);
>>   	}
>>   
>>   	amdgpu_cs_get_threshold_for_moves(p->adev, &p->bytes_moved_threshold,
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
>> index 3c574c82bbbe..c63f2dd34f63 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
>> @@ -426,7 +426,7 @@ struct dma_buf *amdgpu_gem_prime_export(struct drm_gem_object *gobj,
>>   	};
>>   	int ret;
>>   
>> -	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) ||
>> +	if (amdgpu_bo_is_userptr(bo) ||
>>   	    bo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID)
>>   		return ERR_PTR(-EPERM);
>>   
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
>> index 0032ab6898ab..54b3ef59cc0d 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
>> @@ -388,7 +388,7 @@ static int amdgpu_gem_object_mmap(struct drm_gem_object *obj, struct vm_area_str
>>   {
>>   	struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
>>   
>> -	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>> +	if (amdgpu_bo_is_userptr(bo))
>>   		return -EPERM;
>>   	if (bo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)
>>   		return -EPERM;
>> @@ -609,6 +609,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_device *dev, void *data,
>>   	bo->preferred_domains = AMDGPU_GEM_DOMAIN_GTT;
>>   	bo->allowed_domains = AMDGPU_GEM_DOMAIN_GTT;
>>   	bo->parent = amdgpu_bo_ref(fpriv->vm.root.bo);
>> +	bo->flags |= AMDGPU_BO_FLAG_USERPTR;
>>   	r = amdgpu_ttm_tt_set_userptr(&bo->tbo, args->addr, args->flags);
>>   	if (r)
>>   		goto release_object;
>> @@ -679,7 +680,7 @@ int amdgpu_gem_mmap_ioctl(struct drm_device *dev, void *data,
>>   		return -ENOENT;
>>   
>>   	robj = gem_to_amdgpu_bo(gobj);
>> -	if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm) ||
>> +	if (amdgpu_bo_is_userptr(robj) ||
>>   	    (robj->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)) {
>>   		drm_gem_object_put(gobj);
>>   		return -EPERM;
>> @@ -1129,7 +1130,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
>>   		info.bo_size = robj->tbo.base.size;
>>   		info.alignment = robj->tbo.page_alignment << PAGE_SHIFT;
>>   		info.domains = robj->preferred_domains;
>> -		info.domain_flags = robj->flags;
>> +		info.domain_flags = robj->flags & ~AMDGPU_BO_INTERNAL_FLAGS;
>>   		drm_exec_fini(&exec);
>>   		if (copy_to_user(out, &info, sizeof(info)))
>>   			r = -EFAULT;
>> @@ -1141,7 +1142,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
>>   			r = -EINVAL;
>>   			goto out_exec;
>>   		}
>> -		if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm)) {
>> +		if (amdgpu_bo_is_userptr(robj)) {
>>   			r = -EPERM;
>>   			goto out_exec;
>>   		}
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
>> index 1c728f2a73fd..278784f69abf 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
>> @@ -980,7 +980,7 @@ int amdgpu_bo_pin(struct amdgpu_bo *bo, u32 domain)
>>   	struct ttm_operation_ctx ctx = { false, false };
>>   	int r, i;
>>   
>> -	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>> +	if (amdgpu_bo_is_userptr(bo))
>>   		return -EPERM;
>>   
>>   	/* Check domain to be pinned to against preferred domains */
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
>> index 94c9d1f0f089..137cd4e12f6e 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
>> @@ -39,6 +39,12 @@
>>   #define AMDGPU_BO_INVALID_OFFSET	LONG_MAX
>>   #define AMDGPU_BO_MAX_PLACEMENTS	3
>>   
>> +/* Internal BO flag to indicate an amdgpu userptr BO. */
>> +#define AMDGPU_BO_FLAG_USERPTR		(1ULL << 63)
>> +
>> +/* Update when adding new flags above */
>> +#define AMDGPU_BO_INTERNAL_FLAGS AMDGPU_BO_FLAG_USERPTR
>> +
>>   #define to_amdgpu_bo_user(abo) container_of((abo), struct amdgpu_bo_user, bo)
>>   #define to_amdgpu_bo_vm(abo) container_of((abo), struct amdgpu_bo_vm, bo)
>>   
>> @@ -250,6 +256,17 @@ static inline bool amdgpu_bo_encrypted(struct amdgpu_bo *bo)
>>   	return bo->flags & AMDGPU_GEM_CREATE_ENCRYPTED;
>>   }
>>   
>> +/**
>> + * amdgpu_bo_is_userptr - test if the BO is userptr
>> + * @bo: pointer to a buffer object
>> + *
>> + * Return true if the buffer object is userptr, false otherwise.
>> + */
>> +static inline bool amdgpu_bo_is_userptr(struct amdgpu_bo *bo)
>> +{
>> +	return bo->flags & AMDGPU_BO_FLAG_USERPTR;
>> +}
>> +
>>   bool amdgpu_bo_is_amdgpu_bo(struct ttm_buffer_object *bo);
>>   bool amdgpu_bo_is_vm_bo(struct amdgpu_bo *bo);
>>   void amdgpu_bo_placement_from_domain(struct amdgpu_bo *abo, u32 domain);
> 

