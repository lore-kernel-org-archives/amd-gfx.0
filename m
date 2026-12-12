Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370E0606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 16:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLC8PcWV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 103F810E56F;
	Sat, 12 Dec 2026 16:32:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5DAD10E03F;
 Sat, 12 Dec 2026 16:31:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 46CD261248;
 Sat, 12 Dec 2026 16:31:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797093117;
 b=GfAdfXWRgkYC332/+ogXNEp5fHaBKXv3hsAoVekkFHy+eNR5RsoDaN1EcGMMU6x4V2V7
 bCx3f3On9h5JY3nY8ckPqNWUovyOU7gW+hflIU4LwJe57Oa2rB1Q+8ueoi3ISFXTHh/rq
 LS05ut1hKb8WG5hcFrM58elz37ZrpyWF9R/6BWU4eL2xrcDQtsmW9vBRQuJj0FYqoHEaM
 o1mVQ/NUcfAm1JYl0X2ZLZgYS+3xRzXToYsDE2V1ZERjKfnfm307rxPIhQLFUuOEPNvzM
 o7BkinNU9eXzl+XMbnykTaNW4q7YcH5pErE69C+WL18XKCsa/ZteAvD/VB7uLu1pc9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797093117;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=AD04f2ZaXnyJ7zG8tixAt9+njhA+/UKfp8TX71v7+2Q=;
 b=cT+QVN8xQgs1PmY7OOhsVc7C2jyYs2Pi3cW1450HPkjj5HicWYLmNKc7QMTajjpV9xwu
 9BXHInzS07EqEtEwD0f4o2YPsqw9aDAgafbnS7xy5EKb8qOJUHRA8KIP9UP7Aw//NopFB
 zzVkMAwdO4EIAqv/U6bifX51icrgb60kOWHMbj9Li+4sWTC9UMKpWZSssaRUNV0q8hnr2
 nS0Qc8gCPJc8jTz8aF14A9KzzLRspQCoji3tXXfwSwE+gPJ5gVQjVkBtQ6kmVsxOnje28
 x4pU95zL40XPF9dbHhOU/1RCtK1TRYyw+o53Wkpfc0kHTnt2yvKj0Xbi5lawsSxJebA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 800991F01562;
 Sat, 12 Dec 2026 16:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797093116;
 bh=AD04f2ZaXnyJ7zG8tixAt9+njhA+/UKfp8TX71v7+2Q=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=MLC8PcWV5ds0wm1jUeTyTdgfYuFotWCLBdvBocNMITSczyMf4reHa22uVyUfKzB4f
 rEKrI0KHb7HlzszR3niy/kjF6IOmtJe0GFf1JczWg5U2DXEApYN03CGl8CqZ6JkhlP
 EBkzwIcuF7KZFn6Ghu4y+jBy7cbjoGrJYbe8xrQXd4fZRIOuvgk3PaaQsRj2MREVOM
 rzBZtcHzCrgOcMn38w1tuj7iT+RyVME1xgF+Hzl6++H/O5r4SWWOpGbpfZ6daOYmFG
 iyuUMDdubJy9zN/huOPx14hJnXmmCr18eXKoY7fJ+t7CrJmjdszA4Idck9cfpPkEoU
 uYMfVKC2GSd7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0B1DA52F7E;
 Sat, 12 Dec 2026 16:31:56 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Sat, 12 Dec 2026 11:29:32 -0500
Subject: [PATCH 1/2] drm/amd/display: stop advertising fp16 on DCE 11.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dce11-64bpp-v1-1-ffb9ccb42dd4@etsu.edu>
References: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
In-Reply-To: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797093115; l=1873;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=ke613Csi+TSdI6MgmILif5IqO9zInCX6/HNrOjvGu2U=;
 b=WRmLcyGQ9ki+mi+W4FERl6VKb7D1J6Kppr+Vp+pTalOtu9pjCEZc5vriH/PAyxzOOLg6n9nH6
 3rFqLF11p/IAbrgkxZ/GC6t6Zx0ePbsenTNWB+9hDF8tzackmdiK10+
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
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
Reply-To: hornejd@etsu.edu
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

Carrizo (DCE 11.0) scans out fp16 framebuffers with wrong colors. On an
eDP panel, a color-bar pattern in DRM_FORMAT_XBGR16161616F is shown as
green and black bars, and a gray ramp below it as stripes; in
DRM_FORMAT_XRGB16161616F the screen stays black. The same pattern in
DRM_FORMAT_XRGB8888 is correct, and its per-channel CRTC CRCs differ
from those of both fp16 formats.

DC programs the plane with GRPH_DEPTH 3, GRPH_FORMAT 0, float prescale
and the line buffer at 30 bpp. Changing GRPH_FORMAT, the prescale, the
input gamma mode, the color expansion mode, the endian swap, the DCP
clock gating or the line buffer depth from debugfs while the frame was
shown gave no correct picture.

fp16 was enabled on DCE 8, 10 and 11.0 together; that commit says it was
verified on DCE 8 and assumed to work on DCE 10 and 11. Stop advertising
it on DCE 11.0, which covers Carrizo and Stoney (Stoney not tested). The
16 bpc unorm formats show the same problem; dc_plane_cap has no field
for them, so they are handled separately in amdgpu_dm.

Fixes: 4b6b7437b19d ("drm/amd/display: Enable fp16 also on DCE-8/10/11.")
Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 drivers/gpu/drm/amd/display/dc/resource/dce110/dce110_resource.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/resource/dce110/dce110_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dce110/dce110_resource.c
index 19252b25bce0..a0298686ce27 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dce110/dce110_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dce110/dce110_resource.c
@@ -408,7 +408,7 @@ static const struct dc_plane_cap plane_cap = {
 		.pixel_format_support = {
 				.argb8888 = true,
 				.nv12 = false,
-				.fp16 = true
+				.fp16 = false
 		},
 
 		.max_upscale_factor = {

-- 
2.56.1


