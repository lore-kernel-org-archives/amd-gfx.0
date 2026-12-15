Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B28A606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n4I6Y0jp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D331810E542;
	Tue, 15 Dec 2026 20:19:32 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010053.outbound.protection.outlook.com [52.101.201.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B1A910E542
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:19:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u4HV7t+G600Zi3hJWvzUKmE2MEVsNI0cO00xKdLFTPPZOZkS+t9P8YpjBJcQ5HWyV4E0Bkf0XemaU0ex/w/QZGssNCjdQutLXGuHFHHRWIBYzdLVGhuqf3KsQLDBD5UsRO1uzrRj58BgC8zbvVPiMlsLDYfAVbqYVRluRbUp9PXUnJpWCbrJDyNxufQKb3DSrt6C2VXV8ViAVPgI8ND0oPJAoiwsF9lavPxqKLnJV2FZHZIoXCRi4mjM0Np2BmxGVZ83mM9vbAVKAkQacuFp93vf3YZBp11KHVLbT7lCj1iXOcLSJ4IamfHh3AD0zh5Zaa0LTMzl8Debzy7pSiLLHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hn0mGh0DYyjIIqxr3mAOf7SLHsTnvBTXe5w3G4G8unE=;
 b=GBmPmSzk81jgTsWOFZVc765CwUMV8AvtWVldSSvqBOENPWo1UBxW/4lhyPi939xbKYDYBt2+W2HfIkgbjK738w+RUHsw/rc6ufvJ450Taj9h4+FMACgeCWXMZ8PFVuBXXWmP/jzDNG6tYmI6pL68XJgBZp1nQh0C0WgtTKnqnd88XkQ6fA/L3IM/ri0vTVszs/M8AyGG6mJoD5SiPKMF+dJ1GxSnTpMiw5xDU0AQl713ztra/AtN3dvCvTO5xEsGCvUccwwIT+ss1GZx6TGJr35JckYWBeO0In8IKKzrLe88WNEC0a8bUuLXI166Nn4a7ZatRYYfIBqmSqTfDozPQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hn0mGh0DYyjIIqxr3mAOf7SLHsTnvBTXe5w3G4G8unE=;
 b=n4I6Y0jpMBuyUrm5fDAsX7uLI+b2n6JEeSeiJasVgNqHE4q28yYvxvIAuIcnXw/KE0yXtcunqsMFs6qrlzBQj+hNjzHsNE7Hh1p2imjdpISMWOJUwbgRy9PxVJYiceeRiF8aWbxV6gH7uPiRxukDtvJftt2dM6TqtxfEr7PDBQo=
Received: from DS7PR07CA0008.namprd07.prod.outlook.com (2603:10b6:5:3af::21)
 by DM6PR12MB4450.namprd12.prod.outlook.com (2603:10b6:5:28e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 20:19:20 +0000
Received: from CH2PEPF00016D4D.namprd02.prod.outlook.com
 (2603:10b6:5:3af:cafe::70) by DS7PR07CA0008.outlook.office365.com
 (2603:10b6:5:3af::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 20:19:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4D.mail.protection.outlook.com (10.167.244.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 20:19:19 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 14:19:19 -0600
Received: from Xiaogang-ROCM-Dev.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 15 Dec 2026 14:19:19 -0600
From: Xiaogang.Chen <xiaogang.chen@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Xiaogang Chen <xiaogang.chen@amd.com>
Subject: [PATCH v6 0/3] drm/amdkfd: Enable device private memory THP support
 in kfd svm driver
Date: Tue, 15 Dec 2026 14:20:44 -0600
Message-ID: <20261215202047.292294-1-xiaogang.chen@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4D:EE_|DM6PR12MB4450:EE_
X-MS-Office365-Filtering-Correlation-Id: f8afaae2-49f6-44b9-45e8-08df5ae8b364
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|6133799003|13003099007|18002099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: grCKjJl0J/KCGa+3DdxJhntZJ4bJGtKzr2veADjpOZ3IRPuS8OScZQQG5ArhdAFJfnRqwWthiKq6IDV8oyY+a6G1ZhcFmnYSL++p1TKLBZ/zaOqceZvmnStdxwlL7r3++2g1HQy2kT4K28E6JIbhPcjIZWIQHnQRuo94Tf0SyNg+RvNas7cY5JfSb7blS91LC+u0tNjAeirYHtiACtCbmSzKPiM2+X2qA5rjbk6C81B2jz/ouJe6HJKen6TueI1dBMRP0zoznGXOG8NAcUlHT7m1/0d8j5mtwODL3lnmBEI+4aimu5DiOV15cdqhzgR/i2o6R4nMmjj8UWpDpXlsCYpChrjTcix2BcK5NAXg3X13hkGhQmEE6FD9nT9AMx8//IhnIa8H5KKZu+LJqiHwFlNJzN4364anG1goNz+dUyH4D0KfLUDd4eeTwXXwE9gMsKdI/1wags1/sqRSIT4Ts7a/cwDuaFVQYxLGR1dMChSvZdur0jCxZGmCzEUkt336PHgvwszOqNziJnfgZ9CeCokmJF2gd2GiDR3T3HiIvPO2D7iNpr5DSsSdtFgmIH+Vm67gUNyVaqBgW+Yc/lE04ZmLQ0NOk+49mYeX9xMWjRlNE7gMFeF9i5521BDbv0oW/pksdD5JlT21c39mmEHIaWtpT0O4Wc0qaNaPCi9ASIE=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(13003099007)(18002099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wqNrE3381rrlYnUfnmhOY66oV4Cm993oHXQVZLORa5v4rAbRX4uwyt0ZdD0V6WU2TqdRUieKq01hPVv8p87OiOkO4KeNhwCQLKmFGcZRSnK07A2pnduJYFoY40EftvLB//uUbnmqxfsCa8ZS0UIr214DhMz8+sWfFQQy7fS3AXeJHHZSIit0t+hNgKMcO0Luz1YrGIVx+d9uD2DF9lOJhhT2T3sDw7LlKuPmXxgZNZseDjxDgMi4z9cTGcLgb8lPAu7nlZiEruGqDPIUvjurpAcRfTzEDNjGDwX2AVriI6LiNYh+g//JnOQ4WDek8oUxkH43cqYn7cnIXR9hbw6eib2ETnwN3opHIVyGxo9JfmCzn7zjqENZ41hCPSmY57I7rmlClbJq9iQgnWlSqhsfAr78eOnhyuFxuKb+3m4B+4Fii6NAThlpF/5/HIh+3n1e
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:19:19.8224 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f8afaae2-49f6-44b9-45e8-08df5ae8b364
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4450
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiaogang Chen <xiaogang.chen@amd.com>

Add device private THP support to migration in kfd driver by using following
work [1]. The implementation enables efficient migration of large folios
between system memory and device-private memory.

A benchmark test shows the migration speed got improved more than 5 times
comparing to current kfd/svm driver.

[1]https://lore.kernel.org/linux-mm/20251001065707.920170-1-balbirs@nvidia.com/

v2:
- Reset is_large each 4K page iteration
- Unmap the THP DMA mapping once as DMA mapping, at its real size
- Leave migrate->dst[i] zero when the source is not migrating
- Count THP migrations as HPAGE_PMD_NR pages in prange->vram_pages
- Implement folio_split and hold one svm_bo ref per subpage

v3:
- Do not migrate partial THP memory at CPU/GPU page fault handler
- re-configure compound device folio after it is release from core HMM.
  So, it can be reused by ttm as 4K pages.
- Remove SDMA page entry FLAG(9) setting at GART page table since
  not see noticelbe perofmance change.

v4: fix multiples issues from Claude code review

- Fill every dst slot when a device THP falls back to 4K RAM pages, and handle an out-of-range compound entry  
 
  If no THP destination could be allocated, only the head slot got a 4K page. migrate_vma_pages() then splits the source and dereferences every tail dst slot without a NULL check.
  This happened on any failed THP allocation, and on every VMA with THP disabled. The new svm_migrate_compound_to_4k_ram()/svm_migrate_compound_to_4k_vram fills all 512 slots and 
  copies them with one GART copy.

  Out-of-range entry in both copy directions, a compound entry that runs past npages now triggers WARN_ON_ONCE() and fails the window.

- Build with THP disabled: HPAGE_PMD_* expand to BUILD_BUG() without CONFIG_TRANSPARENT_HUGEPAGE. Define SVM_THP_ENABLED and SVM_HPAGE_PMD_* to control the build.

- Don't dereference the folio in svm_range_cpu_huge_folio_order()

  The PMD was read without locks, and the code then called folio_order() on its folio with no reference. MADV_DONTNEED, deferred split or migration could free or
  reuse that folio, which could make the migration window larger than intended.

  Fix: a huge PMD always maps a PMD-order folio, so return SVM_HPAGE_PMD_ORDER without touching the folio.

- Get svm_bo from the folio head in svm_migrate_to_ram()(cpu page fault)

  When a device THP's PMD has been split but the folio hasn't (partial munmap/mprotect/madvise, or a failed split_folio in migrate_vma_setup()), the CPU fault passes a tail page.
  Only the head page has zone_device_data set, so on a tail page svm_bo was garbage and svm_bo->mm could oops.

  Read it from page_folio(vmf->page), which is safe because the caller holds the folio lock and a reference

- Respect THP policy and check NULL in svm_migrate_get_sys_page()

  Problem: the result of vma_alloc_folio() went into folio_page() with no NULL check. The order-9 allocation used GFP_HIGHUSER, 
  which means direct reclaim and compaction on every VRAM→RAM migration (fault, prefetch, eviction). It also ignored MADV_NOHUGEPAGE and PR_SET_THP_DISABLE.

  Fix: check for NULL; skip THP when vma_thp_disabled() says so; allocate with GFP_TRANSHUGE_LIGHT, adding direct reclaim only for MADV_HUGEPAGE VMAs; Compile the THP path only with THP enabled.

- Reset device THP pages before dropping the svm_bo reference(race issue)

  Problem: svm_migrate_folio_free() dropped the svm_bo reference first, then reset the 512 struct pages with svm_migrate_clear_compound_pages(). 
  If that was the last reference, the VRAM could be freed and given to another range. A new zone_device_folio_init() on those pfns could then race
  with the reset, which could wipe the tails of a newly created THP.

  Fix: reset the pages first, while the folio still holds the BO alive.

v5: 
- Rebase code on tip of amd-staging-drm-next branch which is based on kernel 7.2.0

v6:

- Migratin procedure changes from current kfd/svm driver:

 - Each iteration handles fixed number page, either 1 4k page or 1 THP. video buf
discontinuity is handled inside each iteration by moving cursor one 4k page each time.

 - Inside iteration filling each dst pfn if src is THP but THP driver cannot provide dst THP.

 - Issue one SDMA job after accumulate buf size is more 2MB. Current driver issued a SDMA jobd
 when meets discontinuity. The change makes code short or concise.


- Use PMD_* that are constant in every config for THP enabled and disabled kernels.

- Use thp_migration_supported to eliminate dead branch code for THP disabled kernel during driver build

- Built driver against and tested on THP disabled kernel.

Xiaogang Chen (3):
  drm/amdkfd: Add awareness of THP of device and system RAM in kfd svm
    driver
  drm/amdkfd: Do not migrate partial THP memory at CPU/GPU page fault
    handler
  drm/amdkfd: Enable HMM device-private THP migration in KFD SVM driver

 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 626 ++++++++++++++++-------
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 125 ++++-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h     |  17 +
 3 files changed, 577 insertions(+), 191 deletions(-)

-- 
2.34.1

