Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10AB5606A337
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HcTePqRQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8354B1120EC;
	Wed,  2 Dec 2026 10:49:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE2ED890EA;
 Tue,  1 Dec 2026 21:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796159617; x=1827695617;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=ETGJn8P+9oUekx2koSCYNbIBPlMuc4fKiC7Frrda65Y=;
 b=HcTePqRQh0VuUR94rFBBKL1aJW6LVasB/fN824zUM9NP7B1S2LKzKxx1
 3akJ3KifG+P4qY7TaA9GRBR2KY8nlgWINfZOJ9UpgTz++yFzoZTKpHInZ
 ahMmAyGQ8mkMA9AE8cW7VPodO6SfpfrbnY/PG7gAgJQ3Pf20F3HHESH8c
 5kTn9saD5wBOG8QkiB2iEkOZslmhkMc2yDfM6Y9hteHH5PwtLsm2iUlkJ
 WuStD9TpxQIRpgztqPOpQvP5+/TbHNloKyqdPeQQLxOaQ++Hi9jMWpp64
 rAxDuGJ3TjfvXqFnTqWSJAsIlovu+dm/ZNOaMX21Qs8srDTNSLT8PIJDb w==;
X-CSE-ConnectionGUID: AYgjk4z6R2WemyJYa5m95Q==
X-CSE-MsgGUID: AeUFlPiJRHKIzfzZ7UTLtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4942194"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4942194"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:13:37 -0800
X-CSE-ConnectionGUID: 3SkJj5G+Rg+KNJKHZ4dAkQ==
X-CSE-MsgGUID: FdP5HgEZRxq4VsmtiM1oZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13325547"
Received: from carterle-desk.ger.corp.intel.com (HELO kekkonen.fi.intel.com)
 ([10.245.245.97])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:13:33 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
 by kekkonen.fi.intel.com (Postfix) with SMTP id 9D6DB1201B9;
 Tue, 01 Dec 2026 23:13:29 +0200 (EET)
Date: Tue, 1 Dec 2026 23:13:29 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
Cc: Mario Limonciello <superm1@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Benjamin Chan <benjamin.chan@amd.com>, King Li <King.Li@amd.com>,
 Caspar Adriani <caspar.adriani@proton.me>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10
 (OMNI13B1) board configuration
Message-ID: <aw84eTXIVXvRtVKy@kekkonen.localdomain>
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com>
 <20261103155313.114347-3-saif.elden.hatim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103155313.114347-3-saif.elden.hatim@gmail.com>
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:49:01 +0000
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Seifelden,

On Tue, Nov 03, 2026 at 06:53:12PM +0300, Seifelden Abdelmonem wrote:
> The rear camera of the ASUS ROG Flow Z13 (GZ302EA) is an OmniVision
> OV13B10 behind the AMD ISP 4.1.1, exposed in ACPI as \_SB.CAMB with
> _HID "OMNI13B1". Like the OV05C10 reference platform, its ACPI device
> has no resources and no endpoint graph, so add a platform
> configuration with the software-node graph for it:
> 
> - I2C address 0x10, where the sensor answers on the ISP's I2C bus (the
>   camera's _DSM also returns this value);
> - a 24 MHz sensor clock, the rate declared for the OV05C10 reference
>   platform;
> - four CSI-2 lanes at 560 MHz, the link of the ov13b10 driver's
>   full-resolution mode.
> 
> If the host ov13b10 driver binds to the sensor, it currently accepts
> only a 19.2 MHz external clock, so it does not probe with this
> configuration until it supports 24 MHz. The sensor's reset GPIO is
> registered by amdgpu together with the other ISP GPIOs.

Just a question about the cameras with AMD ISP4 -- the isp4 driver in
upstream doesn't use sensor drivers, which would be consumers of this
information, at all. Is there an intention to change this?

-- 
Kind regards,

Sakari Ailus
