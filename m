Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D831606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IL+VIV3k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFB9D10EE32;
	Mon,  7 Dec 2026 04:12:11 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C6D310ED0F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 23:42:40 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921dd972129so33241026d6.3
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 15:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796427759; x=1797032559;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ysNrSP9/hrQYrM/tMcbCYMzJpRmjeUEzNGxb2K1NhAA=;
 b=IL+VIV3k2QWQQnv5g1mKjr5F8uel0fYFXcPcMIHHYlzTxT0Mk9PWWG8Mvev9LYX0zN
 mnsdP6vvlABugUItEiv34P7wyPyuGHGnNb6wcH0Jxa5wdeRpqZgE3QKZh2fhuYmHKXv0
 scR26RQHOphkuO1dlKXv0aXmH614H/fbmZ8JHzYD09cdsjy3PvpTEmUZRFTYJx5lSjG6
 LHM108L2ERM8WnTayoYZoBV0ULSoU6G3aZpoqwQsHrjEXF+nWHUQVt90RLRZwgq1Cmcm
 p2zEvYCWRHaWZR8Qm91CyWmH3Jlcl0/9LkdUwvSXNHNv1gI7+E1mS1i1YxHmwV2YEOHB
 osCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796427759; x=1797032559;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ysNrSP9/hrQYrM/tMcbCYMzJpRmjeUEzNGxb2K1NhAA=;
 b=dQMMI3UkHU5Lv0b83M+Ov9Bg4aK+GufJ1pFRBjBH00t92MSY+853I2ZPBI2Z3rCLfr
 dX+Zie+s+p70onJerqBY/NhHF66ADy09slxr5e1Ud+F1+4j7vI9mYV4OT/Q34HJniGdy
 W3fKL/9u9/BrnP8KrELMaIFoEfRZH2+WzHxi/qcSTWpv8Xd1S6W1Uqbxu2OhyO85Jzzs
 J4hVVVMR8sO3gQiT8684RPOgG5t+6NpZc6eMhLnUclGpUR3UySh//EFkdKoOQscL8wvq
 kEuqYnbh0iDT94ciBwWIiJho//wpv9GbDo35XrMiquJvlCc/ngz4UVdOLiVt4IguteE2
 N/4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFDATfIVB2Jh7K6ZHljrAEsGIQvn7m5G0SJQJUFqnc3vEvtMDVVYMsqG+vC7r/s97lBF0nshfUY@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFT5uK4toxhHFXdlzElE/hoR5GN6kiuexRoWjQD54OgSznE670M
 w/6CFgdAZt4UD0JxrZJ3oLnSIVYOutztTCYbtVDFlIbqm570AQMRY59mJj8oUZ9IrazwhOilwct
 EFT+I2t4FM6U3nA==
X-Received: from qvbre18.prod.google.com
 ([2002:a05:6214:5e12:b0:921:26ff:214c])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2b82:b0:921:8919:8cd6 with SMTP id
 6a1803df08f44-921e244f479mr59608816d6.11.1796427759457; 
 Fri, 04 Dec 2026 15:42:39 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:38 -0500
In-Reply-To: <20261111160814.21326-14-mwen@igalia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-14-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234238.2132948-1-gildekel@google.com>
Subject: Re: [PATCH v5 13/15] drm/amd/display: allow individual colorop changes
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Melissa,

Caveat: I am not involved with AMD and have not compiled or tested this.
I read through it because we hit the same committed-state fallback
pattern on i915, so take these as inspection-only observations that
might be worth double-checking.

> +	colorop_state = drm_atomic_get_new_colorop_state(state, colorop);
>  	if (!colorop_state)
> -		return -EINVAL;
> +		colorop_state = colorop->state;
>  
>  	return __set_colorop_in_tf_1d_curve(dc_plane_state, colorop_state);

Every other refactored helper in this patch validates colorop->type and
returns -EINVAL on mismatch, except __set_dm_plane_colorop_degamma(),
which dropped its previous BIT(curve_1d_type) &
amdgpu_dm_supported_degam_tfs check without adding an explicit
`colorop->type != DRM_COLOROP_1D_CURVE` check.

Also, since this pattern appears nine times across 05/15 and 13/15 (and
i915 and vkms need the exact same lookup), would it make sense to pull a
shared lock-asserting drm_atomic_get_new_or_current_colorop_state()
helper into this series?

> +	drm_dbg(dev, "3x4 matrix colorop with ID: %d\n", colorop->base.id);
> +	blob = colorop_state->data;
> +	if (blob->length == sizeof(struct drm_color_ctm_3x4)) {

This relies on 08/15 rejecting NULL blobs in drm_atomic_check_only(). A
defensive `if (!blob) return -EINVAL;` might be worth adding in case a
direct KUnit caller invokes this without going through core atomic
check.

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2

Thanks,
Gil
