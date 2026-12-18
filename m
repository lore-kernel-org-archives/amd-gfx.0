Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40807606A698
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pb16ywlb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C323E1138B1;
	Fri, 18 Dec 2026 16:41:51 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011009.outbound.protection.outlook.com [40.107.208.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70EB01138AF
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:41:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yZTetVH9w8IJ3ArPnl+CNoDAYPFeHTAKFUkR74DBFEaa3wIj7WuEclFAo37urPlcWcl2Vixf4G+MNsMYIveoy7wkdmYdQ/Als8vgJ6brrss8AEJBl66qWtCi29KKukf5lMdQC1yJCsh6OPpuW1NdXtaxaU8FGmnQg/3dc/Pa4sQTO1yGhiiyn71YMHnYRTM2jWZ1TP42qdTDW5tFZNxZfaPD9RPFhk0INViIaBzTkLKiWyhm/Z0pEhkgeFUUKITFtbRoAYPbZjqapykUBZ11yLIRqRUwRgboB7zgfJNDA7U5fQrYi6DmtS2ifywJMoH5tDqv4AmvqxZr05gqmPPoAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oj9h3+Oaj6Ox2OeLjEjZ7cYepGuuMOH7G8kZEAxNzwQ=;
 b=YuBWdHn/un0U1cAjq+5hvdVwcS5c/mgWOIwk0VuDQ0yHKAXFv8+oqm03/Ne46cj36SIVK7sLzxlw6qHfLjBhSi4mYDWuoq4nHqcO1cfDACiKGYp4H89qRYcichKSrkHqD3snsG67EugLOqzuzE3xEL4G/UFD3P1CxIMy93/8tLu2iKNZb60rlvzKRIN7TM9TtSJEcqmHWcLxfYvQdJBp/P0NwfNHitWRoe688sF2VonQYp3xLe+RzLhpMLNCJnMvtL1nAkH6o4WHhldQ/ASGchJGT99T4CojkTMc2aZiRx9QBtLUrTI1uqBIe2Ifv/2gKDeQO1L32wbh0lywa3fH0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oj9h3+Oaj6Ox2OeLjEjZ7cYepGuuMOH7G8kZEAxNzwQ=;
 b=Pb16ywlb/tQqhkZivMWGdR6bxRiABJG9oAAKxpSGLLakFec4YvjkzaobO47SW5RAD6mdmiB9ju95t8WYDhSqkwAJZTFuWrNtZaP3Cvc6iL0AqrREASpqhXnxAH/RuoqgUhy9nEiCphBoN/XQYj3uQjnmH3hd8LS+coyuJJNgGfU=
Received: from BL1P223CA0031.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:5b6::6)
 by CY8PR12MB8339.namprd12.prod.outlook.com (2603:10b6:930:7e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 16:41:39 +0000
Received: from BN3PEPF00022BC1.namprd04.prod.outlook.com
 (2603:10b6:208:5b6:cafe::5f) by BL1P223CA0031.outlook.office365.com
 (2603:10b6:208:5b6::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 16:41:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BC1.mail.protection.outlook.com (10.167.248.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 16:41:38 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 10:41:38 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 08:41:38 -0800
Received: from Xiaogang-ROCM-Dev.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Fri, 18 Dec 2026 10:41:38 -0600
From: Xiaogang.Chen <xiaogang.chen@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Xiaogang Chen <xiaogang.chen@amd.com>
Subject: [PATCH v7 0/3] drm/amdkfd: Enable device private memory THP support
 in kfd svm driver 
Date: Fri, 18 Dec 2026 10:42:52 -0600
Message-ID: <20261218164255.234115-1-xiaogang.chen@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC1:EE_|CY8PR12MB8339:EE_
X-MS-Office365-Filtering-Correlation-Id: f34b164b-2efd-4fb1-368b-08df5d25c9b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|261026140227099003|261022075727099003|10067099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: fHj2JN66EvThiUyOcGj+ovPZIIVtoAXWT/LghJ3Ke4701ef5AniS4gEtfIKDwIbC1SeYxBcqm92g3WQTGSxLG3lEyMyVOEMd+Y90rn9rhcysIs6ssYmX9mEoAJ9i0ApSlFmq4IfInfVn5mr7P2UrqbJmZyJK6VVcnkAL8JoaVeKbBotFgXIt9EoZARX9l5gQF5uwAjzoiL1JE5aw0r2bf4pipl/KnT46XNMjJ2BX+Wupd9rvn8SYy8JZBSqi/jlaFBBiGaQqvG3QJIDa2Y1f4WWenQyD6HrQeqbnD4GXTvOcWZBwU/wNmWUt7TKEux2uRKk+1ONlWn0VF+arphW064hPdKXh4eiV6KmS84wm5onHtB1YrBJ25q35e3Cj3fZ/SDbKouMZWCe3pD0zg4LY6wCGxkhgMMKWqdPXQB06UyxaxHuHMszW3F1kElQgs9wZ4aCeFlgjMpW52aV0fcCoRCcBVe78hnbTRwqQ70vRVKZ+KS2pBVOqDaexBLtDF7A2dM3ZRRLmebYjOb8npcQHmHluZ5bguWvNa6kHtsZKq0shq09BGskDiPZU6Sze8P4SMUUf+giZF2XktwCukUBGpqZGom/+fk8kmWQejt+Re/y8M0kEGWvR7qUlNpe7mZ5Y5XZaCEmvrdT+4c+N7nQuuH/YbYNSqszNr10dAIrvMB0=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(261026140227099003)(261022075727099003)(10067099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pb7tN3RA759o9WgZWuh/T6dAdDaY08UM6oI7CYPQZb6UhE+ij4igxT+tfknXK3HS0F0t00doA3cMJQpkTD5fzJrlhiCk5BLK9EIxhrqLECKo4+pJtYdHp+f3pDzInXcfMdwHoLUjfK3lDEcVnQfeQveck5ctHI3YoqzJiM8+0yznrhp2tUn4eV1MjpgixbOe6v45iZtohhL4c683r+z4uaPAT7yuNt4saTYgjp09Gx7u+MEziim/tsYOjYI5NhwOsWTwGJWVpvEaRC+rEeXbK/Scqi/q51T08WYNJ78V7wiEWKuLNH5jJ7FbprnewniE+AT2hHQGyHwo9uuGB8gondvUtqHwUk12ucVaNra5DEo8Cx+w81qPGqeBPNFwNpVNsuERRERRFMyT/yxVnjPD4sgGSymQ77pOSFAeijM04hXD1OUDyxBsBohTz7/iyi5O
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:41:38.8934 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f34b164b-2efd-4fb1-368b-08df5d25c9b8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8339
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v7:

- Extend svm_range_dma_map_dev to THP device page when check ownership of device pages for DMA mapping
- Rebase code on tip of amd-staging-drm-next branch

Xiaogang Chen (3):
  drm/amdkfd: Add awareness of THP of device and system RAM in kfd svm
    driver
  drm/amdkfd: Do not migrate partial THP memory at CPU/GPU page fault
    handler
  drm/amdkfd: Enable HMM device-private THP migration in wqKFD SVM
    driver

 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 627 ++++++++++++++++-------
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 129 ++++-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h     |  17 +
 3 files changed, 581 insertions(+), 192 deletions(-)

-- 
2.34.1

