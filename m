Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310B2606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 11:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=Q4ehk4D0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C12181135F5;
	Fri, 18 Dec 2026 11:21:14 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6DA610E41A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 11:21:08 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso11975085e9.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 03:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1797592867; x=1798197667; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HCTVj98BMt6nQFP3E56DqD1hvyY4Dp3YF89XOAIPv+E=;
 b=Q4ehk4D0SccLKV+bsdUZVNXTiekeWYvwKbBbUwaYxeDWRXo4kDHNdyaO5Wt6EE4pMg
 uC1EeJa5aBFvsgucAaw42kAPguMvDUa/fGTPu4dvKRfN7ZYPsHt2pRQkkZyeCh+Ggx6p
 ZYf7nSBDewrtQPXLju9R1lBqdkyVN2IEI1z24tLrDB/5U5fdoOp5lVNyjtg86xbnTLRQ
 xzxMz/ipRmlLEr/j7V+0jNd4qdZAxbfU4kL3qcMe+5dhtokYBMIak+/pSphnmDSDFhtC
 vC40ktuJCoevXmMDWudLnmcDAwSO2nMXKQLA1R2zd0a5/IA2KycShCw8jjj24BZh9Unf
 wR8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592867; x=1798197667;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HCTVj98BMt6nQFP3E56DqD1hvyY4Dp3YF89XOAIPv+E=;
 b=WQxlMe0jlq0BXveacDVuTzF8qtYivsS6quHryk4x5+qzeoHuxELfKxHmbWAqIThzwK
 tJebj3YFVrFce7A2luLUoXT3a3B/p1nuAJ6h0WSUFk8R3OBNezlNWfl62h9XkvEejGbz
 s6MgW06rKPQi1fkvXxkF2NkqSSDWzRWjX5/WRDHXLg4FStFTa6kf4v3YhLvFDvcehyhf
 FIZvUSbDc2pU7r/Z7mOeTpLgU6fzZz01T8+oaD8PsRVaERtDk9qDGMt886dpt1UKqxwI
 Ke+ea0kRd2/VLtPbqY1uVdBm1gyC+kW5gI0SIBvRUtEmTtB+4Bip1kPBJiQL1IYH3xQQ
 atqg==
X-Forwarded-Encrypted: i=1;
 AL+hErG7zYyXvs2GIPSVzICxevVeLchB+K5sUzIsaw/2oqz3t49kE8P7SFjwdUTm588g2ZL4seq2cwRI@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFiBmEYSyZMV6dIqOK7MPvtaYXykVYeXKViNCIKMpmVUWzacVwc
 GxEeIDns+ktpey/SZds9Pq8NKkML4QlSW55Euym5BX6U1L1v6u7CC4a1gh/bg0WkiwlEgwzZXBj
 Rg2WO
X-Gm-Gg: AZFdTZf/YByoAA+yXhnTHxc09/5FPRqnNEaRnnCOH7eoF+R1cFFwqaqWCA5G6I/duvM
 Kk6LSgbCno4w9qS7lztOZpztuEsLr+hKYp8OIRD4BNMzGT7/6ShT+kjpdvvOEEL/52zQlaO4Ogd
 eSP/pLjt/a6ZM+bLk4lGCmv3mH8lJqvSWqVJCQ5DxtJjOK4thnQk3P1/lMVE52jGIc5TX0na2C2
 qvfVaZndkDAbb5uZljAh3Osc6kAA7UyLrUc6bHXtL8GwXesKdsRL60NLuMnY3tFcovJuMQo7KZL
 uyBdjCkyPGdP8sVTEq+ttzuHKUCIPKy2raPjN5ko36DYRfqVk8FeglkMl6/4v1jOV8oIMUK31gj
 +by/5OFeNW+zWwSC2YDN5/Vi9E8OEUMsC+wE5GyO70eQz1wWynclur6lpVsyIX9hrLFhTJxbG+e
 nbQD1NGCQ3CkX+2PmsJPMuWcKkU2DzsghAcy7dz3/nDsLqHVhI4mjVNyl2irh7KfNnNBVhFowBg
 I4TQ+ylz8NkK21ZDj4PHrZY+pSC8pMSepJhTb5GvpMydxrNbcb80Ywr9G942Nb6qWGCrrV3EKXM
 Xa7X7f5QGHq9xtWK+2VNGovebowMtyxfq6LihJoYFrnVHnm2tKcC8ip5ZZIjUSdrNRM=
X-Received: by 2002:a05:600c:3b93:b0:4bd:92a2:7456 with SMTP id
 5b1f17b1804b1-4bd9e1267c3mr69624835e9.32.1797592866601; 
 Fri, 18 Dec 2026 03:21:06 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8970ebdesm261646215e9.2.2026.12.18.03.21.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:21:06 -0800 (PST)
Message-ID: <f8ded19e-5f70-4ddb-aed3-78417592f55e@ursulin.net>
Date: Fri, 18 Dec 2026 11:21:05 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: clear ring backup pointer on init failure
To: Yinjie Yao <yinjie.yao@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 stable@vger.kernel.org, Ruijing Dong <ruijing.dong@amd.com>
References: <20261214204101.3075607-1-yinjie.yao@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261214204101.3075607-1-yinjie.yao@amd.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi,

On 14/12/2026 20:41, Yinjie Yao wrote:
> amdgpu_ring_init() frees ring->ring_backup on error but leaves
> the pointer set. Clear it so a subsequent amdgpu_ring_fini()
> call during error cleanup cannot free the same allocation again.
> 
> Fixes: 77cc0da39c7c ("drm/amdgpu: track ring state associated with a fence")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yinjie Yao <yinjie.yao@amd.com>
> Reviewed-by: Ruijing Dong <ruijing.dong@amd.com>
> ---
> v2: Add Cc: stable@vger.kernel.org
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> index 411c74802d20..e5ecf0c0d538 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -356,6 +356,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
>   		if (r) {
>   			dev_err(adev->dev, "(%d) ring create failed\n", r);
>   			kvfree(ring->ring_backup);
> +			ring->ring_backup = NULL;
>   			return r;
>   		}
>   		amdgpu_ring_clear_ring(ring);

Hah! I was trying to fix this and more problems in this path earlier in 
the month. If you look for v4 of "drm/amdgpu: Cleanup on ring failure 
properly" on the mailing list you will see it.

I will rebase on top of your patch and hopefully re-send soon and would 
appreciate a review if possible.

Thanks,

Tvrtko

