Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC17606A331
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HotsTgqT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4647010ECE8;
	Thu, 17 Dec 2026 09:49:34 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B30BE10EB00;
 Thu, 17 Dec 2026 09:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797500967;
 bh=s9j6cvpT40hpZKGRF9oOpr3SZKI+a1Kn+RJVcszXJlI=;
 h=From:To:Cc:Subject:Date:From;
 b=HotsTgqTtvTnbA6A7aahQslcBfyJqrS+1USgszUFonoUu/EHE9uvTtDYbV/WOOM+5
 Sc9rFdd7LibQxG6rF66/3lD8js34L0Kc5q3hbCmT+P+m6HkGXcS1qXqCDoek/+Yby0
 fruBuXG+BvVPqtIejPOFSEf7mJ67ADkk6lXoEYMvyH0Uy7bF3apofN02vwO41xEhSC
 BJMwAJIXxeIAcpr8DsCi6DQtBttAFkqheiTxHxPEFtRoDxPS5o4QkU7eO+AiwUsFto
 MnEgUB7COnhgDe7peKa1vzgEpPJukecsL5dklzgu6BYdGxL7BvlMwapjz8ezzxlX9U
 4fm/L1csLb4/w==
Received: from vignesh-thinkpad.. (unknown [100.64.0.157])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: vignesh)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id D21E217E0311;
 Thu, 17 Dec 2026 10:49:23 +0100 (CET)
From: Vignesh Raman <vignesh.raman@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: daniels@collabora.com, valentine.burley@collabora.com,
 helen.fornazier@gmail.com, airlied@gmail.com, simona.vetter@ffwll.ch,
 dmitry.baryshkov@oss.qualcomm.com, lumag@kernel.org, robdclark@gmail.com,
 robin.clark@oss.qualcomm.com, linux-mediatek@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-rockchip@lists.infradead.org,
 amd-gfx@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/2] drm/ci: remove rk3399 jobs and uprev mesa
Date: Thu, 17 Dec 2026 15:19:09 +0530
Message-ID: <20261217094916.3260449-1-vignesh.raman@collabora.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series removes the rk3399-gru-kevin jobs from drm-ci, as these
devices have been retired from the LAVA lab and uprev mesa.

Pipeline: https://gitlab.freedesktop.org/vigneshraman/msm/-/pipelines/1824016
MR: https://gitlab.freedesktop.org/drm/msm/-/merge_requests/261

Vignesh Raman (2):
  drm/ci: Remove rk3399 jobs
  drm/ci: uprev mesa

 drivers/gpu/drm/ci/build.sh                   |   3 +-
 drivers/gpu/drm/ci/build.yml                  |  24 +--
 drivers/gpu/drm/ci/container.yml              |   8 +
 drivers/gpu/drm/ci/gitlab-ci.yml              |  18 +-
 drivers/gpu/drm/ci/image-tags.yml             |   6 +-
 drivers/gpu/drm/ci/test.yml                   |  21 --
 .../gpu/drm/ci/xfails/amdgpu-stoney-fails.txt |  11 +-
 drivers/gpu/drm/ci/xfails/i915-amly-fails.txt |   6 +-
 drivers/gpu/drm/ci/xfails/i915-amly-skips.txt |   1 +
 drivers/gpu/drm/ci/xfails/i915-glk-fails.txt  |  27 +--
 drivers/gpu/drm/ci/xfails/i915-glk-skips.txt  |   1 +
 drivers/gpu/drm/ci/xfails/i915-jsl-fails.txt  |   8 +-
 drivers/gpu/drm/ci/xfails/i915-jsl-skips.txt  |   1 +
 drivers/gpu/drm/ci/xfails/i915-tgl-fails.txt  |   1 -
 drivers/gpu/drm/ci/xfails/i915-tgl-skips.txt  |   2 +
 drivers/gpu/drm/ci/xfails/i915-whl-fails.txt  |  14 +-
 drivers/gpu/drm/ci/xfails/i915-whl-skips.txt  |   1 +
 .../drm/ci/xfails/mediatek-mt8183-fails.txt   |  17 +-
 .../drm/ci/xfails/msm-sm8350-hdk-fails.txt    |   4 +
 .../drm/ci/xfails/panfrost-rk3399-fails.txt   |   3 -
 .../drm/ci/xfails/panfrost-rk3399-flakes.txt  |   6 -
 .../drm/ci/xfails/panfrost-rk3399-skips.txt   |  27 ---
 .../drm/ci/xfails/rockchip-rk3288-fails.txt   |   3 +-
 .../drm/ci/xfails/rockchip-rk3399-fails.txt   |  76 --------
 .../drm/ci/xfails/rockchip-rk3399-flakes.txt  | 181 ------------------
 .../drm/ci/xfails/rockchip-rk3399-skips.txt   |  26 ---
 .../drm/ci/xfails/virtio_gpu-none-fails.txt   |  21 +-
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |   6 +-
 28 files changed, 84 insertions(+), 439 deletions(-)
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-fails.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-flakes.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-skips.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-fails.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-flakes.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-skips.txt

-- 
2.47.3

