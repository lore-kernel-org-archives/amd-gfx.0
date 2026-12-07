Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BDC606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WReQE2pq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB52C10F1BD;
	Mon,  7 Dec 2026 10:24:32 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010035.outbound.protection.outlook.com
 [52.101.193.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C76F910F19B
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:24:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uKy+iA8eTDEiLZlUJjNqeOweyDQO3sMlO2KoGolsszFyOTtuGE7bsyyn/K0pfR2sihcCK8uVbYReHA4n4B69PubTslpxiTG4emMlIKGPbg2sUxJZd0Wp/DJwmwbStSrowUhrJfm2cyQscHGQdTzMihoES5lYZ+yQnZph9zOrZ4lrDnmy5zueSXA78jv/23mXynH/DOWx8tuxKUNCthY4lHZuACHzZJO0LrcKJALebcxo9KqNyewTwCUiNcYDWF2Juv2ht6yl3AkmdFvR2URgKpKpDpHLA9uomX/17+/ljo6q73nFHIZ6NQrJYsbtdTV2VIZ9QQgMZqirFMDu5uc7Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uzCX/isnzNrg7iC9l6UUVeKT3r4BZo4i030OwVcpbX8=;
 b=XNYtqYiB7XK4DUo48UzaOrlB9dTlRKHUAgKSaWO1y9mkUjIGF3jZg8dIFD9LlMqmQ+6TcT13CmLD6ujxWneQoRMcAxzdJ6ndxTol1xND9xbqDH/OdLACDNVzmIQSjTVYfSGETqt/CTVqxAd5JRsQwIEMfXWJQ4RAovlA6K4eeAKUixDcvTMsfYMpOv/YrxMm4+5ON4Lt5V8XHtmIvN3JQvYcHV2Fo2SQAOfszyH5XA6RW4B3ezjgyvMiNUI5klooqQdtxhJL7Hy8A0C3GBcsvSjLI1Fhbttod563qC6wFLiN3OS3vCGYzKJy7zDe2mb/dhcuAzeQKtx6jS2dbQ53dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uzCX/isnzNrg7iC9l6UUVeKT3r4BZo4i030OwVcpbX8=;
 b=WReQE2pqszQXGC1wTjdw5IryR5WjLl3gdArCRfwnp1J1zIalHeeuRXXHpaouHqkD/QllIQttG7GG6Cb0IF6L/eAMt+oqDisOPVsb5wiGAAPuKQRxphKdaBd+dafI9bUs0eE7ymRp8QCYDXFj93zokxN9j7CtonTgSA8eggJ+iM4=
Received: from DS1PR05CA0019.namprd05.prod.outlook.com (2603:10b6:8:23f::18)
 by CH8PR12MB9741.namprd12.prod.outlook.com (2603:10b6:610:27a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:24:22 +0000
Received: from CH7PEPF00000017.namprd21.prod.outlook.com
 (2603:10b6:8:23f:cafe::21) by DS1PR05CA0019.outlook.office365.com
 (2603:10b6:8:23f::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon, 7
 Dec 2026 10:24:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000017.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:24:22 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:21 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:24:20 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 52/69] drm/amd/sriov: turn VF mailbox
 interrupts off after SR-IOV enable
Date: Mon, 7 Dec 2026 18:24:14 +0800
Message-ID: <236dc763789d735cc738e1c99f29c82f737ca4e4.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000017:EE_|CH8PR12MB9741:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c91a458-4215-424c-a130-08df544c4289
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|22082099003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: YIcNl3H3tMJYhp1SndAecR4jZfKDmm6tKUpvlAh+vMhGUZdgON3kosMAY4ddg9oHNphX2gnwqTDpOcSP1XlL7/WTPZBtNzWMETI0VndME4FWKfIOR3FTDpZPftOirCMiNcq8EmyV15GOBRTsSLsSM33oEGMP7FHSQNXilsioy2Y9PQfY4/xlYiwpl6teqqsZk+cDSYpjHhhEqr5ql8Jph+V/y8v211RKzz/E8M2pDSXXE+M0r2mj2Rn57zw83P5QCDSAo3pHlZEWR4qZKw77c52bgbzQLgu9oB5uyE3Yw1Tb2s8BmArHWt1VJPI/Es0nQ5n1YIyHZtJBKfiEmnakezN1I6FxNxZteBiQIqaf0uxuA85fjeBX0muvJhc4kgY5j75NPG+QuZbNySqJEp0fN62i7SPZnrnrfBkIq3F0zOKcCsH591/N+NBV8nXt9DT1FmXkS2A6Bt1x1FmA+RtunzK4wwht+BmgBicZ4F/o0px1bya0JwE4CEAtwUJqDSGw0cVeDPaEW8cxjRsZ7ia7ttOVJLOKMw545LIC7ag5WAuaongd7wQtJ8gbSykbtHnr98aSYk7meRV+PGeOpSZMSgjhqgLqBTvrdmsdly7i+fJlcRg2KDdKhVwb/ozRVzT9+AZrKCgtOZ4mJOjvVOT7QQ7zjMgrHTZCtwrJ8q10B5jrt+rmK2h1WxgjOgHRul/2b/wqncdzWawdb7vB2RNrMQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NaP3OtdF59NTEV1g1srKUYfFVaDjaCy0pzOWZVYf2ID0m0Jdz0kfz+/ebFuUTJZT53wPLUX8LYS79zuIFMKWHEJ1j2VY/9HGsw0T8LqOIHadGuxWHZ4SCaYomqJpQtagUiPuARq2AEmaMFPTvg8x66sArn5Pi5W6UuhzlbIDmd86TZzl85bHFleCqAA9WiqIPvzh2JMEvmoxWEAwTpsB0WvlNpg/XwcJgJhU4aVO/LwpPZ0YL//c8VpquNPJ1sRd+xbAFVLHNPGL6airApXnKCxizQThBoz7/woXOiOYoDzT/qesMn+UyN61ZKhJR7qn2K8WzIK5xVVYjG4W3rinzlKJ35tUHoQU2IHvRY9Y2tJWUI1jU2MRpJCInn3IfM5PYR2Zzww3XA9z4P0zpXOy7+yvb0LXGD8N6u1Zk/Qd9O5pUvn3XFnKXxX3DPhuABul
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:24:22.0153 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c91a458-4215-424c-a130-08df544c4289
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000017.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9741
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

Ask PSP to clear the mailbox interrupt for each VF once the VFs are
enabled.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index ebcc9a80bb84..b4e46263ddb3 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -334,6 +334,14 @@ static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
 	if (r)
 		goto err_teardown_pci;
 
+	if (adev->sriov->psp_funcs && adev->sriov->psp_funcs->set_mb_int) {
+		for (i = 0; i < adev->num_vfs; i++) {
+			r = adev->sriov->psp_funcs->set_mb_int(adev, i, false);
+			if (r)
+				goto err_teardown_pci;
+		}
+	}
+
 	gpuiov->hw_init = true;
 
 	return 0;
-- 
2.34.1

