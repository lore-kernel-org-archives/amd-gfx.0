Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F6A606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFjmU8ML
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA0A61134D1;
	Fri, 18 Dec 2026 09:08:56 +0000 (UTC)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DE9E10F0D4
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f146d5607aso36265ad.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797553297; x=1798158097;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
 b=oFjmU8MLZFqZGdOLhMQ0SHhLDCzM355+2waqRZ15bhVwpUfUC41wnVCn8lxShqQf9t
 reqcOupPTlSq9iy5PqK6jJt3Y2ytYd4/GjTFFB7XmPy06xrJ6f4aOy8iwtv1unyBLudl
 wYYOkv8Hrurq/62+pwFP2zmtvr4USFE1Igd5RY7ANa6hU0yajN+JF2vx5bBOo5iDlCtM
 KmJwY7leB0r6wIeHuYzmp+YQYK2Ks9uJcEHT2oqRslezDkz6numSRKRsXVlsuvZLNnMS
 zfjbajz2eZG4qtN85pHYK7XCrG+1Phvbi7SaEdtgjHVQpoTz8cBRvILU5nhBmFBQnYih
 +/8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797553297; x=1798158097;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
 b=nwTsMcSFu9CIWS5QW25AbuhEZ9THwEG7OVppls7qipLbDHd7JDAecjR6iAB9HguMid
 Z607QA7Irb55D9AXh878m1OLtYidwQRB8LoBeQt9UfQ04D5HlwNtMHdVfHOmG59tn0cH
 +C4r5mJJyx5OP2nlMyqrrQWklGR7tfHYy5XbqhLmVbQhtdsxlbDHOeXHGMpx8p6ewei2
 W6HBrLdwW0MiZ6JZmzTNo8eD80lOScbb4NWXot3SWds2aElT7IGdoxyFFzs7WK5Pywz3
 beiov+qJxSuOGI2a+27vRTb6DPpmbkt5YB2bUYcWe9zLws0WaJAcVrZ8rlqGkm7VZwBs
 i6LA==
X-Gm-Message-State: AB4q+uG7odwrzgrxqC8lbDSBzUZChBJOSBUnrQkahGA+jruihkZQKzDf
 foJVYH5LatIGgO9a1fpYTIuuKDK40awkRmOGImZJtFU6tE6rstRw3CI4kR7aMLVsfg==
X-Gm-Gg: AZFdTZfiNvMwdHhkIMgIK55PULrIiBetRECpOqEPxXvz+AEOqRAIpgIPadUEaDvsJne
 yo6vwuByowTvE2H8+5B2kr+uPZUrNbhnJ+QyLfwKo4cJiKgp1TIg2H80jZMwstD0OFXqb8qyRf5
 Q+ZZ+jAzXphttYNSnVwEF1AVXV6QYV2m+Ni33g6TPpRUnCqny33tX/JUezsxgn4DHOWg+b1KKii
 MBz3FklUbnXgf/28iX1uAU6CyaNKE6JlT7yOE1VBgejORceI/eTeFYhfjtBvpUsApNT/2Xw9IRL
 up/wacM1upxYqRXRrzmkilzyFQ96WLvsgd6t5V0OJ/MGjjiiBEbngjcrfqn4Go6myFcdkYWpBwr
 SDIoZTfDn3+rRgKjEM+WQqOhC8q9NxcHnM2GI3eEOUQm/kI4a1kKamjqdgEJwq3cKVIXFzHRV0y
 BN1I2o0J76eVktuV/n5xexq925qQhyqLOxC64uO9cPHOQG6xLjDvRNw/y54e25Zp6ht/0SiJUM2
 ozsEwE7L2BaU333DTlvNDxaz9zoG+WuzoFnBuB/COPaLdb93yOjsFlW9Dkt+QTQlDYtVYeZqBxa
 CRoy/MMmdOlrVzh2lZsIHRtQ5O72lChQuAP/LowGlV9q1V04Uw+3sbpePBc8T4kVPWC5R95OjvA
 IpLDxUGyH58ny
X-Received: by 2002:a17:903:38c5:b0:2f1:b890:506e with SMTP id
 d9443c01a7336-2f56cffab20mr249065ad.21.1797553296242; 
 Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com.
 [34.105.13.176]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9893b2baasm853756a91.1.2026.12.17.16.21.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 16:21:35 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:30 -0800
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
Subject: Re: [PATCH v3 01/20] scsi: stex: Don't use
 pci_dev.saved_config_space as a scratch buffer
Message-ID: <20261218001952.GA3725165.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-2-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-2-dmatlack@google.com>
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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

On Tue, Dec 15, 2026 at 09:53:47PM +0000, David Matlack wrote:
> Save the configuration space header in a local buffer around the
> secondary bus reset in stex_hard_reset(), instead of in
> pci_dev.saved_config_space.
> 
> saved_config_space holds the header that the PCI core saved with
> pci_save_state() and restores with pci_restore_state().
> stex_hard_reset() only needs somewhere to keep the header while the bus
> is reset, but borrowing saved_config_space overwrites the PCI core's
> saved copy and ties the driver to a field that the PCI core is about to
> replace.
> 
> The device sees the same configuration accesses as before.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/scsi/stex.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
> index d4899816f7dc..7f14eeab6d18 100644
> --- a/drivers/scsi/stex.c
> +++ b/drivers/scsi/stex.c
> @@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
>  
>  static void stex_hard_reset(struct st_hba *hba)
>  {
> +	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
>  	struct pci_bus *bus;
>  	int i;
>  	u16 pci_cmd;
>  	u8 pci_bctl;
>  
> -	for (i = 0; i < 16; i++)
> -		pci_read_config_dword(hba->pdev, i * 4,
> -			&hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
>  
>  	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
>  	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
> @@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
>  	}
>  
>  	ssleep(5);
> -	for (i = 0; i < 16; i++)
> -		pci_write_config_dword(hba->pdev, i * 4,
> -			hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_write_config_dword(hba->pdev, i * 4, config[i]);
>  }
>  
>  static int stex_yos_reset(struct st_hba *hba)

Reviewed-by: Vipin Sharma <vipinsh@google.com>

