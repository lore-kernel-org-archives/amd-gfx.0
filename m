Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D848606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OhU0KK6t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C08C010E776;
	Sun, 20 Dec 2026 11:04:47 +0000 (UTC)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C0C910F302
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 23:57:04 +0000 (UTC)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f0e8bbc7a4so18935ad.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797638224; x=1798243024;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
 b=OhU0KK6tOKEbvQWoEoRk9u7CFsWvdbbfVXu+S250ybIX9HrJaH4G5iOattsKLd24uh
 PXRyljqkKobLGslCHgcBBpbZtn9y0yei/dy0tiWjPvB41zeGBUC8I/He+h6RYbQBn9F+
 R1cgGYnS/439JwtWsWEqfYfKANL7jbtHSfKneJ/4HkFzRHDD6okxkrKy/q+5HwOGzid9
 Oje94ejdyZMkxQY4NilJu/Kvi+VAS7We3EvZjRLbBbET5TH2NtHW10/Wp1BTVR1nmuq7
 wf2O4qYrPCOS73XBQfNLr+v3i3KKiY3rTmNHFTDrYbUzIyvAOUhYuTijoKUtiISz5F1k
 SKTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797638224; x=1798243024;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
 b=gERHw48moIz1rP5DHUf5XOT3kGL2/oR0AbMZhrC09+J18BS8vu30A8LRzwGTF1qndZ
 T6UU8qs/rJ8xzJ4Trn71BcA6iQeDK5P9+L/spXGL9NjWwBo/rk6Rpf2HefvDTQRjQ34R
 sHNDw81Y4EWZwyGpdafe4PeGKM4jS02+LyIGmrZbLyCbjNwuDTJiOAW1Ldn0Pd8XPpta
 gdQCVpe7ase6PrbOiCDKWawvFFKIVzsHoVNrNQCy1p6eABy/6eGzoRt43V4AuSvsfS4X
 AdXdfz00JE8w/W89Pd62PMXB9XMvZiNzZkaK2lkMrPVexPpN5ih8TB9yH4s2X1lqpsAk
 /ToA==
X-Gm-Message-State: AB4q+uGaWIxcXmwRKcO0yD7ijauLPfa/gzQJ8CYfsaoK3lDO2RRGR672
 WKljIT0d4cCSfWRnyyS43ilDUM9HjC+oGd1EBjWJUHXHNlmVdCezJkjfA493wYkzLA==
X-Gm-Gg: AZFdTZdNHDNPVdia/JAGZikqVaEv+mMsG56UtFqWISOsE9/hi+tH8O9pdsNVCK2HW4j
 Dfsve+VXqYEoXPLr20mL8+puUQxx7nYM1v2OWN7qii+5y8JjjS2/r3cTwFEPCYZNvYO2M4DTpen
 E/PxGo1o9FSDO2L178r0oKQ6TlJnQVxw/kKEQ/tCnEtbKYK6VNiVDgqeyCdj34rnhpneocQbq1f
 b6pJVSZJCvI/2w1as2PVjU7PzQ3NGCx9OOjM6ivKM3nny0K6uO9fgFclWOLo7HD0J9e7sWTFDfK
 M8u2XKQJjS/mhFo1b+9RA5jyMB2HQF5AdNvvmr6gqRsxIikokOwxKsRGdjrE9JWVJWww36icFkY
 BkMQzruK4DpLCHKtqcEOl4LCFopIo83ajYNU5PuXU5NFSHUUlrKJQwB4eDF7t40AeQlQb4e479W
 reY4CwOI/Wq3mZ5vaRMmnVFV12YRW3fyd/iAf8cGvGrUck2xg2akiPeJyP3S/wUnl1KMfR84KKo
 Y63qtAr9McN6XUQyJSzhQ74gCvET1crEjfcejNopyswnCkBVGQU6+lnkfJv6dsbS+9LP3MtGwvs
 5WKyiW3iB1THR1GacvaV0CHRxl+mqtFjOPjww94415sl2sYcl8NUDYWvNRJ5SJ1JMt9SiuTk/im
 6t0RYbufA228JO6a4yDYpRZOoU2YX5XIz
