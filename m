Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A763C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXQ7+PDo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 171A310F9C5;
	Mon, 14 Dec 2026 19:49:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0137110EC33;
 Mon, 14 Dec 2026 19:49:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7652A40805;
 Mon, 14 Dec 2026 19:49:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7071F00936;
 Mon, 14 Dec 2026 19:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797277783;
 bh=RkjVeR/idLNyThom+wEAGvlYvBnJeYJ2SmRO08MjzZA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZXQ7+PDozTNWLelXoW+oP2v0/m+kdqDSA3GM5dP+AOO8EAtAMT6NEcXb2b/eHM/yd
 TP+78K9y68/00Q+EST9aXQVvdjieWtobAWKpyp1eEUXdGgDvElbHQBdfMr3Rgx2R0z
 1+DR/FzuRQIfH4nGJHCglWemeXeeNA1p79BZBez0lCNeNVfJA+5GWSIzehIFLrbuMT
 KSN9MYtRnS9vRn3wtFAKn6D2PQOyL8WJpAee/CUahYe+QOJYAkD/rSdMSN/fCXMfcB
 C3taap0r+5QNkhjQ+Q7UsT1XRGs6hMJ8NdeTP/wWBnZM/hLFXCnq2/0Z76l3RlzmZS
 /8uChYE0c8fhg==
Message-ID: <sashiko-outbox-269382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/16] PCI: Consistently use Header Type to detect
 bridge headers
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-5-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-5-ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:49:39 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] PCI: Header Type bridge release conflicts with
  pdev_resources_assignable()
--

commit 9487e158e5c62b51376c8732107712863a99d4cc
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

PCI: Consistently use Header Type to detect bridge headers

This commit converts pci_claim_bridge_resource(),
__pci_bridge_assign_resources(), and pci_bus_release_bridge_resources()
to detect bridges using hdr_type instead of the Class Code.

> diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> index 70c7e59c55a0e..ec9a764e39483 100644
> --- a/drivers/pci/setup-bus.c
> +++ b/drivers/pci/setup-bus.c
> @@ -955,7 +955,7 @@ int pci_claim_bridge_resource(struct pci_dev *bridge,=
 int i)
>  	if (pci_claim_resource(bridge, i) =3D=3D 0)
>  		return 0;	/* Claimed the window */
> =20
> -	if ((bridge->class >> 8) !=3D PCI_CLASS_BRIDGE_PCI)
> +	if (bridge->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE)
>  		return 0;
> =20
>  	if (i > PCI_BRIDGE_PREF_MEM_WINDOW)
> @@ -1651,12 +1651,12 @@ static void __pci_bridge_assign_resources(struct =
pci_dev *bridge,
> =20
>  	__pci_bus_assign_resources(b, add_list, fail_head);
> =20
> -	switch (bridge->class >> 8) {
> -	case PCI_CLASS_BRIDGE_PCI:
> +	switch (bridge->hdr_type) {
> +	case PCI_HEADER_TYPE_BRIDGE:
>  		pci_setup_bridge(b);
>  		break;
> =20
> -	case PCI_CLASS_BRIDGE_CARDBUS:
> +	case PCI_HEADER_TYPE_CARDBUS:
>  		pci_setup_cardbus_bridge(b);
>  		break;
> =20
> @@ -1716,7 +1716,7 @@ static void pci_bus_release_bridge_resources(struct=
 pci_bus *bus,
> =20
>  		is_leaf_bridge =3D false;
> =20
> -		if ((dev->class >> 8) !=3D PCI_CLASS_BRIDGE_PCI)
> +		if (dev->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE)
>  			continue;
> =20
>  		if (rel_type !=3D whole_subtree)
> @@ -1733,7 +1733,7 @@ static void pci_bus_release_bridge_resources(struct=
 pci_bus *bus,
>  	if (pci_is_root_bus(bus))
>  		return;
> =20
> -	if ((bus->self->class >> 8) !=3D PCI_CLASS_BRIDGE_PCI)
> +	if (bus->self->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE)
>  		return;
> =20
>  	if ((rel_type =3D=3D whole_subtree) || is_leaf_bridge)

[Severity: High]
Can this leave a Type 1 bridge window permanently disabled when the
bridge's Class Code is rejected by pdev_resources_assignable()?

pdev_resources_assignable() still filters solely by Class Code, returning
false for PCI_CLASS_BRIDGE_HOST, PCI_CLASS_NOT_DEFINED, and
firmware-enabled PCI_CLASS_SYSTEM_PIC regardless of hdr_type.

On an assignment retry, pci_bus_release_bridge_resources() now releases
and disables the bridge window in hardware, but pdev_sort_resources()
skips bus->self.  The window is never reassigned and downstream devices
are stranded.

When realloc_head is non-NULL on that retry, __pci_bus_size_bridges() can
also enqueue the released window onto realloc_head without
pdev_sort_resources() consuming it, hitting the
WARN_ON_ONCE(add_list && !list_empty(add_list)) check.

Similarly, __pci_bridge_assign_resources() now calls pci_setup_bridge()
and pci_claim_bridge_resource() can clip and reprogram windows via
pci_setup_one_bridge_window() on bridges whose resources
pdev_resources_assignable() refuses to manage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D4
