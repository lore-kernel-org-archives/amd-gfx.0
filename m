Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE1B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=opaTpoIu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 957BA10E4A6;
	Mon,  7 Dec 2026 04:11:49 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75FCF1131DF
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 23:42:36 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-920fb8b9859so45347866d6.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 15:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796427755; x=1797032555;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YitcLbx/Y1bv7B6x3KinwPyxxl7ultKxWoaN7oUj6os=;
 b=opaTpoIuvDfAc9wb+uMYdVaA2SbP5fwiPtaJ7Qn+bkurooMT+XZy9iRd71Y6G5hpPb
 NUmeuLY1wCOtXHBQWLW/lAUKQLFtE4W2vCOvW3IakuY59XUIGjMMm1L6Fdr6dkiCrd6n
 +k0hhV0250FfLPlYddPLY/FDPa7qlNFZgidHRuM8myXhym2wtzsoEqqeCcIBGVl10nHK
 IdI+K6uWbWLD//1PnV0ohFW4/nexbkZqYYkd6ai+OY2qAozq3O0WSsikaVMjgzZpQMts
 qP3TwsZ1+77iTD+A/i8OnkSauoHX9OsFytslmZBaZXJ2JTwGs69v0UPMvPYieXCWsnDw
 eixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796427755; x=1797032555;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YitcLbx/Y1bv7B6x3KinwPyxxl7ultKxWoaN7oUj6os=;
 b=PgTnmyRXN+qST+DLN2+SHuOqF+B+Nc0M2H4pmc2XAAqZTBlcqZ0xQjIKLzjoxjPN1m
 kk7Qr53S+I1OAAwBHzxG1BsJVRuVmSOc4ISFHC/A+U4UJ80H9poxqQNoZ/YD+LaNII1a
 vaBZC6pWSE40mSr9VF4+Q+yQVv1pjMdEvjV1OLCbCKml/eigyK2mJPnOuILlKVI5M+DG
 ei1jcEugukWOF2BWgbw/qQSgb2/O0BfLEmRTTjd8CenUSDk9WJCuEgUkpDw4M+bfcOmM
 HcLLwRh9xsVqNA0tQmBHAZyX2zjEhXi7ShDXUxlrQiS9PMdq7nNwFtM9RAYqgXGiiFZM
 2rsw==
X-Forwarded-Encrypted: i=1;
 AL+hErEnst7zmpuGni/mpPBs0a8p0gcqKsxBt3ojoo2jLBZHNkE2Ar7rbVY5M79BGAmHvzLYIaIxcq/R@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHXRdIz6OHKibxRwOs2PZbyK3zjSqmbmabh5luBO8WscaK8gYNm
 R/i0+HATmZSuuf22pJI7EK4q7XoH663hlqytBK2zcEn5ontDFfRdOI1sYbwR0nFjP0LDKynpwx2
 OCEUAeAMQPilJTQ==
X-Received: from qvxr3.prod.google.com ([2002:ad4:5763:0:b0:921:d55d:e3d3])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:ad4:5ece:0:b0:921:d5e3:9c29 with SMTP id
 6a1803df08f44-921e245b2b5mr60339966d6.23.1796427755080; 
 Fri, 04 Dec 2026 15:42:35 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:34 -0500
In-Reply-To: <20261111160814.21326-8-mwen@igalia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-8-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234234.2131912-1-gildekel@google.com>
Subject: Re: [PATCH v5 07/15] drm/atomic: duplicate state of all colorops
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

Checked this against i915/xe suspend/resume paths
(__intel_display_driver_pm_suspend() / intel_display_reset_prepare()).
This helps i915/xe as well, since drm_mode_config_reset() resets all
colorops on resume while i915/xe planes keep their color_pipeline, with
no regressions or blob ref leaks spotted.

> Depends on skipping drm_atomic_colorop_check() for duplicated state
> done in previous commit.

Note on Sashiko's suggestion to add a Fixes tag for the earlier colorop
duplication patch [1]: if tagged for stable, this depends on 06/15's
state->duplicated skip (and by inspection likely 05/15 on AMD as well,
though I have not tested AMD).

[1] https://lore.kernel.org/dri-devel/20260318163629.300627-1-mwen@igalia.com/

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2
Reviewed-by: Gil Dekel <gildekel@google.com>

Thanks,
Gil
