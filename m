Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241DB606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jpRVTTP1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B856310EC6C;
	Wed,  9 Dec 2026 19:57:51 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012047.outbound.protection.outlook.com [40.107.209.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7157D10EC6C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:57:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MmRhXB0cZaSB6HDJqOm8wqBBYLGF3VHqVkBg+tYm4SuV4Fd5YZgYXa/zXnjiXAVqJF3zBQRXglDHRWH7sPrXI2B5wdqt6aWCs8/kwNF71zvJYrYa+PsJg0IXQ9FtZ4PNihwNnWUVzWQiokxkAADN/CdO4iCa2oZimJrsbee+bh/XR/FCV2INw5iGwnd+hzrqwhsV09YbHstR9LI7ZncwMYB5hOsjugSDKoOuWyJJ+LH3NPPM14r/vpgkxvwf1oF05BHB1xV8hIC9RIXeAGcwWRM0BTfSFzDR5mMsCtqVQRa8Dj/KXREX+KoZhrLnHCs05sanmqZIwVXyrBsrBVSDPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ELknq7LgiZN7fipn64jx0EZlqanklV1kmEIVzQQluBA=;
 b=UVSnd3NkTrCFxEatvOmqnz41iA4OTPb8f6ov7V6wOekjoB6d9B49EkENl1/X4CF8QIVfefKhV0dlM8sC31uBl+5dRLLUTkOzPL7BXkUO/wqOOSCWAJYoAQIJjneSVt/6khtV0Pswuv/sXr4SvQup4rfxMn59o8Q8iv5UcL1OXBKzxHLRpaIps1WgYPMHhYWZuc55rltchK5kt2o7UemA2lFzNdhN9T8pjycSQR/A9j0laLceIKvaEob+WzJfJLf9eCN482PP1Csr6u9wzQf5fDBhucJhFQyVDU4JvkCbr2ykS3w/SVfOvYNhBCMAc54PsbteWhgxjSChnjcye7h5Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ELknq7LgiZN7fipn64jx0EZlqanklV1kmEIVzQQluBA=;
 b=jpRVTTP1H6iOytP9rKHmZdQDpjXgZh8Pu0OK6aFEgAD9W4WYKKdl80ewSM2ZgHNKQGzegDcBqJ80aUeYZDg84f4phWLIdYARYCwieEgivyA9032YKAGSAs0asoewnpagSWpnT3UbE0bbdu3+s7ZZpvIWLQd4p/WmdBlmmkXuxzI=
Received: from DS7PR03CA0041.namprd03.prod.outlook.com (2603:10b6:5:3b5::16)
 by BN7PPFEDA8E6F1A.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6e8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:57:28 +0000
Received: from DM3PEPF000265C2.namprd03.prod.outlook.com
 (2603:10b6:5:3b5:cafe::4c) by DS7PR03CA0041.outlook.office365.com
 (2603:10b6:5:3b5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:57:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265C2.mail.protection.outlook.com (10.167.23.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:57:20 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:57:19 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:57:19 -0600
Received: from bencheng-dev (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:57:18 -0600
From: Benjamin Cheng <benjamin.cheng@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <amd-gfx@lists.freedesktop.org>
CC: "David (Ming Qiang) Wu" <David.Wu3@amd.com>, Ruijing Dong
 <ruijing.dong@amd.com>, David Rosca <david.rosca@amd.com>, Boyuan Zhang
 <boyuan.zhang@amd.com>, Leo Liu <leo.liu@amd.com>, Benjamin Cheng
 <benjamin.cheng@amd.com>
Subject: [PATCH 1/2] drm/amdgpu/vcn: add a helper for reading the codec
 disable mask
Date: Wed, 9 Dec 2026 14:57:03 -0500
Message-ID: <20261209195704.3637289-1-benjamin.cheng@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C2:EE_|BN7PPFEDA8E6F1A:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f5e7dfb-ae9e-4e38-26bd-08df562ea276
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|261026140227099003|261022105027099003|261009223027099003|261022075727099003|10067099003|261102123227099003|261021121427099003|261028144727099003|11063799006|56012099006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: gF9Z4KiX2w8pk2cSM93tVZhchwQFMDXOyD+sbozaK8xW+fxfKIid6lhHgxOb198HsfqHD13C3NMU9K081DNIaQnDMPkFTvnB33aZhTwUNJdsHLZkmB4jatgOzRXdM0x+G/dz9GDbBruTJZ3xEnL9fPttK8Ul3I4pgK+jMgo6rUNc4qZ0oFs+MDVwzk5KdzN0j4Phmci+2rooEixu7nDHgsWDEdMnMYV7whD41IwIAjiU2LHmCtbjoaflRNyfzJ7Sj2fW0Q6jzKAN01gKO5gqg5U7JpFJv+NihrBRL+Gy0Db2WoOqjfrFiXcxi1HxpZaaeJwwyZlIEUg9BEgDIy6DQ8Q1XVeCtXBd0Ha6KkkzBco83uVftu1tYME44p67BGACC5m4NJg4jp6XlmlldwNVanynfZuX/Y5LOPWWRMfUYkwCoQK3vFpZKvvBQUf5JiJE+fzheA+LaxBfXgVKWhKP6m87QVGccEnHXgiFIggf5X1SD1+wmAB+dVhLak0lL9qMkZfFOtBhNvUBZRQYGeqPXlxdoFLDBZPPzRm7SdH8E6tgRzFax7Yl94iB7Hs1pYqtLNRyFsgxq9nRlXZOJdeB7JuDTRt5N+pxm1E13yR+ueVltGq8ks9v9HatzLfE8K9kz3K/p7Nb0k71sXDPkRcXNiUPoi0Rpb5oGvKkTrXsRSJAy1934Xgd791xs+t+qefWIGfeMgkeSlcUOp68vhEaLw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(261026140227099003)(261022105027099003)(261009223027099003)(261022075727099003)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(11063799006)(56012099006)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vHKpRgg3VRNnr+a3zIoNaZYvIbbVsbGesTq9V9uFFzMc1IzEDDv4S48I7S59QdVqm9S9sl5n18c8DPNL38Az2n8/yCOfI8pLu9eHD2nfdocUtNjLMjfrjG1L3dvox2eR+odXkKrcwVgnJ24aF1Jeo+hmE5g/Qtdx4zs5J/dMJFzEau8fz+PAQaVprg55NY/fP32FLSlduFuiSJ3FELKbkKe1x/iaM0t9FWSOsvgWKGz83/vLcZ1KPYAjgrIDA5ybKIjScURxrEqryKPJejvO+gpoQlhBR0ArUJUobTtNde9+CQYuYTztIHM3EPfJFO+AmT+JhaKD0A5tx6AKiZ+JkC0PevI0YwUWT8Q8NtfCHB/wu6+QX299fA4T0mdlNnRWKfkHJNw2zAEYwZQRaiemfiqTqI/VpvQK25OqFTFd0pDaOpw1qP35oAQEk4wzzlbs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:57:20.3168 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f5e7dfb-ae9e-4e38-26bd-08df562ea276
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C2.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFEDA8E6F1A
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

To be able to accurately report the supported video codecs, we need to
read vcn_codec_disable_mask. This helper is introduced to aid in
determining whether a codec is disabled across all VCN instances.

Signed-off-by: Benjamin Cheng <benjamin.cheng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c | 41 +++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.h |  1 +
 2 files changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
index 1df2725d31e0..36539535b694 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
@@ -1688,3 +1688,44 @@ void amdgpu_vcn_print_ip_state(struct amdgpu_ip_block *ip_block, struct drm_prin
 		}
 	}
 }
+
+/**
+ * amdgpu_vcn_codec_disabled - check whether a codec is fused off on all VCN instances
+ * @adev: amdgpu device
+ * @codec_idx: AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_* value
+ *
+ * Returns true only if every non-harvested VCN instance has the codec disabled
+ * in its vcn_codec_disable_mask. Codecs not covered by the mask are never
+ * reported as disabled.
+ */
+bool amdgpu_vcn_codec_disabled(struct amdgpu_device *adev, u32 codec_idx)
+{
+	u32 disable_bit;
+	int i;
+
+	switch (codec_idx) {
+	case AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_AV1:
+		disable_bit = VCN_CODEC_DISABLE_MASK_AV1;
+		break;
+	case AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_VP9:
+		disable_bit = VCN_CODEC_DISABLE_MASK_VP9;
+		break;
+	case AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_HEVC:
+		disable_bit = VCN_CODEC_DISABLE_MASK_HEVC;
+		break;
+	case AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_MPEG4_AVC:
+		disable_bit = VCN_CODEC_DISABLE_MASK_H264;
+		break;
+	default:
+		return false;
+	}
+
+	for (i = 0; i < adev->vcn.num_vcn_inst; i++) {
+		if (adev->vcn.harvest_config & (1 << i))
+			continue;
+		if (!(adev->vcn.inst[i].vcn_codec_disable_mask & disable_bit))
+			return false;
+	}
+
+	return true;
+}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.h
index 509c83799a8a..eac399895a60 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.h
@@ -574,5 +574,6 @@ void amdgpu_vcn_dump_ip_state(struct amdgpu_ip_block *ip_block);
 void amdgpu_vcn_print_ip_state(struct amdgpu_ip_block *ip_block, struct drm_printer *p);
 void amdgpu_vcn_get_profile(struct amdgpu_device *adev);
 void amdgpu_vcn_put_profile(struct amdgpu_device *adev);
+bool amdgpu_vcn_codec_disabled(struct amdgpu_device *adev, u32 codec_idx);
 
 #endif
-- 
2.56.1

