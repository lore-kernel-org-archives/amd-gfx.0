Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E4A606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 08:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=nJ6lNQMM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC16C112D43;
	Fri,  4 Dec 2026 08:09:55 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8919B112ADA
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 20:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=eQneJVFAo44tEnUAY6EDB5QtYM3a7VAwWKk6WSjCCJI=;
 t=1796331378; x=2111691378; b=nJ6lNQMMB0tNSBNqCc2r9j0lplgkNVnHGHDdS1NY99KAVd1
 xp2j4m9B+/yIhX8sFykCtdTr8cigs91YawAlP4pcpb0DHwvQYwurt3zRpm/RgG8++MoszNPthdxNU
 MxfZ8Oixp7HWwe3Awi910muAWNtk0aC6KQ9rZhbTO8Pq2EJ9YBn9UvoCI1PjkYunLhZHGxGUXNute
 dOZR1xjG0tgJyZZKVAfVIKH6wBndhojt5PgOk+kYmegWNTlxEwSAtrFVv9qv+hrQ2ciaKFWCMNgJi
 va+4qSnx7UqM5TWdOcAQZkht529mXoUqhJDCvFriFkf9lvxYHn70QxNJ3Q+oPiBg==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1]
 helo=quatroqueijos.lan) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <cascardo@igalia.com>) id 1xZDqh-00000001oRb-0G3N;
 Thu, 03 Dec 2026 21:56:15 +0100
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Subject: [PATCH] drm/amdgpu: fix documentation about amdgpu.vm_update_mode
 parameter
Date: Thu,  3 Dec 2026 17:55:59 -0300
Message-ID: <20261203205559.1035916-1-cascardo@igalia.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 08:09:55 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The documentation implied that any non-zero value would make the VM use
the CPU for updates, which is not correct.

Fixes: 23808afc61a8f ("Documentation: add a page on amdgpu debugging")
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
---
 Documentation/gpu/amdgpu/debugging.rst | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/gpu/amdgpu/debugging.rst b/Documentation/gpu/amdgpu/debugging.rst
index ac914d524741..5e742ec38376 100644
--- a/Documentation/gpu/amdgpu/debugging.rst
+++ b/Documentation/gpu/amdgpu/debugging.rst
@@ -17,8 +17,15 @@ number of options module parameters:
 
 `vm_fault_stop` - If non-0, halt the GPU memory controller on a GPU page fault.
 
-`vm_update_mode` - If non-0, use the CPU to update GPU page tables rather than
-the GPU.
+`vm_update_mode` - Use the CPU to update GPU page tables rather than the GPU.
+Valid values are:
+
+- -1 (the default): on large BAR systems, use CPU to update GPU page tables
+  for Compute only, otherwise never.
+- 0: never use CPU to update GPU page tables.
+- 1: use CPU to update GPU page tables for Graphics only.
+- 2: use CPU to update GPU page tables for Compute only.
+- 3: use CPU to update GPU page tables for both Graphics and Compute.
 
 
 Decoding a GPUVM Page Fault
-- 
2.47.3

