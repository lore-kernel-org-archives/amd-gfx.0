Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA70606A333
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LFU2U0FT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F96710E153;
	Fri, 18 Dec 2026 18:28:24 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013021.outbound.protection.outlook.com
 [40.93.201.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B2A910E153
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:28:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x2IM93eHj9sJJjNnLrECIrQLGa+8VWoldol+dfsuQAwTo/zaPTdLG1FfGGoszozESKXbCoIo2dVl/HzTyHGckYXBD7JrbEydYBPM1pbXxsPNh/mEm92oXRiQIFZAqH9glsv/I8nsLFJ7UX0tQVvm4KodiC+Q1cvj3PUKsGM6rNhdmZ94sXLVd9HuLpymKrchl/0goVIHpZBAjw7NqWOgDL53sL0IRx0zyDSNeO0tUMJtZwisBru+oLlTuKFT7UpndWI9Eep7bacTZBE3NYcO837dyRxSe6zcNBYirfy3fqCLwirLipp3vZ8LnPj0Hrv9T7h0bg3fxBXdbu3F9UXwbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BHlZRVxvRWLr1BjJszlMQ8/x+FgX0lJX5t4nWu40XFY=;
 b=OXEGhwUpmMrA9T37X/9K7WHc9w6NDGnGUlwSxH5h4UCDevMyIsD/WEREA84JOxS+sQetSvKSL4fkgJDerdCFRnqM7myKK1Sdg7NoRP+qYNREo3zt7ewyF6gsj6+cleQSmdDjbVzltCdpiB6i7LUNzydLzbNDJ7LP1aYkKkxmJ5h1NjwLWRdLAyZKz+CIkwQa3Ah2lcELpiYsnrfqCcr58DakqUI6uoZfAvgPsDcLG9zMKb0U4A4lkkCBQZBdwt1zTnJ5V/H9JocHoofFVhjrkD24cFo63npTIvjcXGfWxuB70KdTen8JGOmR0vH13lLbOBFHulc/mb7DyBP0YDbUeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BHlZRVxvRWLr1BjJszlMQ8/x+FgX0lJX5t4nWu40XFY=;
 b=LFU2U0FT0AShLBVWWtRMJphy5BHQy2l0pKllN+IbDnGXpgeg87yd3vXbgOsdVqwC6EB5VGg2+Vx1t5qx1rQNyOB2f5FLcdABd4R2e/kOFhjtdfDBvydIlBkddvgKy/WUg076NN5q/ibmdlaM8t9Te3ouK5huMTCsGJNaop8v2D0=
Received: from MW4PR04CA0109.namprd04.prod.outlook.com (2603:10b6:303:83::24)
 by DS7PR12MB9526.namprd12.prod.outlook.com (2603:10b6:8:251::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 18:28:14 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:303:83:cafe::36) by MW4PR04CA0109.outlook.office365.com
 (2603:10b6:303:83::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:28:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:28:13 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:28:12 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:28:12 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 1/3] drm/amdgpu: enlarge sdma v8 watchdog command timeout count
Date: Fri, 18 Dec 2026 13:28:03 -0500
Message-ID: <20261218182805.1352177-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|DS7PR12MB9526:EE_
X-MS-Office365-Filtering-Correlation-Id: fd312732-d1d6-424b-c457-08df5d34ad32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261009223027099003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: kGjDhfNvWRAwQMKc7HCTX3ucvus24nmmaUMNbXYEI5OFeP/YUsaFDbnxkgPw8yhZ3QkElpUnz875EcszXCaePL/iwAf913Fb6T81J0IcbO+MljXR6pzbXHpQRsPoFVo4JzytDXBrWcptwgIGgx5PzrbCwBDIAxIBtl60pzvLARw/TW7qE3cDo/vyXlzJmuczFFrvcG1btXAf4CI1+epmibtfu83223V9HAUYocFmrOOlXRkctavalygn27eCPUEylfjGKM1Wb9n+rU6shjNqdUtHMQRyv1PzNlAxhuWdPShTiX3wxDU3wEJg+xO4m1PvDYx+EdlpOqzF34U8G+WSkkjlVabc89pg0YcLaVbeP6+TauH0s2uWoh2r9eFrcnseX+PRBSVsG8Ac6psAX5rDF1UD6amD8rjdCOVH559nLK5m8RfIcuhygLsrIALNLtSKuHEISmKZ0M9bC06WYGi6oWB8KKHhODjUrnPhoxjkwK4wz5J3klzdqA/o6RPiQs1JJe00+bWLKmDYTQCRmnD4FMqsGhm735ulctzMRmtVHrXpT6Psa4N4pS5ZTWfTIwEe+KEwzMcYDqREVwGC6J5UstRH68hv3MKd2zfYhxuiJKo7Tc9P3pzN7EEE6mJfZE69+GAxVJp6JZ1yAWVcP+eFSjE/LV0DTvrneGHKFnVmTc8hKJ0wL8V3ULbYC2KVLh7cpqy7J3risqBvorovgrpJYA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261009223027099003)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xs8f0YcBO7biFrL5ElqrclLZeWpmusk1VOWnOEbiIwxuhrUnV6PKL9SrybRbWAF2NTOqqODdstXcum49xh4xsy8aUs5aSogCPUN6SrIEO4PXBxkmJzhJUGgNsVL17XruPiiVBaQ3X/su0c/Ih91z8eUfXBYKfx5g7ljAWprOSA2IuuKhqTK+2f/p4wEp/7F3ZnCEZSeQxlZHvnfFhflS0sDXWVVZ2KaPaSGPcsE4yQNjDdQuOfQiRqKeS/8islilr6hPwlK2E9wplaOuehPUewENqsmKsTaDny484fSHJqi6cLh2WySwVYgNXBioEWSP69/wXjoMneWxCeAhB7HkO9xGhioeW3IicHSh3dfafDHu8c6HkRrFCzUGxXw8+w++ZbOGlVio+r9AHVJEKdM6guO/83YFxTz4wzLS+XnnBNmpa5IDHL95tZCdZ2uOXwst
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:28:13.3512 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fd312732-d1d6-424b-c457-08df5d34ad32
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9526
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Min <Frank.Min@amd.com>

Enlarge sdma v8 watch dog command timeout count to adapt long run
compute workload requirement.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
index 36aa3d7db49f6..f58f018836093 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
@@ -583,6 +583,8 @@ static int sdma_v8_0_gfx_resume_instance(struct amdgpu_device *adev, int i, bool
 	/* 100ms per unit */
 	temp = REG_SET_FIELD(temp, SDMA0_SDMA_WATCHDOG_CNTL, QUEUE_HANG_COUNT,
 			     max(adev->usec_timeout/100000, 1));
+	temp = REG_SET_FIELD(temp, SDMA0_SDMA_WATCHDOG_CNTL, CMD_TIMEOUT_COUNT,
+			     max(adev->usec_timeout/100000, 30));
 	WREG32_SOC15_IP(GC, sdma_v8_0_get_reg_offset(adev, i, regSDMA0_SDMA_WATCHDOG_CNTL), temp);
 
 	/* Set up RESP_MODE to non-copy addresses */
-- 
2.56.1

