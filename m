Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112E7606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 20:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V/ZsyRhk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97F6B10F457;
	Mon, 30 Nov 2026 20:47:56 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012043.outbound.protection.outlook.com [52.101.43.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7AD110F457
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:47:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sh3WUbgkwE1iEm6lw5H94+aRs2e9iVClZxqZhXU3+RNEkfhVirHCZ293oAHIUKd86QWxVsW1hymsNIvDdpCF0A8h2ommQKudqDcNz44Loo/dbUX5fbp6SYREediLUnE2/bVRLS466VgJwcLWRzaQ+7bB3cU0JGtEVfUbu5evM2QQYEkWXeqrmjJXI1qfd5ojPPSrD1rEB+iY3QeJU+jZEgDx5Y3ylt6DOMCOKfWF+h8uuniFvRhPHF6WJJZDJHdSIjv1LLP61mBgL7atqK5aQJDFR2hV/v8/YBvy1pTnDLkqDSXLJGsHHjucaZMFaxrvpFM0jQNibONY1SWm9jGCHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WTCN2zzHDoj+S7JlnKNiaGMYqHCvcpGHAaPN3qb+YKw=;
 b=MEG6h3GIQuy+N1B7JmfCr+U5MQguC1uRMydzGW3h9Y4bz3p+ra9owVuo8YDD+7gItAqqSGwWE26Hyt5+t2aToFKMofUpX3aQN4Y746KcJNeivN1v+gVnp9ZowXPagOXdOl/P79fpmimooJiNSYj8bJWcFacVVa0EB9spPa68Ryo4sLojOJYlSdtSSHiLlyzYy0UWsNFzTyXarDRDwicGcOUzRnZ9ZvbTRBLbinmZ5Hh8qkKFC+HLX+/rum0NhfChIN36NALj5EhefKa9Khxno8PtHUhDihfjnSoPV8TUuXbxnS65igVfZcYrnMHxf8aib2QWKs0Pjd75/iNKCpE6Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WTCN2zzHDoj+S7JlnKNiaGMYqHCvcpGHAaPN3qb+YKw=;
 b=V/ZsyRhkoOeWmimoy/qZ/OAFU8YcwDqytXvXKUrTZdGwn/5AyneLEluVaaaJ5djjUkGSklrYxzTH1jZNyitOE4t7rjqQRVr/Ig8F9FCcLaOtt4WMtDrayy8tUHUMExzEOxtDa0PEj2aZkvw/Lz3dJws/I4MamttJIYhOPYgra1U=
Received: from BY3PR04CA0006.namprd04.prod.outlook.com (2603:10b6:a03:217::11)
 by LV1PR12MB999328.namprd12.prod.outlook.com (2603:10b6:408:3f8::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 20:47:47 +0000
Received: from BY1PEPF0001AE1B.namprd04.prod.outlook.com
 (2603:10b6:a03:217:cafe::99) by BY3PR04CA0006.outlook.office365.com
 (2603:10b6:a03:217::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 20:47:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE1B.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 20:47:46 +0000
Received: from mukjoshi-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 14:47:45 -0600
From: Mukul Joshi <mukul.joshi@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Felix.Kuehling@amd.com>, <Harish.Kasiviswanathan@amd.com>,
 <philip.yang@amd.com>, Mukul Joshi <mukul.joshi@amd.com>, Sashiko-bot
 <sashiko-bot@kernel.org>
Subject: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
Date: Mon, 30 Nov 2026 15:43:51 -0500
Message-ID: <20261130204733.533769-1-mukul.joshi@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1B:EE_|LV1PR12MB999328:EE_
X-MS-Office365-Filtering-Correlation-Id: 60cc3b5b-56b4-44cb-271d-08df4f233067
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|6133799003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: OtcXh9IA6vW1uUes5G3cBy+eX9HPq55v6dz+sGFHsMFKge88lzQO2/7FXrv9JKtobN3bLQ0Gxi0ahEdDO+iYdhZ0bLwvYuO9Ob6UeV/4A1lrOlDmX5QJ7qgmC4pOt3QSIMJkXFUaN9tyVjtK5rcj0j8aXim6PjiS7agSCri6Y7+mq2E1vecTxOsTVH9w41P94Kje6C7DYFnxxsvJNmb3a2ooOax1ysarqhT/c2k2ltuXFItuZSU3dALUhEEshr2tMi5A9WJirQnqrDcpbWRm8upixynG9Nd9tvkcabGQwFHBfwPRdO2oIrUSnBnGdPrdnYUrnQf2kn5nvZzZvQNRWlAAJnowibPXxbP4r52SdiTE3Zr7CT/oXvDiyeX2/4naqTlV2X8I28nthdFHtPp1SG34t2M+YCOpO6pe/hLi8o+/g9aybTn8nzFYuUXwTbSNIFMGXyFr2RzKe07n6f7eX+ByE5eQUcQuwJvj/4Sg0RCHHT4uci7MqCiVfjnBy1TgEhF5VlbhqIFNu5CIDAMpIAGQ9FGeMKEP3GdChysr7YhUJ/3cV/NfnWLh3khWmnx4B72cOAMZZH0bMe9ZELqzYisNSurtKjb0ouKhYSskZ9M720nkZIRyYy3PtznKvAf08U54pFNYxhc/dqgeV1OJQZaKF01gWe0+o6YlhRT9UD8SAeCAINd0MVZwyK7E+Aj1fkn3eAOFJWHlZkWDFD5IiQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oJwTXWpgsH6mGgky/Cx2j3uD4qRzlf3uzNOw3wSsS7/p2qFSZXGW7qc+/XqQHX2DL531ZF1iAeb3wpu5Jare1kfilNe1Wofa9Zd+jKmCPWYK5aMepWP6+fnJZiRrGPGckKTTe3576nbpxVuGckM7LWgOaxgz3ifbRPTpC+9/b+KVuKoP3pW78V2J+enj+8cLYPrbpM+d7iDai0oAZk+Exv2EkDA7pDgCw2RuQtTxnne2g97IHddiFtJYf3Bf/RvxOFgJi5ED9PEUffcoC9pA0zIKENg3LE25MPiF8gfbtD/4cSC76b10RQF/cQpLPfc8q9He26oVvwIm6J1M4LwKApphtpnw/j+jgtv6+BDSTGdy36dz7aSBY1Rce8PkLCfAfy1YHOsilSvl3Daurhjf8Qx4jykJFYoco9SvP6O0U6QGU8/3phrHeTA9QOmBoMrq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:47:46.3137 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60cc3b5b-56b4-44cb-271d-08df4f233067
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE1B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999328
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMDGPU_UALINK_ACCEL_STATE_ERROR sorts above every configured state, so
a local peer in the error state passes both the "pPod configured" and
"vPod configured" checks in __check_local_vpod_integrity() and is
treated as a healthy vPod member. The local vPod is then activated
around an accelerator that cannot participate.

The error state is also entered when __check_ppod_info() fails on a
configuration that already includes vPod information. Such a peer
never reaches PPOD_CONFIGURED, and its accel_id is unvalidated
firmware data that is used to index vpod.active_accel_bits without a
bounds check.

Check for the error state first, before any other state check. Fail
the integrity check if the errored peer is a member of this vPod, and
skip it otherwise. If its accel_id is out of range, its membership
cannot be determined, so treat it as a member and fail the check
rather than risk activating the vPod without it.

Fixes: 448a35158bee ("drm/amdgpu: Assign accel state based on ASP config")
Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
---
v1->v2:
- Ensure invalid accel_id peer fail VPOD activation.

v2->v3:
- Check error state before PPOD_CONFIGURED check.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 0982d8455b0c..6d675c318952 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -1169,17 +1169,30 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
 			continue;
 
 		peer_info = peer_adev->ualink.info;
+		accel_id = peer_info->ppod.accel_id;
+		/* An errored peer's accel_id may have failed validation, in
+		 * which case its vPod membership is unknown: treat it as a
+		 * member.
+		 */
+		if (peer_info->accel_state == AMDGPU_UALINK_ACCEL_STATE_ERROR) {
+			if (accel_id >= AMDGPU_UALINK_ACCEL_MAX ||
+			    test_bit(accel_id, info->vpod.active_accel_bits)) {
+				dev_warn(adev->dev,
+					 "UALINK: integrity fail: errored peer accel_id=%u is or may be a vpod member\n",
+					 accel_id);
+				return -EINVAL;
+			}
+			continue;
+		}
 		/* peer device ppod not configured */
 		if (peer_info->accel_state <
 		    AMDGPU_UALINK_ACCEL_STATE_PPOD_CONFIGURED) {
 			dev_info(adev->dev,
 				 "UALINK: integrity EAGAIN: peer accel_id=%u not ppod-configured (accel_state=%d)\n",
-				 peer_info->ppod.accel_id,
-				 peer_info->accel_state);
+				 accel_id, peer_info->accel_state);
 			return -EAGAIN;
 		}
 
-		accel_id = peer_info->ppod.accel_id;
 		if (!test_bit(accel_id, info->vpod.active_accel_bits))
 			continue;
 		/* peer device vpod not configured */
-- 
2.56.0

