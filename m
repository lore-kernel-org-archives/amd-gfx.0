Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70153606A334
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 09:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Gk2MWl0j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07B97112E32;
	Fri,  4 Dec 2026 09:26:32 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E34F112E32
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 09:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=BQNP3KF+9rfKnahU+PyHWnm+JQssOSH0dxNUQyy8Ihc=; t=1796376385; x=2111736385; 
 b=Gk2MWl0jDRz7ASfAG/qV/UFRtFDN5iArph2IshUY+bS4aSoV9CgciOi6fMxAO0tVTQ5thHKJ9Rz
 6iFqw+rCqvZ4pcS+sXtpro58Q6hhx09fKUzYy7pXqP4kmOmtUEMlM3LY7pt/Z7psiNZ4GcAQtG8NG
 IadFZ2C+/bxjGTTLrxLVbAgtV2roaCNx6ylELATB/izqvWBqhh2dMfzQMfpzF6ysiMiGhi7JGd6Uk
 HLetvB1OpSRWpHs83jsJlH93rpXmw7P+Af1acDTEjIhi3hJWQn9UznrdKEhcg0buN15tkbJPGY15p
 q6v8D6XeRjNJG8bCO4xBAXT8ArlEMWyFloUw==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZPYd-00000001zcR-2G70; Fri, 04 Dec 2026 10:26:23 +0100
Message-ID: <37fe229e-287f-42de-a3c1-bd42f1d9f5de@igalia.com>
Date: Fri, 4 Dec 2026 09:26:22 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/7] drm/amdgpu: Add driver managed buffer copy
To: Felix Kuehling <felix.kuehling@amd.com>,
 "Francis, David" <David.Francis@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: "kernel-dev@igalia.com" <kernel-dev@igalia.com>,
 "Koenig, Christian" <Christian.Koenig@amd.com>,
 Alex Deucher <alexdeucher@gmail.com>
References: <20261019130159.11739-1-tvrtko.ursulin@igalia.com>
 <20261019130159.11739-8-tvrtko.ursulin@igalia.com>
 <CHAPR12MB999247EA21DB639E1977E57FBFEF4C2@CHAPR12MB999247.namprd12.prod.outlook.com>
 <9b4d250f-1275-4ed2-b389-74450d48755d@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <9b4d250f-1275-4ed2-b389-74450d48755d@amd.com>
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 02/12/2026 19:30, Felix Kuehling wrote:
> I don't understand what kinds of objects cannot be exported as DMABuf. 
> Are these things like GWS or OA objects? Or userptrs? And would this 
> solution even work for them in the first place?

AMDGPU_GEM_CREATE_VM_ALWAYS_VALID are the most tricky ones, but there 
are also annoyances around VM address space management.

See description from 
https://github.com/checkpoint-restore/criu/commit/6e6bcdf935d467ac58b469f952ae2dc84f8a4997:

"""
plugins/amdgpu: Add support for AMDGPU_GEM_CREATE_VM_ALWAYS_VALID objects
Always valid buffer objects are special in that they cannot be exported
via dmabuf and as such the current code paths for dumping and restoring
their content cannot work.

To support them we make use of the new DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER
ioctl, which allows access to the kernel side content copy code.

This is beneficial not just for handling VM always valid objects, but
also removes issues around GPU virtual address space conflicts, where
neither the dump or restore stages do not need to know, or attempt to work
work around not being able to know, the current VM virtual address range
allocations.

Therefore we implement this as the preferred method of copying buffer
object content and only fall-back on the existing code paths if the
current kernel does not support it.
"""

Adding a way for kernel to copy is just so much simpler and more 
elegant. I believe in one of the earlier RFCs Christian supported the 
approach and mentioned it was on the TODO list for KDF integration as well.

And yes it works - there are IGTs to prove it. :)

Regards,

Tvrtko

