Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF3A606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 17:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRkxcYlc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 117BE10E047;
	Wed, 30 Dec 2026 17:21:57 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F26E10E5BA
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 17:21:51 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso4159899f8f.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 09:21:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798651310; cv=none;
 d=google.com; s=arc-20260327;
 b=EwBwN/MXE2KHGtLWPUUW79grJodmVCLHM/BuwfuQhU27JiyfM+SoHzCX+cYnTJrzPS
 fA5SWsoFeD2f++rHiMj/ppP+gwr6jTpKZcxVuSaiWxIs45lZh3txPi21Qvh/+bnYJfEE
 87tMWkNGviQ4TVSk39skqzGg7wITi9Z3xxtY8PmPOA5KOzIz/VJgUrTyNNZDHdILuSE2
 SNxaB7RGYYKlpz4NS6xcMUg2UB+J0Gx4k4/DJwrMpQ9jt2NFKhCdsOoaRc+wq29sP+rh
 IcLpCdIpSxhZpZYU6jrR7ggugboJJ77ppWtyG5Hbqh2rZxxKItgRHewpS/QBUxWcv27e
 OOxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
 fh=UBoFPHsdsl7IKCViqYG5hPiFg6TkkeSkSWqrpK9mzGs=;
 b=pOoG//pQXEi8BRQaT/BTR3aJ1Cz4/f5ILqzG3cb1oUKa9dLmgjGooFwKMEsqQSmdKo
 1OFwNZ9VHfazK3BOiJCle63M7bXDMQ5pGooyPoCwr+WMzC/E2hkjzwiLNcT8AaFf90V6
 8b/IBrzEmmZZ6gnLtebVtbZfwQ5SJl2YP5eG2YqLVDc0a/SllP47ZF7KM/2AtIblUq6d
 Bf8iO3zUNENT3Lm/04EZpxYIjXfjSRqwlrJSjg9bDvGxRq32bL5yEsDAIYz/+qh9ql1E
 gaoWmxLluZvOV4RIAlo8Gfz2Y1kKOfVc2bHKjdUOZGXkNSCD8sN1I7Q4T0wtWLOw0dj3
 lm0Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798651310; x=1799256110; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
 b=MRkxcYlcWnafnHHB5aTwUBvmTt9w5iMXLES8ROgsOQprG0VDnwWkrso4E7xWyPzBhM
 B5iR7z/BbMOuS9d1KOjuz4OAg/Khe5lb23H7v+Vd+pxTSnV5apIXFaThImu4PVhIiDW7
 VFFQzSKg1/XjXu5rTp9cYCiqSNE+9wKZOWS1nFeZc4KJ7m81VGbZltSgDZ5B4ZqNVnh4
 8hP/aevugDFKkptSY2AQRYEQfQx/xSbfkkOxlvoSPeiqieW0tKYtxRsxTdzCPhEAWl3A
 waEq9KFOmXDhFvcTiCu9+87AUQovpwWN0SnzDqIbixA8wIQax6UAitLIMoZlHIHibHF9
 0kvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798651310; x=1799256110;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iS2jCWOEEH80XmWOX9f9As28nT/Fej1Id0w0crITWxA=;
 b=YZHFSMPVTVDeWIbKXbt21pm+1vWlfLctBhVXoDB81A06TaaLAWAOPNs+Fc1/K8vu41
 dJ+ebsdf/Nx6rOpVRe6/g8kRO+fsIvtgf2xcUEUfKK6+JBq9941pspmBoWm5NRW0gzUx
 dDqY0Jsrsqw8KiGXQp6PXNZrWsbF8jL2X5NxlcgDPJyIM+DNXyRDziS89PQypmB8Zxyt
 c4sCsdf71mAonWqTbW2oWNMzoq942mWsfkCNg3T5mG7YQ9//ZPW2muBq16WZ4xtqFe1O
 iEMTKyyalKw+ag0nqWiwZD3kVgwA3YEf55s37Gb3Nhy1J9M6FQkF0TKvv8LsFiBfSelL
 lWPQ==
X-Gm-Message-State: AB4q+uH0ZxEwcdf2bWQ1tMI4hrN2iZmWbKbbmlVZs7XEQ023YJ5ahu+B
 1k+0pvkqSy3ud6KkJgKO4xUOm/Dzb/u1ZW6Qeg10uuL4pcl1/baqHr0ttk6fnPYkKrMbMRo668S
 NpW2VqwQbw7uUnCsXOfPavgeW0JHwLCU=
X-Gm-Gg: AZFdTZfOMZQc+LzmyMM5rOyaG6K59wyYfXBC2AZNfl2Y030aQlHtPSiKOeaLFRVTLT6
 CplGi6ztb3rd374i6BsWSco5CL3KcS5F+UMM66LtWpzc/BNQZbSL9sjDR3KZnbzIPdWOe2Jfl4C
 yS8rQxzBRxjTvdyJZHy8boRsvNVhUaubF97tCuRzskOnkPvV+DTCvSwfqtN/RBl/ZoqfX01f1hi
 KiYNB9BtsLX+l/HE2xtiMFG1P6O3XY6+vj6EK9xv24CSNvtFtOM+kKK9Z5K/0hCcR3arQJEMAev
 w9f9N5D17tn3Eltenlh54oyZjaICSxg9GHl1Oz/kGIFVlKAYg+q88L65DO8TLBznid141b1XSKG
 KbuMYoHBVSiyWVKxkCu43oqo9YW6SFHNngxSOzQKsXThI2k9UWxAqFTj3wgJHaZzavktVjMirYO
 aIZmH5mzwxisnHjCIF
X-Received: by 2002:a5d:5f46:0:b0:4ef:fa1b:df1c with SMTP id
 ffacd0b85a97d-4effe8b9780mr45427975f8f.5.1798651309680; Wed, 30 Dec 2026
 09:21:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230152754.8294-1-gyula.sbk@gmail.com>
 <20261230152754.8294-3-gyula.sbk@gmail.com>
 <sashiko-outbox-292991@kernel.org>
In-Reply-To: <sashiko-outbox-292991@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Wed, 30 Dec 2026 18:21:38 +0100
X-Gm-Features: Aa3M54r8IlstPHwjnnK6aySpxgaOtcKaEQZmX-zCQ1WDgGYBCs6Q0eWX4v565qg
Message-ID: <CADpv5=1-YDmqqL6OLnMurbszsSNJHpZMvuHFJPg2PymcZ+JBHw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/amdgpu: compare the userptr pages with the BO
 locked
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> - [Critical] drm/amdgpu: unvalidated HMM range overwrites valid userptr
>   pages
> - [Low] drm/amdgpu: Fixes tag cites wrong introducing commit

Both are right, I missed that the pages can change again while we wait for
the BO lock. I'll check for that in v3 and correct the Fixes tag too.
