Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2F0606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 13:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkCf9Mdn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91C881136BC;
	Fri, 18 Dec 2026 13:17:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 267F310E700;
 Fri, 18 Dec 2026 13:17:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 755C760232;
 Fri, 18 Dec 2026 13:17:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F431F000DE;
 Fri, 18 Dec 2026 13:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797599826;
 bh=zCw45li5VgZE1372UjxGfrxNPZOu8NXvezFAQgmKztY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=NkCf9MdnvAtROkuqJgminxHkolWkux1/xFWiB6acCbfVdROqGsAwIp3wbmJ0aG1SG
 wLQIHwtD0l2fzSoUmPfS3vPIEB4lZ5SjteeQ7jyu7tOzaa/7Y4DdM8HSNs8kaKL+8F
 G1adyljGRgsEKGyvB0KiBKHrCwXh/Mvg1hTQLrGTD2N4Jk8wvQ6mxD5FUWOPWY/UXQ
 k916rw6z4U2SqwfgsmRNViAsRwh4mW25tiAT8XG3GHFR/WBWitMU+UvPGfIb2+4qzB
 2iu48f4CaJ8LUtZQXGQENz+3UIVhCZAR1chRWOZSLdOye32yKLfY5OCjoj/xnbACSJ
 WAtRaDpAHPHZg==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: release the reset lock when PCI error
 recovery fails
Date: Fri, 18 Dec 2026 08:17:04 -0500
Message-ID: <20261218131704.2915898-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-276512@kernel.org>
References: <20261218011022.1678642-1-sashal@kernel.org>
 <sashiko-outbox-276512@kernel.org>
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

On Fri, Dec 18, 2026 at 01:23:43AM +0000, sashiko-bot@kernel.org wrote:
> Does this compile?  struct amdgpu_pcie_reset_ctx in
> drivers/gpu/drm/amd/amdgpu/amdgpu.h has no reset_prepared member, and
> these two lines are the only references to it in the tree.
>
> Even with the field added, the pci_channel_io_frozen branch never sets
> reset_prepared, and neither the failure path in amdgpu_pci_slot_reset()
> nor amdgpu_pci_resume() clears it.  If reset_prepared is set on frozen
> without being cleared when slot_reset() fails and unlocks,
> pcie_do_recovery() subsequently calls error_detected() with
> pci_channel_io_perm_failure and would double-unlock
> adev->reset_domain->sem.

reset_prepared came in with b9d588a01e5d ("drm/amdgpu: skip PCI slot
reset and resume if the device was not prepared"), which is in v7.4-rc7
and has been in linux-next since next-20261210. The frozen case sets it
after taking the lock, and the slot_reset() failure path and resume()
both clear it when they drop the lock, so there's no double unlock.

-- 
Thanks,
Sasha
