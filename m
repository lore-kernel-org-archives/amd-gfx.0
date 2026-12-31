Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED976606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=URhnFT0b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79AEE10F2C8;
	Thu, 31 Dec 2026 07:15:06 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011048.outbound.protection.outlook.com [52.101.52.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF9B510F2B8
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dCQwgxaKCLlg/RGgEOVou4jppOe1/ngrtB0GdU9pPUkfZ6tbW/qnKeg1GYC/LU7tLm5i3tUObLj677DABcsffun9fx47UPmTl9PjMV+pNBw6/I2rHRJf4WsImcgF3nol/tyeZgPkSdkdpLteG7H3pSMIEY5Z4zGuqglZAwhY8velhGEcnAvBGqJeFkEliFt6a37LMXVyqAJexlpkvbKfhNLFtRlaxQG8LOnNbP0OZxKcWk7BXOfkbA5+1OV/0jv2CR3QcngHp02xhjZhovW72h6eXwwwKmUmshc4lXZhgJR8AqYIIJ3zCwJWfVIKvBgES1yNv0Go9C0SdrBikIkHxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ABAJtaGcxL56lR0tkr7tC04TUQ7dlz9AWNjzz9YPMxw=;
 b=gEfUvzp/8k1U5ipWfkMvMfFXOBqpKMsl/InLLuJCQCe/xPew6vKLSAqWbKZAmJ0ocRld/50z7ga40Hm9Xn3vhPKdLk9kqKdp5Db8WmIAsFOTUDXA689UXVzJPEtSCodJ3xElWdYCC94nbNqpQDwkG2QmUyFlvlRY6VVrR2bFHR+KQzTbK2W6LrFKkoeqkMsVY+Rn2pKWuk1A1mQzIeJ/KxtIlJ+/ecRyG9DQo+tvUSF546rF+tI4D6rIJQ1gJUGWAWhEV3Q3wm2KEMauKdEXmW8Kh7vwasc1BohmCklqunKtg+HfcIEcav5k4NDeP5Sl0tYB3gEgLCWabXCAMzk8hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ABAJtaGcxL56lR0tkr7tC04TUQ7dlz9AWNjzz9YPMxw=;
 b=URhnFT0buyphlPih/wOKt8HeJfxtN3+o49socBCPhf9tRd98svakaGFL/GtC39iX3FKkV7LJ7kFaS3JbJ5F8qZGu0cWV1vJtDiKs8gzCKa7kiU2L38cQvJJVjvpeC5B50ohso7OFt+ZXP8TnQ0iUNkUHdHgd8UCIwxvPJybS7BU=
Received: from MW4PR04CA0261.namprd04.prod.outlook.com (2603:10b6:303:88::26)
 by MN6PR12MB8516.namprd12.prod.outlook.com (2603:10b6:208:46f::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:41 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::3) by MW4PR04CA0261.outlook.office365.com
 (2603:10b6:303:88::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:40 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:38 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 33/46] drm/amd/ras: add a helper to get the critical region
Date: Thu, 31 Dec 2026 15:11:09 +0800
Message-ID: <20261231071122.3105806-33-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|MN6PR12MB8516:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b82f8e8-806d-4f95-7fd5-08df670dbcbb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: A8GyLGDB5a4oYg8oqOxtOb/9OUbg+HsG28pO0f19GK8uZTqM4mlHPkrETEa+mII/6Fh+sXeFLXSt9BiBqyEvZJRhHjTVIkSkir7ON0NRsDBehDcHN3XTHD8O3SZgxC9w7rVPc2+D3WYRZ9T1VT/o2UHoxcELgrx8Ownmig92VCnZpNuz/Ry8WZm+DbnminklkA9W8l7O+0JRFyP4YkbDA4ZGo16kAJBvE8DZ9tvDaXCQkHZminZx3bb+5xZwXJ55IIhcI5L0N1YqKT+kUivlWTw+NwzsaUNj7B6yaYJioScrkqRAEDlcQ+/6fdGhaYgnVtD6FDTPQQLbL7e+KfcHduyIqPi2vtrwX3dKWEbSHxg5NGT0aLQE7HzeQOVG5F/ENCREGOR4Swzc8FNo8NDOIFrZXFCGI85vP8Lm3ZF7hdNq2qzdr7aCSEWVUUH0PtedQlmoH1vcAkAiLUHlFKk7LjmuKMyQucmxraCf8aZMqoxGH1XTXsEh/oU8FFpGrBOqwkdaJ7jisazwk44oRn/LQiF18kRO5SxsAf2FDp/7pg2Xl3AKYIr2BRzmxSHjuqqhpKQP6DXxkbT+9dmRiBFqdIczSX5jhU05RLDOSw3FlxuHUwfDQs1Fg16Bl0/Ynx9ryFOJmyqahT2H2lf2fwSbL26AwIBfF0jGlrbkePcuVyR53O/s879LsgkNcbHJGJTpFQD/vetG61VUJi3XAVCA9g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nkZBW6/J61KKScOJr5l9xn1pgktt+cKfsbKANZS3y9l3zWIomYUTMtqrEipypwcuw95EWyq1mylKXro4URdDCF/JVjKtiaVbE8YvLM4/XEr/ELiDk86uBm937w4ISSeexWkfZX25KVhgo1XVOWm2xv70vBxs7ytGVODXvKqTPKTA9Z6hM6mhRbuKq+uKjNJoF2B9qVDri5Y0xvfFmWLSnsLKh/gzblNod4TUDFno0nd4VlprhP7kAy5beC6pEfTijidytjtWrKqaCtFyeExd8vI+AkdtF+qWpuJeYYJOysaQIkVZo9AJ0vR4NECVvJbhGzE0NCePVhdJq8f/K9T59xSNHbkErYvmBzN4ril8uSQAVPhJi6dBnxZORbTirJ/UbELpY/vyuPToQXrIwZ0TuEf4mIPZx6xMBIBZMmiuENEVlzoJQNgIVBMrzSqzIXdz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:40.7277 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b82f8e8-806d-4f95-7fd5-08df670dbcbb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8516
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Stanley.Yang" <Stanley.Yang@amd.com>

Factor the critical region lookup out into
amdgpu_ras_mgr_get_critical_region() so RAS error injection can share
it.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h  |  2 ++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c  | 27 ++++++++++++++-----
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
index e47964ed4ed2..3afd866e19f9 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
@@ -87,6 +87,8 @@ bool amdgpu_ras_mgr_check_eeprom_safety_watermark(struct amdgpu_device *adev);
 int amdgpu_ras_mgr_get_curr_nps_mode(struct amdgpu_device *adev, uint32_t *nps_mode);
 bool amdgpu_ras_mgr_check_retired_addr(struct amdgpu_device *adev,
 			uint64_t addr);
+int amdgpu_ras_mgr_get_critical_region(struct amdgpu_device *adev,
+			uint64_t *start, uint64_t *size);
 bool amdgpu_ras_mgr_is_rma(struct amdgpu_device *adev);
 bool amdgpu_ras_mgr_poison_supported(struct amdgpu_device *adev);
 int amdgpu_ras_mgr_handle_ras_cmd(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index 1e28a52778c4..3935ba771797 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -121,20 +121,35 @@ static int amdgpu_ras_sys_gen_seqno(struct ras_core_context *ras_core,
 
 }
 
+int amdgpu_ras_mgr_get_critical_region(struct amdgpu_device *adev,
+			uint64_t *start, uint64_t *size)
+{
+	uint64_t reserve_size = 0, offset = 0;
+
+	if (!adev->asic_funcs || !adev->asic_funcs->get_fw_reserved_info)
+		return -EOPNOTSUPP;
+
+	adev->asic_funcs->get_fw_reserved_info(adev, &reserve_size, &offset);
+	if (!reserve_size)
+		return -EOPNOTSUPP;
+
+	*start = offset;
+	*size = reserve_size;
+
+	return 0;
+}
+
 static bool amdgpu_ras_sys_is_critical_region(struct ras_core_context *ras_core,
 			uint64_t pfn)
 {
 	struct amdgpu_device *adev = (struct amdgpu_device *)ras_core->dev;
-	uint64_t reserve_size = 0, offset = 0;
 	uint64_t addr = RAS_PFN_TO_ADDR(pfn);
+	uint64_t start, size;
 
-	if (!adev->asic_funcs || !adev->asic_funcs->get_fw_reserved_info)
+	if (amdgpu_ras_mgr_get_critical_region(adev, &start, &size))
 		return false;
 
-	/* offset is relative to VRAM start, same as the bad page address */
-	adev->asic_funcs->get_fw_reserved_info(adev, &reserve_size, &offset);
-
-	return reserve_size && (addr >= offset) && (addr < offset + reserve_size);
+	return (addr >= start) && (addr < start + size);
 }
 
 static bool amdgpu_ras_sys_check_critical_region_rma(struct ras_core_context *ras_core,
-- 
2.43.0

