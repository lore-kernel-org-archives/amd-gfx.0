Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D507606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yCY18ZcW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB0781125BD;
	Wed,  9 Dec 2026 19:10:39 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012059.outbound.protection.outlook.com
 [40.93.195.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3D1A1125BC
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DJM18oItnJoG9oOKPnlihIGhxyMa0KHvcUjORNKchiBFiSD7ELjsa71w9pbN2JAQ6N/oTjxhDO8pKlXsFrkBIBhTMnVlXBJ/dtGyeWBGC7+uVs5sXxxufZ8wXPdPLCTSy3P+m84RHcaTlYWUgTbrAiQa1IK2scBIl0ypuGDaIh8bATrJn/qzmndeVnEhi4CJylGuJrUJHUcHx6EqZ5IXnIcIUEPOcxHd9aMpgxtxQ8HbGOBizWVHLZNxCU8TCarPeJ/mkRlSY5+2WtYn/o4DjyG6uAgkCkzzyLR7rlXOM6eqw1UzkuluskkkNAd1ZfgK6Pf6On6WG4T4xggvJKAzbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5DpEJMGV6thB946W4gUpAmwjSetF+SqvcgWfQkEA0wo=;
 b=dd40HLbAexo1MjQfg8jd7y9RRcDoJTMa0DTqKTyUO32X5+wazDC4Z7MfSBZDWE6KcyM5naoY0D/Zv9NbsVNkrMbLNOc8TsY5Fvk03Vavb95WPRVBNMo5GgGr8shkDvGxAPi2+Clzwpr4BftJS1vSyoOCkSswUcrILmH98/SjOS66e3RA2sBTSgmmRME4l/eqMEu+IAP5mwSEwoRyjTZ8NDcEDYil1YFrQh8aU6igeeTM2YauDSv3+KtkGBZC3t2iYLq+aFfdpYOYL3MQRrpLGRa9LV5aSNrF9Z96LZAWMCxl8RnnGShn66LPsh83239/Ve6nZGXp0QqVLQLQQ8fBGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5DpEJMGV6thB946W4gUpAmwjSetF+SqvcgWfQkEA0wo=;
 b=yCY18ZcWA02CrXAuf1WwGUYwn6C38G9OSz92fPm3bUSyexIeyEOEZKZE98G+F20dNFQ9DS84wDcUKCpfNv2JKLyzqVe9UMvqNck08GXzU8ierHQR4qj970e3EHMNv+9+LoP42UOu/gp7FWlZiUKPFiyzMK3/f08H2UOpCemqZV4=
Received: from MW3PR06CA0027.namprd06.prod.outlook.com (2603:10b6:303:2a::32)
 by SJ2PR12MB8873.namprd12.prod.outlook.com (2603:10b6:a03:53d::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:10:29 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:303:2a:cafe::65) by MW3PR06CA0027.outlook.office365.com
 (2603:10b6:303:2a::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:10:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EC.mail.protection.outlook.com (10.167.242.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:28 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:19 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:13 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 38/52] drm/amd/display: Reject 10-bit and out-of-range i2c
 addresses
Date: Wed, 9 Dec 2026 14:04:26 -0500
Message-ID: <20261209190716.1867917-39-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|SJ2PR12MB8873:EE_
X-MS-Office365-Filtering-Correlation-Id: 59430d75-8ab5-426b-b150-08df562816a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: IVS+LUtjxMNSvtsWvrtq5Ymkic5w1+Y7bPU2Z27QQZaPDWCRV8/FpTx9qz0oO3+r3/RXl/FfytCL9uhz/uR304extf9tVeb8JYD9Gu6EFPm9N+4nsQoGsupo5HQ3QYqm6fZevd6faK8XMdefWLwdcifD59FFQw6NtQKPjCOOuasy7Era+OIraPhuADcuG55EtoLC4TL5+KZTIkeoXHNBKjehEh/b+H0LVKSZ0xyo0NFZkZOEE6/zqNKZENTvpjXgtqE9cwcFPCGoXWglvaz5XbQLn6Qp1wTZTaYKoDpAwaSxBMnlZ+oOuIZUg3g1Dijh7Mr2ZJhdQ3hM+FuG39EOET/doUAESyQtScF43/OsPVkxIHOZVGkYP23ZNbsqXSI8t8tGmGRw6a0Ow9z6VzP3LRwTOrPw7C+yzxBK1M+OXK/D5DjPUN5Mfo9ASCNYlPMY+WV/0YfXi4RWCYwLlwhbqjQJh1BPHSLDp4NYtyZuYDWr3fblw0LOJmNvrkKnOVICAAmeu8D6UfVRt6fE9ce6zfXclaBoFtG7rBgrvvWTi2+Zz3pzq7TpvfZj0Askxw9u0pkL0S6gZWA1otXSgPghxeSLz57DwPG9ftxfHjmR/lAYUKA0zoguo2wcsWKBBDD0RLZyo0B7Esp85gqtLElW1DscNWxvG6kNF1M0C1cksjEfbVZN5lDcNYqbfbXl0knLufEmhTNyyLQor01eDHjLOA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: m+CV3JlkfCJ334zT/sRgJ0DB94oJC6xgr6AuvyM1BGkdJ82szUllHXqIzahKW8OB7iN8xR33rVTnABcxP88NcJHL+cx8YrAL3wJ75ro5D1ORTip0iIim2zjNT3NmsFCB2VGIL3eTm8xnGIp2JZxUIH/QQK0uPywzTEMNCFeiU577W/L6MOUa8Sgld6E8pa4W/txqO00cvg2587OfwZEJWpcpA/+0nAmyhzB6l8nfeeqIjjN1Ei7GHpKmW4LbeR4GhNdnsbuB9ibdkfNcmIeazpwlBI0MpFj2/LTdj9Yh7xpIZrK6GCWXS3IXjuA1JOtQZewjPLRda2uve9ASV45wsCHDvYqAN/UUal5k2zZKhuMbu1W9vkDQiptF/dpXnPIFYY1xxaQSQDze05fQBfJRTLO/S0FpHWJLd4Ml6cKmTd8uZ3OKbImPdNZPhmxuEKKu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:28.8064 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59430d75-8ab5-426b-b150-08df562816a9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8873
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
amdgpu_dm_i2c_xfer() copies the u16 i2c_msg address into the u8
payload address. i2c-dev's I2C_RDWR passes the user's address and flags
through, so a 10-bit write to 0x150 is sent to the 7-bit address 0x50,
the EDID EEPROM.

[how]
Return -EINVAL for a 10-bit message or an address above 0x7f. The
adapter does not advertise 10-bit addressing, so valid transfers are
unchanged.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c  | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index b23014a68f46..f074f0dd16d4 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3490,8 +3490,14 @@ STATIC_IFN_KUNIT int amdgpu_dm_i2c_xfer(struct i2c_adapter *i2c_adap,
 	cmd.speed = 100;
 
 	for (i = 0; i < num; i++) {
+		u16 addr = msgs[i].addr;
+
+		if ((msgs[i].flags & I2C_M_TEN) || addr > 0x7f) {
+			result = -EINVAL;
+			goto out;
+		}
 		cmd.payloads[i].write = !(msgs[i].flags & I2C_M_RD);
-		cmd.payloads[i].address = msgs[i].addr;
+		cmd.payloads[i].address = addr;
 		cmd.payloads[i].length = msgs[i].len;
 		cmd.payloads[i].data = msgs[i].buf;
 	}
@@ -3509,6 +3515,7 @@ STATIC_IFN_KUNIT int amdgpu_dm_i2c_xfer(struct i2c_adapter *i2c_adap,
 			result = num;
 	}
 
+out:
 	kfree(cmd.payloads);
 	return result;
 }
-- 
2.43.0

