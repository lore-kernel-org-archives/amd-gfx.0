Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827C8606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X40bWhqG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07A1910EDA8;
	Mon,  7 Dec 2026 04:12:15 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96AAE1131CA
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 23:42:33 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-949dc497896so165201585a.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 15:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796427752; x=1797032552;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aF7iQSu/0NQxmpbRAjmP5x0afKt9+t2a9N2OBHq7nYo=;
 b=X40bWhqGUQ2vhTTm50+X6RXTVvibqAgYImZpVnJm/IGizGcmbPdB4eXH6oyf/38ZAl
 Fces0i736zQDb6OKYPArs/u37gDCg5iz6RLQS2i36BHKeAKz7fY6aZ1W6/A5Gg22STm0
 M3Vy2OdWUpwKpMkQNTJtgVBnG+PIoLRR0Mff92F+zP8qF2WyFfDX6V6Yr2iQM+1LDuAU
 DDADPefL1z4NhwOFTc7ceJZPn45tmuEEYTVWQM9gxmq49IVVfZnXQraSjnj2RZUdivUd
 Soik2tv7wsYaxL3LWimJgK0XxbJ5Oh0+bmemivQQZdTLUbSFmqX6IH6tBl+l3eHmqEJq
 nSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796427752; x=1797032552;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aF7iQSu/0NQxmpbRAjmP5x0afKt9+t2a9N2OBHq7nYo=;
 b=GCAqE3ycaWSrewInkTnYmlSUMM84ReArGnOgOHaUI53M2B6ENCVBAYmvcsipbY1v+I
 tZC2DJsA2iC/OJE6WPbUz2sBDgCkZxmCNXykJS90/JqK0GCVQN10Kt7oWrbkspMN8Q69
 fm0E/RiOe2663BzN+32TNJIQ3tPenAbEAXX0fzcWa5+sPt0tGnhgDWEN8VpLMPrN3C/N
 r0MvxRB9itTGz7VXt7JN1EEWweGuEpbUwygAxUrPyJakqzFeaMY/eiguejovoMXw/3uZ
 bIfmGBXXIIVAS+OhzVzJKSdV2i36uxBu+g2WyVPS2ju1HYqKVLy3zY+9R6CpqyZbhMOA
 TXtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEGsQ44CtSyHfueCm8gx4XPO9tCcQVT9oR06CBxnzl+msy6obuSAdn5krzKTTS1tcnx3pqtyfWo@lists.freedesktop.org
X-Gm-Message-State: APuU4Z93P6T6EG2ycaLc6V0MIb5DKzLYkDsnZNMGdEm2cpGsiXLiyaWv
 T4ObfCrJ0ckBQFBJUZtLqJqfSQr4qY6PDCmDyHuBZilJrsBVwBh8s91y/As7kb3KkhxqN4l/Sjt
 jBhNtTqkLFlYZzw==
X-Received: from qknvm2.prod.google.com ([2002:a05:620a:7182:b0:949:5752:bf6d])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id
 af79cd13be357-94a8268864emr589527985a.5.1796427752202; 
 Fri, 04 Dec 2026 15:42:32 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:31 -0500
In-Reply-To: <20261111160814.21326-4-mwen@igalia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-4-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234231.2131404-1-gildekel@google.com>
Subject: Re: [PATCH v5 03/15] drm/atomic: only add states of active or
 transient active colorops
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

Checked this against i915/xe (including intel_load_detect's
drm_atomic_add_affected_planes() call) and it looks good there. A few
small comments inline.

> Only consider affected colorop states those that are part of an active
> color pipeline or a pipeline that is about to be activated or
> deactivated in the same atomic commit, i.e., colorop is in the chain of
> old/new plane color pipeline property. To cover color_pipeline
> deactivation, remove the condition for plane_state->color_pipeline.
>
> Signed-off-by: Melissa Wen <mwen@igalia.com>

Should this carry a Fixes tag for the earlier commit adding affected
colorops with affected planes [1]?

> +/*
> + * This function walks old and new plane state color pipelines and adds all
> + * colorops in use by @plane to the atomic configuration @state. This is useful
> + * when an atomic commit needs to check all currently enabled or about to be
> + * enabled colorop on @plane, e.g. when changing the mode. This also avoids
> + * including colorop states that are not part of the atomic state.

"avoids including colorop states that are not part of the atomic state"
reads a bit unclear. Maybe "avoids pulling in colorops from inactive
pipelines"?

> +	/* Same color pipeline as new; no point walking old. */
> +	if (new_plane_state->color_pipeline == old_plane_state->color_pipeline)
> +		return 0;
> +
> +	drm_for_each_colorop_in_pipeline(colorop,
> +					 old_plane_state->color_pipeline) {
> +		colorop_state = drm_atomic_get_colorop_state(state, colorop);
> +		if (IS_ERR(colorop_state))
> +			return PTR_ERR(colorop_state);
> +	}

Small question: on deactivation (P1 -> 0) during a modeset, is there
still a consumer that needs the old pipeline's colorop states pulled
here once drivers fall back to committed state?

> +#define drm_for_each_colorop_in_pipeline(colorop, pipeline) \
> +	for ((colorop) = (pipeline); (colorop); (colorop) = (colorop)->next)

Worth adding brief kerneldoc here since drivers (i915, vkms, amdgpu)
will reuse this macro.

[1] https://lore.kernel.org/dri-devel/20260310113238.3495981-3-chaitanya.kumar.borah@intel.com/

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2

Thanks,
Gil
