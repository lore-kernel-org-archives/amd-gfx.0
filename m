Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAB0606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlQr3fNc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A16B10E283;
	Mon, 14 Dec 2026 19:54:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49BCF10E283;
 Mon, 14 Dec 2026 19:54:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2EA2742477;
 Mon, 14 Dec 2026 19:54:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77CC1F01569;
 Mon, 14 Dec 2026 19:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797278082;
 bh=8YUlBvzie6tuVx3YUu3F8eyI58KnZperV4by2M4OTMg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UlQr3fNcBdswyjZ+Da7zDLQYdz4F+tcxBUgf2GYsSh+Pp94t8qeiqns06B0RCu8sH
 MpDWey56SZ492RkGDrxd3GiWJTflRnbJFOfVkYrzOd+dWNulGdG5LJMUqyRhKL3Nbi
 tZ4f4T6uuszz7yTbAUFRoqXvnKW+2CMSuMUwZNLkkYp4aOqUQt6pnVXdxWFQv18QxL
 wqbciYOGo26/IfBsH4U6J9rFOz8DQKMbsHmQDnj6bHhEkKRaefUSTJXRTLCz+Cn1ei
 6pYsyMcaEXrl4mph1/2LfJ+hXDPFRC00AeKAEyI3fCQQvvvIFsRx4QDKCuWFfYP28t
 Q0pUBpoNacRpA==
Message-ID: <sashiko-outbox-269384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/16] PCI: Do not release resources with children in
 pci_release_resource()
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-10-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-10-ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:54:41 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: missing Fixes trailer for pci_release_resource() bug fix
--

commit eb92f8dc53560eb23b7c0b72bd6243a40db8b374
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

> PCI: Do not release resources with children in pci_release_resource()
>
> pci_release_resource() releases the resource using release_resource()
> which detaches the resource from the resource tree together with its
> descendants. The descendants remain attached to the released resource
> and keep their addresses. Once the resource is assigned elsewhere, the
> descendants may end up outside of their parent, corrupting the resource
> tree.
>
> None of the callers wants that. pbus_reassign_bridge_resources() only
> releases bridge windows that have no children. The BAR resize rollback
> releases the children before releasing the resource itself. The BARs
> released before BAR resize, however, are released even if they contain
> regions requested by a driver, and the resize may then move such a BAR
> from underneath those regions.
>
> Use release_leaf_resource() in pci_release_resource() to return -EBUSY
> if the resource has children. Remove a BAR that cannot be released from
> the saved resources so that the BAR resize rollback leaves it alone, and
> fail BAR resize if it is the resized BAR.
>
> pbus_reassign_bridge_resources() checks for children without holding
> resource_lock, so a child may still appear before the release. Remove
> such a bridge window from the saved resources too so that the rollback
> does not release the resources underneath it.
>
> __assign_resources_sorted() releases the resources it assigned when
> rolling back an assignment. Nothing can be assigned underneath them yet,
> so the release is not expected to fail. Should it fail anyway, keep the
> resource assigned like the resources that do not need to be released.
>
> As the release can now fail, log both outcomes.
>
> Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

[Severity: Low]
This fixes pci_release_resource() detaching resources with children and
the unlocked res->child check in pbus_reassign_bridge_resources(), both
introduced in commit 8bb705e3e79d ("PCI: Add pci_resize_resource() for
resizing BARs").  Should this include:

  Fixes: 8bb705e3e79d ("PCI: Add pci_resize_resource() for resizing BARs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D9
