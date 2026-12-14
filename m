Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989C1606A33F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1KajtVZM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3641610E648;
	Mon, 14 Dec 2026 20:25:21 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011019.outbound.protection.outlook.com [52.101.52.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B08BF10E648
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:25:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TNU6Lon2xYJF1MEmomoSRJ41aNEfPbD5dKQeBEF9NZKEueOEF2Cwe2FcYErOlxYmOUFlNu64VMHBmPNk/KmLYQS6Gq9hH82yOkFEbBmy72n+/dqgNv6dU40Y9uakDcu2XylRJRkuSeBBiJnnys0flESH/jB1xR9zfA77kWtJg/1A8N2RDhZ+uZtH7/lGOeETlGcTru/LxXkspWqn2u2diRrA85JOvBnpcjOu4YzWPJWQG/SB0dqdRCm6f6YA8qOWsAKXuRamo4B0rsmEbCWifvPBMZwz2QXWj1qSM1P3+eB4IlLHtrNXX5LlCEMsTRpGZ5gEHfAKytAuLv8VIVoeHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ULKsO/Cim4cndsFWGw+ut5A947LkyxVnZrJj+KmMHfI=;
 b=X9CH840V4ujnG2rxcEe2Ije85XcHbY0QCs6AD9iECJmuL92if96oRQ8JrDAowOgcYnC2n+Md2jKchPh8rpfFWZUueWUfSVjeC/Cl+QhzfgLpvakMHJTH06VEyqt6qJ6pVr7PlGHpIDLa2U/aWnRTAGdwUO5lpBk0Aqkp2VDKG1IAfpksjB0LYV95huIqK+cQJjh7MgSwsS0AQW9dDsnHKZnOx/EvgC2jpZgbwdxLSHQRfwpQG7dt/hTjZGbcgEuWYdaC0tTDMgE7QXzCLC5yrEAICY7sklBUWJ8L/T/iVPHkXLGNF7gd9f+Ytws/LfKWdZcB6eDzRfBvtoN27xK/LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ULKsO/Cim4cndsFWGw+ut5A947LkyxVnZrJj+KmMHfI=;
 b=1KajtVZMbwf301pTE+jpYXsP17MLOYZXH3JkWUYOn6nKFJVFTh1EFwlOT3t7YzPkFpiHhomqBTelsu9R1+xW0VmNNhEUyBV3NG8UQ63OkpwVNcQuED7VLcPl7lZeprC+FDkY09Zb+jLQibKVS/UP6PVLIx1VfvlmyZxbQ7F4hMI=
Received: from CY5PR13CA0046.namprd13.prod.outlook.com (2603:10b6:930:11::30)
 by SJ2PR12MB9212.namprd12.prod.outlook.com (2603:10b6:a03:563::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 20:25:10 +0000
Received: from CY8PEPF00000053.namprd05.prod.outlook.com
 (2603:10b6:930:11:cafe::a6) by CY5PR13CA0046.outlook.office365.com
 (2603:10b6:930:11::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 20:25:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY8PEPF00000053.mail.protection.outlook.com (10.167.247.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 20:25:10 +0000
Received: from mchen-linux-dev.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 14:25:08 -0600
From: Michael Chen <michael.chen@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alex.Sierra@amd.com>
Subject: [PATCH] drm/amdgpu: send MES limit_single_process change on the
 scheduler pipe
Date: Mon, 14 Dec 2026 15:24:56 -0500
Message-ID: <20261214202456.259178-1-michael.chen@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000053:EE_|SJ2PR12MB9212:EE_
X-MS-Office365-Filtering-Correlation-Id: b69e8cce-3135-4c35-2e10-08df5a2059da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|18002099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZUNrFz7ZZSUXBD+LwkdqekYYkDZsU5Hlj82JRgxnpYYqL3gZu+EXC9VStGMvqa84IDMXVomjZdR6qPe6Bwewx845I6r3i/GMQMLyAfD/S4Uhb4ndYXEmSCUa1yhZ0PSV8O7A6kC3mAsWLKZzL/DfcUHv0E7DCT0Yrg5YXOlDeBpWSKa/5wEGeJrd1dDYzXigGt2MmdntrG3V/OD6M2t0ukoa2tVAy4rkxPOBGmgbXM9U2JN2lyobcHuhK1990aQFTB2TV9EhY9LtNGL7pV1H8WiMmTYnXIqY6Z+1zyXXPNgU5HGoHjaDb321YvJcCFKeTPz7NWvMNh1hqkeHAK/xgDA5zDzTuluI9mxzxti5112xapXr5kxfu61VRCiodaN4D5iTHKkFfSvb9VpJqqU7Oxl9GSongqwVEE2OxNxXfoqAHMoTVCL+LZEOW8n+CaN7VIzDBEuBomJgSqcEcUgqRhZK1isEsoan0jtJaZtR9Fj5dF8YCnI+9N3KufgepQiJZ9w4yaRg8pv3RWLJnvog9ntO0+srQMQZvyoyrwv9jcogT9Nd8Wn4jpyf8kHdhrAS+4Vj868aTySu22ifYlrfdEv3XtxT7qZ6GBKYbJcU/Ia9wbrkz8wXDhhtsBI6UkzZa0A3zToq4S3Dr3uX4qgVeDUqimb/QqOe9ZHBITuzxYuN1tIwGXPpVRy66VIzjJPQ4lsaBh9MEqMt//NtEo/RRw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ntgxbPem1DIjNx6zc8OYNCKJw0Sl+RJPnxNeQEZeKBqph5KDAc7CBch0hOrHjCLwTmHuPhGQ7B0W2NZZPmpD2OV/feldptlOB7xtlSyvk1z77TfGRE1u8Ji85LZM5acv0T/7Fu3V6+/RgH8+DTzOQsz9TbQb0mKOCVFla9EgBWI2Cr2KXd0CtZyFYj/wvwC3UP7cPraTQd0Nz6MhivXGQXcHNitDeQV5H3L7lV9ix9qxDg3Fi3lSZjHLaokhpe2EiaKSMoVXAXBiunrtzwEA5+gDYoRko8V+/oV0c/RzGmDY/6b4BTeb/8MDiQGtJyhQIeo0H8XaMKtjL4FsJNl1VxakLMjZNhKDZ8XAJKtUMUEjAHnyM3i2TgTf4qz3dhu3llx148BvhI8mzi/L58gg5tzRBol8lkYnYIHUTDF2o4NWh2vB64hee5Y3+Y+zQG1V
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:25:10.1915 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b69e8cce-3135-4c35-2e10-08df5a2059da
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000053.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9212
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

MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
limit_single_process.

Signed-off-by: Michael Chen <michael.chen@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index 54657c958dc5..a64dc96a01c8 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -660,6 +660,8 @@ static int mes_v12_1_misc_op(struct amdgpu_mes *mes,
 			MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS;
 		misc_pkt.change_config.option.bits.limit_single_process =
 			input->change_config.option.limit_single_process;
+		/* The scheduler pipe is the one that enforces this. */
+		pipe = AMDGPU_MES_SCHED_PIPE;
 		break;
 	case MES_MISC_OP_SETUP_MES_DBGEXT:
 		/* The log buffer attaches to the pipe that receives this packet. */
-- 
2.34.1

