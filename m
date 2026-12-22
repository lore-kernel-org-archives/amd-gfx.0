Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D4D606A33D
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzsW617f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A5EF10FC4A;
	Tue, 22 Dec 2026 20:20:33 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A89C310F07A
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:18 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b90fc39805so11816847b3.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970818; x=1798575618; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ux8Xq4DT4rswgop3pHVErjQ8Bb/hsBTjE5pXwK6FgaI=;
 b=CzsW617fHHroja3z5fuF5q7KzA5mrc085UALScL2C3zX11BrCoxFtIS6pYBsRwO5L8
 9H9ssvygssHj+hAa8hypWUf4mtvhEO2YkiVLJP6Msk2D2sgxlhDw3Fbsh28+8xkXG45K
 Z8OCv5/qqdySGiT7LqM044jbaD3lcBnY54O+M8j/G7ndwxmhfPzRyDCvbtD1bykVtzJ0
 lLfVxSmkP38j6sIRiPTStMg1b+2ev+BeGhPYIMk0ot3LCqQwza6xkzhO6d7dwiuPuGXC
 LIuxxl9mDr99+k0ZWVaKDUNkIsh3ah6eg/36XeF2Q3NNcf1syuArvcE7r49aiTeSm9r5
 Gelg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970818; x=1798575618;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ux8Xq4DT4rswgop3pHVErjQ8Bb/hsBTjE5pXwK6FgaI=;
 b=y6C21HaEVPBi1RmC6mjPGCiKh6rJvGZJ2+OmKMo1twxnQlpJuMyA3KU/cZM7q3VyW3
 O1BmSxT5fYymy94baboyZs5bi/hFpWUVrdFCBB+OjsF0Zdc8r4dfFqqXXfOyozniqCcx
 Niy18qrk0DbGiKZL9N/JOM4JuJOiVNVKp1tj9Jufy4tMLEY56u2HUqXgirBF7WAUYFNG
 bfUgMgA7hBebKn+ucf/N0Hj8Gv/JRWY6vZrqLHtyVYlHfDIESEg9Ci6HpF7KnWmVLS7l
 RQceSxa1NHKIXoeppRZxpnRWYyZyIuS0FfRAkKp3nHTCu9ejwuNSQ+c9yfwGidL+hyUZ
 7l2Q==
X-Gm-Message-State: AB4q+uEkjGR3wE/pAcDZj606JndzL/+D6/RsoLKd/TuBreaJ5dFBmmd0
 h2oZIQ1wbJ0hRRZJy4ta1XAGjkG4YVjgT8vhH5iNJTx0OfpS3RnORHdDJIFp4o9A
X-Gm-Gg: AZFdTZeKNpwyJikYr907xdA8ZUw3ud7j8K/CM/Dh0aFRvuuIaBAvxalpIiiByFPDRo+
 kKPJKx3KRQrvBE4t/GL9LP6EuUquazFxMb6fwPT9ZnRHaOQ+IDEQZGrHSSRN11PETbDa5PK2FaQ
 kY7dKlGURNv5i01ypHVA/IefwKfa09wvf7ArUXZiW56pjig3SroiYbF3r9X74w1P9x1PpTmhf/W
 4rAsIlRdg8HWq+Fq+m+8qgivpIuKnQxsKKkLqhziu38qhsPmj7JHY96EIEVq6bu+H6+87QS4HHg
 iiEemsAS4y/DgGCkGFfiK7Q/Nq58XLJHzXQuifMtHmYHHxTEsdFIEa0JBb324/HRkaOJo6LHDl0
 2kQ9NOUznP2uWlWuqVT73qlWCbIYXSe44fxMX4SbMk3zfpDhgp9bbihSSC4l41TNZzsf4IBfkkZ
 GWCUC2rRO6PRblhSJJM7VulIrurTH5DYXA+0gUloFC5VV+pcRPqW2Di9Kwdlz/bPPlK+xNvxPjp
 6aU8kxezgB12dMdgoL+7D20jRzv/dHcxgjFdJS4phTkkYYWebLK8QLNRM9mVgrKzYIhb8+IvJfW
 76RbOJ25XcbLydHeco5eTvkO4LBpuBvDrCz5k5CNhSwQWX/rOKD+LlpmhiCVwduqGHxZMMoQEPa
 3eD5mA/VJJygZJUnjhCA2uaaxYf1RoDv4OqwE0J85/OcDdXMqWC5BdIRDScQONT9Fyt1xJvDeFx
 j/fobJHiIw
