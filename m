Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C10606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 15:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTGpKvkU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFDE610E693;
	Wed, 23 Dec 2026 15:57:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3614110E467;
 Wed, 23 Dec 2026 15:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798041456; x=1829577456;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=pUA1o9/c/KuAmlKzFCGZYEVu8zoBewrr5Wfm5GhcvEU=;
 b=WTGpKvkUtKBvbIE6ScCVYUdk2Hk1DZO9+f+cWxauKrPDx5LJXm5QcWpx
 e2RZZq+UNW4fHySmTzn+UIVUQT9+AM7KNDprlzPxFb+K5cLSMmYqy9wE6
 ALAPGVpihNYc2DbHyyN+3QSyCqOql4qzWYU+pDuNAtlPbPfdtotXvkGyk
 wbHFYTkUNmKG26v0XTDngFaq4/PYNEohDUeCcWdTyNKiprXXHfGjI5p8W
 D9x+iqF6QRSYZDC8RhWkWUGLC+RpwR+k+xfxPx44oekCLIj3QoeOiszc3
 f2lDUZgCH2aTSn608ykguDKS7I0iplyiDxFk6fZ4koP5XtCXiRxr8ELy6 A==;
X-CSE-ConnectionGUID: ujKexU6MSRmg7UqoH2IRPQ==
X-CSE-MsgGUID: OZIi5JvgRfGaBX9jDglPiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7199080"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7199080"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 07:57:35 -0800
X-CSE-ConnectionGUID: Yt3uuTrAQpaZg4+DvNfLqg==
X-CSE-MsgGUID: Kby9gQ18TsKPeH4YBsB5Jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="20985607"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed)
 ([10.211.93.152])
 by fmviesa012.fm.intel.com with ESMTP; 23 Dec 2026 07:57:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xgOiY-000000001Nf-2jpg;
 Wed, 23 Dec 2026 15:57:30 +0000
Date: Wed, 23 Dec 2026 16:57:06 +0100
From: kernel test robot <lkp@intel.com>
To: Matt Turner <mattst88@gmail.com>, Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: oe-kbuild-all@lists.linux.dev, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Matt Turner <mattst88@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback
 on big-endian
Message-ID: <20261223165007.rH5oZzw6-lkp@intel.com>
References: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 1fe77ae4352dad3841cca7eba06b14d7e08d4147]

url:    https://github.com/intel-lab-lkp/linux/commits/Matt-Turner/drm-radeon-use-the-PCI-bus-address-of-BAR-0-as-the-VRAM-base/20261222-152012
base:   1fe77ae4352dad3841cca7eba06b14d7e08d4147
patch link:    https://lore.kernel.org/r/20261222-b4-radeon-fixes-v1-2-874970a1e56d%40gmail.com
patch subject: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback on big-endian
config: x86_64-randconfig-2301-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223165007.rH5oZzw6-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223165007.rH5oZzw6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223165007.rH5oZzw6-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/radeon/ni.c:1454:24: sparse: sparse: cast to restricted __le32

vim +1454 drivers/gpu/drm/radeon/ni.c

  1447	
  1448	u32 cayman_gfx_get_rptr(struct radeon_device *rdev,
  1449				struct radeon_ring *ring)
  1450	{
  1451		u32 rptr;
  1452	
  1453		if (rdev->wb.enabled)
> 1454			rptr = le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
  1455		else {
  1456			if (ring->idx == RADEON_RING_TYPE_GFX_INDEX)
  1457				rptr = RREG32(CP_RB0_RPTR);
  1458			else if (ring->idx == CAYMAN_RING_TYPE_CP1_INDEX)
  1459				rptr = RREG32(CP_RB1_RPTR);
  1460			else
  1461				rptr = RREG32(CP_RB2_RPTR);
  1462		}
  1463	
  1464		return rptr;
  1465	}
  1466	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
