Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D85606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KoaiEQn3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E47FC10E29B;
	Mon, 30 Nov 2026 08:32:44 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011062.outbound.protection.outlook.com [52.101.62.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 010DF10E29B
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:32:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vhKvdWDdg3FSaNYWl//1bylm7O4YDqjF5uV8P/uPDQ/tXPweLbaQR3DveFUG0Tt9NyTcTL8qEMI30IwL9AJgyXH2jTpvtFrSYJpPP3ujqnBFDRTDNiz+ah68N1AeOPtoEZe3zcqx0fdhBpVhZ0mYPnKTCZxo4nJo71IhYTRA/V3BAuHMEFhuT5ibHJ/nhFfcR8OCtD7swssq+v3b44RBfm8Ys8fjLLoc+Hfwa9lyj2FXqaEXp1nMRkQX/Pxei+XL0k7XY+uXT8KxXe7ISAmvQRXk2R1TSJEvg33pCSbyZjQcW53J6PWUWkmu3FunKRPRmeqU7osmGFsm7QfF+A2zRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wgyagIiWLod0jD59uNRUJlRjVh8Be1KFeJfdyGOMhf4=;
 b=Dq/9p3A4UL+JUwovgaMmHFVGpHmWwCYhv7UqYtEkyhX7I4QGO2F+LikpQNlsH4RRw3F270sB/TvHeiB6w6Kw4evxM/SeJGII0gR3Po0TtwQxXBG60eOflBV6ekn+x+a7qvQZW9+Bp+E6bpdxYGsMcxQDdOVrmU4IdICUEsSqUwMXNUXiknSOtJVQTA0I2CX47F4LVowzUz4sNfAjZDM9LtHjsm35Z13gQf9lzqEQdv9kL5NmI6M6MFYblnHYj60oGAKEQKUSRUNfVDViOz1QrAw0hTyTpCClwHaVC30vgHMyywH+/PqxOrkkpz7OQiSAkhFUTjIYZsImDEqYt6Ykqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wgyagIiWLod0jD59uNRUJlRjVh8Be1KFeJfdyGOMhf4=;
 b=KoaiEQn3jYzh6SrnWMwi1haYKCTGhfYrAIkXtwYbe7TVLjCOiU37WsKJqk2R3rI9dNj4SvB1HieYVnMljOY5Yu6AI80HIkTr8u6bkxTfH8fnhomf+aVaXbppiyVrSo3alFTgfRU9pcpxeCn735p8X62+cROEEZ7dmXx3d1E+EBc=
Received: from BY3PR05CA0055.namprd05.prod.outlook.com (2603:10b6:a03:39b::30)
 by LV0PR12MB080570.namprd12.prod.outlook.com (2603:10b6:408:3fa::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:30:43 +0000
Received: from SJ1PEPF000037AD.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::95) by BY3PR05CA0055.outlook.office365.com
 (2603:10b6:a03:39b::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Mon, 30
 Nov 2026 08:30:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037AD.mail.protection.outlook.com (10.167.244.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:42 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:39 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 07/11] drm/amdgpu: Record MEMORY_EXCEPTION WAIT_EVENT
 notifications
Date: Mon, 30 Nov 2026 14:00:07 +0530
Message-ID: <20261130083011.1744608-8-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
References: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AD:EE_|LV0PR12MB080570:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eaaf85e-efa6-49f5-c13a-08df4ebc38e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: pQrcuPUf9Ru7WvzYAidLUlSXHdoY+50ksh0OpxE5ebKkgfl6WaGAhPyfqhh7LzdhsGuVnWWcDaBEk8PUl0Qlx/+0BT+kiQv+OQbmVshWIIAkemzgsHKlBVr07Bddi86Mwfvc25lLWFYJUisRa+ASr0NfHr3Fs1dRHh32q2qesMiDVNzwBkF2vi2gSgKw/D7u0L7NwEOj25ZdhYg8QAo03Ge08UaDepiLN4guYUyZVnLW7amybLs8Lvlgk1IwpAQ3ZkrKXUL4FqrU7QjGH8Un9Awigm4CcDn6ZqJH0v/3O4ykb2wrv4YnNvWTBYfHQkUGqVRB2frwyuy2VIo7MyPMb4Lipl5KbTYGQC7c0lojwCFr9M4eWoZZk5/NThA7Gq2VfdhJRvDEK8gNUtmH4G2CVoq9wiF1O/Hq6VGy5VCqaqG6MtjsLvGMG/2uj6gGijZJg/6l6GuEwre0VbxkcNxQVIgfBsbYNvu97IQi6Qp3/8oEmRqSIwtsko6amQZOr8clY63OL2I6LHFVrsabVcbDNrmWNE8BQK6xeMGcrHaVtt03uKvO1LnWnke0VS0KBkT89s0H5RlasFoL5P5+TGdpYlHaQ4NmFngIh4gb5VbzGdKQ8KqYXvt7qgTXtAT/eeCM/hCxNxUO3LRekluQjkb053byvb06T7pz5ZFhgponBE/jRe5MgZqYGqn/wDsOCRM9OzvMXZhLLYj5VjjV8EvNQw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Y5FvHCfi4Z1gc/TcAqpdGMMAqJ+XZlpGBHIgIaYavBZ3ZIgM6yxw1tJievrVKddQFDcHvibifkHtXnnJasV99yaP8Y2b1WgrAfr8wCHokS2i2OMm6nlFWy3U8+SNs/7dZQihOclGmCkWJtVG8na2Z2QIU7dqS2MPPsoNqwf3HT1XJLxvbDJKk5qD8g5GK+fiPprAgZR2aJoXLdZPMnPN5zalYlfpl1u77g9feHBiO1ELIdesA1L1eqSvvbxdGYfXPHhK2m62LJMQCnLdkEKNkOgmgavxD80BZBmmxNdBrq7y1ud1gW1N/SjGJB7FsYfTNrho3ZFBAfiycPLxD1n1Z7uy1/Z+C3l0XLDJmxJouHupv5a0oC4h8OIecGdCfmi5razF7SdUUS5qCW85+bBmqrzXDQWQnYvho1L5iJMv3Szscdij3ApGVjjzfs2M4V58
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:42.4299 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eaaf85e-efa6-49f5-c13a-08df4ebc38e9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037AD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB080570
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record a MEMORY_EXCEPTION WAIT_EVENT notification when a valid GPUVM
fault is cached for a DRM PASID.

The PASID ownership mapping resolves the amdgpu_fpriv associated with
the faulting address space. Use its per-file WAIT_EVENT manager so that
the notification is delivered only to the process which owns the
faulting PASID.

Keep the notification in amdgpu_vm_update_fault_cache(), alongside the
fault-cache update and MEMORY_EXCEPTION EVENTFD notification.

MEMORY_EXCEPTION is process-scoped, so no userspace queue is associated
with the record.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 27a6a2c3540f..567b24cfe235 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -40,6 +40,7 @@
 #include "amdgpu_vm.h"
 #include "amdgpu_vm_internal.h"
 #include "amdgpu_trace.h"
+#include "amdgpu_wait_event.h"
 #include "amdgpu_amdkfd.h"
 #include "amdgpu_gmc.h"
 #include "amdgpu_xgmi.h"
@@ -3421,6 +3422,9 @@ void amdgpu_vm_update_fault_cache(struct amdgpu_device *adev,
 			WARN_ONCE(1, "Invalid vmhub %u\n", vmhub);
 		}
 
+		amdgpu_wait_event_add(&fpriv->wait_event_mgr,
+				      DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION,
+				      NULL);
 		amdgpu_eventfd_signal(&fpriv->eventfd_mgr,
 				      DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION, NULL);
 	}
-- 
2.34.1

