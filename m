Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE60606A332
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VmFnEt9y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C147911396C;
	Fri, 18 Dec 2026 18:25:38 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011013.outbound.protection.outlook.com [52.101.62.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81584113965
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:25:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lVpQGzAny2GBeY9a7nE8YZGo3fgPEqh6C6QdqYi63UsRWNBPrfbjVYJa/334FnBx1gT4UIxL2sbrebBS2muNJ99o3ShII2xbOdP3Snn6STTpep3OYQBlhwPQSZ9NUCN36VRP4zfRYSShbqDLKpyvQde7P+3y/oXFIafueXvwWftBJ0pzqenQdvotHfMo0uwmroWImHZlAvNTk47g9rM1U5gVwKZDX2Zsa2n+dhIZbE/iWSH5/2/x0k/83E/GwOgY+mXGJ1Aek018czz5ebBjMTUlaW7LDbW6Ab/ZVfQU6FXriePJDIe4n6tMLsyCZV0fXSPgsYsg5wG/uaE6hQZpRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1QpkJ94JKYOdXPk+3NS2kb/vxIsjvfxEgoXVUltQzJI=;
 b=nLqWrMnX4Mv8dy6gakE/qVzQ7Ul8eaj7ovEpUpHo1pylDboCVadKHEi2pPMC8Jxt6L5p3dmx+Q3HpQJw88pv2Ll3f8/yIsXyotK/+zegRlaRmXz5yVGvdaGhhAslbIPg8INJ0fA+JDYVpVgAztnCkCYNXJtJ+1Di3+NqyjuvsYOgrR0CyIS4cAyMSLx/+kTRueGWoOoAGjEloai2CxqUyDI6tSGpgilWtItWRyIOMyzU1A5YrINjNuaOfAszfBvurR6w8LRpGr4X+In/L5UxXiDRGHExc9M8LhT+0lHu1lofeUV8CWNEKPQ+hGFsw/+DOgZdb37IpJv2EVo4s/KFJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1QpkJ94JKYOdXPk+3NS2kb/vxIsjvfxEgoXVUltQzJI=;
 b=VmFnEt9y+MamxcH2ih6yZ20VN4+BHitVjPX1zGzPNen2AH2HPcOczcmvzkzEfs01mMo6d8ULaIZeQcwEuZLsUAqH2obQgAxxY5ZwvBLK1QMV5b1uGa/FbjMml0MR6lFVoHNjlIgS2ygoml6rWlYJTqhrBz3Bxz/16bO6ocqpFHA=
Received: from DS1P220CA0015.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:44c::6) by
 DM6PR12MB4282.namprd12.prod.outlook.com (2603:10b6:5:223::10) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.11; Fri, 18 Dec 2026 18:25:27 +0000
