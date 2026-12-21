Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657A8606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=bn4mcGf3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DA9710EDF0;
	Mon, 21 Dec 2026 08:36:23 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8C5610E0D0
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:44:48 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 062F62800043
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 22:44:48 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 22:44:47 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id 50E675FF8A7; Mon, 21 Dec 2026 01:44:41 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797835481;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=8vo5Hn80udE1QF7CN03vkLQyRM80CkFrfnq4LKs+93o=;
 b=bn4mcGf3g9nEXDGmoRUE0HRHiyiD0BEAXg6oxMh7ZOxr+22pWi+WM7Nz2gqa13iZmtaxT1
 jRBnSDsoyrwb+Ayz48h2oCddWGJxpPDD3AkidQHS40Z15EEHJGnC0cs4GEVYJSDxi4gpNZ
 dNfalpY6mwFhNjnlLK+wxzht3qeXedflEI9R1UXZYvefvAsS06rw86/uTL9/IiDi7hEiWz
 ChhbaA7rMF6bRkyA8/b0oLQd2TO0qnBERBrOb9A7FcvJYzdh7z7ACPiNIataeBoDfa3RqT
 +/3jaT4WcD0Jfd44s0dez1K+z2e1lBcFB3Sxzl+db3UiQ5Zui3EVQWKJUie+t+sVl8tOID
 7awYy4G7M0wLU0lXq0OoCGQu3L3x1qrVCxzsQn2yLxje91m+EPxa1C8LTUU85YgLNDcLUm
 lMhCBlp2QKBXTSRDSVsH3OQztgBnkW/oZyBcEOBys9ogV60sFpuTpC0g1a/7hz3W69aepW
 vmWHfy9v+K/Z3sWGRV5pIyOCut/xHG8D9Mo5KB+FI4iI+NqxBkwlOM+Nekm8JS+HxdG7Vt
 mgMW1p5/1SXPnNPT1/nZItB8LXIeMoamguZ3ZycXkEjZtWFi/l+1eOH+kF0afjmmfKlsOC
 kT78LK/zaoRt+92kVPhmQuSxhX/m4yAeq+b1J0g5dyZvY6/hiRxcI=
From: Craig Andrews <candrews@integralblue.com>
To: amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Christian =?UTF-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Sunil Khatri <sunil.khatri@amd.com>
Message-ID: <20261221055519.B83725FF1CD@irrational.integralblue.com>
Subject: gfx8: system hang in IP block soft reset from the runtime SPM VMID
 update; fix for stable?
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 21 Dec 2026 01:44:41 -0500 (EST)
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1c55ac.6b28cadf.dd77d.0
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi,

On an RX 580 (Polaris10, gfx8) with kernel 7.3.10, the system hangs and
resets while amdgpu recovers a compute timeout with the gfx_v8_0 IP
block soft reset, when VA-API transcodes run at the same time:

  x86/amd: Previous system reset reason [0x08000800]: an uncorrected error caused a data fabric sync flood event
  [Hardware Error]: CPU:13 (19:21:2) MC5_STATUS[-|UE|MiscV|AddrV|PCC|TCC|SyndV|-|-|-]: 0xbea0000001000108
  [Hardware Error]: Execution Unit Ext. Error Code: 0

The error address is in amdgpu_device_rreg(). The last kernel message
before the hang is the SRBM_SOFT_RESET line of gfx_v8_0_soft_reset().

The rings of other IP blocks keep running during that reset. Logging
register accesses by other tasks during it shows scheduler workers of
those rings reading and writing mmRLC_SPM_VMID while the RLC is held in
reset:

  gfx_v8_0_update_spm_vmid+0x75/0xa0 [amdgpu]
  amdgpu_vm_flush+0x2c3/0xb00 [amdgpu]
  amdgpu_ib_schedule+0x1d6/0x990 [amdgpu]
  amdgpu_job_run+0x8b/0x190 [amdgpu]
  drm_sched_run_job_work+0x13f/0x2f0 [gpu_sched]

amdgpu_vm_flush() does this for the first job of each VMID after a GPU
reset, and for jobs that get a new VMID, on every ring type, since
5f3c40e9e246 ("drm/amdgpu: cleanup SPM support a bit").

amd-staging-drm-next no longer has this:
03c620a94943 ("drm/amdgpu: remove the now-redundant runtime SPM VMID
update") removes the update from amdgpu_vm_flush(), and f7053847051c
("drm/amdgpu: bring back the ring parameter for update_spm_vmid()")
does it only for GFX and compute jobs and makes gfx_v8_0 skip it. But
neither is in mainline yet or marked for stable, so released kernels
still hang this way.

Locally, an equivalent change to 7.3.10 (updating the SPM VMID only for
GFX and compute jobs, whose schedulers are stopped during a GFX reset)
stopped the hang: with a reproducer that starts 4 VA-API transcodes and
then a Vulkan compute dispatch longer than lockup_timeout, 20 times,
the system hung in the 2nd iteration without it, and not in 51 resets
with it. In these tests the transcodes are kept alive across resets by
some local changes to the multi-ring reset that I will send separately;
without them, the transcodes usually lose their context at the first
reset, which makes the hang rarer, but the race is the same. The tests
ran with amdgpu.debug_mask=0x4 (soft recovery disabled).

For gfx8, removing the update from amdgpu_vm_flush() is what matters.
As I understand it, a stable backport of 03c620a94943 would also need
the change that fixed the SPM VMID, which it builds on, and
f7053847051c, which fixes the gfx11 regression it caused. Could these go
in as fixes, with

  Fixes: 5f3c40e9e246 ("drm/amdgpu: cleanup SPM support a bit")
  Cc: stable@vger.kernel.org

or, if that is too much for stable, would a minimal fix that updates
the SPM VMID only for GFX and compute jobs be acceptable there? I can
send that and test a backport on 7.3.y.

Tool use: the investigation and the reproducer were made with an AI
coding assistant (Claude Code with Claude Opus 5.5) in sessions I
directed. The tests ran on my machine.

Thanks,
Craig
