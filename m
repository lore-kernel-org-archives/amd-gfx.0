Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513B9606A32F
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 15:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gnAoJrqI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECB9A1123A1;
	Wed,  9 Dec 2026 15:40:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 777A51123A1;
 Wed,  9 Dec 2026 15:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796830844; x=1828366844;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=gPWn7iEZQM7nmQgl8yCnHNmt345uNCASFcBciLqMYRE=;
 b=gnAoJrqIEccHiAsd/+Nx1rgmHHFS/kYfAMiZ3XWdKgzjmuKHgGGwAehW
 ndHUvnMd6ZuJW5iHzocPbx06duhLwUOYurXwfUIgTWlJ01nNM6otGnQyN
 oufgit5lc04CdFZbpyFGFoq7pNQlbp2IB16LRxI7CGoRQJcBjcnPGqlCx
 wFFwBvz6EMyCR9abkBkxekyH9Ghiyjrb1yyQ/RFGJDb+90khM50pUYVGM
 NQDyNhYpF1n2G+zHcTJAYrAUdjjh7E9Bcq+TOauNPvmbjlLoTuIfXfesc
 2vPMWfQfQv0CdnNtoga26mAjRSOl8I4c0NjsxyOAm6Kz1iuIxGZcypMJN g==;
X-CSE-ConnectionGUID: U0bodDsPRqCyiuFQ65EeIA==
X-CSE-MsgGUID: MorgosasSAyg9gvSRjSExA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5746384"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5746384"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 07:40:43 -0800
X-CSE-ConnectionGUID: TRXfIVpDQ5GSpWqr5qDXpg==
X-CSE-MsgGUID: kvfLzPhxSR+e04bF3qFFNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17244090"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.245.95])
 ([10.245.245.95])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 07:40:41 -0800
Message-ID: <864e6035-cdc2-4582-aa6e-89fa72ef06d2@intel.com>
Date: Wed, 9 Dec 2026 15:40:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpu/buddy: clear only the dirty parts of mixed blocks
To: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
Cc: christian.koenig@amd.com, alexander.deucher@amd.com
References: <20261209111536.253063-1-Arunpravin.PaneerSelvam@amd.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261209111536.253063-1-Arunpravin.PaneerSelvam@amd.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 11:15, Arunpravin Paneer Selvam wrote:
> When a partially clear (mixed) block is allocated, save its dirty ranges
> on the block so drivers clear only those instead of the whole block. The
> ranges are counted first and stored in an exact-size array, so there is
> no fixed limit. If the allocation fails, the whole block is cleared.
> 
> Only the dirty ranges of a mixed block are cleared and nothing is cleared
> twice.
> 
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Christian König <christian.koenig@amd.com>
> Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

Makes sense. You have say re-merged 64G page, and perhaps most is 
already cleared, but driver can only take action on something fully 
clear, so here we want to expose the extent info which gives the exact 
dirty tracking for that page?

Could we just mostly re-use the extents for this? So put a link in the 
extent and just turn that into a list of dirty extents? Then have 
something like for_each_dirty(block, &range) API, which just loops 
through that list or something?

As very rough POC: 
https://gitlab.freedesktop.org/mwa/kernel/-/commit/eec8e7c126d9c5c0f70ea6ebefa594819d98dc5e

Thoughts?

