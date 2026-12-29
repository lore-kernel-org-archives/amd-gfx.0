Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE2A606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghS1Nov5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36A6B10F6DC;
	Tue, 29 Dec 2026 15:15:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF24410F6DC
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 15:15:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 63BC360EFD;
 Tue, 29 Dec 2026 15:15:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6141F000D9;
 Tue, 29 Dec 2026 15:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798557323;
 bh=n7rWI9CYNSfsIGObkby6wLaBdC3h7eH/QU2aB46SywY=;
 h=From:Date:Subject:To:Cc;
 b=ghS1Nov5GwpYfWm6GOFmfSlFwkN+u2zIiO29doPLPWrFjrX7uMHxx73+2IYWi8nwS
 dB3Nptzcd10HmM9vaBeLl2xbnCAaLzyDXJl2rg+EYPjRE9m3WhJjrQ1jUxpRQWTnvS
 bGRi4yko5SOfLMc/GkUCw0IDqquxkIc6O4MPmpxcgOur6klPIZvfl9eeSBdaVY4cdo
 ZrCUIvo1SJD7yUkep+nbiRWpE/OcHYASutzjbo+K1HylB/2gL9s7IJwh7izq56T1Ue
 37xSdfoivJBOZ4neroasysidOswbif0eDQsYetaW4utoVh/qgd1I8LSxuOyP/Nr4yH
 PhYn2HT8PfG0Q==
From: Mario Limonciello <superm1@kernel.org>
Date: Tue, 29 Dec 2026 09:15:17 -0600
Subject: [PATCH] drm/amdgpu: ignore writeback connectors in runtime idle
 display check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-fdo-6383-v1-1-950f56d961e0@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqAIBSF4a3EHSekgj22Eg1Sr3UbVGhFIO49q
 +EH/zkRAnrCAF0RweNFgbY1g5cFmHlcJ2Rks0FUQnEhWubsxpRsJJOGW46uMq7WkPPdo6P7u+q
 H3+HUC5rj3UNKDwOo84tsAAAA
X-Change-ID: 20261229-fdo-6383-3c1d1ef0cf7b
To: Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, 
 Maxime Schmitt <maxime.schmitt91@gmail.com>, 
 Mario Limonciello <superm1@kernel.org>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_runtime_idle_check_display() returns -EBUSY when amdgpu_runtime_pm
is not -2 and any DRM connector reports connector_status_connected. This
check is meant to avoid unwanted display wakeups from hotplug events on
physical displays after runtime resume.

However, amdgpu also creates a virtual DRM_MODE_CONNECTOR_WRITEBACK
connector without a .detect() callback. Once probed (for example by an
atomic DRM client with DRM_CLIENT_CAP_WRITEBACK_CONNECTORS or via sysfs
status probing), DRM core defaults its status to
connector_status_connected and it remains connected indefinitely. This
prevents runtime suspend even when no physical displays are connected and
all CRTCs are inactive.

Skip DRM_MODE_CONNECTOR_WRITEBACK connectors in the connected-connector
check, matching amdgpu_dm_is_headless(). Active writeback usage still
prevents runtime suspend because DRM atomic checks require an active CRTC
for a writeback job, which is caught by the subsequent crtc->state->active
check.

Reported-by: Maxime Schmitt <maxime.schmitt91@gmail.com>
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6383
Fixes: dfc03588cf8c ("drm/amd/display: Initialize writeback connector")
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 5bd34ee2717b1..f2a3a93e8dc89 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2826,6 +2826,9 @@ static int amdgpu_runtime_idle_check_display(struct device *dev)
 			mutex_lock(&drm_dev->mode_config.mutex);
 			drm_connector_list_iter_begin(drm_dev, &iter);
 			drm_for_each_connector_iter(list_connector, &iter) {
+				if (list_connector->connector_type == DRM_MODE_CONNECTOR_WRITEBACK)
+					continue;
+
 				if (list_connector->status == connector_status_connected) {
 					ret = -EBUSY;
 					break;

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-fdo-6383-3c1d1ef0cf7b

Best regards,
--  
Mario Limonciello <superm1@kernel.org>

