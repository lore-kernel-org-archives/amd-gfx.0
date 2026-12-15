Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4AB606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0j6zwTJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C7FB10E917;
	Tue, 15 Dec 2026 18:32:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D140310E2A2;
 Tue, 15 Dec 2026 18:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797359524; x=1828895524;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=xEjM5zJidBzdPFqNpaSYVonTbbeNy+ombaiAVoJedoc=;
 b=G0j6zwTJRc4+myMYZojVseFvxyO2EiN8lRLZTxf7Sd3MlJYBfooYvXO7
 DiZQib35tF/k8Kkbj9sQS1CJJoyMKqX4xsMUmrFdQJXrRcQe9k3QAfe/C
 vz83yMRAIBVRmM4aGwqJC/LHS50hQ+YKFyeO7TzVuUgYXNoHmhxEmEgEc
 ED3tFHf0z6kzj38RfgBoFfpG0JupT+n8NcU5fnM50fJtb7vpwCD+Ik6/d
 OLcZNFA/0c+y5AhUjRBLTkeJ9ExzyT6iNbaXhqQ87KvqiYKjYd/KxsCsV
 5iSdSQFecTgPtLA/T6UjULZK0S43/L3rhVGuSDwWAEeON7FjTRbs0Tvae Q==;
X-CSE-ConnectionGUID: daz4ecrpRu2KFiFkr5CIrg==
X-CSE-MsgGUID: TABVlbmOTPKF8XolClKYaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6446534"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6446534"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 10:31:52 -0800
X-CSE-ConnectionGUID: kiDcPgqBTUiiVP7URxHlCA==
X-CSE-MsgGUID: N7H49V4zQxScVRFdVS49iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16986483"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 10:31:49 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xdXJS-00000000Jd9-2vmA;
 Tue, 15 Dec 2026 18:31:46 +0000
Date: Wed, 16 Dec 2026 02:30:54 +0800
From: kernel test robot <lkp@intel.com>
To: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>,
 matthew.auld@intel.com, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 christian.koenig@amd.com, alexander.deucher@amd.com,
 Pierre-eric.Pelloux-prayer@amd.com,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Subject: Re: [PATCH v2 1/2] gpu/buddy: track the dirty ranges of partially
 clear blocks
Message-ID: <20261216022027.kjLvyt1o-lkp@intel.com>
References: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arunpravin,

kernel test robot noticed the following build errors:

[auto build test ERROR on a7adef83e9f82291b13f1fa9b6effbb06c2d925d]

url:    https://github.com/intel-lab-lkp/linux/commits/Arunpravin-Paneer-Selvam/drm-amdgpu-clear-only-the-dirty-ranges-of-partially-clear-blocks/20261214-152933
base:   a7adef83e9f82291b13f1fa9b6effbb06c2d925d
patch link:    https://lore.kernel.org/r/20261214095933.791794-1-Arunpravin.PaneerSelvam%40amd.com
patch subject: [PATCH v2 1/2] gpu/buddy: track the dirty ranges of partially clear blocks
config: arm64-allmodconfig (https://download.01.org/0day-ci/archive/20261216/20261216022027.kjLvyt1o-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216022027.kjLvyt1o-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216022027.kjLvyt1o-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error[E0609]: no field `link` on type `gpu_buddy_block__bindgen_ty_1`
   --> rust/kernel/gpu/buddy.rs:522:34
   |
   522 |                 __bindgen_anon_1.link
   |                                  ^^^^ unknown field
   |
   ::: rust/kernel/interop/list.rs:332:35
   |
   332 |             |p| &raw const (*p).$($field).+;
   |                                   ------ due to this macro variable
   |
   = note: available fields are: `__bindgen_anon_1`, `dirty_extents`
--
>> error[E0609]: no field `link` on type `gpu_buddy_block__bindgen_ty_1`
   --> rust/kernel/interop/list.rs:335:66
   |
   335 |         const OFFSET: usize = ::core::mem::offset_of!($c_type, $($field).+);
   |                                                                  ^^^^^^
   |
   = note: available fields are: `__bindgen_anon_1`, `dirty_extents`

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
