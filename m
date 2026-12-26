Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13016606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 26 Dec 2026 14:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=DiXmEl+N;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vrIMlS8I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A87110E049;
	Sat, 26 Dec 2026 14:34:36 +0000 (UTC)
Received: from fout-b3-smtp.messagingengine.com
 (fout-b3-smtp.messagingengine.com [202.12.124.146])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 154C310E049
 for <amd-gfx@lists.freedesktop.org>; Sat, 26 Dec 2026 14:34:25 +0000 (UTC)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.stl.internal (Postfix) with ESMTP id 3B5F01D000F0
 for <amd-gfx@lists.freedesktop.org>; Sat, 26 Dec 2026 09:34:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-03.internal (MEProxy); Sat, 26 Dec 2026 09:34:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
 cc:cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to; s=fm1; t=1798295663; x=1798382063; bh=SfHQoY3QicXkMPui9257D
 A3wLImbQ4Gdy4ze7ZoHaQQ=; b=DiXmEl+Nw0Vm934SJIkWovTOSHbeer2vevSZX
 7cn06K718617E8gnC6y7z5cSgMDOlJsxq3od3ogXEuy1stDM65Fv8s5Alk8yLxqA
 UFa98eJYz8YaNL5FqvLiVUDtWuqExvL6S7gCLhfuGCWbK9HGcIpmc7RUn06pHTbN
 WNgRLu50q71Zb1KykxPYxLGqKRVltqBY2r4wFrScnEp+ve7yhOF0jbFcGd4Xr50Z
 Q6utYyeIAVSgfZtsa8g7qCUAi+SiAe5zV2pE7duaAUdkCyu4HB93uFTUOjk8YS9L
 BD+J2ng3mwDvmiHLIzhxEy+9aS6IhSA+WH5ri69wguayTnkcw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1798295663; x=1798382063; bh=SfHQoY3QicXkMPui9257DA3wLImbQ4Gdy4z
 e7ZoHaQQ=; b=vrIMlS8IbHN8nwN+N0u9QLU5y0Ceto7MhCpMu5+3A1/y5o99CQW
 pq/R72wC+JgTu7hNHxbvCR9zvgYVFrBUlqLwi7kNVIohlcVT7G/LmV6HSL7tOoBS
 4tHC72a9iYbmM0iUqgyEOTKRyx7fRP41rlNpK8wE7njU3FlWnJl0v0ua/VPfeyKU
 GgHd4pvmq2Lr6taRRRzCTJSt5Q38EpB34NBvoTzBb7dlRtoG5nkreeI8yxG9oGKk
 OfHsK+ZqUf5iPxPEKQKBg0lZ1LMHF2ipKYGlSzjiN00cs7nd7jae6zO3J0yPr3gn
 jLufHc265VrDGZZyoATd1UWa736z5INMFfA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798295663; d=fastmail.com;
 mf=PGJhcmFudEBmYXN0bWFpbC5jb20+;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==;
 s=fm1:rsa-sha256:a2U/9ICdMyGHTLp2ZlWJD+BA6TFimAZcBLjnTy9MqvcrOJ7
 zG6RBHK0xQVaGwx9ksXaC2KQHCxyrYYGyK9tFS2AgLEo/LERm+FImcnl92JWBSJx
 GBUhBdPu4lZWPb3rn6RXs+oyCzBHc985ozzcxAyAshApFlrOBdIbXbUdSYcOZN4j
 wCdP7JdSR2DyQ4wDU8LvMZ71riPHyjjU2SskJFpmLxEpOp5fUJe0NhWWCuRWJdlB
 jWKariK/fWj9kCyP0T29xwb3RPpfmSZgKlO1HveV1mrSJERp4fKTK1M8FsnpO7su
 E+0zIt72YM8dy83RylO0xYBsaa8uHmqkpj4jVbQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=9;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:CXry3WnmwMAYmozDAZ5dYHn4Phlvgc1YRaPFLT2ZdnA=:E39uyrB8B6tbtWwdCKf+XEEPnrcZFQ71lvDONFH/ogo=;
X-ME-Sender: <xms:b9Ava5k_japZvIv-ExKJyMxQn_cw_3jZ8y90iVWJIyocMpTeokKVuA>
 <xme:b9Ava-L5QLh6DJOA6bI1L6cSTDMvwabkBTf6LeaHNCfINvx9ysvb7taNy17QBYVQG
 K265_OoNpkldPIgPuGzseYXE8z91nLmR6uWlVhur3wn0hPnnwewEjgE>
