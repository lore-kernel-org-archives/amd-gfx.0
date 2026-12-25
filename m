Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B0F606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDKSvWLo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 223C110F37F;
	Fri, 25 Dec 2026 09:34:18 +0000 (UTC)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D78210E422
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 08:17:51 +0000 (UTC)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f7607efdb3so30549875ad.3
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 00:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798186671; x=1798791471; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5GTw/H5gF6yL9vf2LKeTqnUCTsGYO0LdqTIYzM4OGMg=;
 b=xDKSvWLopA+2LvGAzL+6tPep6U0LHgoOgrNFJAAQzHm60t2uMgmw8W5m5dXghBtM+0
 fbGZMxJkF8LAbzesoI5zXpp/qpVm90vKwoGRXJnkDFjmXxda9eNGhtIKn1eGfeSAIj6c
 OsmR8xQDzKt6mjpD3T6WMV5OmTsofRd58jqmLjTLbUL50jQVvQkG5e77OGwFQqbyPD49
 J6CjUBBRVrQX2FQHR0uc6fxwPG/Ltc6/D1/t65R8Yyw7uOrwbQOwe8nvia4hRr4nKA8K
 ObCupRP9Md9ciVW11zRMYm6MNgeJo/xho0gSQYYFxAv1SzdD096lZ9UaIJSZUZSCyjMC
 xsaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798186671; x=1798791471;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5GTw/H5gF6yL9vf2LKeTqnUCTsGYO0LdqTIYzM4OGMg=;
 b=hmE1VvePuiCv1e4Nmc0Xv/+dO880DQtfv9ThUwFaEQ/A1QYGnY9EiRfkkhOKeuL06e
 RQWqQ+KfthTQV+bfCwjoDJyiZGgeDgbz/Qg7wVj3qtwCwal2SEy0ChXjonTlac++3a/1
 yMGSa/ecNtsVpQxvo8zd4pJ+4Tv3avOXtH6qxQEKJ+4fLxEEcXJDE0WE9TGvf7NyCPt9
 P6GSN9Z8jMsINHcud3mV9eZSbfs2oKn/zGoNYdMVcsKH+4WgjfshxkIaJrZUtnbgpfFE
 0yOxHO2jGrpmAZRNIf1CNpGavDWAEfeVLaz6lmy48M85B3CJiVytBYfI0hxwywxir3yT
 aO9g==
X-Gm-Message-State: AB4q+uG1fmhjdY+IIogaoqXBUYBzHEs0kqrAYYDbvfmrpxKi9eS5bdej
 mxFumP7Eo42iae/n45Oboxg3crZfdBTPgAJgkaJnqD5/qQ+1OVPPRp/k
X-Gm-Gg: AZFdTZfQSJHJna4PT6PP8apC0ZE0kdSMpG8l0scQgKPz0eZKM9ayf1MyAzZUgziKUyI
 5ALwSn4AbcuN3RAgGWJGNHYnVKJAjP9ivJLlS06GKRoRdVp14aFr0ghKMIEjgiMHeHR45yo9cef
 9hFD8um0rHUY2NA2/989aRYDbjuBjKauOa42QNXEWuFWVpxo4oQ/XTP30FaIKjzaw6so1lZC+mP
 VMLLpLhU+0mBpbLnTa+bB5ISQIgvasu46uviCCjbtMC9zIw2vKIr2Ayj1z3M7H7f+fFejYwRFC+
 aE0S/H3Q90farBpWr2tJMFl+Pt5zs8QMZaXjZkyiIEUzZqr6OLwG3OkK7BUb4lWgvCkWPdtP9Vh
 1gPFf807kDursLqGQh1Gj5QFCpuajHJrQ8+c2dBrclb7tEz8y02C9wDO2UB8UZDtzxABn6DAPxM
 JYEEwYBQI1pSwIuSd2uLa6YRPInjQemhPPzU1CCeLcNzi7nWRuU/yugbl9TXfQU4WRSNczXtl+W
 7EJVppcEXqqlJhVFLFziJAJqW66UDF8iiBgawHmBP8b8O7UYUkpFeY48LTdQppjDHIZ6yISD2Rx
 cldmm5yWj+3vEGGsrRSXa8U7eZVrIbam8yW4W7kz5/cFqN4XyOgCahu7evOnNHCzfxDd79LdYBO
 uv/yaZb8=
X-Received: by 2002:a17:90a:d2ce:b0:3bb:758c:9d51 with SMTP id
 98e67ed59e1d1-3bbbae9fa73mr8538234a91.6.1798186670703; 
 Fri, 25 Dec 2026 00:17:50 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9afd23eb2sm31356773a91.1.2026.12.25.00.17.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 25 Dec 2026 00:17:50 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: harry.wentland@amd.com,
	sunpeng.li@amd.com,
	siqueira@igalia.com
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amd/display: Avoid lock inversion in HPD RX offload work
Date: Fri, 25 Dec 2026 16:17:47 +0800
Message-ID: <20261225081747.36195-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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

dm_handle_hpd_rx_offload_work() holds dc_lock while
force_connector_state() takes hpd_lock. The HPD handler 
handle_hpd_irq_helper() takes hpd_lock first and dc_lock second, 
possibily creating an ABBA deadlock when an automated test request 
changes connector timing and a hotplug event arrives concurrently.

Drop dc_lock before forcing the connector off and reacquire it afterward.
This also avoids holding dc_lock across msleep(100).

This potential bug was found by an experimental static analyzer 
for concurrency bugs.

Fixes: 0618dec49415 ("drm/amd/display: Move HPD and IRQ handler code to amdgpu_dm_irq")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -1176,10 +1176,15 @@
 		dc_link_dp_handle_automated_test(dc_link);
 
 		if (aconnector->timing_changed) {
-			/* force connector disconnect and reconnect */
+			/*
+			 * force connector disconnect and reconnect; drop dc_lock as
+			 * the HPD handlers take hpd_lock before dc_lock
+			 */
+			mutex_unlock(&adev->dm.dc_lock);
 			force_connector_state(aconnector, DRM_FORCE_OFF);
 			msleep(100);
 			force_connector_state(aconnector, DRM_FORCE_UNSPECIFIED);
+			mutex_lock(&adev->dm.dc_lock);
 		}
 
 		test_response.bits.ACK = 1;
-- 
2.46.0

