Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE4B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lr9YDE7y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2628110E010;
	Mon,  7 Dec 2026 04:11:43 +0000 (UTC)
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91B4D10E942
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 17:22:48 +0000 (UTC)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-383ec96a7deso4450587eec.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 06 Dec 2026 09:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796577768; x=1797182568;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oem0LlmFCwFwJ+En3V4N1TW8PkDSpbVu2im9JcNVfys=;
 b=lr9YDE7yF/zGk2sG/tSjOLDahzK58EEHnpsdc0XdzYUGvqb3yGbu7EHc86IYDeNsdg
 sYcUdxXZSlde5sulvKtb0NTIyU9lqIKuMRbuHFApRotvlc1QlSD5HQoG92qUikkzoGUw
 55zR+wbTK8txwbFPB0yl3pSrJRjJassCV9c7Y7GSvDFpoX9FxPMKTKmXLINlMscDXg1W
 yK/vZW05+6TaaxrSt/S1ECEQX2XNJ0sz2U9ZGZ7N8GuVD5ZYB89wnuqS1O5UALkShibD
 BRDmYDy2TYwsTEokMM44J7z1dKL2KPQOBnZRaNbgCVh/Vntz8LWNSnvD1FdrxJvuv9UW
 S+FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796577768; x=1797182568;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oem0LlmFCwFwJ+En3V4N1TW8PkDSpbVu2im9JcNVfys=;
 b=lH1O/0Weia90Lao9YsFtzDgz6QmQjLWsu+sK2HuoJLO4t0zfEq7Yj7gh2jrvoDrt3z
 eCO4Vf6WQMX2Q2fqdQnUK+LfKxSNHANhJyMaPaQkIbQtrmyMkF4jzgBVR1+ynA6c1npg
 3XTfhNrbzDmJmn1AszH3DGAh6xNDDaqI1oG44g0oJ9FoY/joVwjBrEowWQLISPcpn+fB
 J2LrPtEoZUEo8wQnkwfLGk0RQPHO6xXOCLxgB6IfDZYpS7a+dGWMJ2wFoxFb7ENloPNN
 s095RNf8lrZ5xsNxgQyWRerzejgkqSl2u4DKSm3JA6spgB2nca/8xZIVc0OEENZB7sb2
 ipZw==
X-Forwarded-Encrypted: i=1;
 AL+hErHw8ptisy33ESrjPS+D4DThldAt3zq6FjfR7QWVBHN3GNBwe+wWrx74GbqJkRvjzZgZd66oaYhJ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGuxu9vWkOUQMS37LOhuMUulTiatKySGAFzvEXVQxl8Qhg0Q/6i
 H3vGhXr2WqKTPds3xZYu1EfEQxL55/jef18GzhOit4sxSjrJb5x/PUgxBQ+XhXKrbqNgKVuM8JS
 +PqFArR+Alg==
X-Received: from dycaq2.prod.google.com ([2002:a05:7301:7e02:b0:386:ca3f:244f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:106:b0:384:d59d:199c
 with SMTP id 5a478bee46e88-38751fc30d4mr8381605eec.1.1796577767524; Sun, 06
 Dec 2026 09:22:47 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:40 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172242.3911853-1-irogers@google.com>
Subject: [PATCH 0/2] drm/amdgpu: Wait for xcp and ualink sysfs kobject release
 on teardown
From: Ian Rogers <irogers@google.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following the Linux Plumbers Conference discussion [1], commit
b8a53320a885 ("Compiler Attributes: Add __must_init macro") and commit
45eeed1f8094 ("kobject: Require explicit initialization of struct
kobj_type::release") have been queued in driver-core-next for v7.5-rc1.
Commit 45eeed1f8094 marked three amdgpu kobj_types (xcp_cfg_res_sysfs_ktype,
xcp_sysfs_ktype, and ualink_xcp_info_ktype) with FIXME comments because
their enclosing structures (struct amdgpu_xcp_cfg and adev->xcp_mgr) can
be freed before final kobject cleanup finishes (for example under
CONFIG_DEBUG_KOBJECT_RELEASE=y).

This two-patch series resolves those FIXME sites:
  1. amdgpu_xcp: add completion-based release callbacks for
     xcp_cfg_res_sysfs_ktype and xcp_sysfs_ktype, wait on teardown and
     error unwind, and key amdgpu_xcp_sysfs_entries_fini() off
     xcp->kobj.state_in_sysfs rather than xcp->valid.
  2. amdgpu_ualink: add a completion-based release callback for
     ualink_xcp_info_ktype and wait in amdgpu_ualink_xcp_sysfs_remove()
     and the amdgpu_ualink_xcp_sysfs_add() error path.

[1] https://lpc.events/event/20/contributions/2392/

Routing note: Based on driver-core-next (commit 45eeed1f8094). Please
let us know whether you prefer to Ack these for driver-core-next ahead
of v7.5-rc1 or take them via drm-next after v7.5-rc1.

Tooling note: An AI coding assistant helped audit teardown/error paths
and locking, verify Fixes commits, and draft the changelogs. Both files
were build-tested as part of amdgpu with LLVM=1 (x86_64 allmodconfig)
and checked with scripts/checkpatch.pl --strict; not runtime-tested on
hardware.

Ian Rogers (2):
  drm/amdgpu: Wait for xcp sysfs kobject release on fini
  drm/amdgpu: Wait for ualink xcp sysfs kobject release on remove

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 29 ++++++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c    | 57 +++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h    |  4 ++
 3 files changed, 57 insertions(+), 33 deletions(-)


base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1
prerequisite-patch-id: 88457d4b66de450f7202f3723fd8a53cf0b82f4e
prerequisite-patch-id: dd14276baa6d3a7d32438adbcf5c4e4b750911c6
prerequisite-patch-id: a49888d5ad816edb2081746af3e4fdaa642f819f
prerequisite-patch-id: e3f207b10ba4584add241557597d6105c6c851a6
prerequisite-patch-id: f1720b5d072379ec2605eefbb78ff28e20e3ad72
prerequisite-patch-id: a5fd6ea78746efaaf98efcddf7af7d3d0a3ed90e
-- 
2.56.1.915.g69d5ec7298-goog

