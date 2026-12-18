Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE6C606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P7PvCNfQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E45510E4E4;
	Fri, 18 Dec 2026 09:00:55 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013047.outbound.protection.outlook.com
 [40.93.196.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9DB810E4B0
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 09:00:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=caw8quFDdtUg9Jjk9JK0bbFH2mAGRdi/gNYKoWkqzVfEHIuyD9y/Rkikf7FSA7srlUPu+w5H8buppW1hwbr8AsYkbmYIdMqORRkwCLI4p2nm/rm+1UYhUVj8LxM3NdVSv3qk9pswCChCgWgWhpJygCtwWUPHI7TTt2JiYLdhslEgp3KdqF8igvyHIsGa6Begj5acoUHYcrwsdbgcQZfWqwmX0Cj5xONBAH0NcHKb4GLu1MBtAUmP5F5LAaia91g8yvQqF9HtkiKJ2+yVReDCL5mqbenP+LBGPDPv6u9tgC/OnSeEZRjy0JSl+hCWwQQYSAC4PIiRCnNt84PmLgJq4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/VVEmQLT+Tr1CbCKEXw6iWY8gwxx5gAOT2zAVhLzVj4=;
 b=utRsyt/768h7BMXM6+95N72vNduxdXI2h53391dBOBl7VoYt8ye0/HJzbDVVcakeOYDWEFZ2dXzt3PMEitTmiNAC6NZHkNUhvS4zpAISJb8WtGPpgAvx1NfsB7cm242oGWdNQGi+BEzpo8Br3IAhZe9581lpngU0Z82/rbekOljUtsQfcoAacA6O4/NAWHRMfp7rh1HBPw/apvz8zB90maryOrzoIuUOcum/qE2dfleCd2AhAgbSNP0xDzrhnjV4Sf01eSwzmpLlyrC8W7sGE6hrNr58zh2QuPYfBL4+Xly7m5FytBYzRR0OFYjFlz509nJMbk4QkPuxLcSU9Lo+FA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/VVEmQLT+Tr1CbCKEXw6iWY8gwxx5gAOT2zAVhLzVj4=;
 b=P7PvCNfQOqN79dMBNV7I68/fxQdj81h3IBAzxWLh4FhNGtBYjUM53fLtcnew1cnpA95hHYF/vEVLihNoTBnt5nMKcvscuNzJhorC82vE0K6zeCmomRuqSbh2mfPFf5IRu6+6PDkyzol9mNg72vwvWQpbL9cPvm3oQkZR/KoXeyQ=
Received: from PH7P220CA0013.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:326::30)
 by CYXPR12MB9339.namprd12.prod.outlook.com (2603:10b6:930:d5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 09:00:43 +0000
Received: from PH1PEPF00062F2A.namprd02.prod.outlook.com
 (2603:10b6:510:326:cafe::97) by PH7P220CA0013.outlook.office365.com
 (2603:10b6:510:326::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 09:00:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F2A.mail.protection.outlook.com (10.167.243.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 09:00:42 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 03:00:39 -0600
From: Vishal Badole <Vishal.Badole@amd.com>
To: <Alexander.Deucher@amd.com>, <Mario.Limonciello@amd.com>,
 <amd-gfx@lists.freedesktop.org>, <Jagadish.Hadimani@amd.com>,
 <Rajesh1.Kumar@amd.com>
CC: <Kanala.RamalingeswaraReddy@amd.com>,
 <Veerabadhran.Gopalakrishnan@amd.com>, Vishal Badole <Vishal.Badole@amd.com>
Subject: [PATCH] cpufreq/amd-pstate: Add EPP tuning value for 0x1a/0xdc
Date: Fri, 18 Dec 2026 14:30:23 +0530
Message-ID: <20261218090023.496632-1-Vishal.Badole@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2A:EE_|CYXPR12MB9339:EE_
X-MS-Office365-Filtering-Correlation-Id: 489d34c0-f200-4dd5-fbc4-08df5ce5651d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|261021123027099003|261026121527099003|261102123227099003|261021121427099003|261009221227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: NbEwl2mDHQQOL3p8saBlzeySzAJj0IaaY7zHbDo8a3miEX5231eRluAKCy2EB63wAjI3LoVGqQOYSJB4LtGjQfYUPH5z9CAgNXNmIQilpm9ly15czuSlpKlP2jx/cVm+16hwZfd7m6W8v90hAVgoBXrpngESGx7IZ5GY4PMvsXPM+7WEdtIw9P0XJKb6jnn0orlckkPsYYxwQlZPXx4cVHaaLhOPldXxPmMrr7hUud4mrAvEkLrqNW7nw8J4FDCINHvQ+fhJ4oWD/D0Ro+faoDQr2DGfn0vvP7ysNQS2t+QggwfLYrX0AiiRNexRAVnWIUaSlljiiw0HIr+j7qGUQQnNeCwrEIA5QGtK3n4hJPFMtFEc3355hLP5X06eN/jbBe9HCv0CqrGCxmKa+pM5jmEyBm+FToYWK9rGUhsAGcZwrynX0QMKgMVVBYyD+7P2YtpAaixhX03b3LY29/P5bcw/2rXbaEfpieBAkNP6Hv58L6uBCA8nx3RruLivATpiLQGEr2H5GhcmlczkpsfV08/z0/gbJ28tH4mUAGwHSmMClK/qHN8TvEgZLQUA2cwdYZv/l/4cDd0AJDVAXP3hPNB4is7/thQ1i4rfiM/I9cbTgNurVZQHyAfqEtTAl5mNRYnxBUzrEbSU/SGVXibC0IK/CljZpX5b7AoK0wFmBgxy4ZUeBUBdcnNGXWk2unPje0hRjbseg6JqpY0I9R4c6Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261021123027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009221227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: p5DLZR7Xur98KA37QHIiYNLvagL4QcvtWDltOgpuEwz4aImZLdBkZQmywd0L5FH3NP4ROWbkM17SsEYnWE8WfcTEMTt4YzaYGPthwU2C/p0BoRhb60/NKrgWw8fNl6dNsjPHaypzTt8n86jrmzM7NreVnocioFt4NkfxOLHCA7Gi6QduOSuvisr3jqtNExPk/aVi/exIyNtIM2y9S3Qn7fJ3B31ZkW4vy4p1LB6XxvmV3jhj0dFnSx9EPCtXd+mGRVanZkCRgUc+VSSrSzNmdqohHpkV1o+Vcholq4vekk7pOvcJAvqwpeESZhEU0CFQa3C50d4Ybb4JNTTU9qSC3WKyU6k7SvETfSssa4TFnfhFpaABZ9blmeiCadNsjwNbsU9z3m4niqcPv/AcY9iZcEG/a1eyt1il2Co62Xe93Mc7JMbtX+9DBqYTyJxd05+C
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:00:42.2487 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 489d34c0-f200-4dd5-fbc4-08df5ce5651d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9339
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

SoC 0x1A/0xDC needs different tuning values than other Zen 6 SoC.

Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
---
 drivers/cpufreq/amd-pstate.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 230eeb44958c..acc8419c641c 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -227,11 +227,27 @@ static const struct amd_pstate_epp_soc epp_soc_zen6_client __initconst = {
 	},
 };
 
+static const struct amd_pstate_epp_soc epp_soc_zen6_dc __initconst = {
+	.efficiency_core  = {
+				.performance = 64,
+				.balance_performance = 64,
+				.balance_power = 64,
+				.power = 115
+	},
+	.low_power_core  = {
+				.performance = 64,
+				.balance_performance = 64,
+				.balance_power = 115,
+				.power = 115,
+	},
+};
+
 static const struct x86_cpu_id amd_pstate_epp_soc_ids[] __initconst = {
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x80, &epp_soc_zen6_client),
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x81, &epp_soc_zen6_client),
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x84, &epp_soc_zen6_client),
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x85, &epp_soc_zen6_client),
+	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0xdc, &epp_soc_zen6_dc),
 	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0xe0, &epp_soc_zen6_client),
 	{}
 };
-- 
2.34.1

