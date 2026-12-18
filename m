Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C06606A331
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gzsrZ0J0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2ECE810E67C;
	Fri, 18 Dec 2026 18:27:41 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012054.outbound.protection.outlook.com
 [40.93.195.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D85F113988
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:27:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B1W7+wpFGW3D/Bn5RlRPNAjyIcOjaPdxUg16wfq4XS2WVNY8XwiiEmJ84c9I4RvWztr8v1mLz3c0399kDDAzp+YctPvv1CjSv2O5rzm0plxhoUBGLonMVhxL1LA46ciFfwTyIupCWegL9y+240MqF+gj0Wj8Ra6n3U93CxXAlCDAY+BpD72SPg5wnTH6d2bMk3qaxxO+Nj8co4lM+TpbZXoLWPZ3dc2mltDN/JO7k23/KhkXK/ehzAE5oWjddthyHhEHrIgysLP3L67sYT7O6cYshdsgMNUXsHzsN6wovYn7NTQ/zJF/cg8Tq00KuiFmiTs29CUbNrl5gUkIhhG2zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=akYvGeK5gi4tyeE6Dsuxj/AHEh2VJZ/kisxX+wAMPgg=;
 b=dKArFU93QrLg8JHi3afzrff6tZKz5XuH8LBLSgePhBRne05++5J2fgQef4cAJooe7hjaXA4I2e7QfhDbDMjV8LbttJsxYseyhbvittznke+3a4XBLKG3Jftlvd34UnJg8gjtJh5oV+QdjudL8CE9XVd1/HngjXIPws/+3UczHzcfmSmnAcbJ1vvRPoczW0xEw2dLP/e5wlmPlCWaUtpf2cBofZvXEXVzzIoiwnkd4cd7oOTQZAPlZSn28f/vglCJakOs9aY8BEyUX9u9JBnYHnB5lStm9sNyOvqOYelD+ja/2Y+TmMslKKRdqvpxFQtomfKUG1Yd+VPaRro4kZ2SnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=akYvGeK5gi4tyeE6Dsuxj/AHEh2VJZ/kisxX+wAMPgg=;
 b=gzsrZ0J0b6MXbGXmGXw4gGa7znMys+cwq9d9EZyFiB6J+kgjRjA4QpnmxPQLxFxkGqAwXuwZ6Wku/5X/xH+kRxkdPjxHwKzVElMkHoUpvHzdJ96NqzYy2L11SYDgLEOi4nNaOwP5cNTwR1f+wTbTXdzCyAaLdsqvvW9Q4Rx6ElM=
Received: from PH2PEPF0000385D.namprd17.prod.outlook.com (2603:10b6:518:1::6b)
 by DS4PR12MB9819.namprd12.prod.outlook.com (2603:10b6:8:2a0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 18:27:28 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2a01:111:f403:c918::6) by PH2PEPF0000385D.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:27:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:27:28 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:27:27 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:27:27 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:27:26 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Dusica.Milinkovic <Dusica.Milinkovic@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>
Subject: [PATCH 2/2] drm/amdgpu: Report MES ring wait timeouts for mes_v13_0
Date: Fri, 18 Dec 2026 13:27:17 -0500
Message-ID: <20261218182717.1352001-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182717.1352001-1-alexander.deucher@amd.com>
References: <20261218182717.1352001-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|DS4PR12MB9819:EE_
X-MS-Office365-Filtering-Correlation-Id: cce95749-3023-40f7-d2c9-08df5d349281
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 2YZHoIWAw7IYT9wMhuBd+UsC7o6m3zOpHxRLUFCUmXuY4kGJM+tbzZQn+B9mkBqn3thI73gnRJ92PQmFV7NGAw7rUO/AkpELqUMO5BDy+lzmKl5UTbdyy4qnk87RYs0jjgrHJRs7B4UAZDO0WLdXd7kdRDwRNwImcIRNbqC5cUBAVclLtcpYxrTdWfaaHeMgBWmPJXdsd9sttjEDU06a+46H7jdymk033YUqIbWg59swMvvrd6JPVOLpuHOWjLg0zzN8TQhwA7Eb2JVPAH0ZzhPYMUP7dsjDay27YqhjIkomh7n6pnwXceT6ftm4QcCmZbV+ud05ePfX/a0bjXGSgE5Mp6XFFJicErsmxHQ58XOMMuRM9ZGeVR0geXIoha1DHAOwkt+2gVPYIvd+VP5nmnvwKgv776Aa5tRF7X1a0Q82bWPNVgxgnopP+vd3tP9C6TWEKGP5PkLWRpre83aUVySpivxOuI8dlkUnMNh7Su20oe9xgLk3jH+jn8TPQmMESYIGEmI2oDqt7u4R/ytFyjtQrdrHY9LDOAi7gIKVA9Rhyjts0se/WsoEkMGbaOPEs3RiR5ievsG5t6CFIn92BKk83gYHpR8CJizr4k3jN0QQ7fbu7S+WVOtt2s0nRkXe4agKUcSC/uWIZbEO+0O/eHf5q/cZBO+rg7M3IQVdEdDQxGJNKpUFUZiLRBR1L2MrGdGCaPMaj4orFdkIRPiLcQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4EnRLKgle2QCafakliD2x1I4QHCIJnpK4s7zYzJ81JtkdtFoY8VGHTAHufcUyhlnUkhUr5mCJ1R8OIf7/6zd2JF1br3we69adNgm/jQVGVU8idmmfU8DX98Rt7ibKz8j2sNNKuuCogFUq8X6gz9f21xxxiiAqy7FM9yBG1r1FRliaJZMtS88XrgElXWlmNikLtdLLQhAIYV2cEOaa2xn+wZvTEgciRJZgVx4ehcVjsVAPuHAXh7ivfQ7oSNwmlxhbtpcv3WWj5FXMZtVbJMns+rfkXgdqL3WQ+Xnr3tan1GLhfqNjqN6tmk4ixuED4wDACpThT+C2mh+jai4HK+shQA2JAN+3EDWVuH1P+n/fRI1lwS4GRx3JMMkQllCtY3/OsyREJX7DvLnYtET4NhDLyKJB2B9afTlkS6BfzIZkb3FIu899rt5QpjHZVnFVOlX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:27:28.6287 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cce95749-3023-40f7-d2c9-08df5d349281
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9819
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

From: "Dusica.Milinkovic" <Dusica.Milinkovic@amd.com>

Return -ETIMEDOUT when the fence wait before submission expires instead
of reporting success without submitting the packet

Signed-off-by: Dusica.Milinkovic <Dusica.Milinkovic@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
index aaca9aa78c2dd..42b1d4fe06225 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
@@ -185,8 +185,10 @@ static int mes_v13_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	r = amdgpu_fence_wait_polling(ring,
 				      seq - ring->fence_drv.num_fences_mask,
 				      timeout);
-	if (r < 1)
+	if (r < 1) {
+		r = -ETIMEDOUT;
 		goto error_undo;
+	}
 
 	api_status = (struct MES_API_STATUS *)((char *)pkt + api_status_off);
 	api_status->api_completion_fence_addr = status_gpu_addr;
-- 
2.56.1

