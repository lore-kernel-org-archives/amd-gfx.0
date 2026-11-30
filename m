Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7D1606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMvxFRod
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EE7010F04C;
	Mon, 30 Nov 2026 13:44:29 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD14B10ED5F
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 02:11:42 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-536717a4d83so84007851cf.2
 for <amd-gfx@lists.freedesktop.org>; Sun, 29 Nov 2026 18:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796004702; x=1796609502; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FCuIxunsD3Egp9/IBljsStrt7NeJNj942hKrTW60yQY=;
 b=lMvxFRod5gw6HU4ED6SfsxA9FjB+drBc8VxhDm7SKz3ypTcmQP1GEctxjmaneQ5OUa
 qsb/6td9VutnIKpvkanLX7rGEAXUIjJz9e5eYjP5aqSSKLAnwOo39Tl1AxqWcRCuDP6m
 fxeVrx6A15Vtw9WXkJrOrYLOLF2BLvWP4Ziagdk+0tNAQDpjzThR29VsbqSCLhC7unGD
 6ycmMiVlyf9YzNqg5PJ7j8jQJ7NhiHwk04Qbl7O7xvruQccheH7yQumqeeTGQ2l2AEcC
 H5P/9gfvRpo/O6jNyTps6tREkCwdb1znIumkCtX/NwzPsvKaeWmvHRCz7sA6mjSQQHDr
 AMeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796004702; x=1796609502;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FCuIxunsD3Egp9/IBljsStrt7NeJNj942hKrTW60yQY=;
 b=cE0WvjU4Mpv/fWXwMktfunmBsqX8MKetY04cKSiFp01wqBr3xSuKRMx6I/9iBsUkFC
 0569jZQjWm+c6jwdABvJhuATX1dJMOt54vS6XyZSQu0/bkrvGL2jiK+axkF2d2r9PLZ7
 1ZsnSVWwXYHnvbyasYgYEjdwbK376n9hi2dtBT7owj5gXaIFirqe91alUmDTtLZxvNti
 F38CouPTpmXVCjqJIjY77CwJ61rfBbIYm7brjnI5t/NimpsqPOfkzkojqp6oVQC5ayEi
 EE4VNK83sp8ZV1S8ZXH01VXFVgh9KBsAgM8X39E0fS5LJHlj2vs2Nd+jhnirYVxNSDJn
 4oPA==
X-Gm-Message-State: APuU4Z/uNv00H0OhvCbeQPuawXRmVx84eCEpmv1fyq0CGzmX/IJLZNJm
 qzo64MTbTGhB57XJ/9Q6g5wxWast6CPBKdLzoYFE19WocHeQluYCAQFHS1IBKHQL
X-Gm-Gg: AZFdTZdrmtYpU2KmWNgqRlMnosqF8slYycaUc5qxcCmwSGTTYzJtafl91GDWd+98uPv
 6T8GW+sFXom9iP/SMMLggzDJF8s+f/rNOq2ZkdMe+UC1eFxVy2uMmXIIusmo/bsESFln+dpUlnM
 D/PbEAHl0/KTpwp/mhI3xVaGS677gWbnVpICV/am7fXcB6Lchd1rSUgxX5l//XzljV/CRcZ8TjQ
 xx76Une0sgHZYTLGHu4ekCFVRiRGIy5BUhk/5Bwwd9eU0GuFRmYqDG1crac1Xi1Og0wVLAzfsJG
 6pypzPWYvncm25OQRFbKtt1ZzQ9lb6Idimy/u1R/qAPgRGzxTNK57OfL1LAxqY52/JK6yvf8NIo
 g7YAhUZHbPesYvyiUpQNvS70fNBsICdE7AwlQU5BJoQ7mV7KpdcMAgJWUDDcNWCtDSXro1PpxLk
 tNTvqXMgLZTNxd3NKNZYU/JkSqWpGSGxy8BsgloZVVN5Y11+d04E/sllzO0aewu8SGtaPH77G+P
 7Ye6lsPAdDomCjmIAXTYAdU0yjRAv6sx43fSuvIrZuDWKrz9hzfilNX+ISwNvNUaGLOtHdMNHY4
 ao3OAq6h/Md8w0ZT7kJoomN6UyfiSoiv8KJNskrGzXkARyePGdSeIFegL3TG4Kwq1eznmhmUPlG
 K
X-Received: by 2002:a05:622a:a10:b0:55d:17e:f87 with SMTP id
 d75a77b69052e-55d769374d6mr595902561cf.1.1796004701578; 
 Sun, 29 Nov 2026 18:11:41 -0800 (PST)
Received: from fishtank.localdomain ([72.225.129.243])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d784517casm268013251cf.3.2026.11.29.18.11.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 18:11:41 -0800 (PST)
From: Alex Malyshev <lex.malyshev@gmail.com>
To: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>,
 Alex Malyshev <lex.malyshev@gmail.com>
Subject: [PATCH 0/3] drm/amdgpu/mes: don't poll for a free ring slot with
 interrupts disabled
Date: Sun, 29 Nov 2026 21:11:19 -0500
Message-ID: <20261130021122.63050-1-lex.malyshev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:44:16 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MES packet submission functions for v11, v12.0 and v12.1 all take
the MES ring_lock with spin_lock_irqsave() and then busy-wait up to
2.1 s for a free fence slot. That wait only runs long when MES has
stopped responding, but then it runs on every submission: once 15
packets are outstanding, each new one spins for the full timeout with
local interrupts disabled.

I hit this on a Navi 31 (MES v11) system. After the GPU dropped off the
PCIe bus, recovery and teardown kept issuing MES packets (queue unmaps,
TLB invalidations through WAIT_REG_MEM). One failed-init teardown logged
15 "MES failed to respond" messages followed by 47 "MES ring buffer is
full." messages about 2.1 s apart, and took 133 s in total.

Each patch moves the wait for a free slot out of the locked section. The
function then checks under the lock that no other submitter took the
slot, and retries with the remaining timeout if one did. The total
timeout and the busy-polling (needed for atomic callers) are unchanged.

A submitter that loses that check retries, so submitters are no longer
served in arrival order as they were by the queued spinlock. In
practice nearly every caller should already hold the MES mutex
(amdgpu_mes_lock()), so only one task normally reaches this loop. The
exceptions are the gfx12 TLB invalidations through
invalidate_tlbs_pasid() and the legacy queue map/unmap during hw init.
If several of those contend while the ring is full and MES is slow but
still working, a submitter that keeps losing can use up its timeout and
return -ETIMEDOUT. If that is a concern, the timeout could be charged
only while the MES fence makes no progress.

Patch 3 also fixes MES v12.1 returning 0 (success) when the ring-slot
wait times out. That was fixed for v11 and v12.0 only by
commit 516c164fcb0d ("drm/amdgpu: Report MES ring wait timeouts.").

Testing: compile-tested only: x86_64, Fedora 7.3.6 config, W=1 and
sparse (C=1), with no new warnings in any of the three files. Not
runtime-tested: I don't have a way to make MES stop responding on
demand, and I don't have v12 hardware.

Alex Malyshev (3):
  drm/amdgpu/mes11: don't poll for a free ring slot with interrupts
    disabled
  drm/amdgpu/mes12: don't poll for a free ring slot with interrupts
    disabled
  drm/amdgpu/mes_v12_1: don't poll for a free ring slot with interrupts
    disabled

 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c | 45 +++++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 46 ++++++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 44 +++++++++++++++++-------
 3 files changed, 95 insertions(+), 40 deletions(-)

-- 
2.56.1
