Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47DF606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 16:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iL4uzQ6E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76F5010E6E0;
	Sun, 20 Dec 2026 16:39:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C587F10E6E0;
 Sun, 20 Dec 2026 16:39:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C72F2618CC;
 Sun, 20 Dec 2026 16:39:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38F71F000DC;
 Sun, 20 Dec 2026 16:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797784763;
 bh=QzYeSc9HUlSIHAZz+ozO5bgFHhelAYMKdNBjPRuT/jQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=iL4uzQ6E3KXUJruw7ne/4J7Ul25fDjDO5onXlyWASzqgMtyFnk35sUOjPSDeCR9Ft
 u6YJZGzygExqw5/4O78H9JbJMhS8Vxh5hhcss36xRNa/GHsJaPcqizPnh/WzM9fRxo
 4H0v84aWiR9V1r9UkSmg6JS2tii04MoAwqLs0O7/8NeZ48LyY3v64ThUg6Y0AKP09F
 pClxbIKqGeZdLRfBBVgu3tsVqsCfTzjKGVxHHLKLwDLAbKZqQfWTJ0NSHmN1gDCdop
 wwyy07SQoYwH2TtcumZvd5OI4ytjiBAwcXhiFogveMmwOaikBllpm3WcS7JsoV8Yyz
 Ynaio00qDTjlw==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH 2/2] drm/amdgpu: dump a single device directly on a job timeout
Date: Sun, 20 Dec 2026 11:39:20 -0500
Message-ID: <20261220163920.3069286-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220163920.3069286-1-sashal@kernel.org>
References: <20261220163920.3069286-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A job timeout on a GPU outside an XGMI hive during PCIe error recovery
can crash or hang the PCI recovery thread: slot_reset() or resume()
walks its device list into the stack of the timeout handler.

Without a hive, amdgpu_job_core_dump() links adev->reset_list into a
list on its own stack with no lock, while the PCI error callbacks keep
the same node on their own list under the reset domain lock. The
timeout can still fire during that time, because the schedulers are
only stopped with drm_sched_wqueue_stop().

A single device needs no list for its core dump: dump it directly.

Found while reviewing a fix for a report from slockdep.

Fixes: c67db6a6a6be ("drm/amdgpu: Do core dump immediately when job tmo")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b27..07d21835f1d23 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -57,8 +57,12 @@ static void amdgpu_job_core_dump(struct amdgpu_device *adev,
 
 	if (!amdgpu_sriov_vf(adev))
 		hive = amdgpu_get_xgmi_hive(adev);
-	if (hive)
-		mutex_lock(&hive->hive_lock);
+	if (!hive) {
+		amdgpu_job_do_core_dump(adev, job);
+		return;
+	}
+
+	mutex_lock(&hive->hive_lock);
 	/*
 	 * Reuse the logic in amdgpu_device_gpu_recover() to build list of
 	 * devices for code dump
@@ -79,10 +83,8 @@ static void amdgpu_job_core_dump(struct amdgpu_device *adev,
 	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
 		amdgpu_job_do_core_dump(tmp_adev, job);
 
-	if (hive) {
-		mutex_unlock(&hive->hive_lock);
-		amdgpu_put_xgmi_hive(hive);
-	}
+	mutex_unlock(&hive->hive_lock);
+	amdgpu_put_xgmi_hive(hive);
 }
 
 static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
-- 
2.53.0

