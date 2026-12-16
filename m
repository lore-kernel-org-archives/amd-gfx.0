Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAAA606A333
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnwDgd4C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DB4210EAE4;
	Wed, 16 Dec 2026 21:57:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 779C610EAE4;
 Wed, 16 Dec 2026 21:56:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5EF0D44890;
 Wed, 16 Dec 2026 21:56:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135E61F00936;
 Wed, 16 Dec 2026 21:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797458215;
 bh=lSv2kNvuCn/CmOHdytvLYkzkVAP7lsfJOcONt5cl5ek=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hnwDgd4CM/40j8X+WrrNY4xxsZ120+iOOjrPo4wx9bQF/OZzm0Ysr0BECQONw9TdO
 KDGjuPh3CdwnZ2J5acWV8GAiK5L5nb+Tv97qTzdVMkxef3rnoRIKpuINGcrubk7rws
 21G59qJWjeGAldJXo/n5fCzA6JhK1jBYmI2PgVS9MgK4z12NixDQlb8R/iBvcntAmk
 dj3c4TfFqzvyT+gWAkXJMqpVFqHOWNvDBlpU7dhTtpiPHfmflrecYRMKbMYkOj2PNA
 p1CVAPwGZtZXkhEcuqr/N1JSMv7Irv+nfSF78cmnvGdlsg8aLnIg3Ntqcgjw0aEzEg
 qm2OP5GWnFW8w==
Message-ID: <sashiko-outbox-274053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/20] PCI/ASPM: Save LTR state in the saved config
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
In-Reply-To: <20261215215406.985352-10-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-10-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:53 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/ASPM: unguarded device-supplied LTR offset in
  pci_restore_ltr_state() can WARN
--

commit c1868b9b9c98fa6ed372828c4c0bb019a207d4be
Author: David Matlack <dmatlack@google.com>

PCI/ASPM: Save LTR state in the saved config store

This commit migrates LTR capability state saving and restoring from a priva=
te
pci_cap_saved_state buffer to the per-device saved config store, reserving =
the
latency registers by config space offset during device setup.

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index ba096fb4d5a63..02185642b1fc7 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c

[ ... ]

> @@ -40,31 +38,31 @@ void pci_save_ltr_state(struct pci_dev *dev)
>  	if (!ltr)
>  		return;
> =20
> -	save_state =3D pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
> -	if (!save_state) {
> -		pci_err(dev, "no suspend buffer for LTR; ASPM issues possible after re=
sume\n");
> +	/* Some broken devices only support dword access to LTR */
> +	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
> +}
> +
> +void pci_reserve_ltr_state(struct pci_dev *dev)
> +{
> +	int ltr;
> +
> +	ltr =3D pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
> +	if (!ltr)
>  		return;
> -	}
> =20
> -	/* Some broken devices only support dword access to LTR */
> -	cap =3D &save_state->cap.data[0];
> -	pci_read_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, cap);
> +	pci_saved_config_reserve(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, sizeof(u32));
>  }
> =20
>  void pci_restore_ltr_state(struct pci_dev *dev)
>  {
> -	struct pci_cap_saved_state *save_state;
>  	int ltr;
> -	u32 *cap;
> =20
> -	save_state =3D pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
>  	ltr =3D pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
> -	if (!save_state || !ltr)
> +	if (!ltr)
>  		return;
> =20
>  	/* Some broken devices only support dword access to LTR */
> -	cap =3D &save_state->cap.data[0];
> -	pci_write_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, *cap);
> +	pci_saved_config_restore_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
>  }

[Severity: Low]
Can passing a freshly read LTR capability offset to
pci_saved_config_save_dword() or pci_saved_config_restore_dword() trigger a
WARN_ONCE()?

If PCI_EXT_CAP_ID_LTR was absent at probe time (for example, before a
firmware reload exposes it), pci_saved_config_lookup() sees an unreserved
offset with cfg->incomplete false and emits a WARN_ONCE() splat, whereas
pci_restore_ltr_state() previously returned silently.

Caching the probe-time LTR offset or checking pci_saved_config_reserved()
avoids the warning.  Commit "PCI: Save reserved capability registers in a
single pass" later in this series removes the pci_save_ltr_state() call
site, while pci_restore_ltr_state() remains unguarded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D9