X-Received: by 2002:a17:903:1a2c:b0:2dd:8958:f8d5 with SMTP id
 d9443c01a7336-2f581c84eadmr1105065ad.6.1797638223152; 
 Fri, 18 Dec 2026 15:57:03 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com.
 [35.247.89.60]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b060bc78sm321506a91.6.2026.12.18.15.57.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:57:02 -0800 (PST)
Date: Fri, 18 Dec 2026 15:56:57 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-scsi@vger.kernel.org, 
 liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
 Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
 Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
 Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pasha Tatashin <tatashin@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>,
 Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Message-ID: <20261218235326.GA2113214.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:28 +0000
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:53:48PM +0000, David Matlack wrote:
> Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
> and change the configuration space header that pci_save_state() saved,
> and use pci_saved_config_set_dword() in pci_std_update_resource() instead
> of writing pci_dev.saved_config_space[] directly.
> 
> The PCI core is about to change how it stores a device's saved
> configuration space, so code outside the PCI core must stop accessing
> saved_config_space[] directly. Export pci_saved_config_get_dword() for
> amdgpu, which writes the saved header back by hand after a reset.
> pci_saved_config_set_dword() is only needed inside the PCI core.
> 
> For now, both accept only DWORD-aligned offsets within the header and
> are backed by saved_config_space[].
> 
> No functional change intended.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/pci/Makefile       |  3 +-
>  drivers/pci/pci.h          |  2 ++
>  drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c    |  4 +--
>  include/linux/pci.h        |  1 +
>  5 files changed, 63 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/pci/saved-config.c
> 
> diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
> index e8d003cb6757..55a32db2566f 100644
> --- a/drivers/pci/Makefile
> +++ b/drivers/pci/Makefile
> @@ -5,7 +5,8 @@
>  obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
>  				   remove.o pci.o pci-driver.o search.o \
>  				   rebar.o rom.o setup-res.o irq.o vpd.o \
> -				   setup-bus.o vc.o mmap.o devres.o
> +				   setup-bus.o vc.o mmap.o devres.o \
> +				   saved-config.o
>  
>  obj-$(CONFIG_PCI)		+= msi/
>  obj-$(CONFIG_PCI)		+= pcie/
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 8fc4b18738bf..f703a00a3e41 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
>  struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
>  						   u16 cap);
>  
> +void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
> +
>  #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
>  #define PCI_PM_D3HOT_WAIT       10	/* msec */
>  #define PCI_PM_D3COLD_WAIT      100	/* msec */
> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 000000000000..8c0addc496c4
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Saved configuration space.
> + *
> + * pci_save_state() saves a device's configuration space header, and
> + * pci_restore_state() writes it back. Code that needs to read or change the
> + * saved values in between uses the accessors below, so that it does not
> + * depend on how the PCI core stores them.
> + */
> +
> +#include <linux/pci.h>
> +
> +#include "pci.h"
> +
> +static bool pci_saved_config_valid_off(unsigned int off)
> +{
> +	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
> +			     !IS_ALIGNED(off, sizeof(u32)));
> +}
> +

Nit: the triple negation 

 if (!pci_saved_config_valid_off()) -> !WARN_ON_ONCE(...|| !IS_ALIGNED(...)))

is a bit hard to read. Also, hiding WARN_ON_ONCE() inside the helper
shares a single once-latch between get and set.

Making pci_saved_config_valid_off() a positive check 

  (off < PCI_STD_HEADER_SIZEOF && IS_ALIGNED(off, sizeof(u32)))

and calling WARN_ON_ONCE(!pci_saved_config_valid_off(off)) at the two
call sites would be easier to follow.

Also +1 on Sashiko's note to include <linux/export.h> for
EXPORT_SYMBOL_GPL().

Reviewed-by: Vipin Sharma <vipinsh@google.com>
