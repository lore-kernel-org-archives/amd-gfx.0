Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA83606A682
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fi7Sr+vS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D744210EA63;
	Wed, 16 Dec 2026 21:56:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 399E710EA47;
 Wed, 16 Dec 2026 21:56:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0087745D78;
 Wed, 16 Dec 2026 21:56:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7A51F00936;
 Wed, 16 Dec 2026 21:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797458210;
 bh=7oMMfEzAuuj4hZKtdK9w4wwtHqJJWHkCXLSBpCo5YUc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fi7Sr+vSgumxzaTuxsXU5BwJ+3b6MGujhdq4t7dx6nL+dVw5ETnkXM+I1zmHpf+XX
 1h9/Ix0uFFJwaofCeiHPjzZIOxA+lr8UvkLAzz4uqQNahzBGAgG3N8/130Yc1HHV+g
 4aD4B2g0EoqnHhamMTySTs52RSaMeE6jUUnNwIZXA2kD5Kt2OBbhkm8Azdt5N8qZbl
 csm1mc7CC/Jb0BLQJkSav2zISa3WgYzAQwry8wz/CMwqRqnEghQCKKK6+aP2+XUyzv
 uFPExvjHtuvh9WY23g/nubkBSFfYQE8g95BZnH/gYnF6pt00fR+xG7uPC2KvTJ0yKx
 4UJN2Dh8QXD4Q==
Message-ID: <sashiko-outbox-274046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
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
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:49 +0000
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
- [Low] pci: missing linux/export.h include in saved-config.c for
  EXPORT_SYMBOL_GPL()
--

commit 06f631f52428fc77f9a56f43748b3b9b39974494
Author: David Matlack <dmatlack@google.com>

PCI: Add accessors for the saved configuration space header

This commit adds pci_saved_config_get_dword() and pci_saved_config_set_dwor=
d()
in drivers/pci/saved-config.c and converts pci_std_update_resource() to use
the setter instead of indexing saved_config_space[] directly.

> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 0000000000000..8c0addc496c4f
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0

[ ... ]

> +#include <linux/pci.h>
> +
> +#include "pci.h"

[ ... ]

> +EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);

[Severity: Low]
Should this file include <linux/export.h> for EXPORT_SYMBOL_GPL()?
W=3D2 builds run scripts/misc-check, which warns when a file uses
EXPORT_SYMBOL*() without a direct #include <linux/export.h>.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D2
