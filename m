Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E63E606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BwQKjfAS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 282C710FC2E;
	Tue, 15 Dec 2026 08:05:31 +0000 (UTC)
Received: from proxy25211.mail.163.com (proxy25211.mail.163.com
 [103.129.252.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 415B710E859
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 03:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Jg
 nSdHyKAFXmQtafORWKAyGNizoGugyHQ+yTRg6uo8U=; b=BwQKjfASHDUIzhUd6x
 7qy8ZnYO8l8bffvSfQXGSWq+Mp4KkQqjlzVsnf7sjveLyxvCfjkmd5j2Z2IBADqR
 dQPEq4Qx6SW/FqJ3ZzeTZ8H7zbjN5+21xwVZFU6eANNAy7c36lzqHeHPUXMS3xfB
 tbLZ+yvLK+8o/vj7j19i/W40U=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wD3n7onryBr5ocSOg--.58615S2; 
 Tue, 15 Dec 2026 11:08:24 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: sashiko-bot@kernel.org
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: cancel bad page works before releasing virt
 RAS data
Date: Tue, 15 Dec 2026 11:08:23 +0800
Message-ID: <20261215030823.276327-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-268629@kernel.org>
References: <sashiko-outbox-268629@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n7onryBr5ocSOg--.58615S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1fuw47CF4xXr43KFWxWFg_yoW8Wry8pr
 Z3GFy5JrWUZFs5Jas8XF18Zr1vg34fWay7Ja1UAr48Wws8WrnIqrs8KF15Kr9ru39rCa1v
 vrW29a4kZrWqv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j1a0PUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QjYKWsgryjOfQAA3r
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] drm/amdgpu: ras_init_done guard in amdgpu_device_ip_fini()
>   skips work cancel
> - [High] drm/amdgpu: bad-page works canceled in fini_sw() after
>   fini_hw() teardown
> - [Medium] drm/amdgpu: cancel_work_sync() deadlocks on mailbox ACK poll
>   or NULL rmmio
> - [Medium] drm/amdgpu: virt RAS teardown races with reset_domain->wq and
>   GPU reset
> - [Low] drm/amdgpu: probing work.func internals and duplicating vf2pf
>   teardown

Thank you for the thorough review. All of these points are valid:

1. Guarding amdgpu_virt_release_ras_err_handler_data() on
   adev->virt.ras_init_done skips canceling handle_bad_pages_work when
   it has been queued before ras_init_done is set.
2. Canceling the SR-IOV bad-page works in amdgpu_device_fini_sw() is
   too late because amdgpu_device_fini_hw() may have already disabled
   PCI/MMIO mappings, and xgpu_{ai,nv}_mailbox_trans_msg() currently has
   an unbounded peek_ack() polling loop on disconnect.
3. Probing work.func internals should be avoided by initializing these
   work items once in amdgpu_virt_init(), and vf2pf_work teardown
   should stay unified.

I have dropped this v1 patch and sent a reworked v2 series
rebased onto drm-next/amd-staging-drm-next (where the SR-IOV PF-VF
data-exchange work helpers were refactored) to bound the disconnect
mailbox ACK poll first and then cancel the bad-page works cleanly in
amdgpu_device_fini_hw() with proper shutdown/reset synchronization.

Thanks,
Ziheng

