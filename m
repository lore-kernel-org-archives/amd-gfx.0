Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD66606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MUCg9mzs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40C1211397E;
	Fri, 18 Dec 2026 18:26:42 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010008.outbound.protection.outlook.com [52.101.201.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0402F11397E
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:26:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ubdt55060KkRx0C7IZXokyOPXdbWOVeULdiWp6iJRasGNMn+h70ML4PZo2hOSax5t+w3fnevyuLNHZiagJAA0xAKhqCYYLlONyUmm6c4ISot9+cV4bRBoe9Mo2RqalIk4t0ZbFsFg0uwNsl8iKV8h1YRvUwA3cCJPwm23Dhfl+NXPlrln+Z0OoP7FluuMQIN74mDOP6W9NPRClu5EaisqzZrSMIelIR/IcGeuP7Z+SwiYmS2pTb6hupNvmCa8yo+XG0VsCx5njsaxuKUfIX23NLmzcRdEXoXCjJzQRzX7ozvjk383EHRSIVkoWiZDLkFDNPn82++ouC5p30okP3RhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u/2D6BhbWeRExaTuL8mEANKvvHMasdjd/lZAfxi9XVg=;
 b=skLfr2+JTmFRuS9DFkKUJv1eWvQU5+yGhokbXQTjqdhTE/gMyBqKd+KGnxdJ08a3XXxJ+Q9zPhyDB1dAWYzT85JJ3vjl2oNmGi1MQS1PEarRHDcFUdggOF2f9npN5CQpGyEpPe6cYb85k/HRw8i8ic5296ja8EkwNF8FinSlJx9yiqSStz4qRbJ5ud9R6QP38HYjUKTul8Na86aQ1eqhjc5F/dRTG+ybkqg4chk69eWeAmt9r0hsxaYJ+ok54SmGoouqjFVpWTf5tZijxjiF+cqClQsSyO7FIOK57qmTif4kzt3btir+gW+pgocaw5PYFnhtKBh/pdfDidMEFIUGdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u/2D6BhbWeRExaTuL8mEANKvvHMasdjd/lZAfxi9XVg=;
 b=MUCg9mzs2aEa4qocSpZcOAFjI2MTrq4F58gRHMIQkWWdmlCnDGi0C3RNaY67T15Rn9eiAS8LfAgpRUPUZpet05PLdefUqu3iD0u5v0NR/pSGdNxuwcODzosi3Df95gWN2pLt8LX3KMjaF1SRVES9mhQepellZfgIJqYSenXHrTI=
Received: from PH7P220CA0150.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::13)
 by PH7PR12MB7793.namprd12.prod.outlook.com (2603:10b6:510:270::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 18:26:27 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:510:327:cafe::8f) by PH7P220CA0150.outlook.office365.com
 (2603:10b6:510:327::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:26:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037B4.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:26:27 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:26:24 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:26:24 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Candice Li <candice.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 4/4] drm/amdgpu: use UniRAS handler for gmc v13_0 UMC ECC IRQ
