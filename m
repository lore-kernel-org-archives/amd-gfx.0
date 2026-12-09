Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9EB606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0y2oSgub
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8B8C112148;
	Wed,  9 Dec 2026 22:39:01 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010045.outbound.protection.outlook.com [52.101.201.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF09A112170
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:38:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OtdD3Dmk63W4HLfggVr3F1SCuxN+bBOmPmPeYKQEVmZgBiCtCUeok87sV8D0/k6YBTPwN288Kxg/GiP6FGStQv5JbFRQe0O5XN+ebVB1Y0ceHipypOT7LAPNNtjR7eScG3GM6sVEMxRkWKjGJVrL1BzPltvOAzHHyT+mdVbEWCx3h1wB71cWzWyPsJEtyJiRdNuAJCVaCkV6Q7jsLVNfzj76gW2l5j4s/GZYDJbg/DpAxNo1Fi13c62MYcXO1JVQ/Kuq9MyxwYpKIYmuKvFJiL3ptQL0IGjLgAoc0VA/wmtCtsiz3KN2KV+X9ISdyFqP5LOwiUktcMMlVN5vCb77tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rcXqoYsIx4YkIvc9BrqfDeUzgsDGnB4zsjB411PgmIc=;
 b=mgou7JkNg2uDYB+V26eKG0iVRgX85HS6CPsxEED5R242C6gd+pOKljds+iwqyaPL0FHRG2Ip6t/fZbxVYh0NP3LxB0PU05+YBC7+EvrZBjYuWLN6nKHzXHSorkUsqUXJiJiZjICSc3JtViTUXk9R0mskM53oPfAv+34vYHw0BGw0O2hx4/RdVBKtFHNwilk2p0oKdUfQ8BGXas+OQMBYJIDPAB5v9m4zEoijufUnw+Egc0rscqBrO3cYWiYMEum5rwjG/pU45e0XmA4qJwMvBecnKUqIhwoayybcIQ5F1vFvUVcfo7wvbRVkJ20TxItiFmAQQrys/Zqr8P8MmmLUwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rcXqoYsIx4YkIvc9BrqfDeUzgsDGnB4zsjB411PgmIc=;
 b=0y2oSgubiXHsBlmuKSxeluJmZ77DdnWV/Q6OE/jGUbva02R/X8UZcfJEUjjy3/WK0ftUHQ59jTFIqqcssmuWyz8XZNmbng9fPR2WSSPPv2Z0AIwbV0hG0N/ydTgCi4nlJ6hJDLJvuZRI3CWelW186pa1VcxCHjlxj4qWyVlw3Q8=
Received: from CH8P221CA0021.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::36)
 by SJ2PR12MB8848.namprd12.prod.outlook.com (2603:10b6:a03:537::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 9 Dec
 2026 22:38:48 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:25c:cafe::1d) by CH8P221CA0021.outlook.office365.com
 (2603:10b6:610:25c::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 22:38:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 9 Dec 2026 22:38:48 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 16:38:39 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v5 1/4] drm/amdgpu: fix amdgpu_ioctls_skip_resume list's
 comment accuracy
Date: Wed, 9 Dec 2026 17:38:23 -0500
Message-ID: <20261209223826.279139-2-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209223826.279139-1-shahyan.soltani@amd.com>
References: <20261209223826.279139-1-shahyan.soltani@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|SJ2PR12MB8848:EE_
X-MS-Office365-Filtering-Correlation-Id: 236d0e23-fa28-4224-9611-08df564530d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|36860700016|82310400026|1800799024|261028144727099003|261102123227099003|261026140227099003|56012099006|261009223027099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|10067099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: 3seYc9Nl0w3i1JhTxBSwD0s1uGUYSaeX8l9tlKF47hhNuIBWIXmTJw9++u8qAovj2kxSE0pM1bQcpVQVYgE+jU2eAsHLnzdAdV7HFcSxaAixx0bWo9QXK3jrwT2HQ9QDZGO7c4TYTFj8S45m6fhLqOn+JDi1IyNrdGBGLKqozXfzpSUJ9UYJmgdSXX/IJW013VqZ6RL87hyDXHm1zkNqekCNpPf/zagWkmwgQqsKeMLTRB6zX11GFg5fZKUrB6iwIaxCTzlxPq75tZbmKdKMAPmeERDT6AGuSr1gMRRBvJnLPpIEOa7+tT9VLx/ckLzYIWrIck2YKzK1jREDwHnF+U4+tHVSIWmoUUHOAIGLZ7YmDSL6UVLZxU53EhUgngDtbDOipLnbei84ll3dOHH5giDtNx6xDapFeYnHGH53C5OBkTeB0iOYqBFn4Eln9x6tDbu/iCEgM84aHjAi+3EjWl/8ASCXlxv+EdE6XbiYGuSr+koVVMiC+gPvSz2AEC8OkOda4QX1ouEfYAM26jgPu6APr0/EY3FWld44sh+WdKngJgaCCXKr9wqv8i3AfeZX/CeBP7ApKwO/Ju1Pb5vI8IGVeVK4QTEQZqK8A0/MJM2mzymSeH6iEscQqpVAAKIgkKQDdzDZmtDlpzbpPjJSWSueRf3edZSw9MMOTgADPbN9kKo+uROXqUtS1nhgQ6py2+VEFImVw0oO1ZlMb8hPzw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(36860700016)(82310400026)(1800799024)(261028144727099003)(261102123227099003)(261026140227099003)(56012099006)(261009223027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(10067099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ohWjmDid/HPMZNxtKdXiROnwKQBXulP8i+ncnhyIc2naNWRPPiejnuXRE7xKGx7iSc3Qffl3QU+UGU4/9EOBWNM/+xQ0QBq3nfn4hPv1/cvaHon+T9hxe/rSIeOR4RQF9Skwaxuh9Oq/uoycE/HDBCzV3ZzlYXheVEZirD3YC1TOIFavUlZcFmOOfeHhi1D2l9VdXbN8vfduq6kyrDSQqVMoAH9rVKwKZfqFCzY6jYsNR9vypfYTN2N7xZNaMxm7yNA2rLXaR0+LpNGNem8wwRFSoFMBSzLNIwWd627+2oUUPk7OnhFyiEViF+JdBeQ9Ok8QOSjNN/DdfOjYWjoGbJ8xFsD5Toq4vPrQZIHLzRu0CiikfacnnSEDIf6qyNZfzDobMj3QtdcYeP5dnHTGSEYCKZyyQMx4ojCPVu+dxvN64HZzSyfcE7SiCUG90Oau
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:38:48.0668 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 236d0e23-fa28-4224-9611-08df564530d3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8848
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

The current comment description isn't accurate. Some IOCTLs such as the
AMDGPU IOCTLs do require hardware access but don't need a runtime
reference to be held, as they resume and hold their own references as
required.

Change the comment description from "does not require hardware access"
to "does not require a runtime reference to be held".

Fixes: f90562014109 ("drm/amdgpu: implement IOCTL specific skip resume list")
Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 60d1c194d8cf..fa5f82f4c1c1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3026,7 +3026,8 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
 }
 
 /*
- * amdgpu_ioctls_skip_resume[] - List of IOCTLs that do not require hardware access.
+ * amdgpu_ioctls_skip_resume[] - List of IOCTLs that do not require a runtime
+ * reference to be held.
  *
  * This list needs to be maintained against the most recent DRM IOCTLs.
  *
-- 
2.56.0

