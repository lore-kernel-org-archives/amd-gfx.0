Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19930606A338
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=KLggbsZW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0A7710E4BC;
	Wed,  9 Dec 2026 09:27:42 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8B4310E4BC
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=h3nWfMBUGPPuqbyARl2Vu+s4M51+ir4KH4IhExIe+Vc=; t=1796808455; x=2112168455; 
 b=KLggbsZW8KhfHV6BZn0G+VnKv/Ypclpc0fZ8gjd6ha9nelwU6yP3K7WlYXW1dvaogUF0Zi8+e7k
 2eZZVrWr7l4xmTl1fJe8C9ZfFMlgift+FZKQE5fM2SOZ+ef10hUzMA1GiCqeRx8OKHUCt9R2aCjoY
 MWXF5xrcDGtBPEW35OpjqITAbmYv98XCMe3ElqpRTV2CtJ2qSJka7aNQxwLsrbO1wm+oQBybD9HiR
 XHZ2ikXXfKy/HHO7nb4dEEDfiGa0Z3Cbb4QpMOWPiPMwc5dcABQUjxWSGFE9hduKqTpImBstbRbKw
 FyAQLsrI0BRIcHJ26HtDs/r2kUScEoJId07w==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xbDxW-00000003qE6-0Udg; Wed, 09 Dec 2026 10:27:34 +0100
Message-ID: <3bc91e45-7631-4ed2-860d-5420db62db9f@igalia.com>
Date: Wed, 9 Dec 2026 09:27:33 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 5/7] drm/amdgpu: Add a new ioctl for listing client
 contexts
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 "Prosyak, Vitaly" <Vitaly.Prosyak@amd.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-6-tvrtko.ursulin@igalia.com>
 <3e80d6e9-0643-457a-9f00-23fe8c1c815b@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <3e80d6e9-0643-457a-9f00-23fe8c1c815b@amd.com>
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


On 09/12/2026 09:19, Christian König wrote:
> On 12/8/26 16:09, Tvrtko Ursulin wrote:
>> Similar in principle to DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES, we need a new
>> ioctl to list any contexts created by the client.
>>
>> Lets add it as DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS, and the respective uapi
>> data structures.
>>
>> Structures contain all information required to re-create the context,
>> modulo the handle id replication, which will be handled in a following
>> patch.
>>
>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>> Cc: David Francis <David.Francis@amd.com>
> 
> This patch and #7 look good to me while skimming over them, but please work together with Vitaly to come up with IGT test cases for the new uAPI.
> 
> After the problems with the DRM GEM handle patch I think that this is a must have.

Already there:

https://lore.kernel.org/igt-dev/20261208151818.40598-1-tvrtko.ursulin@igalia.com/T/#mf38b834ded49a429629d585afe6307d0ac7731dd

sashiko however found a bunch of bugs in this series, from patches 2 and 
5-7, so expect a respin.

Tvrtko

