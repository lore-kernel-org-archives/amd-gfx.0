Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA698606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=crdIGFvT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9AD110ED2F;
	Mon, 28 Dec 2026 08:25:50 +0000 (UTC)
X-Greylist: delayed 601 seconds by postgrey-1.36 at gabe;
 Fri, 25 Dec 2026 17:05:11 UTC
Received: from cvsmtppost03.nm.naver.com (cvsmtppost03.nm.naver.com
 [114.111.35.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 998A810E076
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 17:05:11 +0000 (UTC)
Received: from nv1m-hmac-real-3 ([10.174.201.121])
 by cvsmtppost03.nm.naver.com with ESMTP id rkwbXaX9SAi6o8wPgeNogA
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 16:55:08 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208; 
 t=1798217708; bh=e9KvNxPay/4Y8hS61Pt14DXxKx52bmM37ag8KaBrASU=; 
 h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
 X-Works-Security;
 b=crdIGFvTuzzm3u/+LLwpB9Jjhguw3++OBQg4xFld+jRNzfzjgJ26QjjD85y14nrXV
 uMIGIfw6NAGDtKvkV+6Lqn7ehDGRPPXwYSkSjAqrrWGGd4OcmZFQvpDHncvGiTckmx
 wP2i3HWH4qQwynqOwxKfoU/QzEF3o7hvIVqGV6Jd1sn7AHYGjOPTaVXV2yTfbq5RBj
 7zRcqGU/lqJD8NMzT5FsDFWxqk0ny8m92qzdat9oz5SSPrvq/YdihvyebzYz1NEuRE
 ytYl8FYEiVgUKEhCPhCkGRIzn40oeGw4jVn7s9brFTIIZRpDpblFoxoTtKqFxcS/at
 TzTx2oSym6G0A==
X-Session-ID: ChqNl+uJTJWhMWr1QchbzQ
X-Works-Send-Opt: OfFZW408jHmqKBFnM639FBmmjAkYKxKdKxMdFqKlFXwkx0eFjAJYKg==
X-Works-Smtp-Source: YdbwKo2lFqJZ+HmXKAbX+6E=
Received: from localhost.localdomain ([203.234.98.244])
 by cvnsmtp007.nm.naver.com with ESMTP id ChqNl+uJTJWhMWr1QchbzQ
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 25 Dec 2026 16:55:07 -0000
From: Benjamin Jin <jinrudals135@naver.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-doc@vger.kernel.org
Subject: [PATCH] docs: amdgpu: fix typo in UALink documentation
Date: Sat, 26 Dec 2026 01:54:16 +0900
Message-ID: <20261225165448.16254-1-jinrudals135@naver.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix a spelling error in the device-to-device communication description.

Signed-off-by: Benjamin Jin <jinrudals135@naver.com>
---
 Documentation/gpu/amdgpu/ualink.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/gpu/amdgpu/ualink.rst b/Documentation/gpu/amdgpu/ualink.rst
index e15c8621e5a1..9419deeaecda 100644
--- a/Documentation/gpu/amdgpu/ualink.rst
+++ b/Documentation/gpu/amdgpu/ualink.rst
@@ -71,5 +71,5 @@ when necessary.
 Device to Device Communications
 ===============================
 
-Devices communicate via a protocol implemented in firmware.  Mesages sent to a
+Devices communicate via a protocol implemented in firmware.  Messages sent to a
 remote node generate an interrupt on that node for servicing.
-- 
2.43.0

