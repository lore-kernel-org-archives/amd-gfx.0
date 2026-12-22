Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70229606A68F
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fm/DSivP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DD6910FC4C;
	Tue, 22 Dec 2026 20:20:43 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDB7410F07A
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:24 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b9149a795dso11686187b3.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970824; x=1798575624; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
 b=Fm/DSivPHieYz15hzkr0ti8vdTRSYMTXpJB81y0vOgRXlDC/w9GL1B7mbqniwu2hD2
 nwR5DLi4ePsjPfNxspgYWkS6DA+UbxoiGvy/Wc9Zh3NOklBfopctmCKEWJGySTyIyfRb
 BtaAn1sn6xQcrPubrMcxXUB6+F8fMzi6MGbZC/DEGMHCN3j/BlpgsmktCfL6VAa8TZcF
 t7Mwz715hBaZZObbyUoI3qIaYm8xHF8OrNK3hub+IASos6BLfGIiIVwl98t2LrvYxL/y
 DJMB3dJmNaD0UD8c5RSiRodLp1aFeIW5LoJQHNMvHJBnCaCh4MUP2qyq0hvUcf2gewm1
 ilDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970824; x=1798575624;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
 b=L+uE1fcIs8Sx/QNDSEfrof+FNSJi2+wPiDCYoL+HzKy/s9c4I/ogbnlCYbTc9U2bvH
 KjuiWPRjn5Pm1KhK4ykb4T/ElfdXB9UPU03Z7OT6zYAONiqwLm1j2OR716AdEWfzU9WY
 jZCJTO3dDcpsc9ABFF1sBVorJAUb1SnILu5cvl2OhxTuzWf6+d3fsdOXEJ0OSX4fKlmh
 gXkF0pXG1FOM2nZEbXK7Yx6j2m0DFNLujduPywcZbYcYnV9hRBRdYyTNg9z//MUFhkfZ
 lz1yIF1mxbolDW6dFGIT1j1u1zp0FcBnF6fqbWTtvRc1qvox0MdSiikZ0Jkk5ydSLgzN
 WbTg==
X-Gm-Message-State: AB4q+uEbBfk2yTT1Nb0gH8IbenuLj2GhEYlmSFhqrTa1iWn00ybhIgTo
 +20+DaaJ2rXm0XFBofDodK3O8HDiD/XUAZ9vH7fg8CEwj44uMJi67bK6strjRs2z
X-Gm-Gg: AZFdTZeQiqBi3B9JtjCq1PxgjQFERgXfEzfZOW1xXN+2/dn5W0Wl3FRIv6KtE8Vk/Az
 ve4rh8Yg2Fq911fUG6OYjiWWB4C0SR2dM0rvXCFl9+jcuJvKdcrF0QxUS/31IPCl2YfxtsDuuyJ
 kgJSaA7K2vvDdAAcWfGOdY25LC90RTQNkcb7KMz+L4XQG75tqsobxtqHt7X9Mn9fwNksenIwSRW
 uvKEr2gxBHOLKRjixuPTLC5ttFyEP4RXvZmzaI9DTody4ldkhclgTL3wxVXfxRLtv/DTpILFvqJ
 gzIkoVs75pn+DuOkIIYckxkboG1zJ3LkIBDKLEC87rnoFdRkv/G8OPir7Fzm66G09h5oWlrXQ+I
 I1505IQUby/LmXmJOJPxb8x1Da6fXSncqT/fXYCW8tMcLPbeV7HaAt3JZnvei7CK9WiJrv8u+6q
 INoiUdUzAMvqMbzEKJJvRxW0LJRRUo090grYcNw2UGGS9hfz0h3MD167p6bhuS4UUCCCiRvyrZU
 atusWe3b9/earPZ2+1/1hFg40lbO9sFv1UuTvr57ZT9dR6Qn54dMQqcPtlq7ojUc+XSqYQfvvwg
 Bmbh3fCMsf75Y2ks/WE2WMBJUIdMcXlZrmDiiESGfsOFB7jQwoMboDDyvWwBG+x2r63wZHhjZUC
 NFmJu51EapDBsOl0ULzb9Nqkc5No7WXx2MVZc65CbEhTorziErGVVur+jAWklS4M=
X-Received: by 2002:a05:690c:5c15:b0:8a8:7e5a:dc2f with SMTP id
 00721157ae682-8b9192d4035mr9082247b3.12.1797970823910; 
 Tue, 22 Dec 2026 12:20:23 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b92603ade3sm3619807b3.14.2026.12.22.12.20.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:21 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:20 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:16 -0500
Subject: [PATCH 5/5] drm/radeon: free saved ring contents with kvfree()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-5-874970a1e56d@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=dspmvxJl/UwvccYpdJH9pn4KfyAaNBh70NgOqZkSibM=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btdY+X/sXmiWyDn73aelt1/UC+mL/ul7vLPU6N7Td
 28fqTev7ZjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATHXIDkaG2dEr9ofuuvfuZXbtld9qkduz39xQvVb29K1DaMceu6hoO0aGZcwXWDO
 6441OaXzaY93w9/GJufKLnkV9MJjb9eJbV2kDHwA=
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

radeon_ring_backup() allocates the copy of a ring's commands with
kvmalloc(), and radeon_ring_restore() frees it with kvfree(). When the
reset itself fails, radeon_gpu_reset() skips the restore and frees the
copy with kfree(), which is wrong if it came from vmalloc(). The GFX
ring is 1 MB, so the copy can be large enough for that.

Found by reading the code; I have not seen the reset fail.

Fixes: e5a5fd4df21b ("drm/radeon: Use drm_malloc_ab instead of kmalloc_array")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/radeon/radeon_device.c
index 9e4dc4531c90..3bd9fe3ea2f0 100644
--- a/drivers/gpu/drm/radeon/radeon_device.c
+++ b/drivers/gpu/drm/radeon/radeon_device.c
@@ -1806,7 +1806,7 @@ int radeon_gpu_reset(struct radeon_device *rdev)
 					    ring_sizes[i], ring_data[i]);
 		} else {
 			radeon_fence_driver_force_completion(rdev, i);
-			kfree(ring_data[i]);
+			kvfree(ring_data[i]);
 		}
 	}
 

-- 
2.56.1

