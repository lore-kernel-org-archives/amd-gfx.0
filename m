Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D74606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WQMWNRdT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D34BF10EFE1;
	Mon,  7 Dec 2026 10:16:08 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010057.outbound.protection.outlook.com
 [40.93.198.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15A5610EFE1
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:16:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KZvTqWm4y5v92CMueHoGk4di7RQr0UuMpIG7Q2AoAqBm2syqJ1Ab4wKJXkr4ZnEJotakIvVapUvz+aimHFuV634ZC9mFeAoeEIRk6EcvYdo6VP5Kk/c7s1IP+MOjaToCRxVZm1rcw2dG3wHdacEAcR7hvJpyBwjfdZNrbRKjRmBcngVDY2ksT9rMOTpKm5rnPBfAYfDq3fYYL8C/ZUugYsbizU5Y25iDn4gjDJxLuQhfRv5gbsOmS4XScV41ffexjNfv5b7qHRbMqCtJDmvfFc7b5+9lmxQyE3H00gDkA0F+EnD/O65TSc3WtAwXJ0mKaV7k785wKgijAu6CjUtoFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ay3bkdUf4dx9A+9726HAZPgTww3igftpooxrW6MSbDQ=;
 b=BCxmNqykFd3hf9M+GVO4oybA2p1uBO41MlBc1P+y0ODRjMNEu9Pg7DSYZRnwmqULjvyBkMOV9miPZNhfUuQBTGprb8GvYprjI8lNlNbN/vixm2Wih5aEgXz6weBK+PvHwamoxiI1k/boU3smFwLa8jDkFGHYNnn4MrMcYOqYYSPNLLRkDZlWgONaPhuXsxlTaAEuNB9BDRuDcDiT8RL9E4jRWS2AhCfmW99dsXNwnB09pLHH8bwQYcYky3ugsscTlcdY1H/R+fFiaAr49MlqsSDrGq0oxG5QO7y4+0W96LuYZ6HJd8SNKI+0efGSQMLLZI4b8CKXK6/F8+nw9WUHbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ay3bkdUf4dx9A+9726HAZPgTww3igftpooxrW6MSbDQ=;
 b=WQMWNRdTlwl72ptz2YcqXYm5xxsVXHpLa4ADyuD6SMKi7YOsRhHLOKsKwPVqscbAJMhXoL0nRFQXCDItd5O+MkGqTJwCS5aYO9wX6IQ61rWK/0eBXylxSQHsyR/tF4E3EudC4dJs9eAGToWStTiyVtxHAtxnJyCqTthwI7yvDN8=
Received: from MN2PR18CA0001.namprd18.prod.outlook.com (2603:10b6:208:23c::6)
 by DS6PR12MB039703.namprd12.prod.outlook.com (2603:10b6:8:4f6::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:16:00 +0000
Received: from MN1PEPF000793FC.namprd05.prod.outlook.com
 (2603:10b6:208:23c:cafe::4c) by MN2PR18CA0001.outlook.office365.com
 (2603:10b6:208:23c::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:16:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FC.mail.protection.outlook.com (10.167.249.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:15:59 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:15:59 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:15:59 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:15:58 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 02/69] drm/amd/sriov: free adev->sriov via
 early_fini on failed init
Date: Mon, 7 Dec 2026 18:15:57 +0800
Message-ID: <f8c9ed0fb4b59c5ce2303bfd7ca86d352e2b21e9.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FC:EE_|DS6PR12MB039703:EE_
X-MS-Office365-Filtering-Correlation-Id: 50c736d4-a6bb-4a9b-d7d4-08df544b174f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: VdqG8L7eaB164a0NPbRCUIJg1Mw7nMf6hGNifxYv3Z/mIOcfq71XOQgDmZWmnvXh2uaLg9bTzDWVYvgCIk51fk4E31DIBvq4JxQIlWo/w/hRMsT13VeyBdysiRQYoIBrvsWM7SqLvavRYSwh8VlgtrpWmwLzOq7WsNEvHldlO+GWMkN8BzBrjQk8JQik8thOQ2T3C05VtsJ3dfnuV1gZmVhnuQrDSk8C5SRRUuH2aNTkdKaIkhkUbVrjX0vANcH8GdaOkL5K9ZQoytrf+FIHJ/bwccj05rU4rLKEiZ8TjBo8+f+SdZilwmiSdJUb5l16j57/7rXhB+5hD58iipBc8U6BKGIhHWkkQCQYUg0nIvaM/ilRCi99AvXWbOcJ2DS8yK8UMryghv/oIwgCJXKFKcQbMB5xFvb3D1jtVMEPyIhrOW39ymmoml8I7jHHoMLR4OPTKv6RCcGbW7ybCK+9VGLCayF3r8obXpq94bh+QINBMW3Xv80fCqNmqB4H2zgx7uoD7gCHPTXuga2jmMpPZ0F7X1TdBncQvJSVUNkD+/AYv1tHU06Tb9niAMZdzn4rSp3hYgsA7up5DyeX3Q0kY494PaYSKbsnBbzvleDCSEY8U/PDBXmariOXU0nxWcusauHaXAc1nJmYokoAv1XPhtnewzvufE4wgIL0jOqviL3VbrsDVFIC/Bdljz/FHovhTUSYpz82YmOdFvjJidezng==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0O9wTCowjOiSb2aO6bZNIEd6X9km+yucxSB6KU98Ns7i1OSlrxWloYdeRLx2TjA/ed/aZsT/AEGZaUgo9PsNKvnaVkYLPJm3YSeG0VKezAiYhzJ5Dz4nIZ+qs+tNwd9PGFxqEn07FfABOTGtFYDSpn2CcXIiuT+NcTeyhdDRGrbeP+EEt0GdagbzR0mmdjXSF5KBfFghqLcjKuKEB8mCZgee9HUnYxPfbpjNi0nmn9d56Dum9Ogd/aVB/hIw3Y0DTquqLszT0UknGh+7GX91uA1kGW1pMSnvDUwv+YyA6vo0KN0hotHTKxp/mnSa68FF34vY0g0A5tJ1fGDAoCpIHZUSGPjIwgcMcD9Ey/u6FLMK0AgU6LrRwXxg1UPrmcaIJoonACuVPj7bylOrU1IEHbfpw7daTyMZvKhBi4w5WIBQOqq9T9L4bFHO7RL7/iRe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:15:59.9821 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 50c736d4-a6bb-4a9b-d7d4-08df544b174f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB039703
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

Register sriov_early_fini so a failed early_init path frees adev->sriov
before the IP block is torn down.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index d8000cc35c5e..5a5ce85e5e9f 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -184,6 +184,17 @@ static int sriov_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int sriov_early_fini(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (!sriov || sriov->sw_init)
+		return 0;
+
+	return sriov_fini(adev);
+}
+
 static int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev)
 {
 	u32 cap;
@@ -571,6 +582,7 @@ static void sriov_late_fini(struct amdgpu_ip_block *ip_block)
 static const struct amd_ip_funcs sriov_host_v1_0_ip_funcs = {
 	.name = "sriov_host_v1_0",
 	.early_init = sriov_early_init,
+	.early_fini = sriov_early_fini,
 	.sw_init = sriov_sw_init,
 	.sw_fini = sriov_sw_fini,
 	.hw_init = sriov_hw_init,
-- 
2.34.1