>> ---
>> v2:
>>   * Use correct total when copying out entries.
>>   * Clarify flags in uapi kerneldoc.
>> ---
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 103 ++++++++++++++++++++++++
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |   3 +-
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h |   2 +
>>   include/uapi/drm/amdgpu_drm.h           |  31 +++++++
>>   4 files changed, 138 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
>> index 1a6985283acc..9273dc4639e3 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
>> @@ -722,6 +722,109 @@ int amdgpu_ctx_ioctl(struct drm_device *dev, void *data,
>>   	return r;
>>   }
>>   
>> +/**
>> + * amdgpu_gem_list_contexts_ioctl - get information about clients contexts
>> + *
>> + * @dev: drm device pointer
>> + * @data: drm_amdgpu_gem_list_handles
>> + * @filp: drm file pointer
>> + *
>> + * Returns:
>> + * 0 for success, -errno for errors.
>> + */
>> +int amdgpu_gem_list_contexts_ioctl(struct drm_device *dev, void *data,
>> +				   struct drm_file *filp)
>> +{
>> +	struct drm_amdgpu_gem_list_contexts *args = data;
>> +	struct drm_amdgpu_gem_list_contexts_entry *contexts;
>> +	struct amdgpu_fpriv *fpriv = filp->driver_priv;
>> +	struct amdgpu_ctx_mgr *mgr = &fpriv->ctx_mgr;
>> +	struct amdgpu_device *adev = mgr->adev;
>> +	unsigned long id, idx = 0, num = 0;
>> +	struct amdgpu_ctx *ctx;
>> +	int ret = 0;
>> +
>> +	if (args->padding)
>> +		return -EINVAL;
>> +
>> +	xa_for_each(&mgr->ctx_handles, id, ctx)
>> +		num++;
>> +
>> +	if (num == 0 || args->num_contexts < num) {
>> +		args->num_contexts = num;
>> +		return 0;
>> +	}
>> +
>> +	contexts = kvzalloc_objs(*contexts, num);
>> +	if (!contexts)
>> +		return -ENOMEM;
>> +
>> +	xa_lock(&mgr->ctx_handles);
>> +	xa_for_each(&mgr->ctx_handles, id, ctx) {
>> +		struct drm_amdgpu_gem_list_contexts_entry *context;
>> +		enum amd_dpm_forced_level level;
>> +
>> +		if (idx >= num) {
>> +			ret = -EAGAIN;
>> +			break;
>> +		}
>> +
>> +		kref_get(&ctx->refcount);
>> +		xa_unlock(&mgr->ctx_handles);
>> +
>> +		context = &contexts[idx];
>> +
>> +		context->handle = id;
>> +		context->flags = 0;
>> +		context->init_priority = ctx->init_priority;
>> +		context->override_priority = ctx->override_priority;
>> +
>> +		mutex_lock(&adev->pm.stable_pstate_ctx_lock);
>> +		if (ctx == adev->pm.stable_pstate_ctx) {
>> +			level = amdgpu_dpm_get_performance_level(adev);
>> +
>> +			switch (level) {
>> +			case AMD_DPM_FORCED_LEVEL_AUTO:
>> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_NONE;
>> +				break;
>> +			case AMD_DPM_FORCED_LEVEL_PROFILE_STANDARD:
>> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_STANDARD;
>> +				break;
>> +			case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_SCLK:
>> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_MIN_SCLK;
>> +				break;
>> +			case AMD_DPM_FORCED_LEVEL_PROFILE_MIN_MCLK:
>> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_MIN_MCLK;
>> +				break;
>> +			case AMD_DPM_FORCED_LEVEL_PROFILE_PEAK:
>> +				context->pstate_flags = AMDGPU_CTX_STABLE_PSTATE_PEAK;
>> +				break;
>> +			default:
>> +				ret = -EIO;
>> +				break;
>> +			};
>> +
>> +		}
>> +		mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
>> +
>> +		idx++;
>> +		amdgpu_ctx_put(ctx);
>> +		xa_lock(&mgr->ctx_handles);
>> +	}
>> +	xa_unlock(&mgr->ctx_handles);
>> +
>> +	args->num_contexts = idx;
>> +
>> +	if (!ret)
>> +		if (copy_to_user(u64_to_user_ptr(args->contexts), contexts,
>> +				 idx * sizeof(*contexts)))
>> +			ret = -EFAULT;
>> +
>> +	kvfree(contexts);
>> +
>> +	return ret;
>> +}
>> +
>>   struct amdgpu_ctx *amdgpu_ctx_get(struct amdgpu_fpriv *fpriv, uint32_t id)
>>   {
>>   	struct amdgpu_ctx *ctx;
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> index 9c1400872006..467e3a005c75 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> @@ -3205,7 +3205,8 @@ const struct drm_ioctl_desc amdgpu_ioctls_kms[] = {
>>   	DRM_IOCTL_DEF_DRV(AMDGPU_USERQ_WAIT, amdgpu_userq_wait_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>   	DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_HANDLES, amdgpu_gem_list_handles_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>   	DRM_IOCTL_DEF_DRV(AMDGPU_PROC_OPTIONS, amdgpu_proc_options_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>> -	DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW)
>> +	DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>> +	DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_CONTEXTS, amdgpu_gem_list_contexts_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>>   };
>>   
>>   static const struct drm_driver amdgpu_kms_driver = {
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
>> index 718ffe2290f2..811893872da0 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
>> @@ -66,6 +66,8 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
>>   			struct drm_file *filp);
>>   int amdgpu_gem_list_handles_ioctl(struct drm_device *dev, void *data,
>>   				  struct drm_file *filp);
>> +int amdgpu_gem_list_contexts_ioctl(struct drm_device *dev, void *data,
>> +				   struct drm_file *filp);
>>   
>>   int amdgpu_gem_metadata_ioctl(struct drm_device *dev, void *data,
>>   				struct drm_file *filp);
>> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
>> index cf2f78f3878d..fd057ba94029 100644
>> --- a/include/uapi/drm/amdgpu_drm.h
>> +++ b/include/uapi/drm/amdgpu_drm.h
>> @@ -60,6 +60,7 @@ extern "C" {
>>   #define DRM_AMDGPU_GEM_LIST_HANDLES	0x19
>>   #define DRM_AMDGPU_PROC_OPTIONS		0x1A
>>   #define DRM_AMDGPU_UALINK_HANDLE	0x1B
>> +#define DRM_AMDGPU_GEM_LIST_CONTEXTS	0x1C
>>   
>>   #define DRM_IOCTL_AMDGPU_GEM_CREATE	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_CREATE, union drm_amdgpu_gem_create)
>>   #define DRM_IOCTL_AMDGPU_GEM_MMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_MMAP, union drm_amdgpu_gem_mmap)
>> @@ -83,6 +84,7 @@ extern "C" {
>>   #define DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_LIST_HANDLES, struct drm_amdgpu_gem_list_handles)
>>   #define DRM_IOCTL_AMDGPU_PROC_OPTIONS	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_PROC_OPTIONS, struct drm_amdgpu_proc_options)
>>   #define DRM_IOCTL_AMDGPU_UALINK_HANDLE DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_UALINK_HANDLE, union drm_amdgpu_ualink_handle)
>> +#define DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_LIST_CONTEXTS, struct drm_amdgpu_gem_list_contexts)
>>   
>>   /**
>>    * DOC: memory domains
>> @@ -888,6 +890,35 @@ struct drm_amdgpu_gem_list_handles_entry {
>>   	};
>>   };
>>   
>> +struct drm_amdgpu_gem_list_contexts {
>> +	/* User pointer to array of drm_amdgpu_gem_list_contexts_entry */
>> +	__u64 contexts;
>> +
>> +	/* Size of the contexts buffer / Number of contexts in the client (if larger than size of buffer, must retry) */
>> +	__u32 num_contexts;
>> +
>> +	__u32 padding;
>> +};
>> +
>> +struct drm_amdgpu_gem_list_contexts_entry {
>> +	/* gem context handle */
>> +	__u32 handle;
>> +
>> +	/* struct drm_amdgpu_ctx_in.flags needed to recreate the context */
>> +	__u32 flags;
>> +
>> +	/* context initial priority */
>> +	__s32 init_priority;
>> +
>> +	/* context override priority */
>> +	__s32 override_priority;
>> +
>> +	/* pstate flags */
>> +	__u32 pstate_flags;
>> +
>> +	__u32 padding;
>> +};
>> +
>>   #define AMDGPU_VA_OP_MAP			1
>>   #define AMDGPU_VA_OP_UNMAP			2
>>   #define AMDGPU_VA_OP_CLEAR			3
> 

