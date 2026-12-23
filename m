Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54B6606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nD0Vd+dU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2557010F37B;
	Fri, 25 Dec 2026 09:34:16 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7107410E10F
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 14:57:18 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso1223813f8f.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 06:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1798037837; x=1798642637;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IH2N+t+tpr/72idim3leIG8ZDo6DLBttxIPBR5E2vHc=;
 b=nD0Vd+dUWGeuOA3QjSKBWkqTbtxU6R6Cgb5lSxRqK2FF0/nvDLIn1u5N5xSJerUTHG
 BqHiFqW8T/FOJfYbHL0jeafpp1ZHFAgJbSwjDDcWO7Xco0DAKBL6lT0yk9vsZWMTWiYu
 wEsBZLoynL6ymWgBxSCtobTjal/npBZouILTIsyszqzNuGk0i3KYeG0Eu7coy09bcBro
 +/epyNr0vFW9L5I0muX0JOwMTzwrow1BJmrJl5AjYMGBcw+1rgdXECMTc04z2a4nwle6
 aa/PwowY9mvTLOn8E1nASy32Zyc+41N9dnbDCw9bXOrq6ejoPMQnpFmzD8tP2Y8/UPKv
 89Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037837; x=1798642637;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IH2N+t+tpr/72idim3leIG8ZDo6DLBttxIPBR5E2vHc=;
 b=b5yULN/oz1lCNNyW3IV85Tr5x0ebfis34BC97vZpVoPCaBs2cYUqOf8gC95hXrNoKU
 M0T2VgPQFOqoRePRPYj2MK8OX9kfX2bp2DKCYdc3GZ/VX6ib/TqQst/gkkUZZVNzk8tr
 2IV17R7us0k/vaChm1eXx6zr9Qs8l2munw/Lm69XonNyi1BG6AaL4lcEA+ScVCvs/jbr
 654ezYJXdtoboszMV9We4TnF9VdXR8yzT7QTKiepaeq5uCUH1L7nfpeu8soNpCfjDl7J
 iqmUYSoeG00/Fu6vOAjmQzo/KM7A31OOOKjuia2BqpkNIl1sUiwCHujBtM4rXPgUKNPW
 ivPg==
X-Gm-Message-State: AB4q+uG00r81KMcFejhEMJTnqOJ/RE45QCOU01KGXdQO3D5gS7WVsD7e
 xHiPaEBJlF0RBjL2Mtd77XRF7vMfQxLj3XARg5SzNel5DJnpA+N9P2Azk/frAN5zHEc8KPQnnxt
 DTGs03V4=
X-Gm-Gg: AZFdTZeaqR80xERr1DN4iPrMNYBgo3GiB8DfXTzEhmN6pXNG4Dmj55X/5M5sQa76oEp
 0f+x9TTzrecOQcD0wIolPH72wGwEz17Yk3DDySVWu8rnFswnjaHOaRvh4UQZH7NOMVGYWvPrJnk
 Jy8MyTU14o51YwhvOUWdao1ccCF3g0dhRvehTKj/HJSwuslppytADoqXHw20IJguHemlNo/LXvA
 RVkHFQx3U1U69Pg4phztZMilkD5AkYBqpXon2t7lPo+jUmw90OBj4ONrE8jKYOXf9DsS8xUHIvk
 2gtVcPZnm2MPnn/ChPUOrMQO+gpAaIvaqlVd91CS7lmpxPlK8Nkx28D3TZDjEHHHEFt896DpV6S
 gv34gzu3GHMNVmwFp/FrGRoPZ8YPj7fmCzFxlLys6aDKzAFNI7ZjKPEhXmPodmDCPYt6jhKefkh
 YFtS7W8gUGloYgMQirFvvgDOqb9E0L6cUqAJCaoA01QopFNUIl9XxUPILB1bTA2ISoxKBjusBo+
 OJYHwhCvJVAioeuNXS2uLdcD14g8xH+GlfbgY6e5SyzcFnK0C3U8bAZT2P+imhocu314zO2r9mz
 dS8ZFeP+BCuzI08KjjeOfocqSo3aAw1cMJNFiPd5hNkhUhcgkDc=
X-Received: by 2002:a05:6000:2b91:b0:4e5:b38:b72e with SMTP id
 ffacd0b85a97d-4effe7be330mr6204455f8f.52.1798037836306; 
 Wed, 23 Dec 2026 06:57:16 -0800 (PST)
Received: from kif.hq.sprd.net ([145.253.240.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1426d1134sm4926683f8f.35.2026.12.23.06.57.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:57:15 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH v2 0/2] drm/amd/display: Don't keep interrupts off during the
 DMUB wait
Date: Wed, 23 Dec 2026 15:57:12 +0100
Message-ID: <cover.1798037621.git.martin@mascha.me>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

dm_execute_dmub_cmd_list() holds dmub_lock with spin_lock_irqsave for
the submit and for the whole wait until DMUB is idle. On DCN 3.5
(Radeon 860M) that wait took up to 6.9 ms after an IPS exit, measured
with rtla timerlat, and the CPU served no interrupts for that long [1].

v2 addresses the Sashiko review of v1:

* Wait only for our own ring entries, not for the ring to drain, so
  commands queued by others in the unlocked gaps neither prolong nor
  fail our wait.
* No second full timeout after the poll: a failed poll goes straight to
  the existing diagnostics. With disable_timeout (DCN 3.5/3.6) the poll
  keeps going, as the old wait did.
* udelay() runs outside the lock; only the status read holds it.
* A notify-idle command that allows DMCUB to power-gate is queued only
  while nobody polls; a poller would otherwise read DMCUB registers
  after it gated. This is a counter under dmub_lock, dmub_waiters.
  I am not sure it is the approach you want there, and would welcome
  guidance.
* WAIT_WITH_REPLY and the register inbox keep the old path; the commit
  message of v1 claimed otherwise.
* Fix first, tests second, so a bisect never lands on failing tests.
* Tests: the lock check works on PREEMPT_RT, SMP and UP, and the IRQ
  test skips where there is no irq_work self-IPI. Each new or changed
  test fails when the matching part of patch 1 is reverted.
* Add the Fixes: tag.

Not changed: dc_dmub_srv_cmd_list_queue_execute() still busy-waits
under the lock when the ring is full. I left it alone because I never
saw it in traces.

Testing: all amdgpu_dm_dmub KUnit cases pass (72), patch 1 alone too
(64). The full amdgpu suite has three amdgpu_dm_mst_types failures that
happen on amd-staging-drm-next without the series as well. On the
laptop I run patch 1 backported to 7.3.10 (the backport differs only in
the 7.3 names for the timeout and the disable_timeout flag), together
with "drm/amd/display: Queue vblank control work to sleepable context"
from staging, with PSR and IPS on (dcdebugmask=0). rtla timerlat over
10 minutes of normal use: max IRQ latency 375 us, was 6939 us.

The patches were written with an AI assistant; I reviewed and tested
them.

v1: https://lore.kernel.org/amd-gfx/20261222135549.3284432-1-martin@mascha.me/
[1] https://gitlab.freedesktop.org/drm/amd/-/issues/6282

Martin

Martin Schaaf (2):
  drm/amd/display: Take dmub_lock per poll step in the DMUB wait
  drm/amd/display: Test the DMUB wait

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   8 +
 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    |  80 ++++-
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     | 279 ++++++++++++++++++
 3 files changed, 361 insertions(+), 6 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.53.0

