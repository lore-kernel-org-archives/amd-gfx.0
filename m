Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1FE606A6A5
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbTPCi66
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBE4010F258;
	Sun, 13 Dec 2026 20:45:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D9ED10F264;
 Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3747244263;
 Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797194739;
 b=FTfmZV3fv8aUs9Z6WE4usa3YnUEsGKF+zpHoK5XjxZQ3k6lIOs/Mh8tDb8s9VQB0PCp3
 ROloRuu2fayb32eIia5K3KZ6/4axXuny++/Bqe42ya2DfnOhOzrhvTPooGijoczEmtns5
 +Nlvix/nx9QG8e2j68/y80kpMlyhrg6wpAcfL6rscVLNHgIN3Iu24dE3ad6gBzBmVA6ZX
 5Wdb34ENYNbazr9ltA4oiMQcwDw4/+CR7EdpVTtGwqthLLPnlFENBJKw3LVvduKdFvxin
 14pxm/KOsQ8/ik31eCakoO79URA3eBmdgMEpg0BHIBKAE8t437jgAeKriVgxPvpzvFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797194739;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=iE7SLtxfHeQWFw3s4E9z9b7SXdLFUmlJWjRaZtQp4Bg=;
 b=VANUynhuRiALUdJmZDuX0J7CQqOEpfTsSmDhdHs/DC+2U5Twb7uH2L+jRPzZe1WweTma
 M8LcNUlV/qaMHc8tUaaJYTpZwZxKwWUNSXNsO8TbFIyP57dx6R3wzPxtjPePhkmKeRwPs
 6kUvabC9+Ip803Vw7msl4wLZGlzsROtREzAxJxC6bu3urDUIHNK19iyDWoveubw1FYmKo
 ufOBm4jb3xtYb6a/XBD2IF56lax210ftTbfTQJxrEB9kAsRRp8Wixg8LJIqL/1ieLwYez
 1p1lEGd5iSg6QYa6yZc6jStuuC2xkv67SFKZoGoHrA1c3WyyuKwGheUWfFilm9vSsWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 042491F01563;
 Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194739;
 bh=iE7SLtxfHeQWFw3s4E9z9b7SXdLFUmlJWjRaZtQp4Bg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=GbTPCi66jMdwpKNogeKSAj3tiiBzn7bHgHdJzCT3ZEMCngl6siHLc9p9bJ50ZZk74
 HPG/n3ijpH7drfCJKJWR+NJt5oXJsdPa6TZ04aWKs3ExtCo6dJunY2gWgQEpjt2Xax
 q9ATBWLmuB6Wd6RBDIvHcnvMYTVbvA1BhY/PiV98CyQwXgIJq5AioFy8WtdJIbEXqM
 3ze7hY0lR7QUwAdWxG3rW+OdwvyMiLKNhf25WhdAx6K9TzkLcevwPwz3ok2KhtnARm
 WDf3D9qzasmvg1HGXw/2RGm7UlZ8QY1oVqoDVWyfzPgoezsgb1bwf1kTW94P0v1hga
 OD7e+isgYWiCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 84BBD536BE;
 Sun, 13 Dec 2026 20:45:37 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:36 +0000
Subject: [PATCH 2/9] drm/connector: Use drm_connector_for_each_mode() in
 GETCONNECTOR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-drm-connector-modes-lockdep-v1-2-3d30b2915dfa@hsal.es>
References: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
In-Reply-To: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org, 
 Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1620; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=1jjIZKzoQlaFVVVNpUnYeTn4YcfWxXntx5XAifwQArw=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ38fxtez4mhL5d8/sQt2i6BmnJEuq9ATiy0Ved
 O95ZLb3bH1HKQuDGBeDrJgii+4NTwaWiZNn5hQ9XwIzh5UJZAgDF6cATGT9eUaGFf2LPupW+Cwr
 9HByOP0mYxvLY76KzVGLNp5KvN5j+/gHFyPDu5TWeE4HgUL5Myv7lq78eqdh08S4bgeZZU/2ZcX
 n3JDhBgArxUrZ
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: hugo@hsal.es
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hugo Sales <hugo@hsal.es>

drm_mode_getconnector() holds mode_config.mutex. Walk connector->modes
with drm_connector_for_each_mode() so the loops assert it

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/drm_connector.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index da0b16f25ac4..75e64d5fbbd7 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -3701,7 +3701,7 @@ int drm_mode_getconnector(struct drm_device *dev, void *data,
 	out_resp->connection = connector->status;
 
 	/* delayed so we get modes regardless of pre-fill_modes state */
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		WARN_ON(mode->expose_to_userspace);
 
 		if (drm_mode_expose_to_userspace(mode, &connector->modes,
@@ -3718,7 +3718,7 @@ int drm_mode_getconnector(struct drm_device *dev, void *data,
 	if ((out_resp->count_modes >= mode_count) && mode_count) {
 		copied = 0;
 		mode_ptr = (struct drm_mode_modeinfo __user *)(unsigned long)out_resp->modes_ptr;
-		list_for_each_entry(mode, &connector->modes, head) {
+		drm_connector_for_each_mode(mode, connector) {
 			if (!mode->expose_to_userspace)
 				continue;
 
@@ -3751,7 +3751,7 @@ int drm_mode_getconnector(struct drm_device *dev, void *data,
 		}
 	} else {
 		/* Clear the tag for the next time around */
-		list_for_each_entry(mode, &connector->modes, head)
+		drm_connector_for_each_mode(mode, connector)
 			mode->expose_to_userspace = false;
 	}
 

-- 
2.56.0


