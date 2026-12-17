Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B0B606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UsP3vNuw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCFC810E941;
	Thu, 17 Dec 2026 06:34:29 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010015.outbound.protection.outlook.com [52.101.85.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C2CE1122B0
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P1EE4vyxgcENrHznJ1p7cq+L1ABO6Y/APdYaRAoQPMAKXysejqCqSLsvBzB8oG5DBTLHippswzBmBqY6aFYFf3jkNA6zXKQSRe3F38VOlimmAl9CCcMvIpOlwT/DCEqExJw7+JF8AcTVENU5lPyQuEixBqfeKLGgOJgeUXVaNqbzCOTSeOyA697V5YF/TMqRJHhSbTkAuo9Dh+uiYO6iXHRHiDhmDdDK9xSS8edkLqDz6Ai3ktA9qZQOf1ss4v0l1KTgJEBF9hDlFLoG2k39FlAkRmNR2NC1J/cczEhEJWpIedeYsFY3CxisWdFJfKdsrL0TjLvkOWoNkQQZ47UKOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p2Z/OAh2EJP23C5uMcvi4ADTjiZrhmQhklfdDB2CNZM=;
 b=I4lUQpVVxV/RWv5YNL/SKNxs8DOVdK0NimcWnI60YEljJwkR/+lmzYzHP2NvXoeuzzvZ+Er/oKSyUV+nvDLtpNI5Q654qCTDvc/9ILl9JzUWXZfq6U5DZqQZVDD8nCwLiBgKkyupAOwYucP2dM4TMcn6LpVjW8N9aV4VZcbYJ1ikmngFTi89GHP40QKUsjxa1SpzpTXtJUJPYIQW8HX/tiYEakPrS4WGbeeeJ8iDzSPWqcizIjGVmrBRdzqIldh3v6XPaeNMHkpGhUCOBeKmmXeR5hnFJCElG+Q1NumMMoa1SzLTbiJyK0PtRYWHzAWV0TnusKQxMflxsV51L7A27A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p2Z/OAh2EJP23C5uMcvi4ADTjiZrhmQhklfdDB2CNZM=;
 b=UsP3vNuwkzTgZTzzb6TVwKW4F4k8db8PFNKGJ8Zq4CpU1FbDBD/b97/kyTf/m/vgf+X+nTy0F6VaqgUTKcMC+IfXIkDYINyFoTV+siPqRRXRRzaznH7ntb8XQW8q2hxMBKQXt4FL78mm546qh/lYSqvqKclsix9fhjPp54hn6qo=
Received: from CH0P223CA0030.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::6)
 by IA1PR12MB7496.namprd12.prod.outlook.com (2603:10b6:208:418::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 06:34:17 +0000
Received: from CH01EPF000BE946.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::56) by CH0P223CA0030.outlook.office365.com
 (2603:10b6:610:116::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE946.mail.protection.outlook.com (10.167.244.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:16 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:15 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:14 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 04/14] drm/amdgpu/gfx: add callbacks to save and restore a
 gfx HQD
Date: Thu, 17 Dec 2026 14:32:54 +0800
Message-ID: <20261217063402.2388301-4-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE946:EE_|IA1PR12MB7496:EE_
X-MS-Office365-Filtering-Correlation-Id: 0152a0a7-8aaa-4827-ec9d-08df5c07c5df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: yTiUyvGsQDKHiIDPZ/WZvFHYM7NhQN1CjRHNKyBnXB9EHdrPzue/Tf85LflSqQRReYV8ebVYQxe83nekDOm8x8h+PMzNY8s0BCMr1qH4OrZYPxDgDYD0bnzdSP4w2VpwMLWYomW2KR+3al3YdXPZwwjC93E0F0DCsIQBQipipi8/qv6sReZPah6sQR2i/NpOARH9NYpbJtTCdKlPahZRUagQSNf/AVYezUQRnbJhPrECGtO5EsB+a1RtbY2X2u3KstzkUWYdHeoj2Mdi1gXi4frCNPkLzB3iZvEdVQn02pWECry4F27hGqKM+MIHj1j2GVlqmUiOstgvpbXKrXN5mrJrFfXUG1zzhUgIqyDHPH9rUtEGYx8uf2V/uRtOGqx4teV2ddbjbn2c1zSNWpXwLNUNZrS1xI91mojtd04f2+fTj+dGf0Man+BHZG2L+eKOnmZKdBJzvx6L5jg4H4lcWGRb3zOiELr1CV7j7hcevkkreuJldmowhBRXQE2QlLG17IRoNgsJpY81eOHf4KoTaZZqTFsUwRDrT+WPfy3lKMdhmkNex0dj0t5x2fGjuJyp8QtP2Fegn0OVHD0yUhuxKmWjikZsMrqGdib0Dw8WQMZiprtanM8K7rTChhyuSHIOy2KJ55hdG1V+Kkck1wY+1vCGgSByQWQXVl9z84hKg8SrKFHjhVEi3BR+LYFm+ANONDddMrcgmcTzFLO37WUodw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5WiLlEgmAt136XJsAW18uMTMMWykd9ImNFvKIDParHgGShe3Zl2gF76s4lA+RnQRTT85p+ye/ABexU5LwOeuxmPFx4igEai2phzrdrzMxJBLNKgqJ1cNzANMGJvmCazQFsTfe7Su4IqLm6KB92PLxLmMDwFyhs7lpWRud8IIuX3drNwwrUqhQ1dpy7g/Hl4VnVcjYPY0Z+8bf1V2FEOP0qVKX3FE3J4K2/J3gTMF7TSyNVDjse2l5Js3W7TW0j8vbk4iRCbctrc6NJM6xAfXmkdAIGYCYVDvbK9WGDeJ0FrQrZ7jtg76ZQ3nqtP/tDpfngwsQ7S89Suz8aOtcNO0IfirsOIZkIKIIaXoh9+HdapX1pGQJk93SjSoXrylvgM1+h4CEdbBxYkGd70z6L0N5kLvDqw2BxwUXZUmYUuCxtxR5rWCK9qQMgB97jxGCu/s
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:16.3651 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0152a0a7-8aaa-4827-ec9d-08df5c07c5df
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE946.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7496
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A gfx engine reset clears the HQD registers of the gfx queues, including
the only copy of the ring position of the queues MES didn't preempt.
MES doesn't save them in the MQD either when the engine hangs.

Add struct amdgpu_gfx_saved_hqd for that state, and gfx callbacks for
the gfx IP, which knows its registers and the layout of its MQD:
- save_hqd() saves the state of the gfx HQD of a doorbell;
- restore_hqd() writes it into the MQD after the reset, for MES to load
  it into the HQD when it maps the queue again.

v4: Rename to save_hqd()/restore_hqd() and struct amdgpu_gfx_saved_hqd
    (Timur).
v7: Drop the ring size and return value from restore_hqd().

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index 99739b00c35f..c54dfde66704 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -340,6 +340,17 @@ struct amdgpu_gfx_shadow_info {
 	u32 eop_alignment;
 };
 
+/* State of a gfx HQD that a gfx engine reset clears. */
+struct amdgpu_gfx_saved_hqd {
+	u32	doorbell_index;
+	u64	mqd_addr;	/* the MQD loaded in the HQD */
+	bool	on_hqd;
+	u64	wptr;
+	u32	offset;
+	u32	csmd_rptr;
+	bool	connected;	/* the queue the pipe executes */
+};
+
 struct amdgpu_gfx_funcs {
 	/* get the gpu clock counter */
 	uint64_t (*get_gpu_clock_counter)(struct amdgpu_device *adev);
@@ -374,6 +385,12 @@ struct amdgpu_gfx_funcs {
 	/* find the gfx HQD slot (me/pipe/queue) for a doorbell */
 	bool (*detect_hung_queue)(struct amdgpu_device *adev, u32 doorbell_index,
 				  u32 *me, u32 *pipe, u32 *queue);
+	/* save the state of the gfx HQD of a doorbell, if it has one */
+	bool (*save_hqd)(struct amdgpu_device *adev, u32 doorbell_index,
+			 struct amdgpu_gfx_saved_hqd *hqd);
+	/* Restore a switched-out GFX queue's saved HQD pointers to its MQD. */
+	void (*restore_hqd)(struct amdgpu_device *adev, void *mqd,
+			    const struct amdgpu_gfx_saved_hqd *hqd);
 };
 
 struct sq_work {
-- 
2.50.1

