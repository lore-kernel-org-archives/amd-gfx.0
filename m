Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB7B606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=P8dQ+anN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4826710EE0E;
	Mon, 21 Dec 2026 08:36:29 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7017610E029
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:02:18 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 636FF2802807;
 Sun, 20 Dec 2026 22:02:15 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Sun, 20 Dec 2026 22:02:14 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id CD99A5FF70C; Mon, 21 Dec 2026 01:02:11 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797832931;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=MuSf6nCSmd4vJtpOnjyU0uwbgk2/Ii3XGCHOomxR+TQ=;
 b=P8dQ+anNQq3pERgvaD6s4WvlMTlhT1tiZjqVUAmP3zn2sZfK2FiGfHDDBAA7j3Th7T7UNJ
 VWJiUzbwnEYPrHIjj7esq3d0vqVeX9KtlPBlhyWEF9PuC9CJBEWBDjQqKdT9KYk7L+ZkjI
 Gial+tCCCfBrprAMapEINzHTRc1/RfKSDzlcUqqABJDzUCVovqxUMVe0uxXwsjnPh+xyRb
 VxrHEHVqBpF+/C1OrCoCLFmSOaHmU9v62zLgiQ86Wa+GxwsWzZJ6Wk2g6SdgSpcItVDQ1+
 sIeHjPVgge+X9V/yai2L172qJ7OaC4OtxD7Hh8YRXuLaA2AnWf69SKXQRX7QWdz+mkhcGj
 jpPIpArf/9uFOU2YoeanizJkFXDO28BXOm3/B4Yfx/VKEOeTJRz88wAk7Kk61yY8y9qtXV
 /12vnu5EaXvrZDc4DcWY5DCEnqjmyzLtE8JK7W82OXcjNYtPhCR2YetuCRwvqeXkGSDcnH
 Zo056CFpK92iq0hGlU5AsxS2a2L+Ahk7+2SL1Sk2htGobuQ5nxE8+P9zGwlr1I3kdNcSeH
 g4Sv37Cv5IZxAwJsN0zQCpmhp+SoowXxKZUwytScJoANqzBD/S2MYAgEPXmQh7Knzg771Q
 dGilHf1p0bwBZhk1WiXCjZrjZya+W2l1C9Gjh4iBEkZVpvH8YpzGI=
From: Craig Andrews <candrews@integralblue.com>
To: amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Craig Andrews <candrews@integralblue.com>
Subject: [PATCH 0/3] drm/amdgpu: limit the collateral damage of multi-ring
 resets
Date: Mon, 21 Dec 2026 01:02:06 -0500
Message-ID: <20261221060209.195066-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1c5274.6b28c0e6.41ed.0
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:21 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Polaris (gfx8), a compute job that runs longer than lockup_timeout
is recovered with a gfx_v8_0 IP block soft reset, which covers the gfx
ring and all compute rings. Seen on an RX 580 with a Vulkan compute
workload (llama.cpp) and VA-API transcodes (Jellyfin) on the same GPU,
innocent processes lose their context in that reset:

- the multi-ring reset treats the running job of every busy ring as
  guilty (patch 2),
- a job completed by one reset can trigger another reset (patch 1),
- a short job starved of CUs by a long dispatch on another ring can
  time out first and be blamed (patch 3).

These patches limit the reset to the job that hangs.

Results on an RX 580 (Polaris10) with kernel 7.3.10, with a reproducer
that starts 4 VA-API transcodes (UVD decode, VCE encode, radeonsi
compute) and then a Vulkan compute dispatch of 3 s, 20 times: 51 IP
block soft resets, all successful, 80 of 80 transcodes survived, and
the hung dispatch failed with VK_ERROR_DEVICE_LOST all 20 times. Before
these patches (7.3.9), 5 of 16 transcodes running during such a reset
were killed with "The CS has cancelled because the context is lost.
This context is innocent." or "... guilty of a hard recovery.".

Because these patches keep work running on other rings across resets,
they make a GFX reset far more likely to coincide with jobs on rings
that keep running. On 7.3.10 that hung the system, through the runtime
SPM VMID update in amdgpu_vm_flush(); amd-staging-drm-next no longer
has that update since 03c620a94943 ("drm/amdgpu: remove the
now-redundant runtime SPM VMID update") and f7053847051c ("drm/amdgpu:
bring back the ring parameter for update_spm_vmid()"). The 7.3.10 tests
above ran with an equivalent local fix.

Not tested:
- on amd-staging-drm-next itself: the patches apply there without
  changes and build with W=1 and sparse, and the reset code they touch
  is unchanged there since 7.3.10, but the tests ran on 7.3.10.
- with soft recovery enabled: the tests ran with amdgpu.debug_mask=0x4.
  With soft recovery enabled, a timed out job is first soft recovered,
  and only then do the IP block soft reset and patch 3 apply.
- other GPU generations, SR-IOV, gang submits, lockdep and KASAN.

Checked with checkpatch --strict (with codespell), sparse and W=1; none
of them reports anything new.

Tool use: the investigation, the reproducers and these patches were
made with an AI coding assistant (Claude Code with Claude Opus 5.5) in
sessions I directed. The tests ran on my machine. I reviewed the
changes and can answer questions about them.

Craig Andrews (3):
  drm/amdgpu: skip the reset when the timed out job has signaled
  drm/amdgpu: re-run the jobs of collateral rings in a multi-ring reset
  drm/amdgpu: give running jobs a second chance when blame is unclear

 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c  | 16 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 91 +++++++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h |  5 ++
 3 files changed, 104 insertions(+), 8 deletions(-)

-- 
2.56.1

