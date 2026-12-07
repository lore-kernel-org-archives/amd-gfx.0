Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C5D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B9JNiGim
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 346AD10F13C;
	Mon,  7 Dec 2026 10:17:55 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010008.outbound.protection.outlook.com
 [52.101.193.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95B9B10F13C
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:17:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qzu+14nUTKjneLsbLL9Aw0Bw8cmKXdVKBKkHF1WkEXcw2AjFcinEkyQzJiNxLweHRmybH+PZl2iNRZd//Hwryvd+drhtFKdPNgU28ntWKVZdpPFSQ5/VXp3ofqow3ClaQPkWlP2ekpx/7MrCXmmqT9aP6UoBKUCc8eU4sZdxoZQhAVs0gfw3QKBCw4BUlmERN6DJKcINMkeRx3dyoradstsNYF+I+xo/j0yniw9ylGjDon4c3UxU7haQPsBCefYiOAq8RDZpcxSse+jC5w+GgGdtkw6ITwbI54eKTmz+zCemvOexhR4uDEl/1R02rFeaQIR+kYXm3qhviCbfoDTTWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hNAerYjAsrRniJevSMeP3+JTvSzTkv6MP7JhDiE7aNY=;
 b=t4ltqi9v4XfzTTHWOoqltNfjqncB/NniX6u7zEeTADfBUElMgjLGif292LSLqEbIE7YiBi0sdU85rKnRC7u/jgvw4tHNlth8EiJZ654n9rLvw0hRZmMS5+NXOl/2z6WXw9HoJPj7is7hVeDhChqvCj1ESQVCAgQ9I74g82r7fiNMn+2PKBYGAYq4iIQjcj2F5ChqGRawSvK1vHgrwElrYDjwIcedHobATY9N1/1u9IHNy9Opiq1moOo8phdPD4imFa8lVaBEAKzUKBQoCClGfGOYPhgDJhADaoUhEc33gSLdxr4ATE96SsN80sFA8C9zk+1xclJJfEZhx0N9csOCqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hNAerYjAsrRniJevSMeP3+JTvSzTkv6MP7JhDiE7aNY=;
 b=B9JNiGim3zyXHCmKCSkx+vJDh6Zf7rNeLqiAh8xdb6eM3DUv5vWFl6t2d0SZ2MbaLk1sEVOaA8wWNUWoHAA/4pBf4gvaNqZJ4XJwYAyUk9jKhMzKBxCWVgcwunu8avCXDIZDixjcSr7Yp+07Tq+aVo5VV98JMTynTRC59+vFc/8=
Received: from PH8P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::14)
 by IA0PR12MB8303.namprd12.prod.outlook.com (2603:10b6:208:3de::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:17:43 +0000
Received: from PH5PEPF0000002C.namprd04.prod.outlook.com
 (2603:10b6:510:345:cafe::d) by PH8P220CA0008.outlook.office365.com
 (2603:10b6:510:345::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:17:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002C.mail.protection.outlook.com (10.167.243.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:17:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:17:41 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:17:41 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:17:40 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 11/69] drm/amd/sriov: ignore clear_vf_fw error
Date: Mon, 7 Dec 2026 18:17:34 +0800
Message-ID: <15ba7a633cd1c608d9e13620fbcfe5810b0b0d9c.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002C:EE_|IA0PR12MB8303:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b4a4e54-01bd-4033-d84c-08df544b5443
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: aliqwwU6iZKlv8wwUwg88qTWlfeIJe7mIehppfbqyQKWEJyvpw3k6WQZ21fL6wF7zPeKNitSDsXU+TjNzhdpRGG1EewtRMXVFBeO60Sjxs7uQw4xL1/JsXo0HbeE+qfTs5ydlzPHfJ+1PN89LF949ShzYJ1NZ+MViUMT7Tti7RDy2A64MjyacKT6xPogmu0ZcVaC8uVMqJhKRmqjVd05h7ZML4heZ/1GgRt4ywqENXMBLbr6fMEZ/Y8uVQGHhC4dcX1Bqw4a9dMK4cUFEJk/0a1s04vcBwSXEjwdfR7IibTSJr7tS/7sJlvUbj+lH9l2T624mHqERiRxj/FOyfjd2Xv1b4xnGoJPpCcZSLaz5t3G2sZQrgBXWAr7w2Agxr07MRnUFvsXLkI1g8OIyI4WPjHAaqM6ufmgHfpFeZj9DG9wFSu1/qbEMQK4G8ZAY+6AG7F2uQye22zRopLD2enaJGpw52HcHhbu1voyEgJC5qv9nCTbd2/QT9FUKIs58fhVu1ajO3k0aYloQ2hOw3IzWyxAVPwcnD7pFQ0tAimAq/yOcKy4obYjtf04kAXu4ZzuEEjMiF/6w8o5P5vdV1pl+2kzlcbspoNfuMewKsUaFO8a+5VTI/O07fCdpISopyoO0x+Q9SSfIwY9fKHNw1cBx5E28UNdbQxZF63dJhNCPpOGwyz6Zj//JwT1JqemmtqySMeflHoXksvcX3fTqOMqHQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1xC2Y6S/53Yb6BrKte1bnm9fjJrORt0yNW0MVgNUvdZ8xrZOoRGc1L322kzKUZnDCRW6W9pyH/Ar44ERw9oEJv9t/cLzaULIMRUQE7X81TxrEmhQMZi5x44f7wmTBbsVElzh4k9nhmAqXfuXph8CYgGSAoSpG4kTHgG74pWOPLcYSODkCnAsqBLiTOIOdHhMmoGHw8l1eW/DdrhrKfwoxsrCJ1WYzf99RTDSmkE/8AqTTnGHZ2G06iDdWPT7gM/vcFYMHO570PtrY1NTU1T78laUvQdhtMfTWAzSrXxy0SbQRTSchBmyiMfGzE5hTPpPTkZyrJwhvUAz1RrcvQ9bNWr9GGaqxz2aOM7UnBEfjY2/gbkU8GinCcGQftG1blBTT95IeA5a6Me5FCe+xlJumekQyKxyv+/P3Kx0COmk604jrTcdNRgMzKrEnajzELzj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:17:42.1690 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b4a4e54-01bd-4033-d84c-08df544b5443
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8303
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

PSP returns a status for CLEAR_VF_FW, and the submit path turns that
into an error. Warn and continue when a status is present so guest
fini does not fail. A submit failure with no status is still returned.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
index 71aa464b9548..d828812c9600 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
@@ -281,10 +281,17 @@ static int sriov_psp_15_0_3_clear_vf_fw(struct amdgpu_device *adev,
 	cmd->cmd.cmd_clear_vf_fw.target_vf = vf_idx;
 
 	ret = sriov_psp_15_0_3_submit_cmd(adev, cmd);
-	if (ret)
+	/*
+	 * PSP returns a status when CLEAR_VF_FW finishes. The submit path
+	 * turns that status into an error, which fails guest fini. Warn and
+	 * continue. A submit failure with no status is still returned.
+	 */
+	if (ret && cmd->resp.status) {
 		dev_warn(adev->dev,
-			 "SR-IOV PSP: VF%u clear VF FW failed r=%d status=0x%x\n",
-			 vf_idx, ret, cmd->resp.status);
+			 "SR-IOV PSP: VF%u clear VF FW status=0x%x\n",
+			 vf_idx, cmd->resp.status);
+		ret = 0;
+	}
 
 	kfree(cmd);
 	return ret;
-- 
2.34.1