Date: Fri, 18 Dec 2026 13:26:15 -0500
Message-ID: <20261218182615.1351840-4-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182615.1351840-1-alexander.deucher@amd.com>
References: <20261218182615.1351840-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|PH7PR12MB7793:EE_
X-MS-Office365-Filtering-Correlation-Id: 66291bb8-0bc8-45f6-23c2-08df5d346ddd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|56012099006|11063799006|261009223027099003|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: TUz8kxb/ghSzETQD6M4POvDcSrdisXchaUN0KwBLFRCB346PfLpyE/nKz+SbtrXFWEEsfuSIzNRJQOnjSqWWmrx4ZFWHqt+qd949xTZXRwaIYDYnPq4VHfeXYJ2Vjc+3PC/L7johN6YFXGQ03F7PC4IIIaclGh7eSTSVwg+0cWZI94vJeTr9/lFCnTia/jmS5sY5RnwBS5CC8WARLF4v8i5HHSD3QIeAbIco5e4kpWcM95nmWDefgcotkmstlSyUCIOPvAb/XbK1kTlgabLlID7uyWhs/HMj7WIUg1X6pGyTKJPH9lAWfM7xmAIkfFtJZTYimgLEfeEWsz3iQOfAuzC85McJ9T+JJFvHY19xWRX/N6mDNu7PJHE03eAgCHPcAqjGYwXXnFXoBFEraLJkH4Bl9f4s1U5WfmqXsvO5r4Wi5vM7z6aFhV7kcc+cIvqVGXpJbOWEig5KltqIupaUwN1FpnyiDZNG5gNW1bNsa9rwzFA8ScGHxDO6EMW968icB6l+6U3LUWyazvCsp9yz/B8PyIauU4FR3gX2ZDC72gYJvUgnwJbF2EuMDc4lNYvcwUo+532er0vkKPJlG3jRWf1+elCtn/upKw+ykhoFTey/mP8C0aYJGCk04LhYuNaTJGGtYxlKI4Ivu/1HySbFVcjn7Ev3M1j+IArcC72NG/Ndsc7qXgAaeju+EKeghppeoDtC2Kd9WSOfDObt+Tw8aA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BVf0Yk+l92bgk591p9awHnQYegu1b3hsjoC9Q6KZIL3eknuTiBW9hbZvXDhs7AqWPyhxbjIkOhrvTuxsh1fRG17s2jfuX+mRgQ2n0l5KjAGrQZA9VoY8iNFUYrbdFg4PjqFjKNEiQyx2tye6QT7x9xlhxnFPqWMbVhWHUMIbKi9qJZLuDM/wA2/Fg0Qd/oA+MwXcrJCpVDKNTOIZ+y+qaKxV63OG9mbMgK6wTcAaHCD3wEGvH+nrRzTAio4/gJ3NzN6H47ZCzOXPZANNU+T6K7bvimo1xF2PQfCLrx5AVfGhHQ10DGQQ8dmGPTG6l/EDv6W5YBR3OzHR15KjBK4vbBjwFaWJb9lb/GhZW5qtDz6n1b9R+tF9yDSSSJFGQlHK49NB5Xoe568Y3Vrhhb+VbzaSzgxn0wr8HfFXQ2GgbYN3pdNKg3lxS2lOyWX6E4o7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:26:27.1498 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 66291bb8-0bc8-45f6-23c2-08df5d346ddd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7793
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

From: Candice Li <candice.li@amd.com>

Handle DF UMC ECC interrupts with amdgpu_umc_uniras_process_ecc_irq so
UniRAS can process memory RAS without legacy umc.ras. Drop the no-op
ECC .set callback to fix amdgpu_irq_put warnings on unload when UMC is
enabled in ras_enabled.

Signed-off-by: Candice Li <candice.li@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
index aa94221d9d7cf..0d1a4da514caa 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
@@ -35,14 +35,6 @@
 #include "gfxhub_v13_0.h"
 #include "mmhub_v5_0.h"
 
-static int gmc_v13_0_ecc_interrupt_state(struct amdgpu_device *adev,
-					 struct amdgpu_irq_src *src,
-					 unsigned type,
-					 enum amdgpu_interrupt_state state)
-{
-	return 0;
-}
-
 static int gmc_v13_0_vm_fault_interrupt_state(struct amdgpu_device *adev,
 					      struct amdgpu_irq_src *src, unsigned type,
 					      enum amdgpu_interrupt_state state)
@@ -143,8 +135,7 @@ static const struct amdgpu_irq_src_funcs gmc_v13_0_irq_funcs = {
 };
 
 static const struct amdgpu_irq_src_funcs gmc_v13_0_ecc_funcs = {
-	.set = gmc_v13_0_ecc_interrupt_state,
-	.process = amdgpu_umc_process_ecc_irq,
+	.process = amdgpu_umc_uniras_process_ecc_irq,
 };
 
 static void gmc_v13_0_set_irq_funcs(struct amdgpu_device *adev)
-- 
2.56.1

