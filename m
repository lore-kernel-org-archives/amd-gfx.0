Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9554B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VkBqV0V1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4365310E573;
	Mon,  7 Dec 2026 04:11:44 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C6641131CA
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 23:42:39 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9495af07676so208689685a.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 15:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796427758; x=1797032558;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AXRVNYfdG35mc4Rn5rkS3g0cVK4tQHsaGOKMU8rUJ5A=;
 b=VkBqV0V1QTpQrozytCeFZll9awfNRsWY0u+WonA3vGP3WDCtrOIH6kASlVqFR3Xx4d
 Z8vW/M0k/VOoV9v9GPhgPYxNNKfAOZkNaaKduA4kPFxBSG7jSYfQVZG+HrOF8ZEpKalJ
 O/mQE6dW2bYGpTgv4RvCwCS2JLhvH04K3zSkb4X+e+JyyI/HWa7kv2s6ZnXHwnTqFkLJ
 zNS8Z2Av0tXU9Ch0RnyjUbt9XABIMu4vA5OfiCq+qoBYg4dNag3xl/Cso29CFn3r0WHi
 s+DIB/bkPbsLZPMedexWGxnWTCGZX3Dif2MxAgVG4ctlxHRR15Fdq4eFcZ9+cgOPAFz6
 /Ehw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796427758; x=1797032558;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AXRVNYfdG35mc4Rn5rkS3g0cVK4tQHsaGOKMU8rUJ5A=;
 b=r0w3zdE4TZWr9Cgyjs2M8z39RVo3vgDvRydF+xv37Yp7ocBdxbqUqfBmIQ3RkBsxYJ
 ffB609/6tT7oud0FPD1dSv/2rzpx3V5c/cfYAcwDTv6uHwu1osOjumYsDkmj85FRiqoQ
 H8yP8BP+j3OTP2g4q16MCNa6p34F/mqpkYv8tz/JTgneNK8qlBu12YJJI4UdQlstIBZk
 zqJKuQrvEW6hhshBSaNT23gu6Z6FzkUVxlky4s8YotuBnqndikPmMF8N0ETJa6gzsGtc
 Q12gNs+lbsAe3fat/8Y7bHbnc2W0/JNxD4M9NPoLdQvxNNVNNJkMHtzRE5M+EmFjkTLr
 mfcg==
X-Forwarded-Encrypted: i=1;
 AL+hErHBbL8QmTYrq+yG3CWETDNJIgt2ZVY6w1WxfGlH3wI3N0kBB1bWCHirkeMj5l68TjX2IQ1cUzmH@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+sAwfkzEBTI4Uk/rqZa5UVwd7/lZ/RVOl4LCMcDqBDJpOPydhx
 WL1jmuHBOVLJWjzqInkgfLrsabIQ+KGRskDKlzN8TC6A59TU1U55dS4UpgEDNiiaXrQPtw5Vvnk
 zOz/OZHv3mX6zKA==
X-Received: from qkbd20.prod.google.com ([2002:a05:620a:31f4:b0:93f:2a4f:d0f6])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:480b:b0:949:ba11:9612 with SMTP id
 af79cd13be357-94a82df42dcmr620368985a.69.1796427757992; 
 Fri, 04 Dec 2026 15:42:37 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:37 -0500
In-Reply-To: <20261111160814.21326-15-mwen@igalia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-15-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234237.2132669-1-gildekel@google.com>
Subject: Re: [PATCH v5 14/15] drm/atomic: make
 drm_atomic_add_affected_colorops() static
From: Gil Dekel <gildekel@google.com>
To: Melissa Wen <mwen@igalia.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 Uma Shankar <uma.shankar@intel.com>, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Sean Paul <sean@poorly.run>, airlied@gmail.com, 
 simona@ffwll.ch, mripard@kernel.org, tzimmermann@suse.de, 
 maarten.lankhorst@linux.intel.com, alexander.deucher@amd.com, 
 alex.hung@amd.com, aurabindo.pillai@amd.com, christian.koenig@amd.com, 
 harry.wentland@amd.com, sunpeng.li@amd.com, contact@emersion.fr, 
 daniels@collabora.com, sebastian.wick@redhat.com, siqueira@igalia.com, 
 Xaver Hugl <xaver.hugl@gmail.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, kernel-dev@igalia.com, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
 freedreno@lists.freedesktop.org, louis.chauvet@bootlin.com, 
 John Harrison <John.Harrison@igalia.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Melissa,

Verified there are no remaining callers in i915, xe, vkms, or KUnit
after 13/15. One tiny commit-message typo inline.

> After refactoring the AMD colorop state lifetime,
> drm_atomic_add_affected_colorops() is no longer used anywhere but
> drm_atomic_duplicate_state. Move this helper to drm_atomic_helper.c,

Nit: drm_atomic_duplicate_state -> drm_atomic_helper_duplicate_state().

With that fixed:

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2
Reviewed-by: Gil Dekel <gildekel@google.com>

Thanks,
Gil
