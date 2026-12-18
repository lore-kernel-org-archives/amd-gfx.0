Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2737606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=AOTuG8I7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 883EE113822;
	Fri, 18 Dec 2026 15:44:24 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CB5C1137F7
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=l+go5bDyTG2Z25WX1fooEB+qftDWga0C/M/s8VggQeg=; t=1797608658; x=2112968658; 
 b=AOTuG8I7wiaIqg5Zipdk17BL2wyQnmkGINIo4GMyZ0yW2FK2ZXW8dLl6bez8xR6sWZsbK75G6Dp
 69FyZKx6AQv3qjkVSGSXI0X7IAdz0aHDVf6dZTos+ZxE4o98ryVBLP6ytUYIL/U6bDfqd/JFf9Q3R
 GyjW3yYq9pkv2WOxSpYj5YMwu0ygImS4RuY07w0OzxartQcuyuXdxIGt/b7KGYMciszTKOEjcqIbr
 k0paQwv4gvHwcQtbJsCEJt4BAk3C9rb/moXt+NSREPGNjwtnspQhOmrDizBDUQr8F0Yv2dxWU/JI9
 2/nDD715FTx+O12onuNJdwz/0S76sGQrWWbA==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xea80-00000007pPZ-41qQ; Fri, 18 Dec 2026 16:44:17 +0100
Message-ID: <9e2c3486-12ff-4d16-8d25-aadd8d96a644@igalia.com>
Date: Fri, 18 Dec 2026 15:44:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] drm/amdgpu: Check for null ttm before some
 ttm_to_amdgpu_ttm_tt
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Zakaria <zakaria.belkadi@inria.fr>
References: <20261218142442.53824-1-tvrtko.ursulin@igalia.com>
 <20261218142442.53824-3-tvrtko.ursulin@igalia.com>
 <98d612a7-2137-4bed-826c-bbc4ad4b8b5f@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <98d612a7-2137-4bed-826c-bbc4ad4b8b5f@amd.com>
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


On 18/12/2026 15:09, Christian König wrote:
> On 12/18/26 15:24, Tvrtko Ursulin wrote:
>> A few functions which use ttm_to_amdgpu_ttm_tt apparently support NULL
>> input but only check it after calling ttm_to_amdgpu_ttm_tt to first
>> convert to the amdgpu_ttm_tt object. This is fine, as it will currently
>> not explode, because the member is the first element, but to make this
>> safe against future changes lets check for NULL ttm first.
>>
>> Alternatively a static assert that it is the first element is another
>> option but this seemed more obvious.
> 
> Yeah that is what I think we should do instead.

That doesn't prevent seeing code such as:

some_function()
{
	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);

	if (gtt == NULL)
		return NULL;

Maybe it is just me but I find it more difficult to process since one 
has to stop and think is this safe. Hence after this patch:

some_function()
{
	struct amdgpu_ttm_tt *gtt;

	if (!ttm)
		return NULL;

Super clear. Anyway, my 2c, your choice.

Tvrtko

>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>> Cc: Alex Deucher <alexander.deucher@amd.com>
>> Cc: Christian König <christian.koenig@amd.com>
>> Cc: Timur Kristóf <timur.kristof@gmail.com>
>> Cc: Zakaria <zakaria.belkadi@inria.fr>
>> ---
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 27 ++++++++++---------------
>>   1 file changed, 11 insertions(+), 16 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> index 5093317961d1..fe2c8a8aab9b 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> @@ -1374,15 +1374,13 @@ int amdgpu_ttm_tt_set_userptr(struct ttm_buffer_object *bo,
>>    */
>>   struct mm_struct *amdgpu_ttm_tt_get_usermm(struct ttm_tt *ttm)
>>   {
>> -	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
>> +	struct amdgpu_ttm_tt *gtt;
>>   
>> -	if (gtt == NULL)
>> +	if (!ttm)
>>   		return NULL;
>>   
>> -	if (gtt->usertask == NULL)
>> -		return NULL;
>> -
>> -	return gtt->usertask->mm;
>> +	gtt = ttm_to_amdgpu_ttm_tt(ttm);
>> +	return gtt->usertask ? gtt->usertask->mm : NULL;
>>   }
>>   
>>   /*
>> @@ -1393,15 +1391,16 @@ struct mm_struct *amdgpu_ttm_tt_get_usermm(struct ttm_tt *ttm)
>>   bool amdgpu_ttm_tt_affect_userptr(struct ttm_tt *ttm, unsigned long start,
>>   				  unsigned long end, unsigned long *userptr)
>>   {
>> -	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
>> +	struct amdgpu_ttm_tt *gtt;
>>   	unsigned long size;
>>   
>> -	if (gtt == NULL || !gtt->userptr)
>> +	if (!amdgpu_ttm_tt_is_userptr(ttm))
>>   		return false;
>>   
>>   	/* Return false if no part of the ttm_tt object lies within
>>   	 * the range
>>   	 */
>> +	gtt = ttm_to_amdgpu_ttm_tt(ttm);
>>   	size = (unsigned long)gtt->ttm.num_pages * PAGE_SIZE;
>>   	if (gtt->userptr > end || gtt->userptr + size <= start)
>>   		return false;
>> @@ -1417,12 +1416,7 @@ bool amdgpu_ttm_tt_affect_userptr(struct ttm_tt *ttm, unsigned long start,
>>    */
>>   bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm)
>>   {
>> -	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
>> -
>> -	if (gtt == NULL || !gtt->usertask)
>> -		return false;
>> -
>> -	return true;
>> +	return ttm && ttm_to_amdgpu_ttm_tt(ttm)->usertask;
>>   }
>>   #endif
>>   
>> @@ -1431,11 +1425,12 @@ bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm)
>>    */
>>   bool amdgpu_ttm_tt_is_readonly(struct ttm_tt *ttm)
>>   {
>> -	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
>> +	struct amdgpu_ttm_tt *gtt;
>>   
>> -	if (gtt == NULL)
>> +	if (!ttm)
>>   		return false;
>>   
>> +	gtt = ttm_to_amdgpu_ttm_tt(ttm);
>>   	return !!(gtt->userflags & AMDGPU_GEM_USERPTR_READONLY);
>>   }
>>   
> 

