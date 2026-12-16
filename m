Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D54606A327
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbQJo0O+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6119410EF1B;
	Wed, 16 Dec 2026 21:57:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B37C10EA47;
 Wed, 16 Dec 2026 21:56:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0391946B3A;
 Wed, 16 Dec 2026 21:56:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B30D81F00936;
 Wed, 16 Dec 2026 21:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797458216;
 bh=TUAoKBq3wZlODDP0SkC7G1+iaQgZWPLXIJZ7d+kFN7I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YbQJo0O+lyD/1p1+IORhdkc0bx/e0oUzlDbJQIrdMHwHp79r31N23shs5+lSGURob
 pzG4VtkwSZUL7ToZf+eMNIJ2bwVh/3vRIpscy9NQAIWstEfDjUmC/eK2HX1RGcOnCG
 b7rkxgV3mUOXEMjt4StyHLk//Fde6TQma6IOcd17H1suBbiImnnfaxUdOyHrG+sTiR
 N7fn4L60WLmmk6S+aXMB7AC2mKxJEVX02z6aTbJto3TGQUCqyWfl8z894Jz94lEktd
 2nP9qv2hSH06rBiUpDhygPE1X4sMqMaGcWoea4HRu99W304kBFkte6erxI+vKrISQD
 NQpCBDfq3Eksg==
Message-ID: <sashiko-outbox-274054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/20] PCI/ASPM: Save L1SS state in the saved config
 store
To: "David Matlack" <dmatlack@google.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-mm@kvack.org, linux-pci@vger.kernel.org,
 linux-scsi@vger.kernel.org
Cc: "Alexander Graf" <graf@amazon.com>,
 "Alex Deucher" <alexander.deucher@amd.com>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "David
 Airlie" <airlied@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Jason
 Gunthorpe" <jgg@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josh
 Hilke" <jrhilke@google.com>, "Kenneth Feng" <kenneth.feng@amd.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>,
 =?utf-8?b?T2xpdmVyIE8nSGFsbG9yYW4=?= <oohall@gmail.com>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pasha Tatashin" <tatashin@kernel.org>,
 "Pratyush
 Yadav" <pratyush@kernel.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Samiullah
 Khawaja" <skhawaja@google.com>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Simona
 Vetter" <simona@ffwll.ch>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Vipin
 Sharma" <vipinsh@google.com>
In-Reply-To: <20261215215406.985352-11-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-11-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:55 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/ASPM: pci_restore_aspm_l1ss_state() fails to check CTL2
  reservation
--

commit a87efd30acffec6aa993d9284eab4fe2787b64d8
Author: David Matlack <dmatlack@google.com>

PCI/ASPM: Save L1SS state in the saved config store

This commit converts ASPM L1 PM Substates save and restore from a private
pci_cap_saved_state buffer to the per-device saved config store, reserving
PCI_L1SS_CTL1 and PCI_L1SS_CTL2 in pci_allocate_cap_save_buffers().

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index 02185642b1fc7..db59a537eb8bb 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c

[ ... ]

> @@ -139,17 +132,17 @@ void pci_restore_aspm_l1ss_state(struct pci_dev *pd=
ev)
>  	if (!pdev->l1ss || !parent->l1ss)
>  		return;
> =20
> -	cl_save_state =3D pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_L1SS);
> -	pl_save_state =3D pci_find_saved_ext_cap(parent, PCI_EXT_CAP_ID_L1SS);
> -	if (!cl_save_state || !pl_save_state)
> +	/* CTL1 and CTL2 are reserved together */
> +	if (!pci_saved_config_reserved(pdev, pdev->l1ss + PCI_L1SS_CTL1) ||
> +	    !pci_saved_config_reserved(parent, parent->l1ss + PCI_L1SS_CTL1))
>  		return;
> =20
> -	cap =3D &cl_save_state->cap.data[0];
> -	cl_ctl2 =3D *cap++;
> -	cl_ctl1 =3D *cap;
> -	cap =3D &pl_save_state->cap.data[0];
> -	pl_ctl2 =3D *cap++;
> -	pl_ctl1 =3D *cap;
> +	cl_ctl1 =3D pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1=
);
> +	cl_ctl2 =3D pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2=
);
> +	pl_ctl1 =3D pci_saved_config_get_dword(parent,
> +					     parent->l1ss + PCI_L1SS_CTL1);
> +	pl_ctl2 =3D pci_saved_config_get_dword(parent,
> +					     parent->l1ss + PCI_L1SS_CTL2);

[Severity: Low]
Can this guard pass even when pci_reserve_aspm_l1ss_state() failed to
reserve PCI_L1SS_CTL2?

Because dword_map is shared across capabilities, a malformed device with
L1SS at dev->cfg_size - 0x0c and an overlapping capability (such as LTR)
at PCI_L1SS_CTL1 leaves the CTL1 bit set even after
pci_saved_config_reserve() rejects the 8-byte L1SS range past cfg_size.

pci_restore_aspm_l1ss_state() then reads 0 for the unreserved CTL2 and
writes 0 past dev->cfg_size (wrapping to offset 0 via PCIE_ECAM_REG_MASK
on generic ECAM), while modifying the overlapping register.  Checking
pci_saved_config_reserved() for both CTL1 and CTL2 avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D10
