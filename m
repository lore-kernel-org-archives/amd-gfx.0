Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CB2606A32F
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 14:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Q5d64hkV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94B1F11345F;
	Fri, 11 Dec 2026 14:40:11 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE1C110ECF3
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 14:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=BbKZBgDG8hz0h08T3GKYS3ao3wAC4GHpDIjjte93JK4=; t=1797000001; x=2112360001; 
 b=Q5d64hkVO25WU/jJAdsTC994sj3YYdMmeQgp1m8IM8h26og2LbxYHNWqf0j+f9hN4v68hVtTLha
 MgbMZHlIO9XAnYmYP27bu/sXZSKmKwVySKwbA6Axv3H8+URhjP6UwAxWKplnIckQVpKb+veLHiB3E
 1jxj4OdyLgLnMo9VpZA1r86ad5nYwt3jPP0FJexzSyc4JWA3D411EQLC2rMgyqw7k9GjF1ehZ6QEk
 jjQvCHClM76eFk0jde7RbBjiYXOa/TacCxrTpxe/Usvu3kOXmN9Eu6fzx1O05QPDWhVxUtC4gQg4M
 hnLmvBit5iWzz97yu0SIL6nUm+P49J3YNoqQ==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xc1my-00000004tXg-1VVd; Fri, 11 Dec 2026 15:40:00 +0100
Message-ID: <c9611a52-20b3-49db-84dc-ec388446147c@igalia.com>
Date: Fri, 11 Dec 2026 14:39:59 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/7] drm/amdgpu: Extend amdgpu_ttm_tt_get_userptr() to
 return flags
To: "Kuehling, Felix" <felix.kuehling@amd.com>, amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
 <20261209171337.57970-4-tvrtko.ursulin@igalia.com>
 <65f2a775-ae0f-4ade-b0f9-3a1d99ad214e@igalia.com>
 <78c6b40b-f22f-4ab3-88d9-8fcd156ffb77@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <78c6b40b-f22f-4ab3-88d9-8fcd156ffb77@amd.com>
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


On 10/12/2026 19:11, Kuehling, Felix wrote:
> On 2026-12-10 12:51, Tvrtko Ursulin wrote:
>>
>> FWIW given sashiko found bugs relating to unlocked 
>> amdgpu_ttm_tt_get_userptr() access later in my series, I feel into the 
>> rabbit hole of trying to clean up how amdgpu handles the "is this an 
>> userptr" question. There seems to be a lot of confusion there and a 
>> genuine sashiko concern that userptr object should never be able to 
>> transition to a non-userptr object (existing race it seems). So I will 
>> try to convert this, and many call sites, to check immutable flag. 
>> Plus replace recording of the usertask with a mm reference.
>>
>> One question is regarding object internal flags, currently 
>> AMDGPU_AMDKFD_CREATE_USERPTR_BO can leak out to userspace via 
>> AMDGPU_GEM_OP_GET_GEM_CREATE_INFO. Any concerns if I filter it out? 
>> Since I plan to add another internal flag into that "reverse" namespace.
> 
> I'm OK with that, but I'm not the authority for GEM APIs. FWIW, it seems 
> AMDGPU_AMDKFD_CREATE_USERPTR_BO isn't used any more, so we could just 
> get rid of that.

And I am not an authority on kfd. :) It does set the flag on objects 
created via its ioctls. Can those objects be queried via 
AMDGPU_GEM_OP_GET_GEM_CREATE_INFO? If yes then the flag can reach 
userspace. If not then we could remove it.

Regards,

Tvrtko

>> On 09/12/2026 17:13, Tvrtko Ursulin wrote:
>>> Extend amdgpu_ttm_tt_get_userptr() to also return userptr creation flags
>>> so those can be queried from a subsequent patch.
>>>
>>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>>> Suggested-by: Christian König <christian.koenig@amd.com>
>>> Reviewed-by: Christian König <christian.koenig@amd.com>
>>> ---
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c  | 6 ++++--
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h  | 2 +-
>>>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 4 +++-
>>>   3 files changed, 8 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/ 
>>> drm/amd/amdgpu/amdgpu_ttm.c
>>> index 5093317961d1..89ac07d455d9 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>>> @@ -1315,10 +1315,11 @@ static void amdgpu_ttm_tt_unpopulate(struct 
>>> ttm_device *bdev,
>>>    * task
>>>    *
>>>    * @tbo: The ttm_buffer_object that contains the userptr
>>> - * @user_addr:  The returned value
>>> + * @user_addr: Returned userptr address
>>> + * @user_flags: Returned userptr flags
>>>    */
>>>   int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
>>> -                  uint64_t *user_addr)
>>> +                  uint64_t *user_addr, uint32_t *user_flags)
>>>   {
>>>       struct amdgpu_ttm_tt *gtt;
>>>   @@ -1327,6 +1328,7 @@ int amdgpu_ttm_tt_get_userptr(const struct 
>>> ttm_buffer_object *tbo,
>>>         gtt = (void *)tbo->ttm;
>>>       *user_addr = gtt->userptr;
>>> +    *user_flags = gtt->userflags;
>>>       return 0;
>>>   }
>>>   diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/ 
>>> drm/amd/amdgpu/amdgpu_ttm.h
>>> index 19b2389a65f4..66358e1fdeaf 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
>>> @@ -254,7 +254,7 @@ static inline u64 
>>> amdgpu_gtt_node_to_byte_offset(const struct drm_mm_node *gtt_n
>>>     void amdgpu_ttm_tt_set_user_pages(struct ttm_tt *ttm, struct 
>>> amdgpu_hmm_range *range);
>>>   int amdgpu_ttm_tt_get_userptr(const struct ttm_buffer_object *tbo,
>>> -                  uint64_t *user_addr);
>>> +                  uint64_t *user_addr, uint32_t *user_flags);
>>>   int amdgpu_ttm_tt_set_userptr(struct ttm_buffer_object *bo,
>>>                     uint64_t addr, uint32_t flags);
>>>   bool amdgpu_ttm_tt_has_userptr(struct ttm_tt *ttm);
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/ 
>>> drm/amd/amdkfd/kfd_chardev.c
>>> index 0548834cebab..6adbd6c5c19c 100644
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>>> @@ -2126,6 +2126,7 @@ static int criu_checkpoint_bos(struct 
>>> kfd_process *p,
>>>               struct kfd_criu_bo_bucket *bo_bucket;
>>>               struct kfd_criu_bo_priv_data *bo_priv;
>>>               int i, dev_idx = 0;
>>> +            u32 user_flags;
>>>                 kgd_mem = (struct kgd_mem *)mem;
>>>               dumper_bo = kgd_mem->bo;
>>> @@ -2148,7 +2149,8 @@ static int criu_checkpoint_bos(struct 
>>> kfd_process *p,
>>>                 if (bo_bucket->alloc_flags & 
>>> KFD_IOC_ALLOC_MEM_FLAGS_USERPTR) {
>>>                   ret = amdgpu_ttm_tt_get_userptr(&dumper_bo->tbo,
>>> -                                &bo_priv->user_addr);
>>> +                                &bo_priv->user_addr,
>>> +                                &user_flags);
>>>                   if (ret) {
>>>                       pr_err("Failed to obtain user address for user- 
>>> pointer bo\n");
>>>                       goto exit;
>>

