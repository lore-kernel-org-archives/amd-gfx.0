Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DD3606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 22:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=k7tMUjQ2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B07710E187;
	Thu, 10 Dec 2026 22:05:37 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011023.outbound.protection.outlook.com [52.101.57.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAE8C10E187
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 22:05:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zc3s/nVbrwqowYNTx7xhMgvidxHbUd0TU/n+YGYno89NkD+w6qSP49/3yfoVxhsdIyQr7bENRKYBMt1/Jnsl44zwyDLRdfiA+PDOzQudRDTEzNHkg9DT8/9iCoOmw77AkQB1/tKSvGChRfAEuFR3bsRLrPzwtLYSpn4S33H1LXZGYRok/uYoH/0sCwGwMwdbJC+kdNd/pW2KPJC4rwpo7j1fHpK7zkyfJl3fnmlJj3oSPtWuqNsZMXBLefMOCaJjHMDlIakOvEpX0hUNe4PlQOQAhIgHLHfdrekZhz1h/VqaDJIjiu6ec3yUupf6DFeeNAvyKuIAYOM6Q6+aEmoPjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O/e6aJ/NT0oSWjue3rS0DXR+4VTDe4z8tWqVoJIRbp4=;
 b=XR98YAkCtc+zmwEIj1cUDLp6d687bzMUV1IhADsI46+sPx5FKIH/8R88JBMAGUQ357XtDRP/8wscA5JOmFOVm3sDGrh1o+nr/AeonmeI2XSjXDnuxK/FWEUrwqsG2BvACPHgl4em3Bj6serroglrMkTGFEFgQATKtpAOLPzm5AFTgSSIYfA1EW1ESl1XX9NIhHpAqyJZfE1jIgmnf4W3C9P6tQYRLdQAUQSnaypJP+thjy2nxbwpPdzZ5yXtOgOySa7FC/u8BNiOomP3j6ZW1114l2y7sVJeJP0Z725sLhVdkryydJThVD3I0NVd2IP6lEO0goweb7Vw7gVhBLhXrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O/e6aJ/NT0oSWjue3rS0DXR+4VTDe4z8tWqVoJIRbp4=;
 b=k7tMUjQ24cwQjTjBYGvUOW0ZI6jB6M8PgivZlj8CKoY8UjamJVJjWppPxAHNl5Tx6Pe+W0afG8NFGRSDJl7NorL9m53d6MH2+nY3Zgzpx2Vypg6J48OlEnYQhLcsXNvT67Iblg2HzO9IoIxoSg9vly1tKBphUZJMdFj5asqaC/o=
Received: from CH0PR04CA0003.namprd04.prod.outlook.com (2603:10b6:610:76::8)
 by DS6PR12MB303132.namprd12.prod.outlook.com (2603:10b6:8:49b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 22:05:27 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::13) by CH0PR04CA0003.outlook.office365.com
 (2603:10b6:610:76::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 22:05:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 22:05:27 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 16:05:26 -0600
Received: from work-495456.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 16:05:26 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.kuehling@amd.com>,
 <christian.koenig@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <jamesz@amd.com>
Subject: [PATCH 2/2] drm/amdkfd: don't create a secondary process from a stale
 primary one
Date: Thu, 10 Dec 2026 17:05:25 -0500
Message-ID: <20261210220525.2799542-2-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210220525.2799542-1-James.Zhu@amd.com>
References: <20261210220525.2799542-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|DS6PR12MB303132:EE_
X-MS-Office365-Filtering-Correlation-Id: 28a09258-9fd2-4222-ee36-08df5709b294
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|56012099006|11063799006|18002099003|22082099003|261022105027099003|261028144727099003|261026121527099003|261022075727099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: fFRjrUAov9hrJITkHc5FtO9+FKQ+A9hCZQfcmsh2dGjknDv1McyUKV9ZW9ZFOIzYPRTNzaI4juUjHZGRpkSXK7TzsiTnLlPZMgC8LD6XgL3YnjxZr2n3uWR6L3ODlSbVX4I1HG7uN8jLgSoDcKCJJDjfP6csnpou9vSs5ZbVv87kkqqfUzSLHU8q6d9ZJNvvCe1LBWc3H2MaXnAR75SiK1iRGFRLE0+ZMwGcZsaPERJjaaGB/BnbVINjJuaPG3/h9qSoLAhw545EgRlwXXEegFJvIQUTGzp95kETJNDE3GjRtuTLVuItHBoFW5ceIyLW3kdaKoFFbUvuJ1NzoANUoyNIjcvFKx23aLXLzZLFBYMjXds0yUGCzWtbAnW93lqFbWRHKwtS1iJc93oGBDbk/bbG0ZjY7C+LA97QqYGAoWitnrUZ5Pjns/8NYQl9KIJMl44AYUZ38qdN/Q5jm6YGRFogoK0rsX3gIHBufOON5Oc0leFLLKC4g02rqT+1hB1dU95Kp0tKD7dYwGE4ZU2xWet5bFyVh0fjdw2I7fhGTEh4d2aivxAHmL6GQffazfVwR5oiM5FiyEawEUHKu/f6g23AsoBVkmdHaKZeRAd+/0tX7sqiNR1cAcyDI0bacoJMGIcnpqjjkdW8BYBJxe8isqSt8zKOzFJB4yfnUuRmJRGSCOSZNTvbBjJICT9FZNCv/UygienRkW049WOqm6w2yg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vgrSWNoDLwI+0Ob8BK3fc6POlARa5k5CfDqYMwN61DoawYr89B1+nSdEF8nvdUxhhnw9mumc5UOHZKVBLdQTemD6x0Aaaxoguvn14fSS8bDuJiIoLt/B4h49ZFsiQZncnuQ2JjwFeMmgp+l0HcFH2dJpXKKkSbTeh1OrMHmhwaxysktmB+PxPdfjIj+KSOYPjHMX+aNsZ5HCLsm9tesPGPv8wbwI1md2idu95P1MkMEVOx1ZMofzCTxXIwg/07z6TTEaMkw27RK6Ya7O1mfIpGRUE+IgCY/Ew9DiDXi9x2VuoJ4k78OUHxSlYMv9dLe3LUmBGclZFIlA9d3zGMf8n+9PGG9G74ltFbnWZ3tQrmvg+opthugtLuRNH0wuFGQIljX8k4u9byQyKHGpV+KOgLknJeqc8ol7f5cgwFx9Joa1qqMjhx5P6fYsFqFXLyYa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:05:27.1879 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 28a09258-9fd2-4222-ee36-08df5709b294
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB303132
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A file descriptor of /dev/kfd that is not closed on exec survives an
execve(). The primary kfd_process it points to belongs to the old
address space: when that address space is released, the kfd_process is
removed from the process table, its queues are destroyed and p->mm is
set to NULL. kfd_ioctl() still lets the ioctls of the file through when
it was the thread group leader that called execve(), because it
compares the lead thread of the kfd_process with the group leader of
the caller, and those are still the same task.

AMDKFD_IOC_CREATE_PROCESS on such a file creates a secondary
kfd_process in the current address space to replace a primary
kfd_process that belongs to another one. It is also the only way for
user space to drop the last reference on a kfd_process while its file
is still open.

Fail the ioctl with -EBADF, as kfd_ioctl() does for a file used in the
wrong process, when the primary kfd_process of the file is not the one
of the current address space. A process has to open /dev/kfd again
after an execve() to get a usable context.

Fixes: cc6b66d661fd ("amdkfd: introduce new ioctl AMDKFD_IOC_CREATE_PROCESS")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 9ae6ff23b88b..eea682819b57 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3392,6 +3392,17 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
 		return -EINVAL;
 	}
 
+	/*
+	 * The file outlived the address space it was opened in, for example
+	 * over an execve(): p->mm is NULL or another mm then. The secondary
+	 * kfd_process would belong to the current address space, not to the
+	 * one of the primary kfd_process it replaces.
+	 */
+	if (READ_ONCE(p->mm) != current->mm) {
+		mutex_unlock(&kfd_processes_mutex);
+		return -EBADF;
+	}
+
 	process = create_process(current, false);
 	if (IS_ERR(process)) {
 		mutex_unlock(&kfd_processes_mutex);
-- 
2.56.1