> ---
>   drivers/gpu/buddy.c                           | 98 +++++++++++++++----
>   .../gpu/drm/amd/amdgpu/amdgpu_res_cursor.h    | 44 +++++++++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       | 14 ++-
>   include/linux/gpu_buddy.h                     | 31 ++++++
>   4 files changed, 164 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af9..e8b857447fa769 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c
> @@ -173,6 +173,18 @@ next_extent(struct gpu_dirty_tracker *dirty_tracker, u64 offset)
>   	return dirty_extent;
>   }
>   
> +static struct gpu_dirty_extent *
> +first_overlap_extent(struct gpu_dirty_tracker *dirty_tracker, u64 start)
> +{
> +	struct gpu_dirty_extent *dirty_extent;
> +
> +	dirty_extent = prev_extent(dirty_tracker, start + 1);
> +	if (!dirty_extent || dirty_extent->end <= start)
> +		dirty_extent = next_extent(dirty_tracker, start);
> +
> +	return dirty_extent;
> +}
> +
>   static void insert_extent(struct gpu_dirty_tracker *dirty_tracker,
>   			  struct gpu_dirty_extent *dirty_extent)
>   {
> @@ -292,16 +304,17 @@ static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker
>    * the removed range falls strictly inside it.
>    */
>   static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_tracker,
> -					   u64 start, u64 size)
> +					   u64 start, u64 size,
> +					   struct gpu_dirty_range *out,
> +					   unsigned int cap)
>   {
>   	struct gpu_dirty_extent *dirty_extent, *next;
>   	u64 end = start + size;
> +	unsigned int i = 0;
>   
>   	gpu_buddy_assert(size);
>   
> -	dirty_extent = prev_extent(dirty_tracker, start + 1);
> -	if (!dirty_extent)
> -		dirty_extent = next_extent(dirty_tracker, start);
> +	dirty_extent = first_overlap_extent(dirty_tracker, start);
>   
>   	while (dirty_extent && dirty_extent->start < end) {
>   		struct rb_node *next_node = rb_next(&dirty_extent->rb);
> @@ -313,10 +326,10 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
>   		else
>   			next = NULL;
>   
> -		/* Skip a non-overlapping neighbour returned by prev_extent(). */
> -		if (extent_end <= start) {
> -			dirty_extent = next;
> -			continue;
> +		if (out && i < cap) {
> +			out[i].start = max(extent_start, start);
> +			out[i].end = min(extent_end, end);
> +			i++;
>   		}
>   
>   		if (extent_start < start && extent_end > end) {
> @@ -368,6 +381,24 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
>   	}
>   }
>   
> +static unsigned int gpu_dirty_tracker_count(struct gpu_dirty_tracker *dirty_tracker,
> +					    u64 start, u64 size)
> +{
> +	struct gpu_dirty_extent *dirty_extent;
> +	u64 end = start + size;
> +	unsigned int n = 0;
> +
> +	dirty_extent = first_overlap_extent(dirty_tracker, start);
> +
> +	while (dirty_extent && dirty_extent->start < end) {
> +		n++;
> +		dirty_extent = rb_entry_safe(rb_next(&dirty_extent->rb),
> +					     struct gpu_dirty_extent, rb);
> +	}
> +
> +	return n;
> +}
> +
>   static enum gpu_block_state
>   gpu_dirty_range_state(struct gpu_dirty_tracker *dirty_tracker,
>   		      u64 start, u64 size)
> @@ -613,9 +644,38 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
>   static void gpu_block_free(struct gpu_buddy *mm,
>   			   struct gpu_buddy_block *block)
>   {
> +	kfree(block->dirty_ranges);
>   	kmem_cache_free(slab_blocks, block);
>   }
>   
> +static void gpu_buddy_remove_dirty(struct gpu_buddy *mm,
> +				   struct gpu_buddy_block *block)
> +{
> +	u64 start = gpu_buddy_block_offset(block);
> +	u64 size = gpu_buddy_block_size(mm, block);
> +	struct gpu_dirty_range *ranges = NULL;
> +	unsigned int num_ranges = 0;
> +
> +	if (gpu_buddy_block_is_clear(block))
> +		return;
> +
> +	if (block->has_clear) {
> +		num_ranges = gpu_dirty_tracker_count(&mm->dirty, start, size);
> +		if (num_ranges)
> +			ranges = kmalloc_array(num_ranges, sizeof(*ranges),
> +					       GFP_KERNEL);
> +	}
> +
> +	gpu_dirty_tracker_remove_range(&mm->dirty, start, size, ranges,
> +				       num_ranges);
> +
> +	if (!ranges)
> +		return;
> +
> +	block->dirty_ranges = ranges;
> +	block->num_dirty_ranges = num_ranges;
> +}
> +
>   static struct gpu_buddy_block *
>   rbtree_get_free_block(const struct rb_node *node)
>   {
> @@ -758,6 +818,10 @@ static void __mark_free(struct gpu_buddy *mm,
>   			struct gpu_buddy_block *block,
>   			enum gpu_block_state block_state)
>   {
> +	kfree(block->dirty_ranges);
> +	block->dirty_ranges = NULL;
> +	block->num_dirty_ranges = 0;
> +
>   	if (gpu_buddy_block_is_allocated(block))
>   		mm->used_scoreboard[gpu_buddy_block_order(block)]--;
>   
> @@ -1634,18 +1698,12 @@ static int __alloc_range(struct gpu_buddy *mm,
>   
>   		if (contains(start, end, block_start, block_end)) {
>   			if (gpu_buddy_block_is_free(block)) {
> -				u64 block_offset;
>   				u64 block_size;
>   
>   				block_size = gpu_buddy_block_size(mm, block);
> -				block_offset = gpu_buddy_block_offset(block);
> -
> -				if (!gpu_buddy_block_is_clear(block))
> -					gpu_dirty_tracker_remove_range(&mm->dirty,
> -								       block_offset,
> -								       block_size);
> -
> +				gpu_buddy_remove_dirty(mm, block);
>   				mark_allocated(mm, block);
> +
>   				total_allocated += block_size;
>   				mm->avail -= block_size;
>   
> @@ -1901,7 +1959,8 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>   		if (!was_clear) {
>   			gpu_dirty_tracker_remove_range(&mm->dirty,
>   						       gpu_buddy_block_offset(block),
> -						       gpu_buddy_block_size(mm, block));
> +						       gpu_buddy_block_size(mm, block),
> +						       NULL, 0);
>   		}
>   		if (was_clear)
>   			block->header |= GPU_BUDDY_HEADER_CLEAR;
> @@ -2112,10 +2171,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
>   			goto err_free;
>   		} while (1);
>   
> -		if (!gpu_buddy_block_is_clear(block))
> -			gpu_dirty_tracker_remove_range(&mm->dirty,
> -						       gpu_buddy_block_offset(block),
> -						       gpu_buddy_block_size(mm, block));
> +		gpu_buddy_remove_dirty(mm, block);
>   
>   		mark_allocated(mm, block);
>   		mm->avail -= gpu_buddy_block_size(mm, block);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
> index 6650b1194c0f2c..e9a1f27ae3c346 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
> @@ -192,4 +192,48 @@ static inline bool amdgpu_res_cleared(struct amdgpu_res_cursor *cur)
>   	return true;
>   }
>   
> +/**
> + * amdgpu_res_next_dirty - find the next dirty range
> + *
> + * @cur: the cursor to check
> + * @skip: returns the number of clean bytes to skip from @cur
> + * @len: returns the number of dirty bytes after @skip, 0 if none
> + *
> + * Find the next range at @cur that needs clearing, using the dirty ranges
> + * stored by the buddy allocator. The whole node is dirty if none are stored.
> + */
> +static inline void amdgpu_res_next_dirty(struct amdgpu_res_cursor *cur,
> +					 u64 *skip, u64 *len)
> +{
> +	const struct gpu_dirty_range *ranges;
> +	unsigned int num_ranges, i;
> +
> +	*skip = 0;
> +	*len = cur->size;
> +
> +	if (cur->mem_type != TTM_PL_VRAM)
> +		return;
> +
> +	ranges = gpu_buddy_block_dirty_ranges(cur->node, &num_ranges);
> +	if (!ranges)
> +		return;
> +
> +	for (i = 0; i < num_ranges; i++) {
> +		if (ranges[i].end <= cur->start)
> +			continue;
> +		if (ranges[i].start >= cur->start + cur->size)
> +			break;
> +		if (ranges[i].start > cur->start) {
> +			*skip = ranges[i].start - cur->start;
> +			*len = 0;
> +		} else {
> +			*len = min_t(u64, ranges[i].end - cur->start, cur->size);
> +		}
> +		return;
> +	}
> +
> +	*skip = cur->size;
> +	*len = 0;
> +}
> +
>   #endif
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index 30ec5cb9ddf5c4..bab8230d4ee771 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -2684,16 +2684,26 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
>   
>   	mutex_lock(&entity->lock);
>   	while (dst.remaining) {
> +		u64 cur_size, to, skip, len;
>   		struct dma_fence *next;
> -		uint64_t cur_size, to;
>   
>   		if (consider_clear_status && amdgpu_res_cleared(&dst)) {
>   			amdgpu_res_next(&dst, dst.size);
>   			continue;
>   		}
>   
> +		/* Only clear the dirty parts of a partially clear block */
> +		skip = 0;
> +		len = dst.size;
> +		if (consider_clear_status)
> +			amdgpu_res_next_dirty(&dst, &skip, &len);
> +		if (!len) {
> +			amdgpu_res_next(&dst, skip);
> +			continue;
> +		}
> +
>   		/* Never fill more than 256MiB at once to avoid timeouts */
> -		cur_size = min(dst.size, 256ULL << 20);
> +		cur_size = min(len, 256ULL << 20);
>   
>   		r = amdgpu_ttm_map_buffer(entity, &bo->tbo, bo->tbo.resource, &dst,
>   					  0, false, &cur_size, &to, &vm_needs_flush, false);
> diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
> index 8037f5a0feb137..bd5a943fd01fbc 100644
> --- a/include/linux/gpu_buddy.h
> +++ b/include/linux/gpu_buddy.h
> @@ -78,6 +78,19 @@ enum gpu_block_state {
>   	GPU_BLOCK_CLEAR = 2,
>   };
>   
> +/**
> + * struct gpu_dirty_range - a dirty address range inside an allocated block
> + *
> + * A dirty range of a partially clear block that the driver must clear.
> + *
> + * @start: absolute start address of the range
> + * @end: absolute end address of the range
> + */
> +struct gpu_dirty_range {
> +	u64 start;
> +	u64 end;
> +};
> +
>   /**
>    * struct gpu_buddy_block - Block within a buddy allocator
>    *
> @@ -146,6 +159,8 @@ struct gpu_buddy_block {
>   	 * GPU_BUDDY_NO_FREE_ORDER if none. Protected by the driver lock.
>   	 */
>   	s8 subtree_max_free_order;
> +	unsigned int num_dirty_ranges;
> +	struct gpu_dirty_range *dirty_ranges;
>   };
>   
>   #define GPU_BUDDY_NO_FREE_ORDER (-1)
> @@ -153,6 +168,22 @@ struct gpu_buddy_block {
>   /* Order-zero must be at least SZ_4K */
>   #define GPU_BUDDY_MAX_ORDER (63 - 12)
>   
> +/**
> + * gpu_buddy_block_dirty_ranges - dirty sub-ranges of an allocated block
> + * @block: allocated block
> + * @num_ranges: returns the number of entries
> + *
> + * Returns the dirty ranges of a partially clear block, or NULL if none
> + * are stored. In that case a dirty block must be cleared entirely.
> + */
> +static inline const struct gpu_dirty_range *
> +gpu_buddy_block_dirty_ranges(const struct gpu_buddy_block *block,
> +			     unsigned int *num_ranges)
> +{
> +	*num_ranges = block->num_dirty_ranges;
> +	return block->dirty_ranges;
> +}
> +
>   /**
>    * struct gpu_dirty_extent - a contiguous dirty address range
>    *