X-ME-Received: <xmr:b9Ava25A-ZK9mCVfTQ2PoXWI-WMkKD6FxDEd6HW4ExAPZkykICQdk70>
X-ME-Proxy-Cause: dmFkZTEUhD1ds9WlkBR+f8SqsyMTothFPzi3BZy85tn9qzFJealFXijhxwh91TJN96g+7d
 3bLDll7VE4dSStP73k22yaZJViwtbTndVH/HYw2gS5l9Lmq3IzCyoVNXyb3oSghMkJlVQw
 dUNnmkyrOiagKHCR1doSn29K9973HO05cLw87hboSkMAbUsEY0pOWndGb+s1O3Bm58dytN
 /hkVBYSOKdj9SP26rkAwpH6/c8D09aj4aEpJJrutB2oPDjALDJLVhYIH3dPHGvYQuSlB+m
 g0ia6P1BPDn9aUG4WeEFbNremNjnE43GbWUOf5+XW3py+tnpblEtpeQv49JWndllkX+Tqf
 OTQ8d/TeRnwk3ThFcnHl5vw0th5Am+Ip80qIXK+tjTssD0Y4rd4VrYJjErFhNMtjjduSPW
 1qfSAUg8y4HyUz8uhtj2apCGHeI031uZcyww+1DY00/n1hnwdl4LBm0jI/ZK5d+mGLFW74
 Cbs0kBnXCkTl4iW9sV0RFCYJmFN10CWyR+BrSmR2nGD5hoKciSd8krM0cg6c1SnaRmx2Iz
 pSXbpWVShGcYsX9NbbPbhxq/NSYy6aYfbvw1S72iD/AavffveuubFgyvYOl0fI6NOXqntN
 o91Tx/qE9OIGFKZlYl67kJeFscVNlKHE/Z1OBUcpvhZW3MWupZM0CeJbgWNQ
X-ME-Proxy: <xmx:b9Ava61hm9xsYIHxXc_NG08bA96VuQqkJuLb_m5sX-FQi9vmaX-5KA>
 <xmx:b9Ava0d7bqdEa5fE1-HZggl6uZ5c3sKJJeCua7w4gGZh6pqVNVvXkg>
 <xmx:b9Ava4dLDsPCEmhVwlxe5B40EcUKqDsNZaDNqg7_h1uTYJ0nQeoNZQ>
 <xmx:b9Ava3xOqYJhRXMrCQ_AQg9GCHdYHQCTfyACH0j3cO5om_M7_8LaqA>
 <xmx:b9Ava0rl-60vi9LHlwxY24aMKo9I1nm32FaKvIh1ztMaZlS7pFOnsI0j>
Feedback-ID: i9dce4b48:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 26 Dec 2026 09:34:21 -0500 (EST)
From: Baran Tuna <barant@fastmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu: Wait for all Aldebaran mode2 reset workers on
 failure
Date: Sat, 26 Dec 2026 17:34:17 +0300
Message-ID: <1ab911378917bcf79c91d88253e8d542443c7ae5.1798295520.git.barant@fastmail.com>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Aldebaran mode2 reset queues asynchronous reset work for each device
in an XGMI hive. If one device reports a reset failure, the completion
loop exits early, potentially leaving other reset workers outstanding.

This allows the reset locks to be released and active_reset to be
cleared while other workers may still be running.

Continue flushing all reset workers while preserving the first error
reported by a device.

Signed-off-by: Baran Tuna <barant@fastmail.com>
---
 drivers/gpu/drm/amd/amdgpu/aldebaran.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/aldebaran.c b/drivers/gpu/drm/amd/amdgpu/aldebaran.c
index 8686c6dc2c08..1403d794040e 100644
--- a/drivers/gpu/drm/amd/amdgpu/aldebaran.c
+++ b/drivers/gpu/drm/amd/amdgpu/aldebaran.c
@@ -197,9 +197,8 @@ aldebaran_mode2_perform_reset(struct amdgpu_reset_control *reset_ctl,
 		list_for_each_entry(tmp_adev, reset_device_list, reset_list) {
 			if (tmp_adev->gmc.xgmi.num_physical_nodes > 1) {
 				flush_work(&tmp_adev->reset_cntl->reset_work);
-				r = tmp_adev->asic_reset_res;
-				if (r)
-					break;
+				if (!r)
+					r = tmp_adev->asic_reset_res;
 			}
 		}
 	}

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

