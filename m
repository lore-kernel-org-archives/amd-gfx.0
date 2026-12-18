Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAF5606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 13:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5AOc/6G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 877881136C6;
	Fri, 18 Dec 2026 13:17:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 386CA1136BC;
 Fri, 18 Dec 2026 13:17:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C6E041AC1;
 Fri, 18 Dec 2026 13:17:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96BD81F000E8;
 Fri, 18 Dec 2026 13:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797599828;
 bh=a9jO42p3WNabJNoXsEWowRJYFP1bHFzhs9dPv6YHAX0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=j5AOc/6G9sJwtXShQwxnb/X9fwfHtQ1LGr4yLupVx7f7am6o4d5c1ISI0BSH2pp1a
 H+for6ewgu2USKL5SNO6YF2KQAV4IA++fon8Fn2W6FWeRtYh4/8Of7RXX/yekgFbCd
 cXiAhyOY0bJTpl43KP7ESw4lIRxJiTRrUYQR2LLWfmx0WGxDEuTBLoq99VcBKm+lBk
 hwLiblIwbH/PTcnYZcyGPA/tfLcN9Fi3T4OS3fG4aNlrPzhIH42ssTv6bXa6XRjo1b
 qRJP+P2slycb12ukuSFtCo+gGl09XXJPF7nI030Zm6ruUvOCOAkrFVLPC0mew8vgpj
 Afuni6yNSNpCQ==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amd/display: Embed the DP test timing in the connector
Date: Fri, 18 Dec 2026 08:17:06 -0500
Message-ID: <20261218131706.2915922-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-276509@kernel.org>
References: <20261218011027.1679037-1-sashal@kernel.org>
 <sashiko-outbox-276509@kernel.org>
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 01:21:30AM +0000, sashiko-bot@kernel.org wrote:
> Since embedding timing_requested no longer re-zeroes it on disconnect,
> that stale read can also carry over a previous sink's timing.

That read could already return a wrong timing: zeros after a reconnect,
or the previous sink's timing after a direct sink replacement or a
resume, since only a disconnect freed the buffer.

> Separately, because the new clear in
> amdgpu_dm_update_connector_after_detect() runs without dc_lock, an
> in-flight dm_handle_hpd_rx_offload_work() can set timing_changed = true
> after disconnect clears it, leaving it stuck true across reconnect; or a
> disconnect clear can race before dm_handle_hpd_rx_offload_work() checks
> timing_changed (amdgpu_dm_irq.c, line 1182) and skip the forced reconnect.

Before this patch that spot didn't clear the flag at all, so it could
already stay set across a reconnect. The clear in handle_hpd_irq_helper()
can land before that check too, and the new one only runs once the sink
is gone.

-- 
Thanks,
Sasha
