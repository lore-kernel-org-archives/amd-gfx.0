Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0D1606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xlhKNdES
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04CDB1125A5;
	Wed,  9 Dec 2026 19:09:51 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013044.outbound.protection.outlook.com
 [40.93.196.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4727C1125A7
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=izBZ2i7M5wuXsTy58gjuah7Re7evGCR+9Rwb0FoBmBq15Iq07H+JzGkwD2ZBJHr6OT+QzFuO8wAOx+3IzoL1ekq1lhTptn0j69zQIeDqKSAjzb9fl4RDVuX99soc3UtowyOcaZHuUk1wYgXiGk42HUmp6IMBJmjS7ndxGca1ebwuewj+DP0mT6xP9ZpdU4DjD3K62NNjVRkb4IzmLcGDaBDJQUh9sO5qd8khbx+rkBAkQwWk9DIJbReXdFvwZucNnIWLRmOicnO89tdBfq7qyLpHHylZT30MtasSDHpylHS1t04TwjzZQQ8/5nSaDGka9yVPM0oPrleYC07CAiIz6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9+Eo9z1toVAE+bs2ZPa6PECGZ5USpLVHhR+Qgaxz7aQ=;
 b=v/wEqs+ZyjUD8jO7ijI2Z2jSJhvFGcdGHZuXRtODG3FfKYoWjvzp+ahj5RD/bvBs0khUirQzfs9ODKuHeAyWlnFAlOZz4/IocPO+Kya/Kk1e2P4Bcaw2ZuSptiFHtEOU4vlfKb3JZ5TrK2x9UlE/PLxRf38dhM9cfaz3JVUz5W1zTQsmF1Pf8ZAxcvJfs+SCK9c65h9XeLa+Tjh6bj5ealRYG5EfxSm0y+Vf0uZF4cxuoWxtUan4N3oBtO3aKsxCwqf5gD6GLZupq+anGh32tTHWiPOlYqGxxlhfdOHzx2vfrDSMv5Nve+aTmQeUWjaoxbRqErh0kCWEtv6CZUlnNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9+Eo9z1toVAE+bs2ZPa6PECGZ5USpLVHhR+Qgaxz7aQ=;
 b=xlhKNdESvtEwVGxr0uxg9LcNNMCumlFK+UfkCEnehORFjHzB2/4gGvcdtKsShnNudtpLJSzqD20N7J9xwoK4L2Vy1Gpm6VDJrwmqllVq6mb3GmuJRQARDmaglD4spnmxYpkSk9rwxYSvYjIKSwav8zXX3lCj6aYYF2n9zshqtq4=
Received: from BYAPR05CA0049.namprd05.prod.outlook.com (2603:10b6:a03:c0::26)
 by SJ1PR12MB6028.namprd12.prod.outlook.com (2603:10b6:a03:489::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 19:09:40 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::54) by BYAPR05CA0049.outlook.office365.com
 (2603:10b6:a03:c0::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:09:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:39 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:29 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:28 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Eric Bernstein <eric.bernstein@amd.com>, "Nicholas
 Kazlauskas" <nicholas.kazlauskas@amd.com>
Subject: [PATCH 25/52] drm/amd/display: Do not read unused HPO stream encoders
 in hw state log
Date: Wed, 9 Dec 2026 14:04:13 -0500
Message-ID: <20261209190716.1867917-26-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|SJ1PR12MB6028:EE_
X-MS-Office365-Filtering-Correlation-Id: 076d6de0-f916-4f67-4b00-08df5627f977
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: oX/GiL6CRtWkmPJ5Y0GQ9tLCLRbrNMleFKSGaaH6adqjdUg74R/1oJWchUUDHruVJ69Rjtg02WpEqL+85rEq2swm9Ei1NvHwtSP6jmIn/w+opprQFXFCPmBCy3k9UabeIHTxpXOWBhL01QbFffjca9gufqnVOUzdx20JIM87f2oLLgO1mYJSLJsKTLlhu2UNuOWx6l7PE2IfR+diqXXfka7v/adJ5mzmG2w2rVAgnMSWP3l1gXP0GrMWnMylMDnVIQanersX1MroWhAikBopsRTbQYDhaCEnkus+26kF1mcAEUFiNQQMztsPIXzIqjlAED6Sz3yS2T6nAm+UXxk3tZEYg+tFJ9PQAFHr1DclL3xEvuHmN6iV3QtPQXHw3jG82Bx0eWHumMbInm5MJ7dp+J6YkVeg1ttndSP/QTSfktiHpQlFcbdIwEk9QuxjeDTaO99M7MfpVayac+iMIsxDca88yHKWF5/wqse4pXKVLnXr0gcxUOIvLUATUyzIOUxBejFF4W6WbwTCX18CHpgXU5B3xRnuRlLFoeW8wmWd/xl8CqUicXXdUSYLhAm82lWooLxhJMIXg8AF4enpQ0qJAGhF/0QVH4Jx0CfmAPBZLpnhYF6oZxNyDVdphdhvhSpZP7L8+VqZqT3FAXOIsPtDZuH93sOgm8CrYGHZ9rA92Vz07XXc1PunZ6qk/TB/jMpkZdo6VWWKtEK/Fxy3/7NKHg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IFBGZZJDcx0Df6cy4n38dU07QKxwW4ar7ayBXQb5KZDlfn1FwRXgPgpEutNJ4FGxa4CmcK1T/2Bwe7svrJSDXUdMkxabdhb1rX9arzsNdKrd0FokN3Zk8giyvhgnpN1XDQerCd/epIaaGddfkTCnb7E33ZD4s9o0byK8PEN9G9JM8q/8rWH7lbRVt2uAQv1TccSj1IICOzwLSr54cbdlFTL2VxLp3YVhisbVSc6N8QELqsI3Lfv3wTIlIFw9WNR8Zo5pqHheWUMua8foYeKwEat2YuBI3TdTd25G1Ptr6hDw0IkYqU/7wHHS15unBZhS1HzJ1+g7ri/UlcEiu+g+TUGYYs7ZiCcc3FOFlRagFZFiEzsZMS4pIWtS1oVafoyXteI6xGqsXScVz+Mwxg3VlC8f1d8lJ0zDKk1OLfGjsHYHP2OFMHDm7XfuLnu+BXAm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:39.7341 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 076d6de0-f916-4f67-4b00-08df5627f977
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6028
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

From: Eric Bernstein <eric.bernstein@amd.com>

dcn10_log_hw_state() reads the state of every HPO FRL and HPO DP stream
encoder. At stream disable, DCCG stops DTBCLK_P for that OTG, so an
unused encoder can have no clock.
A read from an encoder without a clock can stall and corrupt later
register reads, which can cause a later HDMI FRL or HPO DP mode set
to fail with 'looking for VBLANK while OTG is disabled'.

Read the state of an HPO stream encoder only when the current state
has acquired it.

Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Signed-off-by: Eric Bernstein <eric.bernstein@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
index 10f755d7b182..cac132ab552a 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
@@ -766,6 +766,10 @@ void dcn10_log_hw_state(struct dc *dc,
 		struct hpo_frl_link_encoder *hpo_frl_link_enc = dc->links[i]->hpo_frl_link_enc;
 		bool printed_header = false;
 
+		/* An unused encoder can have its DTBCLK_P stopped; do not read it. */
+		if (!dc->current_state->res_ctx.is_hpo_frl_stream_enc_acquired[i])
+			continue;
+
 		hpo_frl_stream_enc->funcs->read_state(hpo_frl_stream_enc, &hpo_se_state);
 		if (hpo_se_state.stream_enc_enabled)
 			hpo_frl_link_enc->funcs->read_state(hpo_frl_link_enc, &hpo_le_state);
@@ -803,6 +807,9 @@ void dcn10_log_hw_state(struct dc *dc,
 				struct hpo_dp_stream_encoder_state hpo_dp_se_state = {0};
 				struct hpo_dp_stream_encoder *hpo_dp_stream_enc = pool->hpo_dp_stream_enc[i];
 
+				if (!dc->current_state->res_ctx.is_hpo_dp_stream_enc_acquired[i])
+					continue;
+
 				if (hpo_dp_stream_enc && hpo_dp_stream_enc->funcs->read_state) {
 					hpo_dp_stream_enc->funcs->read_state(hpo_dp_stream_enc, &hpo_dp_se_state);
 
-- 
2.43.0

