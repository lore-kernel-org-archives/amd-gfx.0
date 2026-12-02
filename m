Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBB5606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 14:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Simk4TJI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F02910EAD8;
	Wed,  2 Dec 2026 14:32:02 +0000 (UTC)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D428810EAD8
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 14:31:56 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jfgF51jMgzMlGl;
 Wed, 02 Dec 2026 15:31:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796221913;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zIgosOYCaKAdgburEqWDR9xTq5hhpGpHgx9gkH41s24=;
 b=Simk4TJIQZzg9WTvQxGTrUq1WgbKHO44dA/8SXeFdM67oyc8YiWx+qiDv1LWKkh14/n3nR
 +o4T3iXLcQQBjiggSGwPbI0pA2I2UYUTMl0bv/U+32AgIrZBlqpr1NSfkSYoAPJUYTU18N
 CWw6MFFdZDicz94+HMoWQI/z2so6EW2SuTXAjeKiC98nSEU/9+7PrCY4Eglpeq7vXjuSXy
 aXFRIfGILIaRUekbg7w6gr6AjAuIsjWtQkiyS1eYgWhdfxf+9efbrm70aKUlIWVlhWmOLs
 qwpcrcNjM7JjnW5dFxC94cH+tHseRTFn1lqBmS21zNm00f9qQJ1OaTQC0gar/w==
Message-ID: <e423b3b8-6f4f-426d-aa8d-4a42158d9c2f@mailbox.org>
Date: Wed, 2 Dec 2026 15:31:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH libdrm 1/2] amdgpu: sync amdgpu_drm.h with the kernel
 profiler and PC sampling uAPI
To: James Zhu <James.Zhu@amd.com>
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 vladimir.indic@amd.com, jamesz@amd.com, amd-gfx@lists.freedesktop.org
References: <20261201185145.3239569-1-James.Zhu@amd.com>
From: =?UTF-8?Q?Michel_D=C3=A4nzer?= <michel.daenzer@mailbox.org>
Content-Language: en-CA
In-Reply-To: <20261201185145.3239569-1-James.Zhu@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 02e09b90997e196668e
X-MBO-RS-META: rnwn8szhubud3irkmo81effec43z8m5d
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 19:51, James Zhu wrote:
> Sync with the kernel patches "drm/amdgpu/uapi: add the PC sampling
> interface to the profiler" and "drm/amdgpu/uapi: bump the profiler
> version for PC sampling": add DRM_AMDGPU_PROFILER (0x1C) with
> drm_amdgpu_profiler_args, the profiler ops and the PC sampling ops,
> methods, types and argument structs.
> 
> The definitions are copied unchanged from the kernel header. The other
> ioctls the kernel has between 0x19 and 0x1E are not synced here.
> 
> Assisted-by: Claude Fable 5.2 <noreply@anthropic.com>
> Signed-off-by: James Zhu <James.Zhu@amd.com>
> ---
>  include/drm/amdgpu_drm.h | 173 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 173 insertions(+)

See the "When and how to update these files" section of include/drm/README on how to update UAPI header files.

(In the case of amdgpu_drm.h beware of the issue discussed starting at https://gitlab.freedesktop.org/mesa/libdrm/-/work_items/121#note_3172362)


P.S. libdrm uses gitlab MRs instead of e-mail for patch review.

-- 
Earthling Michel Dänzer       \        GNOME / Xwayland / Mesa developer
https://redhat.com             \               Libre software enthusiast
