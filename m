Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2A4606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iAaOdsYI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEF6B10F170;
	Mon,  7 Dec 2026 10:20:26 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011046.outbound.protection.outlook.com [52.101.57.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D16F810F170
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:20:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F1MoQ1xKpq5Zs+nq2lQZyr9e1KRjQo5749SrOQLAbHGP5ulcX4d07FMjqzVcX6t6BFiim7SKrhJr6aXtFVk31Tpo5G+m8OWyD/bjzFVsR2UPfUJwNmJaA33Izb5wxZSxNS36N5hRVyTNpnlcgws8Gi0ItYoSfZv91ZbKttaHFzyi7U40cwSTiFqr5bpgjmUBb3r+Bxf+WWv4uQIkbwVAfBJsXYIzjoOzhb6pAc1156/42XqL+qd2ksusxRlOdTQn7MYxqIznM+i3lSdUgiBv7QWDTLhwMUVK+333HG+YXcucAmxb5AvCkwt5jcBo/ubOVa6O+tXteTDEwvI3UJojtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yhpn4xuYUDiCHd9Xv7XGIV4+vkZuGdEBYvw+PTbDp8c=;
 b=J5F3b7N224CGgfqsc3mAQBNeiWia9XGeV54TFVAW0/8vU05gLaYlPwjAk9pqr3cGqrSh8MZt1hv75NgToL+l07DObZ/dA2ydKKS7H3BDODF4tRAy/80sUpZtftLiNYAbVEYTK/SCw7I3aFKLW5kOT7joQWpnLpHIfvF1PmUgu8nguQxIptoOgbRKyMl2R7CpOFRrS3Gpamv1eEoTgEQ7843fg48yDlDP0NqBc+/FawZLdv1aGtzkSptotIzr0aJJMGQgN65TAWnoukKuMoBKnweVVRdn0LRVMGE7iYSQFlvoRV9Ai067GBkPIm64EuBApTraDz0JH+eFx22hrjOzqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yhpn4xuYUDiCHd9Xv7XGIV4+vkZuGdEBYvw+PTbDp8c=;
 b=iAaOdsYImu9RiBo0kh3sCaQam0br6Ifqj28utZYwiXH+HCslKTMw7HDsNw9IdN0IlJzOFlkEjYYs0tJiSwo6h+i98bbYScv4IAP7APUErdSv6B7jEBIgyeaRhHAzyEHNZu6yiHQT2WdPlQJQCL7owYm1pkwNpzYvhpwP5uRhqGs=
Received: from CH0PR04CA0032.namprd04.prod.outlook.com (2603:10b6:610:77::7)
 by DS0PR12MB7606.namprd12.prod.outlook.com (2603:10b6:8:13c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:20:15 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:610:77:cafe::89) by CH0PR04CA0032.outlook.office365.com
 (2603:10b6:610:77::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:20:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:20:14 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:13 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:12 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:20:11 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 26/69] drm/amd/sriov: skip KIQ TLB flush on the
 SR-IOV PF
Date: Mon, 7 Dec 2026 18:20:11 +0800
Message-ID: <f4333cd2ca7be5bbae6a1365097dafff09e28e4f.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|DS0PR12MB7606:EE_
X-MS-Office365-Filtering-Correlation-Id: e979f36a-a707-4b79-6533-08df544baf49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: birS6iS30XuZBjN9Y4x6bEosIZOpz7y61lCUSFufp4S2uUb8BdB7zQwIykaBTJZ+rGP9oBwlgFRYbZfgBhr81oWP/+OwOP9OULEWCttY4HG91jfztmw43lg12pnOJRZZ+Er+Ql4RSHHDEbGB8putvta7/BWydoMvR408r97NdHeZibtzdP6skT23Lx9Hxe8KEmuYocgANHsAtPt2jrz8k7iyUaOUJNXPPDFWffzDtspny5R0Rht+a5YwyRr8bCRGaP/9AXFIaLTOsSm0uW1w44vq27CafRpqWIK5QlHB1jpZjF0oDDiAGgFacnC+syQnr+0Q+iLGjYEJOzXwHlN4x5sDNWA1GddYJuntNpBSoDX1mvYninFOMuEQSz+0m5s1AWAQ9MNrIWDS98278Mh0ROJ8dd7qQQrSqwvPwmdAP0YC/ne0SUdreJw9oUdFvBY4TZs2dCYWT/no2hPdv1Kq9CIdmKPsvlkXly22eiCaF/cTqAmUHjjIeI1Cu58bWdzbODKnhI3Yo22dw3cNW07CwhUfserNyJWMFx+TxD4+YiJIQIvmkutcJSdQSm0SKTF2IkTGD3ZvimLpW17z31EzjmEQAC7TZMzUFVkXe51TMpEdQ5fTs7phx2QfgVyJpdkCA9T/UK/Ez+QkHbxfhI9DGD2k7O0NCkHHNoa62dUx9X5EK8zfwcGwQ3UOmmANfdjnx9ZaPi2rcU77cks3Ry6wDw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6QXDpN3S3GCl/fH5P/cVUMd3apU1XS4Myn+7TePb0XLqZWUuP6tV4DMwVMBQigUh6dzuNpxMPjPog57UbPWZokHMLkVlULjE4kLqh7KOy3eTkgu38GGCPMZINaNsS+wKpfG3tmKz+gkBGKRIoS6U/6siWZQp0TiPw358p1j0Rr6IPQZ2V9M9JxSnOVN66YWqMt0sR+mTYZjsn4mkHkiQTAFkhXEfrBA++hzvm3TwlwQIOT1ccDPmzk4TScne2CAwrYEC/cO52qO5P7H+MihSxIFiSG2g19JEA/H0Hnaa/ziYazm1TxOpLyrSTPhuiT23Hr/3bHf5OB2vUk2d2nFXqiJ0NPVApl6B5sLIXDlSA7+WqoiCoczdEM57++5v2p2wIDM/WxuBPHLAKDZ5vnfP3oDavZ+v30KOjsZe/sa6gK+apZXE14AaJNjht39Uz4sh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:20:14.9542 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e979f36a-a707-4b79-6533-08df544baf49
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7606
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

The PF keeps GFXOFF disabled, so VM invalidate registers are reachable
by MMIO. Skip the KIQ/MES path and use the existing MMIO flush.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
index 49fee18eb525..de7fd3e8d06f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
@@ -288,10 +288,13 @@ static void gmc_v13_0_flush_gpu_tlb(struct amdgpu_device *adev, uint32_t vmid,
 	/* flush hdp cache */
 	amdgpu_device_flush_hdp(adev, NULL);
 
-	/* This is necessary for SRIOV as well as for GFXOFF to function
-	 * properly under bare metal
+	/*
+	 * The PF leaves GFXOFF disabled, so the VM invalidate registers are
+	 * reachable by MMIO. Skip KIQ/MES there and use the MMIO flush below.
+	 * Other cases still need KIQ for GFXOFF and for a VF at runtime.
 	 */
-	if ((adev->gfx.kiq[0].ring.sched.ready || adev->mes.ring[0].sched.ready) &&
+	if (!amdgpu_sriov_pf(adev) &&
+	    (adev->gfx.kiq[0].ring.sched.ready || adev->mes.ring[0].sched.ready) &&
 	    (amdgpu_sriov_runtime(adev) || !amdgpu_sriov_vf(adev))) {
 		struct amdgpu_vmhub *hub = &adev->vmhub[vmhub];
 		const unsigned eng = 17;
-- 
2.34.1