X-Received: by 2002:a05:690c:81:b0:8b4:ecc0:2fd with SMTP id
 00721157ae682-8b91936b90dmr12395687b3.31.1797970817648; 
 Tue, 22 Dec 2026 12:20:17 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b90da294d6sm23019467b3.18.2026.12.22.12.20.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:17 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:16 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:13 -0500
Subject: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback on
 big-endian
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2978; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=MKmVolSCt1CQkPyes04JusFe86dLlU3ScObV3+l/VAQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btfYT1vSZ6L0SenBpddZGxSayl6dcRPOn+GVZ3XVt
 JRZ7p1sx0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqs8sY/gr++Vj66/PjG+Dyu8pnnKamWQc1+fLcGtnXJVDd5cvN0cTwz9dcfc4JZ3
 yLYyl16IX+lr87L9vXSTCzju32Lfv+2v7BHYA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CP on r600 through CIK writes its read pointer to the writeback
buffer in little-endian: CP_RB*_RPTR_ADDR is programmed without
RB_RPTR_SWAP. r600_gfx_get_rptr(), cayman_gfx_get_rptr() and
cik_gfx_get_rptr() read it without le32_to_cpu(), so on a big-endian
host a read pointer of 0x60 comes back as 0x60000000, which
radeon_ring_free_size() treats as 0 once it masks the free count.
The ring's free space is then computed from the wrong read pointer,
and radeon_ring_alloc() can wait for space that is already free or
hand out space the CP has not read yet.

The generic function these replaced had the le32_to_cpu(); restore it.
The DMA rings are not affected: they enable
DMA_RPTR_WRITEBACK_SWAP_ENABLE on big-endian.

The same commit also dropped the swaps for the CIK compute rings, with
a comment asking whether they are needed. I left those alone because I
have no CIK card to test.

Seen on an RV730 in an HP C8000 (parisc), loaded with radeon.agpmode=-1
so that writeback is enabled, where debugfs radeon_ring_gfx showed
"rptr: 0x60000000". PCIe cards on big-endian hosts hit this by default.

Fixes: ea31bf697d27 ("drm/radeon: remove generic rptr/wptr functions (v2)")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Tested on the RV730. The SI and CIK paths (cayman_gfx_get_rptr() on SI,
cik_gfx_get_rptr()) are build-tested only.
---
 drivers/gpu/drm/radeon/cik.c  | 2 +-
 drivers/gpu/drm/radeon/ni.c   | 2 +-
 drivers/gpu/drm/radeon/r600.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/radeon/cik.c b/drivers/gpu/drm/radeon/cik.c
index a13635443833..4e0c0741b828 100644
--- a/drivers/gpu/drm/radeon/cik.c
+++ b/drivers/gpu/drm/radeon/cik.c
@@ -4116,7 +4116,7 @@ u32 cik_gfx_get_rptr(struct radeon_device *rdev,
 	u32 rptr;
 
 	if (rdev->wb.enabled)
-		rptr = rdev->wb.wb[ring->rptr_offs/4];
+		rptr = le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
 	else
 		rptr = RREG32(CP_RB0_RPTR);
 
diff --git a/drivers/gpu/drm/radeon/ni.c b/drivers/gpu/drm/radeon/ni.c
index 3890911fe693..126a177210da 100644
--- a/drivers/gpu/drm/radeon/ni.c
+++ b/drivers/gpu/drm/radeon/ni.c
@@ -1451,7 +1451,7 @@ u32 cayman_gfx_get_rptr(struct radeon_device *rdev,
 	u32 rptr;
 
 	if (rdev->wb.enabled)
-		rptr = rdev->wb.wb[ring->rptr_offs/4];
+		rptr = le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
 	else {
 		if (ring->idx == RADEON_RING_TYPE_GFX_INDEX)
 			rptr = RREG32(CP_RB0_RPTR);
diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 8b62f7faa5b9..5ff6dd935edf 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -2621,7 +2621,7 @@ u32 r600_gfx_get_rptr(struct radeon_device *rdev,
 	u32 rptr;
 
 	if (rdev->wb.enabled)
-		rptr = rdev->wb.wb[ring->rptr_offs/4];
+		rptr = le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
 	else
 		rptr = RREG32(R600_CP_RB_RPTR);
 

-- 
2.56.1

