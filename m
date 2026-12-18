Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F38B606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 13:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVSNKMrf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 045A110E700;
	Fri, 18 Dec 2026 13:17:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC24310E700;
 Fri, 18 Dec 2026 13:17:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D6B4545736;
 Fri, 18 Dec 2026 13:17:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F371F000DB;
 Fri, 18 Dec 2026 13:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797599834;
 bh=6aNFZ6sSNj7XMUpx2HOvD0EIBtNq73ONrIDtlcAD+/o=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IVSNKMrfOTwJLQUy1AhMjMcEHf3vOy+WK1knYsezHw7VJFb42WV4w/JZYtyUqjSQ/
 MxSLLrHpsq355etl+g8Z3GQTJucyrYWSk2FjF2f72r6WWOICvaHz+NwRZxh3DqBIx5
 L0u7sLd/MSJU1pYRXQLKa0t2EBxBtNKsnFvNI4qCUvcZU/lsNjtm1W2UEyCmJtemk7
 XjY4d+isYiI6fVg/w602dI+3EuG5pGpUnmzUsuS5GQvppbwm262UXb/zPiRE4P9w40
 0GjXpTmK2+8oexiwsY1J8Pa3pUmw+32DvzK4YkbIKfu2xZhNSGEGFxD4PuooW83CBT
 ClgqNJ2W52phA==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: Initialize the reset control mutex
Date: Fri, 18 Dec 2026 08:17:13 -0500
Message-ID: <20261218131713.2916134-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-275327@kernel.org>
References: <20261217130410.2741215-1-sashal@kernel.org>
 <sashiko-outbox-275327@kernel.org>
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

On Thu, Dec 17, 2026 at 01:19:24PM +0000, sashiko-bot@kernel.org wrote:
> During PCIe AER recovery on a shared bridge, amdgpu_pci_error_detected()
> returns PCI_ERS_RESULT_CAN_RECOVER for pci_channel_io_normal without
> taking reset_domain->sem.  If a sibling under the bridge votes
> PCI_ERS_RESULT_NEED_RESET, pcie_do_recovery() still calls slot_reset().
>
> amdgpu_pci_slot_reset() then runs amdgpu_device_asic_reset() ->
> amdgpu_do_asic_reset() -> amdgpu_reset_perform_reset() without checking
> whether reset_domain->sem is held.

amdgpu_pci_slot_reset() returns PCI_ERS_RESULT_DISCONNECT right away
unless error_detected() set reset_prepared, and the io_normal case never
sets it. That check came in with b9d588a01e5d ("drm/amdgpu: skip PCI
slot reset and resume if the device was not prepared") in v7.4-rc7.

-- 
Thanks,
Sasha
