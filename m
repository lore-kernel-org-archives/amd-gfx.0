Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22252606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 22:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wM0d3IQD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B744310F088;
	Tue, 22 Dec 2026 22:07:55 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013057.outbound.protection.outlook.com
 [40.107.201.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED5D010F088
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 22:07:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rpG33VsLtYqHSAJfoe6u0UIOPSd0HUSiN/GwmZfkWrGWHKcUpLB3whJqGDUg2dafB5Z9crQngMR1vwlptgCFm53C1kBDjD/vmf+nAXNk8FS/NJcldig75P5uJ51SLJ6es2HfyoPpXXf7DEgDxvpUPYrIIoICz1KWKbScPxoVtHuYupiB52IdmQmXnXuMPC+kXUELrQjLLV5V6pGBUPw5fC2RPgVZbqkAmnVD1MNLDpKVP8naZWEbPYIEquB2dlL/eEdJq7W3Ay0Pm1SJrVOPnL98mLauIjDUzRkb0g2vJrBHnu0fdgwWq76hyxFok6oqCCht2TyVCfAu/HN992tlCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cr9wujbLvTmjmN7JQRR6jfqWgbJ5QwuThkfNHr33xjQ=;
 b=G1PQ81PcijXD3koHf1/TxEop6pm/8iPw2FZl1+6HzqnHo9BwLsAerdKgoNfmuiTee7VB6LRZkBNWmVx7vLTxkazV+ChCu7y30EBQV+4bvEunf0iOiulQ1UGcmY8/03Q1cDABALAl2rsCox7OzaxLWRTeLXe8pV+GdmBE3xUmOqKIX9fddiMqyYtJ3D8VMeCmvsrWyo5+ODRMzZrH1pEjU0vrby8qUCAptnM6YxL00CKT9zDYhhV2t2WQP7RXujQ5JnUBLeRo60dPgm3rLOwATUXZIwu3v7I+tIY1E593qwTX3VLR6cPO40iw1EsHVcudyRSTKMEhmzofn2fohusRhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cr9wujbLvTmjmN7JQRR6jfqWgbJ5QwuThkfNHr33xjQ=;
 b=wM0d3IQD+A3IoZEtCup/llLYfrS1hyg3F4v42IEUKr1VTkgOPWqISZnkDFUjThVOENY2V4AiLGQ3dG8/suc61BbeyHeICHEbNgZOSFOdlFyxlQzQvaCMYp0P960FGnZaiP/ueilNFbUHhPdh8U7ybiLE9vPqZGR4RvKv/r7ErB0=
Received: from DS1PR06CA0028.namprd06.prod.outlook.com (2603:10b6:8:23e::8) by
 CH8PR12MB9791.namprd12.prod.outlook.com (2603:10b6:610:254::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 22:07:44 +0000
Received: from DS4PEPF000001BE.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::8b) by DS1PR06CA0028.outlook.office365.com
 (2603:10b6:8:23e::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 22:07:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS4PEPF000001BE.mail.protection.outlook.com (10.167.23.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 22:07:43 +0000
Received: from siweihe2-Desktop.taildc40a4.ts.net (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 22 Dec 2026 16:07:43 -0600
From: Siwei He <siwei.he@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <siwei.he@amd.com>, <harish.kasiviswanathan@amd.com>,
 <Mukul.Joshi@amd.com>, Siwei He <siweihe2@amd.com>
Subject: [PATCH] drm/amdgpu: fix undefined shift on out-of-range partition mode
Date: Tue, 22 Dec 2026 17:07:11 -0500
Message-ID: <20261222220711.3718479-1-siwei.he@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BE:EE_|CH8PR12MB9791:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ffdaea8-8ccf-4c84-2e2d-08df607800fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|18002099003|10067099003|261022075727099003|261026140227099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003|261021121427099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: UmfFVexd/NsKp92I04r1m1noFeOM3OgTn368o+Z/kPvbZIG0+/cBsMY7cCQS0npKmC4gP4CxCqRETugVrckRA4+ct0ktvM61Ivv5WiLoCwgm+d+Nl6zWNoTFHisUnEtYyLE0xZQnYHXDSNB9PjFdoPZMk+sxJy0/ZfeSjpDD1NnWf/jQfEwcRR1/BbMBa5e9OjWMbnX5to7PWuLNfSfm35xWLbTArqrVlgpYvTaxIUXMQuxOG0+PuCHLGddS7GBJ6HAQraxZ2s45ZDiex8PbfAaxCcOS+Mg7FluX0c6jv8FHUchQIvlPd4wpcdEFTXbIMYEHSZ+nhY5mJMWaI6ZVUMi2ncejUsyLPfGDtZKS4HIrnGOPnUPDD0+6enmg2yfbmSP6K4gxekkvBIuZ4h8FA7pJM/NYgGmDID16C9N+zkuUNBg5HQ7fyQ88T0whaMHZnfY+dnxt2P/5Gu1/+J7uLti3zZIVM8HnyCTMNBIxXFfNzlB1rCWuyTkHRH3CiS8zME3rwsLp1Etkhir9zPxexTOqwRLREDrJTspC2/QXcmWPMkKEc3zL2T7wXcprs4fUKa73BHnS+JnZl2OIfoa1MGsG4Zv34+YURtdFAYvAYMHUtsOLdAXcIghf4ccv9EtmZVdNybYYcSnnzqirOyIwa+RM4WqOz1lA7DwFvpbCZgiSyikWPysUgOAHBKaeyRxhwxjZsCNEaVURTsDHhl540g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(18002099003)(10067099003)(261022075727099003)(261026140227099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QdD78/DEiTVFOjCMAWkJzpSjRG63+1FAV9M4wdBafLqTV9ODy9bXo1BHQRJS7mS5x0f+PVLhTaX1tpZgGXjUlcTcysp+upcZeIsqoSUayi/ZccBNQI2rEAOxKwb9xy0u650+rLPVjMSFEnU7tLEPX6q07fmt4ma4RT3zlrF4NmzBOncfR2t2Qb2U/m9n9s08o7HlQbY45/cjYzj9DjT1RQTb5gSUJkRv6Qptu1VDCERJz4NewMycdseVu1IwVpDyPZGAjM0ra9QP9aq6C1HxfTW3IhMU1QsHVfYyt4zR2dBYiY3vvECRMmfsif9ZK0kYD+hkybUEsx8jfv1s2dZfmWwVSalnY97SxZ1R4PF1DphlOC/rT7UECz+kWwYPke2YQqs8WWI7wLFpA6OAfuwvW8g1TMJFHhUsi4JlXbJiK2fZKEPafLaTPd/X/VGX8HHh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:07:43.7615 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ffdaea8-8ccf-4c84-2e2d-08df607800fa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001BE.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9791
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Siwei He <siweihe2@amd.com>

Bound the mode against the partition mode enum before using it as a
shift count.

Signed-off-by: Siwei He <siwei.he@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
index ec8b0c8f5e6d..3da90d87d1a9 100644
--- a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
+++ b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
@@ -208,7 +208,18 @@ static int __aqua_vanjaram_get_px_mode_info(struct amdgpu_xcp_mgr *xcp_mgr,
 	struct amdgpu_device *adev = xcp_mgr->adev;
 	uint32_t gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
 
-	if (!num_xcp || !nps_modes || !(xcp_mgr->supp_xcp_modes & BIT(px_mode)))
+	if (!num_xcp || !nps_modes)
+		return -EINVAL;
+
+	/* Bound the mode before using it as a shift count. px_mode may come
+	 * straight from the user_partt_mode module parameter, so an
+	 * out-of-range value would otherwise be undefined behaviour.
+	 */
+	if (px_mode < AMDGPU_SPX_PARTITION_MODE ||
+	    px_mode > AMDGPU_CPX_PARTITION_MODE)
+		return -EINVAL;
+
+	if (!(xcp_mgr->supp_xcp_modes & BIT(px_mode)))
 		return -EINVAL;
 
 	switch (px_mode) {
-- 
2.43.0

