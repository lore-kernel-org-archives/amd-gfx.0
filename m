Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711B7606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ppAceK+7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0242311216B;
	Wed,  9 Dec 2026 22:39:04 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012012.outbound.protection.outlook.com [52.101.53.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 798961125F7
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:38:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oEVRxE+1MHYzxVoWGj5ldOlcFSD8+KNtFl4KiI/FQXLZcOM+5df899q8KdJlXPObw+hKV3gQDq9lB6790DgA2hEX2dH0Z/4qThU1Vs158G3raYvxCarUXHendFJNjhZ6uOu3uzuU/SOuJ2K7p4C7KIeTMd3I+y5lOHbnnzptbyAkaRqJqgeKuVDJCeTL1cnacRxI0St9QEvqFdbkhQNfey99CfW9yVaiNjXLcLK9ZEsRY9cUDcW02cDJ5kjYoG6UyPRWaZf7wqm9EqpT1EupyeRj0bfQDQTkHkUIMsrBREFEca5k5SJKmi0DYtx9jLiJEOIDpOGYh2OaRq+7SKZD9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZMbNoiSp7zL48GCfvZfP7qURql3/bIxH6xXz2f5LBOM=;
 b=d/+2TvKvG2qmNK5vbYWUQ5U6i1iDvmbBqvCJUFTHgTvLoPtSkwyCEFfmSFEjLQkh17y78+npaLdYMkBvrlZBLAJp4+G7u9OcWdHatM5ldljqrWoJn4e9D8BRwebB+xghWM2TOzdzgEozWjx9oaSfKVPP7lsJe5nOfRVr0VwS4L7v4tiwV+fjC1h7ZmW2AaS3MGYnrioQ5euKzhZ2ytclgjPLy+ULazXgWKxe3WuEozpnDTDXq0MrFWEjyQ9cgqhJi1CW10bt+l2gAO3NvQ8g4+e8ymKbpo/zrEkREZI/LtgGTSiLnnTpX8DXuu04hxx/Vd/tPNDmJNC3+/xNAKaGFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZMbNoiSp7zL48GCfvZfP7qURql3/bIxH6xXz2f5LBOM=;
 b=ppAceK+7M658/DSQnZzDMvuHRC2XaO5etMkP9G751LbwcrSR7SxppzvXR0jEnY54M1/ru8UsVeUkQWPqAT1w67WXHPCi/sBProec96lBLfTPQmdANENa6X/sqlGaXuT9Ul7gxdw0ZpRDAezENQtS8o6UDhsmvePN8NRgciPOEr4=
Received: from DM6PR02CA0239.namprd02.prod.outlook.com (2603:10b6:5:1f4::41)
 by BN7PPF0D2C72F0D.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6c6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 22:38:47 +0000
Received: from CH7PEPF00000019.namprd21.prod.outlook.com
 (2603:10b6:5:1f4:cafe::2a) by DM6PR02CA0239.outlook.office365.com
 (2603:10b6:5:1f4::41) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 22:38:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000019.mail.protection.outlook.com (10.167.244.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Wed, 9 Dec 2026 22:38:47 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 16:38:39 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v5 0/4] drm/amdgpu: rework amdgpu open() path to function in
 sleep state
Date: Wed, 9 Dec 2026 17:38:22 -0500
Message-ID: <20261209223826.279139-1-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000019:EE_|BN7PPF0D2C72F0D:EE_
X-MS-Office365-Filtering-Correlation-Id: b057d57d-2ab2-4698-8956-08df56453070
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|6133799003|18002099003|261026121527099003|56012099006|261021121427099003|261022105027099003|261021123027099003|10067099003|261102123227099003|261028144727099003|261009221227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: y664eV7Anb1zpWCXwSxWqwhsL9tytrTpCIl2p2Qlu190jNXsNwHkPkVjT3Jnz7KVvutOptVIY4pX2LURS4Qhv6f5YQe8Z07XqeHct5FnNGpUf6QjRVTmseZY6ZnLsaW/VLhS7uCU5FFPqMlOpyiY0U3UQWl1PiKVhhZv5mTTTS0UswJpAD24G9+QfWczIzFgVV8cqTvM0jk9U/S949wR82iNI8KrVas2UVHtEJTRsjM7tCOhh/Mpf7EUjwlqVIB9BHT7UrANy4rdIE0ud2fqnqS4d23dPLlou+w2Yfb8NsfB8u3C2WEpWZGQV1AElRSd9yp2Mbx+emZ4IoW7Eg2DlBrxZbwYb0SFlgoMa2dTquKH19QtXqunHssmVn83WkXGmH5FFEXvnpIXCGznZvRKZkcPnqtqz1E4wO+RMV7yUhcoucmQ6mxzM6z5Dz70m70FID/pT2m9Ccf11tC1VcsFuWxbPjbTXNnS7bAjeMps3SgNJgGggYOvep7D57xPYazamFdG8Qzx2MkNRO40J22Ey551iOeZDdIxuAYw7OFgC7RHY4xSspJieds5gk55qdM0W5IvvfE9wGbD2hj9pU6epJDGY4an1+cMxuRxnM8swLxC4Td16b7o5McagOKmKMe3SRWCiJ9JovaA0015opXOkDg2XMDX2BvAh65Hshyf+LL2M80K5Wtfx195a2dORsJVUmg8aNdXVIOe4wCrDiyEhA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(6133799003)(18002099003)(261026121527099003)(56012099006)(261021121427099003)(261022105027099003)(261021123027099003)(10067099003)(261102123227099003)(261028144727099003)(261009221227099003)(261009223027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6qdbeP4/gfTyXVZ8nFNMG/E/yArIXAoBnC8EWRyiqLm/XJlpX0GLBqIRe/z4viqcfQgM0fNBQWEkFxoL+6L9GiwhPXSARWDvHq3MTEeCPRdqjJaScDKZajPr8Xz7u9RbqwxSpQrwlROqK3ywNm/f1b10e4Ke2SJaCekfq+mHZFMv81kbNW/+DKyjDUJ+rcigscnlISXFu3HCUvuVsbiiZYX6GSvHPh9QHLAR9DcilPIyGsI9SLj10phCd+v5GEJib1ZVe3OnavSekqP82Etv7fN53+bi+6HXTOfUTmvi8xJuf5VrNwTpyPERnbcsjKEugwv8nxPgktDmBD36gpcGSKA5Y+mDD5BAZBu5EO0D6qcn5FlQ0TLb8cTCItwq2vz/N0bZ4RQ9MAdFoMSgfBEd2adCn4Dly7EKa3cTUrNcxqDLpcMsOWaDMH5XvfGZMXAX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:38:47.4776 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b057d57d-2ab2-4698-8956-08df56453070
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000019.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF0D2C72F0D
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series reworks the amdgpu open/close, vm, cs, and validation
functionality to allow for access of the GPU's CPU sided bookkeeping
data without waking up the GPU from idle.

The overhaul will allow a few tools to function without waking up the
GPU, which can improve power efficiency within relevant domains, and can
hopefully be expanded on later to adapt for useful utilities.

v2:

- Force a vm->generation mismatch by adding 1 to the result of
amdgpu_vm_generation.

- Separate validation logic from patch "drm/amdgpu: defer GPU resume from
open/close to first use" into a new patch.

- Change validation logic to not depend on flags to operate. Instead
relying on a vm->generation mismatch.

- Clear vm pts in the kernel.evicted loop instead.

- Remove the root_cleared flag.

- Let the vm domain be initialized to VRAM in amdgpu_vm_pt_create if the
vm->root.bo is not null.

- Clear the root page table on vm_init if pm_ref was true.

v3:

- Merged: commit fbbcdad4c7c8 ("drm/amdgpu: clear vm pts upon a
  vm->generation mismatch")

- Remove pm_runtime_get_sync() and pm_runtime_put_autosuspend() from
  open/postclose kms.

- Remove the powered_init flag and parameter to vm_init.

- Remove amdgpu_vm_generation() result + 1 patch to instead depend on
  setting vm->generation to ~0ULL to force the mismatch.

- Initialize the root PD's domain to 0 (system memory) instead of GTT.

- Add validation handling in accordance with amdgpu_ualink.c vm
  initialization.

v4:

- Add patch "drm/amdgpu: implement IOCTL specific skip resume list" to
  allow DRM IOCTL's to resume the GPU from a suspended state.

- Add pm_runtime_get_if_active() within the UVD and VCN path of a
  amdgpu_driver_postclose_kms call. 

- Drop ualink validation logic from this patch series (merged separately).

v5:

- Add patch "drm/amdgpu: move and restructure trap handler VM PT
  updates" which moves trap VM PT updates to amdgpu_cs_vm_handling().

- Add patch "drm/amdgpu: fix amdgpu_ioctls_skip_resume list's comment accuracy"
  as simple comment accuracy change for amdgpu_ioctls_skip_resume[].

- Merged: commit f90562014109 ("drm/amdgpu: implement IOCTL specific skip
  resume list").

- Change allowed_domains of bo to VRAM (set_domain) instead of GTT and VRAM. (Christian)

- Fix commit description for patch "drm/amdgpu: defer amdgpu_vm_pt_clear() to
  validation" to include the changes to UVD/VCE.

- Add comments to !vm->root.bo assignment to improve clarity.

- Minor style changes for UVD/VCE handling within amdgpu post close

Shahyan Soltani (4):
  drm/amdgpu: fix amdgpu_ioctls_skip_resume list's comment accuracy
  drm/amdgpu: move and restructure trap handler VM PT updates
  drm/amdgpu: defer amdgpu_vm_pt_clear() to validation
  drm/amdgpu: remove pm_runtime from open/close kms paths

 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c    | 54 ++++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   |  3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c   | 34 +++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c  | 10 -----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c    |  5 +--
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c | 18 +++++++-
 6 files changed, 69 insertions(+), 55 deletions(-)

-- 
2.56.0

