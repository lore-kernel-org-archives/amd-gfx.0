Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C336C606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 11:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Bb7t/5zn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62AE210FDA0;
	Tue, 15 Dec 2026 11:08:36 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A1EA10FDA0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 11:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=6RhGKG+2xIgsNkCuqouK4gbF75nfRLy+tQK5Q5ADD38=; t=1797332909; x=2112692909; 
 b=Bb7t/5znCNto4BBdLJPMavnBNd5/8ROAORRqNTTEg5+KMSDdOYeVjBARItrMWah4OiBeh6EjceI
 TIH7YXwj6RpNcT4XGvXXbi1xAPWkLNhkpC9qbkcIZkibzRWjkkgUReM48z+N2z4kNze1lbf2yQX+y
 TCGVG1q6Ghdpehuy+B3+kB4Ff26D4MWdTw5HK+xcnpAZG9IHOqE49JvdTwtGl/Drx/wiXcIL9o6O8
 Zl99D+SWHCsJgYF4M5h1N/H8y4B898/Sfuwb+dcX4LPJageJDvJ7+RCtnqLjz9mt8RG8Kr2vLeVDr
 AeiOac2agX+vV20Bvikt5PJDPQtbP5JAmmvQ==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xdQOS-00000006In1-16JC; Tue, 15 Dec 2026 12:08:28 +0100
Message-ID: <1256e37e-82fa-4cdd-8a56-1d940df7bf8d@igalia.com>
Date: Tue, 15 Dec 2026 11:08:27 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: fix userptr checks
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 zakaria.belkadi@inria.fr
Cc: alexander.deucher@amd.com, amd-gfx@lists.freedesktop.org,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
References: <20261215102414.1615620-1-christian.koenig@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261215102414.1615620-1-christian.koenig@amd.com>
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


On 15/12/2026 10:24, Christian König wrote:
> In most cases we need to check if the BO is an userptr and not if the
> mm_struct is available.
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 11 +++++------
>   1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> index fb518667bcaa..f8b21efe05a3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -239,12 +239,11 @@ static int amdgpu_gem_object_open(struct drm_gem_object *obj,
>   	struct amdgpu_fpriv *fpriv = file_priv->driver_priv;
>   	struct amdgpu_vm *vm = &fpriv->vm;
>   	struct amdgpu_bo_va *bo_va;
> -	struct mm_struct *mm;
>   	struct drm_exec exec;
>   	int r = 0;
>   
> -	mm = amdgpu_ttm_tt_get_usermm(abo->tbo.ttm);
> -	if (mm && mm != current->mm)
> +	if (amdgpu_ttm_tt_is_userptr(abo->tbo.ttm) &&
> +	    current->mm != amdgpu_ttm_tt_get_usermm(abo->tbo.ttm))
>   		return -EPERM;
>   
>   	if (abo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID &&
> @@ -386,7 +385,7 @@ static int amdgpu_gem_object_mmap(struct drm_gem_object *obj, struct vm_area_str
>   {
>   	struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
>   
> -	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm))
> +	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>   		return -EPERM;
>   	if (bo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)
>   		return -EPERM;
> @@ -656,7 +655,7 @@ int amdgpu_mode_dumb_mmap(struct drm_file *filp,
>   		return -ENOENT;
>   
>   	robj = gem_to_amdgpu_bo(gobj);
> -	if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm) ||
> +	if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm) ||
>   	    (robj->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)) {
>   		drm_gem_object_put(gobj);
>   		return -EPERM;
> @@ -1118,7 +1117,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
>   			r = -EINVAL;
>   			goto out_exec;
>   		}
> -		if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm)) {
> +		if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm)) {
>   			r = -EPERM;
>   			goto out_exec;
>   		}

There are also amdgpu_gem_prime_export and amdgpu_bo_pin. Rarly reject 
from amdgpu_gem_mmap_ioctl possibly also would not harm.

Regards,

Tvrtko

