Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A53606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=blkYEr7V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8F5310E985;
	Mon,  7 Dec 2026 04:11:49 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2CF01131D4
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 23:42:34 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94961511b61so236185285a.3
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 15:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796427754; x=1797032554;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UpMPfQzmVHcC9OX0S+yi9hDhiK2ykWfpVWlcCF6mWyE=;
 b=blkYEr7Vk1o8ZU8S7XeEe+zicTMu7aYGjb33fOArpi7RRJIIrL28gYJ6o3LLu+DPQ4
 mIkFx+Sup1TDuNqZPlI3YlHsZvdd1tMMXyulLIhP+Tbaod2PbLJNQYQM+XED/6rYC7l3
 Ypb2IFhjqsWZOqvI4WNagh9GA2rM4taWLIOvaYDTc0X1GaYwfkve7LcNmzek902RzSq8
 /RgsOhH1ZPaGUg/mqtGwbaUdfrMpFJk67zAjtwmxbStbGVwkzdKCff93QIufqGuh6wWs
 hIQlLCmLelC5pMJLnm+ntQn2bWgInfkN1RKrS/DfMEAzZMRE79axTqYn7Gf1DxbY4ehO
 2jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796427754; x=1797032554;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UpMPfQzmVHcC9OX0S+yi9hDhiK2ykWfpVWlcCF6mWyE=;
 b=PsFWhEk+48EFQZYRg5WqqkBWBucehQfuzBsfCWYnD/t7GPmQj2PWJVkO3LoVRpCmMh
 nnf0xKrYOGSTGuBnrsdPfZxqc52XtS/juuzTm7Zfx4luL+nXOi4aZCNGihOfmZ97vFvk
 1UujoJqz+nPw+a5ISZzPAER65UnN5k+jUKuym5NafOy+paKyrvlkdlMhb7IOZ+X2Kqpa
 oWUCNQOC/0dhZ9YLrx/tsEOMUME+SrIqIYrI++nk5HNajI2gwR9T3+H9LZqBFp+coTvq
 Hx2SJnjgxCIueXAVcJIMHqc1iFMSomgSSr7telgu6ZAmWAOzLVCNJ2dJqpo7SuT/aACb
 1+/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEbaUAlM2dccYB7hTqThtohoTxY2FhYvWdefSathQANCnsefVqImt0LfwpNpf0X0DCx95UZDMlD@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9STz7+YaQNf3FGXwWlaZ2yJKBTuwfYGVRmOe3XDc1mDrOXL6Sn
 9+9wtO2Ly+5uwvcy/WssyfUKtKmDShd6/gLcOoc7pDtaqa8FLWQqodiinLqwrFqDfcytRrY/C1m
 iR2EjJAppYhZ9mg==
X-Received: from qknto7.prod.google.com ([2002:a05:620a:4c87:b0:949:4c6b:168d])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1794:b0:93f:2bca:2cd8 with SMTP id
 af79cd13be357-94a82dda07bmr586346185a.57.1796427753703; 
 Fri, 04 Dec 2026 15:42:33 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:32 -0500
In-Reply-To: <20261111160814.21326-7-mwen@igalia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-7-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234232.2131698-1-gildekel@google.com>
Subject: Re: [PATCH v5 06/15] drm/atomic: reject colorop update from inactive
 color pipeline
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

Checked this against i915/xe and userspace behavior. Main question
inline is whether rejecting idempotent no-op writes on inactive colorops
is actually intended by the uAPI contract, plus a couple of smaller
items.

> A colorop can only be changed while it is part of an active color
> pipeline, or in the same commit that activates or deactivates that
> pipeline. Enforce this contract by checking that the colorop belongs to
> the color pipeline of a plane in its current, new or old state, and
> rejecting the state change otherwise.

Unlike patch 08/15, this patch does not update DOC: overview in
drm_colorop.c. Documenting the active/transitioning-only update rule,
the -EINVAL behavior, and inactive-state persistence there would make
the uAPI contract clear to userspace.

> +	/* No changes in the plane state. Check current-committed plane state */
> +	if (!new_plane_state) {
> +		drm_for_each_colorop_in_pipeline(colorop, plane->state->color_pipeline)
> +			if (colorop == new_colorop_state->colorop)
> +				return 0;
> +		return -EINVAL;
> +	}

drm_atomic_get_colorop_state() already holds plane->mutex, so reading
plane->state here is safe; adding
drm_modeset_lock_assert_held(&plane->mutex) would make that invariant
explicit.

> +	/* Same color pipeline as new; no point walking old. Colorop isn't active */
> +	if (new_plane_state->color_pipeline == old_plane_state->color_pipeline)
> +		return -EINVAL;

Because drm_atomic_set_property() calls drm_atomic_get_colorop_state()
before checking whether the property value changed, even an idempotent
no-op write (e.g. BYPASS=1 when already 1, DATA=0 when already 0) adds
the colorop to state->colorops[] and fails the entire commit here (and
in the !new_plane_state branch above) with -EINVAL.

The commit message and contract forbid changing properties of an
inactive colorop, and drm_atomic_uapi.c already treats unchanged writes
as no-ops (!replaced). Unless the uAPI contract explicitly forbids even
mentioning an inactive colorop in a commit, shouldn't unchanged/no-op
writes keep succeeding rather than failing the commit?

> +	for_each_new_colorop_in_state(state, colorop, new_colorop_state, i) {
> +		ret = drm_atomic_colorop_check(new_colorop_state);
> +		if (ret) {
> +			drm_dbg_atomic(dev, "[COLOROP:%d:%d] isn't in an active color pipeline.\n",
> +				       colorop->base.id, colorop->type);
> +			return ret;
> +		}
> +	}

Once patch 08/15 adds the missing-DATA check inside
drm_atomic_colorop_check(), failing that check prints both "enabled
without a DATA blob" and the false "isn't in an active color pipeline."
message here. Moving the inactive-pipeline log into
drm_atomic_colorop_check() and logging "[COLOROP:%d:%d] atomic core
check failed" here would match the plane/crtc/connector checks below.

(Side note on IGT: tests/kms_colorop_helper.c:279 still calls mutative
igt_colorop_try_prop_enum() for KMS_COLOROP_FIXED_MATRIX instead of
igt_colorop_has_prop_enum_value(), which looks like it will hit -EINVAL
here during YUV subtest probing. Happy to send a 1-line fix on igt-dev.)

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2

Thanks,
Gil
