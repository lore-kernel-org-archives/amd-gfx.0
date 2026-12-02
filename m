Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B853606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 20:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fAv1SH+l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 387CA10EA81;
	Wed,  2 Dec 2026 20:23:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D1C510EA81;
 Wed,  2 Dec 2026 20:23:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 111C762052;
 Wed,  2 Dec 2026 20:23:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796243003;
 b=DqXUB9IgRQdoKUmuR71WzTy3nyDDZI+fNFOsS7ZKq8y+SmtNCL3dZGRRCq7FD11Fa7wn
 CRzfI1nzSonisIDBMRZM7pxKEyBTfUPfErflbRYTNxTdtHVJjb6ryIAFzwhRbKyRWLDht
 ft5NzYbtV2zsp1AT3kJmlx5THOIaO66gl/PnEDcEmnh8z5GT6jnkBbMLEdoYdj7jnJvX7
 CLuFOn6g5Nex/N5WiQN9VLUpkQBPvP3nvXSgXpsM6/rNIVtvtyAKFrYuHJWO4c8yyqvFA
 du3X8HvsOiCdIgyg/j6cGvZ15dKtcHusJs/mr4dFo5hfOPihCToQJraAGjbApmmVUbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796243003;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=qtf7mHqk/r5ZVB0yKIlbS/vzFDanA7kS3Hm0uTaMsL4=;
 b=2CjiHneYKWmyCnXN6d8FAi+C3B6F2Ywz9olqtlztXYd2B1k6YKZBpzi1OqGjL1SetlDn
 r2b633B45ElbItf2PI+RNdot5387RSKjhaRAn6NLT+OLsEU9fFSVki1f6dn6Lgu3U8win
 y8WD0fcC8DOM13echxFLVE4b1aGbH39AqlGpXthmDWGgBI2wASF/SW3U/PFjfrEsAYrbK
 hBezgI5ghq28kj12Cqyoz2IR2MDcl55Iszjbjockg2UyxrIk8v1Bd0B+gVeQP6yNYIuqT
 EAi1ijZeTW4+Te4SsFklYWtBvIpctsszJsd7OKgD1osg4VZdp3B3xgQSgPsbMVINPvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9216A1F00A16;
 Wed,  2 Dec 2026 20:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796243003;
 bh=qtf7mHqk/r5ZVB0yKIlbS/vzFDanA7kS3Hm0uTaMsL4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=fAv1SH+lQO/vdtqRAnoSmUN5fKfs37yE85LZXb84kt4f12hbfwePhNKSe9GV928ef
 XQ47GF7BKznxtEycTEYq2ldtyW3bJ2pq2M+9JYIcG9cYzYlF74Xvr0dkidkxGN6zQY
 b+3RckrFeeLkhEQ9Cgzw2rfczVYo0vMOBtmMjejlu+i15z7uHfsRarZnEfAVOBAS3o
 suCWRCeTxXFyr1VTJiG4UDCg4dE1pScriJzEAAQZdgA1OcpVBFyopmFNWPjrmgIzbt
 q/1aWoSMJZCiq59KU61oQwYAWM5caxbQAkb47kpUEtKbY/wQppR+4857cfpMpy71Py
 f9iXK0aex8/4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E4C434F64C;
 Wed,  2 Dec 2026 20:23:11 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Subject: [PATCH v2 0/2] drm/amdgpu: fix stale NPA PTEs and generation
 checks in UALink export cleanup
Date: Thu, 03 Dec 2026 01:53:08 +0530
Message-Id: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-0-28b6d8de7c91@tuta.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5WOSw6CMBRFt0I69pm2Cogj92EYlPKAp9KSfoiGs
 HcLrsDJTU5yfwvz6Ag9u2YLcziTJ2sSyEPG9KBMj0BtYia5LITkJ+joDTEHNbb9FCGqF5knJFU
 eejTaRhOgKy68rMqkecVS0+QwxfaVe/1jH5sH6rBVb46BfLDus9+Yxeb7b3EWIEBJFCXn56YS+
 hZiUEeyrF7X9QsHn9c25gAAAA==
X-Change-ID: 20261203-fix-u5-amdgpu-ualink-alias-gencount-f68079768059
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Mukul Joshi <mukul.joshi@amd.com>, Felix Kuehling <felix.kuehling@amd.com>, 
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796242990; l=1838;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=uv5HpQVJV8tK1f/EMn1WDVqHnQsZ+2Bm3k/khv1R6yk=;
 b=Rbkaill1REPjgqgKEwRXsivXb3BT5Xlh6vUrHnhdYLHvZWrQeP/tv9x6Ac4zpKmUTGB8GDOrH
 QpHiOnRTVFcDTBcC0e39FFHSAQ0jAb24FC7fURJlQOY65qbukFeYNrY
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: bobmcd@tuta.io
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 2 is v1 of the generation count fix. The Sashiko review of v1
pointed out that making the per-remote check exact can skip the only
unmap of the shared NPA range in Source-Alias mode, and the BO is freed
anyway, leaving valid PTEs to freed VRAM in the NPA VM. The same happens
without patch 2 whenever no importer passes the check (for instance after
a failed TLB shootdown), and in Source-Ident mode for every importer
that is not ready.

Patch 1 makes amdgpu_ualink_unmap_all_npa_addr() walk the bitmap copy
the callers already free the NPA VA ranges with (the TLB shootdown has
cleared the bits of importers that are not ready by then), and unmap
every range in it whether or not the importer's connection is still
ready, so that patch 2 can no longer leave PTEs behind. This also answers the question I asked
below the cut in v1.

Neither patch has been runtime-tested (no UALink hardware); both are
compile-tested with W=1 on x86_64 allmodconfig.

---
Changes in v2:
- New patch 1: always unmap the exported NPA range(s) in
  amdgpu_ualink_unmap_all_npa_addr(), reported by Sashiko.
- Patch 2: drop the "does not change that policy" paragraph and explain
  why the stricter check no longer affects the unmap.
- Link to v1: https://patch.msgid.link/20261203-fix-u5-amdgpu-ualink-alias-gencount-v1-1-a2e17004b91c@tuta.io

---
bob (2):
      drm/amdgpu: unmap exported NPA ranges even if the importer is gone
      drm/amdgpu: use the per-remote UALink generation count in Source-Alias mode

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 50 +++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 14 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-u5-amdgpu-ualink-alias-gencount-f68079768059

Best regards,
--  
bob <bobmcd@tuta.io>