Received: from DM3PEPF000265BB.namprd04.prod.outlook.com
 (2603:10b6:8:44c:cafe::54) by DS1P220CA0015.outlook.office365.com
 (2603:10b6:8:44c::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:25:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BB.mail.protection.outlook.com (10.167.23.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:25:27 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:25:26 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:25:26 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:25:25 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Tong Liu01 <Tong.Liu01@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 3/4] drm/amdgpu: skip IH RB1 client cfg write on VF for IH v8
Date: Fri, 18 Dec 2026 13:25:17 -0500
Message-ID: <20261218182518.1351640-3-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182518.1351640-1-alexander.deucher@amd.com>
References: <20261218182518.1351640-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BB:EE_|DM6PR12MB4282:EE_
X-MS-Office365-Filtering-Correlation-Id: 978c711e-0d12-4ce1-7802-08df5d344a1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ePb2eG9urBaS5BuawUBxyx6wOm/H1Cvc+eQ7FJsseQPXDZjfaOs61YoJPFEFH8mfUZSmmiyYM78QlkQGNJrxHfWUWOWBb3yM7wTxkeqW2YVOuUd31ezLbanbCNmC/wuWZbM166hUhepOA4FK+PpvKDd2rqTQs3/cBnB9SBIflqe/QmrLegYXDgqp2XDvDq54PJJHAmrvhW+4sYDHVUTc7uasLAZicurL6gvkd2XdLpLWZhwy8JxKc7Ec5RfoApt0fSHvcn40fvkY0t0plymtyS1PUzklpyyNaCdFj/JrIt6AXABtAaiwvoP8y3IJYq3R1U2oxxccp3lF+Z5EilHiZKQ5BD8fqq5S2OHyid9IByJUV2jmnLmj6+olbqr6XOykYm7xBhKZjqQOuQvUdWMK/nyhpWOuGm+lGSX40lK3AROddWkzdIEv07zLuzA6S+ITUqEk9p1AuaOpcJQabrnPSMUsAmV/2NowSOmzmJ8WSOLFtEpCeLM4oW+Yn/9a/Naa4mRpx2jHcqrYPuPSAyx8cs5qraCkOfAiEYMInBiCfAVJpyDDMfx8UpvUmcGeIcVI+PCa8+Bt8O3J1CXK293NDozxPM4efU9mvmNhsvNaS4WbWXbVkqcQrARG/LnSlhr1KJvy6LvAI6n/lfVYWYnFrN6smYR7M+nPx/Clrm9r3UbHHe/w+fHyb8vnI79HeO2mjnMMd0ogAGmbBisDqNIs+w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: T5A4ezRLhszNdN+i4lFh+9MCVG92plD1M4LmrprnaQd+XeykJD4DLL60c1oa9zNLWhdADw9F3HTswN/NxcdUMa5B6HhpzyiNMO63pVTKYP3E9XecDhv5K6Qzi1K2hJQ13uFBtN7Vtg6tYg56+gpEcQOYwAY5mEy84Mv0RpkN0qrKwhJDyr9B3pcj1s1Pbyg1AhNth9cgn8LP0mP/dvkkzoLtElMFx14iS5U2E42u6H27FMSRGzEnEalhdVnyzZvu9XmNLFtZHyR2shhcKU+j6qf6QdZ+jAYXCmgtJcULU2bTvOQkZLdWCTaUzLD8BOhmPqzEJiv+KVGJAfjEtDKjnr4k2wNjDxcd24mH7hReTjiMdu8EsVw5+oQVm7hYllmGPJJyNV0326M3y4V0IDpSQZmJ8DH9kJcjabVOqBzUmyhF/DIg+7UO7UehvIuKPjcS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:25:27.2262 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 978c711e-0d12-4ce1-7802-08df5d344a1d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4282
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

From: Tong Liu01 <Tong.Liu01@amd.com>

[why]
IH_RING1_CLIENT_CFG_INDEX and IH_RING1_CLIENT_CFG_DATA are PF only
registers, and the redirect they configure is global to the GPU rather
than per function. The VF write is rejected by the register access
policy and is logged as a security violation at guest driver load.

[how]
Gate the IH RB1 client cfg block on !amdgpu_sriov_vf(). Under SR-IOV the
PF programs the redirect instead. ih1 is still allocated and enabled on
the VF, so interrupts the PF redirects there are still handled.

Signed-off-by: Tong Liu01 <Tong.Liu01@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/ih_v8_0.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/ih_v8_0.c b/drivers/gpu/drm/amd/amdgpu/ih_v8_0.c
index 0540f33206639..8e1f117118dd2 100644
--- a/drivers/gpu/drm/amd/amdgpu/ih_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/ih_v8_0.c
@@ -346,8 +346,10 @@ static int ih_v8_0_irq_init(struct amdgpu_device *adev)
 			    DELAY, 3);
 	WREG32_SOC15(OSSSYS, 0, regIH_MSI_STORM_CTRL, tmp);
 
-	/* Redirect the interrupts to IH RB1 for dGPU */
-	if (adev->irq.ih1.ring_size) {
+	/* Redirect the interrupts to IH RB1 for dGPU.
+	 * Under SR-IOV the PF programs IH RB1 CFG.
+	 */
+	if (adev->irq.ih1.ring_size && !amdgpu_sriov_vf(adev)) {
 		tmp = RREG32_SOC15(OSSSYS, 0, regIH_RING1_CLIENT_CFG_INDEX);
 		tmp = REG_SET_FIELD(tmp, IH_RING1_CLIENT_CFG_INDEX, INDEX, 0);
 		WREG32_SOC15(OSSSYS, 0, regIH_RING1_CLIENT_CFG_INDEX, tmp);
-- 
2.56.1