> On 2026-12-02 14:24, Francis, David wrote:
>> Looking over this, it all looks correct to me.
>>
>> I would appreciate if Christian or Felix could weigh in on whether
>> this poses any security / abstraction issues exposing an interface
>> like this.
>>
>> But I'll give it
>> Reviewed-by: David Francis <David.Francis@amd.com>
>>
>> ________________________________________
>> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>> Sent: Monday, October 19, 2026 9:01 AM
>> To: amd-gfx@lists.freedesktop.org
>> Cc: kernel-dev@igalia.com; Francis, David; Koenig, Christian; Alex 
>> Deucher; Kuehling, Felix; Tvrtko Ursulin
>> Subject: [PATCH v4 7/7] drm/amdgpu: Add driver managed buffer copy
>>
>> Saving and restoring buffer object content poses a challenge for the
>> checkpoint and restore process for at least two reasons.
>>
>> For example not all objects can be exported as dma-buf to enable copying
>> from a separate client context, neither can any objects be easily copied
>> from the same context since the injected CRIU code is unaware of the GPU
>> virtual memory free and allocated ranges.
>>
>> Lets bypass both problems by simply exposing access to the already 
>> present
>> fast kernel copy via a new DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER ioctl.
>>
>> By giving the kernel simply the source and destination handles it is able
>> to copy them without the need for objects to be mapped, or shared with a
>> separate client.
>>
>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>> ---
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |   1 +
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 125 ++++++++++++++++++++++++
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h |   2 +
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c |  14 +--
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h |   7 ++
>>   include/uapi/drm/amdgpu_drm.h           |  13 +++
>>   6 files changed, 155 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_drv.c
>> index 79d57659d748..c78e8c048c63 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> @@ -3141,6 +3141,7 @@ const struct drm_ioctl_desc amdgpu_ioctls_kms[] = {
>>          DRM_IOCTL_DEF_DRV(AMDGPU_PROC_OPTIONS, 
>> amdgpu_proc_options_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>          DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, 
>> amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>          DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_CONTEXTS, 
>> amdgpu_gem_list_contexts_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>> +       DRM_IOCTL_DEF_DRV(AMDGPU_GEM_COPY_BUFFER, 
>> amdgpu_gem_copy_buffer_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>   };
>>
>>   static const struct drm_driver amdgpu_kms_driver = {
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_gem.c
>> index e3d3e205a4fa..7ad14bdfa292 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
>> @@ -30,6 +30,7 @@
>>   #include <linux/pagemap.h>
>>   #include <linux/pci.h>
>>   #include <linux/dma-buf.h>
>> +#include <linux/dma-fence-chain.h>
>>   #include <linux/dma-fence-unwrap.h>
>>   #include <linux/uaccess.h>
>>   #include <linux/pm_runtime.h>
>> @@ -1300,6 +1301,130 @@ int amdgpu_gem_list_handles_ioctl(struct 
>> drm_device *dev, void *data,
>>          return ret;
>>   }
>>
>> +/**
>> + * amdgpu_gem_copy_buffer_ioctl - copy buffer object content
>> + *
>> + * @dev: drm device pointer
>> + * @data: drm_amdgpu_gem_copy_buffer
>> + * @filp: drm file pointer
>> + *
>> + * Returns:
>> + * 0 for success, -errno for errors.
>> + */
>> +int amdgpu_gem_copy_buffer_ioctl(struct drm_device *dev, void *data,
>> +                                struct drm_file *filp)
>> +{
>> +       struct amdgpu_copy_mem src_mem = {}, dst_mem = {};
>> +       struct drm_amdgpu_gem_copy_buffer *args = data;
>> +       struct amdgpu_device *adev = drm_to_adev(dev);
>> +       struct drm_gem_object *src_gobj, *dst_gobj;
>> +       struct amdgpu_bo *src_bo, *dst_bo;
>> +       struct dma_fence *fence = NULL;
>> +       struct dma_fence_chain *chain;
>> +       struct drm_syncobj *syncobj;
>> +       struct drm_exec exec;
>> +       unsigned int e;
>> +       u64 end;
>> +       int r;
>> +
>> +       if (args->mbz)
>> +               return -EINVAL;
>> +
>> +       if (!args->syncobj_handle || !args->timeline_point)
>> +               return -EINVAL;
>> +
>> +       src_gobj = drm_gem_object_lookup(filp, args->src_handle);
>> +       if (!src_gobj)
>> +               return -ENOENT;
>> +
>> +       dst_gobj = drm_gem_object_lookup(filp, args->dst_handle);
>> +       if (!dst_gobj) {
>> +               r = -ENOENT;
>> +               goto err_dst;
>> +       }
>> +
>> +       syncobj = drm_syncobj_find(filp, args->syncobj_handle);
>> +       if (!syncobj) {
>> +               r = -EINVAL;
>> +               goto err_syncobj;
>> +       }
>> +
>> +       chain = dma_fence_chain_alloc();
>> +       if (!chain) {
>> +               r = -ENOMEM;
>> +               goto err_chain;
>> +       }
>> +
>> +       src_bo = gem_to_amdgpu_bo(src_gobj);
>> +       dst_bo = gem_to_amdgpu_bo(dst_gobj);
>> +
>> +       if (check_add_overflow(args->src_offset, args->copy_size, 
>> &end) ||
>> +           end > amdgpu_bo_size(src_bo)) {
>> +               r = -E2BIG;
>> +               goto err_sizes;
>> +       }
>> +
>> +       if (check_add_overflow(args->dst_offset, args->copy_size, 
>> &end) ||
>> +           end > amdgpu_bo_size(dst_bo)) {
>> +               r = -E2BIG;
>> +               goto err_sizes;
>> +       }
>> +
>> +       drm_exec_init(&exec, DRM_EXEC_INTERRUPTIBLE_WAIT, 0);
>> +
>> +       drm_exec_until_all_locked(&exec) {
>> +               r = drm_exec_prepare_obj(&exec, &src_bo->tbo.base, 1);
>> +               drm_exec_retry_on_contention(&exec);
>> +               if (r)
>> +                       goto err_unlock;
>> +
>> +               r = drm_exec_prepare_obj(&exec, &dst_bo->tbo.base, 1);
>> +               drm_exec_retry_on_contention(&exec);
>> +               if (r)
>> +                       goto err_unlock;
>> +       }
>> +
>> +       src_mem.bo = &src_bo->tbo;
>> +       src_mem.mem = src_bo->tbo.resource;
>> +       src_mem.offset = args->src_offset;
>> +       dst_mem.bo = &dst_bo->tbo;
>> +       dst_mem.mem = dst_bo->tbo.resource;
>> +       dst_mem.offset = args->dst_offset;
>> +
>> +       e = atomic_inc_return(&adev->mman.next_move_entity) %
>> +                             adev->mman.num_move_entities;
>> +
>> +       r = amdgpu_ttm_copy_mem_to_mem(adev, &adev- 
>> >mman.move_entities[e],
>> +                                      &src_mem, &dst_mem,
>> +                                      args->copy_size,
>> +                                      amdgpu_bo_encrypted(src_bo),
>> +                                      dst_bo->tbo.base.resv, &fence);
>> +       if (r) {
>> +               goto err_unlock;
>> +       } else if (!fence) {
>> +               r = -ENXIO;
>> +               goto err_unlock;
>> +       }
>> +
>> +       dma_resv_add_fence(src_bo->tbo.base.resv, fence, 
>> DMA_RESV_USAGE_BOOKKEEP);
>> +       dma_resv_add_fence(dst_bo->tbo.base.resv, fence, 
>> DMA_RESV_USAGE_BOOKKEEP);
>> +       drm_syncobj_add_point(syncobj, chain, fence, args- 
>> >timeline_point);
>> +       dma_fence_put(fence);
>> +
>> +err_unlock:
>> +       drm_exec_fini(&exec);
>> +err_sizes:
>> +       if (r)
>> +               dma_fence_chain_free(chain);
>> +err_chain:
>> +       drm_syncobj_put(syncobj);
>> +err_syncobj:
>> +       drm_gem_object_put(dst_gobj);
>> +err_dst:
>> +       drm_gem_object_put(src_gobj);
>> +       return r;
>> +}
>> +
>>   static unsigned int amdgpu_gem_align_pitch(struct amdgpu_device *adev,
>>                                             unsigned int width,
>>                                             unsigned int cpp,
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_gem.h
>> index 0e17d9fc665f..64529680fdad 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
>> @@ -71,6 +71,8 @@ int amdgpu_gem_list_handles_ioctl(struct drm_device 
>> *dev, void *data,
>>                                    struct drm_file *filp);
>>   int amdgpu_gem_list_contexts_ioctl(struct drm_device *dev, void *data,
>>                                     struct drm_file *filp);
>> +int amdgpu_gem_copy_buffer_ioctl(struct drm_device *dev, void *data,
>> +                                struct drm_file *filp);
>>
>>   int amdgpu_gem_metadata_ioctl(struct drm_device *dev, void *data,
>>                                  struct drm_file *filp);
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_ttm.c
>> index c1b972258e93..0254a006e2f1 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> @@ -308,13 +308,13 @@ static int amdgpu_ttm_map_buffer(struct 
>> amdgpu_ttm_buffer_entity *entity,
>>    *
>>    */
>>   __attribute__((nonnull))
>> -static int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
>> -                                     struct amdgpu_ttm_buffer_entity 
>> *entity,
>> -                                     const struct amdgpu_copy_mem *src,
>> -                                     const struct amdgpu_copy_mem *dst,
>> -                                     uint64_t size, bool tmz,
>> -                                     struct dma_resv *resv,
>> -                                     struct dma_fence **f)
>> +int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
>> +                              struct amdgpu_ttm_buffer_entity *entity,
>> +                              const struct amdgpu_copy_mem *src,
>> +                              const struct amdgpu_copy_mem *dst,
>> +                              uint64_t size, bool tmz,
>> +                              struct dma_resv *resv,
>> +                              struct dma_fence **f)
>>   {
>>          struct amdgpu_res_cursor src_mm, dst_mm;
>>          struct dma_fence *fence = NULL;
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_ttm.h
>> index 6967b5a06d20..0bdf28a00398 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>> @@ -276,4 +276,11 @@ void amdgpu_ttm_mmio_remap_free_sgt(struct device 
>> *dev,
>>                                      enum dma_data_direction dir,
>>                                      struct sg_table *sgt);
>>
>> +int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
>> +                              struct amdgpu_ttm_buffer_entity *entity,
>> +                              const struct amdgpu_copy_mem *src,
>> +                              const struct amdgpu_copy_mem *dst,
>> +                              uint64_t size, bool tmz,
>> +                              struct dma_resv *resv,
>> +                              struct dma_fence **f);
>>   #endif
>> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/ 
>> amdgpu_drm.h
>> index ac0e7811c389..8de748f37e2f 100644
>> --- a/include/uapi/drm/amdgpu_drm.h
>> +++ b/include/uapi/drm/amdgpu_drm.h
>> @@ -61,6 +61,7 @@ extern "C" {
>>   #define DRM_AMDGPU_PROC_OPTIONS                0x1A
>>   #define DRM_AMDGPU_UALINK_HANDLE       0x1B
>>   #define DRM_AMDGPU_GEM_LIST_CONTEXTS   0x1C
>> +#define DRM_AMDGPU_GEM_COPY_BUFFER     0x1D
>>
>>   #define DRM_IOCTL_AMDGPU_GEM_CREATE    DRM_IOWR(DRM_COMMAND_BASE + 
>> DRM_AMDGPU_GEM_CREATE, union drm_amdgpu_gem_create)
>>   #define DRM_IOCTL_AMDGPU_GEM_MMAP      DRM_IOWR(DRM_COMMAND_BASE + 
>> DRM_AMDGPU_GEM_MMAP, union drm_amdgpu_gem_mmap)
>> @@ -85,6 +86,7 @@ extern "C" {
>>   #define DRM_IOCTL_AMDGPU_PROC_OPTIONS  DRM_IOWR(DRM_COMMAND_BASE + 
>> DRM_AMDGPU_PROC_OPTIONS, struct drm_amdgpu_proc_options)
>>   #define DRM_IOCTL_AMDGPU_UALINK_HANDLE DRM_IOWR(DRM_COMMAND_BASE + 
>> DRM_AMDGPU_UALINK_HANDLE, union drm_amdgpu_ualink_handle)
>>   #define DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS DRM_IOWR(DRM_COMMAND_BASE 
>> + DRM_AMDGPU_GEM_LIST_CONTEXTS, struct drm_amdgpu_gem_list_contexts)
>> +#define DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER DRM_IOWR(DRM_COMMAND_BASE + 
>> DRM_AMDGPU_GEM_COPY_BUFFER, struct drm_amdgpu_gem_copy_buffer)
>>
>>   /**
>>    * DOC: memory domains
>> @@ -216,6 +218,17 @@ union drm_amdgpu_gem_create {
>>          struct drm_amdgpu_gem_create_out        out;
>>   };
>>
>> +struct drm_amdgpu_gem_copy_buffer {
>> +       __u32   src_handle;
>> +       __u32   dst_handle;
>> +       __u64   src_offset;
>> +       __u64   dst_offset;
>> +       __u64   copy_size;
>> +       __u32   syncobj_handle;
>> +       __u32   mbz;
>> +       __u64   timeline_point;
>> +};
>> +
>>   /** Opcode to create new residency list.  */
>>   #define AMDGPU_BO_LIST_OP_CREATE       0
>>   /** Opcode to destroy previously created residency list */
>> -- 
>> 2.56.0

