Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F4B606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 09:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=eegD7e2E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BBAE10E2B1;
	Mon, 28 Dec 2026 09:43:41 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7919B10E05B;
 Mon, 28 Dec 2026 09:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=JmxNuou3sA7jZMACfXWIRJHm0gP2hzh2jXoAx1nQY7I=; t=1798451015; x=2113811015; 
 b=eegD7e2EogHoBfd+yUUe9CtDCYFbtuFsS1SxkEC/yKRStENN+Vusj6//VbqgDJBRrcZuBJGXzOB
 oIbKn7q/SraE4meJwABrDzzd/DpgblI0RnvmTM4+jSzqfDHQHT6h+j290f68kRXKSzWQxpfSEtCMC
 VxbdCuXcP+ZW+/K5YdDypmcxMihwpAOLhHCiLQIHGLLSydTjAKihSbO69RjhziQ1RnpQylNtf1z+4
 5T5gwtQdpJwJdgFhsePkwVtSB8Cvb/BQdogM0vO5JwkBhSKllYCIBNBY1fOE4DgzFsA0E9oqbKcAE
 lEZqS6Gs3KwZBe+l7pkOFPMqDCHFdIoUBQ0A==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xi7GO-0000000AfvM-409b; Mon, 28 Dec 2026 10:43:33 +0100
Message-ID: <bdb5fd0f-9628-454e-9251-d9060d286552@igalia.com>
Date: Mon, 28 Dec 2026 09:43:32 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: Gyula Sebok <gyula.sbk@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261225032700.373286-1-gyula.sbk@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261225032700.373286-1-gyula.sbk@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 25/12/2026 03:27, Gyula Sebok wrote:
> The bo list entries still hold the hmm range of each userptr BO. When two
> threads submit with the same list they overwrite and free each other's
> range, and we end up with a use-after-free or a NULL pointer dereference.
> 
> Fixes: a300c90f0090 ("drm/amdgpu: Remove the bo list mutex")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
> ---
> 
> Notes:
>      Tested on an RX 6900 XT in a VM, with KASAN and lockdep. My reproducer
>      crashed the unpatched kernel in all five runs, with the patch five runs
>      were clean. I can send the reproducer off-list.

Can you a include the call traces of the two threads hitting the race?

>      I also forced errors in amdgpu_cs_parser_bos() and amdgpu_cs_submit(), and
>      the list was still usable after each of them.
>      
>      Not a clean revert, amdgpu_cs_ioctl() frees the ranges on errors now and
>      the unlock has to come after that.
>      
>      I can move the fields into the parser instead if you prefer that.

Which fields would that be? You mean moving the local state from a 
shared object into each submit? That would be better in principle I 
think but without doing it I don't know how backportable it would be.

I assume the userptr checks cannot be moved a bit lower, until the dma 
reservation has locked all the objects due locking ordering issues?

The patch itself looks okay as a backportable fix, although now I see it 
also does not fix everything. The problem which I think predated 
a300c90f0090 was what it one userptr is on two bo lists. Then the 
userpage_invalidated check under the bo_list_mutex but *before* the 
dma-resv lock is/was also racy.

Maybe in the light of this it would make sense trying a proper/full fix 
to see how it would end up looking. I mean moving local useptr state 
from the bo list object into the parser object.

Regards,

Tvrtko

> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c | 2 ++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h | 3 +++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 5 +++++
>   3 files changed, 10 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
> index ce1d08f112a8..15b0a703fdc0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.c
> @@ -47,6 +47,7 @@ static void amdgpu_bo_list_free(struct kref *ref)
>   	amdgpu_bo_list_for_each_entry(e, list)
>   		amdgpu_bo_unref(&e->bo);
>   
> +	mutex_destroy(&list->bo_list_mutex);
>   	kvfree(list);
>   }
>   
> @@ -127,6 +128,7 @@ amdgpu_bo_list_create(struct amdgpu_device *adev, struct drm_file *filp,
>   
>   	trace_amdgpu_cs_bo_status(list->num_entries, total_size);
>   
> +	mutex_init(&list->bo_list_mutex);
>   	return list;
>   
>   error_free:
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
> index bde912150824..53ffe3d6af6e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h
> @@ -50,6 +50,9 @@ struct amdgpu_bo_list {
>   	unsigned first_userptr;
>   	unsigned num_entries;
>   
> +	/* protects range, user_invalidated and bo_va in the entries */
> +	struct mutex bo_list_mutex;
> +
>   	struct amdgpu_bo_list_entry entries[] __counted_by(num_entries);
>   };
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> index 71e2b83faa12..044b63a3e9c4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -911,6 +911,8 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
>   	else
>   		list = p->bo_list;
>   
> +	mutex_lock(&list->bo_list_mutex);
> +
>   	/* Get userptr backing pages. If pages are updated after registered
>   	 * in amdgpu_gem_userptr_ioctl(), amdgpu_cs_list_validate() will do
>   	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages
> @@ -1026,6 +1028,7 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_parser *p,
>   		amdgpu_hmm_range_free(e->range);
>   		e->range = NULL;
>   	}
> +	mutex_unlock(&list->bo_list_mutex);
>   	return r;
>   }
>   
> @@ -1405,6 +1408,7 @@ static int amdgpu_cs_submit(struct amdgpu_cs_parser *p,
>   	amdgpu_vm_move_to_lru_tail(p->adev, &fpriv->vm);
>   
>   	mutex_unlock(&p->adev->notifier_lock);
> +	mutex_unlock(&p->bo_list->bo_list_mutex);
>   	return 0;
>   }
>   
> @@ -1523,6 +1527,7 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
>   		amdgpu_hmm_range_free(e->range);
>   		e->range = NULL;
>   	}
> +	mutex_unlock(&parser.bo_list->bo_list_mutex);
>   error_fini:
>   	amdgpu_cs_parser_fini(&parser);
>   	return r;

