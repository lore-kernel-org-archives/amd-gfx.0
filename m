Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A284C606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mnhNKmY9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A44310FCF9;
	Tue,  1 Dec 2026 20:28:07 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011053.outbound.protection.outlook.com [52.101.57.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E15F10FCFB
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:28:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tNbyt8BfnxqpD8IUHn7ydI8CMLIaCLup+tYeawAvd1IIKDjbBofxoJFaFYqqX06RP2IuTFOCH3iRjpMTqW2UJoY/wBkX2BRWo47rzkdvTQxnFBLueUmsWjwwivJhbIEzLwxFS/vIU3k1yj322sxlBtoPgloBlwdYDM4vMggx/s16cISBHH658+9F41GLdePL8E4fYRcb53N9WDJcsvzh4GvtVE1lXhjs2K2OUPiyDJ11WHPzY59FKMDX4B0UvaEWikrAGAPNzM2ezHtX5aUDiyKH59QMKzNc8V3BHpNIT3MXDWzmQuIgGQ+oPmpeIeZZc6G+2x+Sg8ku+fwbOQBVYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=djEryy8kB1MIqHhuwqzDq8RAhYptUfCODL5rSH8YFGA=;
 b=sU33Ycfw8zeTah2XUukFndqFnB8gBgwlJ7FBiQWOrG9evdzHHxtRXtjSXmX9LHfAM6QHie5i0yynGwuIzywT9D7wtuHZnQURKGSQpCQcHguDVPz3hv1lYu5IXFE5TCCd3ajXkY7DZmn+QyGsqBar47H8Mcru8fEeIfg5OWZDYEmSuByRvs7rUBHI2pVswaF4QP5tAP22D9zXuhgkvhpCSwPDBArDBu8kiymIHXmwQkl/eD7ZV5sXGsxsfU0vYHOrjSJnENVSsFPKE37R6j3qULBIzR5stNY4sVJnhiKPIxczF8zY6o2jS6mQNqmV8WzcqQ5u8/ZxZxabf7PTZjP83w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=djEryy8kB1MIqHhuwqzDq8RAhYptUfCODL5rSH8YFGA=;
 b=mnhNKmY9nlg5w3wTkcINt/o9xoufMrH98wfDFNmyb6zBo+rymI2XmkCAsvh/63ENrs1rjw3TekKT/e0HNVxo7X83Gc0EtydyLU5nki9SlOqiEQ7akwVRetmt/VibW/cL81YgjOpFXoxBZSdgpoCc9YHbzdVFkj3WWbOR9WBGyec=
Received: from DS1PR06CA0018.namprd06.prod.outlook.com (2603:10b6:8:23e::10)
 by DS2PR12MB880722.namprd12.prod.outlook.com (2603:10b6:8:404::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:26:28 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::67) by DS1PR06CA0018.outlook.office365.com
 (2603:10b6:8:23e::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:28 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:21 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 03/30] drm/amd/display: clamp AUX reply length as unsigned
Date: Tue, 1 Dec 2026 15:22:37 -0500
Message-ID: <20261201202451.463794-5-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|DS2PR12MB880722:EE_
X-MS-Office365-Filtering-Correlation-Id: c332653c-59c6-44b1-affb-08df4fe960fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261021123027099003|261021121427099003|10067099003|261026135527099003|56012099006|261026140227099003|261022113327099003|261022105027099003|261026130827099003|261022115727099003|261021135927099003|261021130227099003|261021133027099003|261102123227099003|261022075727099003|261028144727099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: uFObutdOzd2/10KyDvqiHyq/Qx2lFKeZc+Hik/MWsHxMrZGHcfiS8ccXS74QPIURKqKIA/DrJLm/+AoYb+bgCXsezRteI1dZHsozvmRTpv19ICmj6x6F6+/dBFkhcdVbafPSas88qUnySs3MLIE4k6jkIPzc5ffpi9MW+A8fQUNV6mOhTpYXbqaHxfXrLPF6mz+iGYVP19YE8ZxRNxD5PV+tMmpi/8YiHPtSWGzKwdgmoGvGNA7BL7HDrPPAh8Rmbr4CV+WFuDHcAGqBtdGaIjl42QK8MQsmayq1o3tP6mnfkjGZP8hq3LmvJnO13LcaBI3qyYtU9l2Q9xAo07qiWIJojaM6KZMaQay0MwfWtFOc/qAKoGCDFBgxtVjoVJna/xDfC5COIq8nahNqkpRnwziS4KXt6k+HCkyeq7N/H+g54ZFCrWkZpn12vk0hHckH28RA1LHd+IGWVm7kViMjVWM92uUL52nxfPCxtdgUwuaKKNnv3VaXZUZ0MTRDUJzb5DVlkfJzfdwZPR8nq4EI3UrDhFIWnPnHLGoEHh3AIe3mNtD5O8Hg0yIvR5eRtAfBVAGf85ZRcmKEJLgUE44svArebIHt2fGcqb3yTm2zy4aUgTaSM9iOqDXOAGNbSfCLu9T3OMQj1oHVaV7Fex6qubo7NfvIzKsy8lHH2telnZY=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261021123027099003)(261021121427099003)(10067099003)(261026135527099003)(56012099006)(261026140227099003)(261022113327099003)(261022105027099003)(261026130827099003)(261022115727099003)(261021135927099003)(261021130227099003)(261021133027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Xq7X08vFs7XQgHw6nasZA6oiepYajKFPZzZ4dXCkyzkMCTXBJZRgWaszPXVttb8yvrV7qzg1LXX3rn5wn1a/Oy0medGG6dYucXGxKiijm45LIpsgiQdTg6u/QBgTZMGiFjZaH+KKo/nDWgSVBJmG6BEXB++MThR6AnL/31J9w58f1nTh1aKEV3q2CwEkFuiDnHB+HamwdbGzEeQic/FJlCrZH3nseb1/5N+cdXXunP9Tm+BR8tioLmif18dKrD6yAC1U308D3uUVBh++NYrXJbKxENZe157ByNEP1NTzf0O/K7S0t3wMgUUiBAwyTVEnP1QnW1YzSwmkbDbHMMmwhpEZR4xmrTZNCq8cQyGQCH53FL37s9Yt9RrAtvQ6AYFHqrh3m9oPOYVpNPbm9PHElWt643mu5ZTE0benR37krUOMSIDfKvWs8uZtVY4GKsGI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:28.2539 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c332653c-59c6-44b1-affb-08df4fe960fd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB880722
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
min_t(int, ret, payload->length) casts the uint32_t payload->length to
int, so a length above INT_MAX would turn negative, win the comparison
and reach memcpy() as a huge size_t. No caller can produce such a
length today, so this is a defensive change.

[how]
Compare as uint32_t. ret is already clamped to [1, 16] above, so the
result is unchanged for every real length.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
index 024c2395d2c2..bc430116f068 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
@@ -929,7 +929,7 @@ int amdgpu_dm_process_dmub_aux_transfer_sync(
 		 * so only clamp to payload->length for regular transfers.
 		 */
 		if (!payload->write_status_update)
-			ret = min_t(int, ret, payload->length);
+			ret = min_t(uint32_t, ret, payload->length);
 
 		memcpy(payload->data, p_notify->aux_reply.data, ret);
 	} else {
-- 
2.56.1

