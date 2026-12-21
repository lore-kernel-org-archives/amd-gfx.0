Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AD3606A333
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 14:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fdSgRkeG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3201110F6DB;
	Mon, 21 Dec 2026 14:41:14 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013006.outbound.protection.outlook.com
 [40.93.196.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23A2010F6DF
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:40:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o885Bz1j8aIAo2qw99avlp/bZ0dQd/d3ALVJ4hJCzF2aKTMnjJCEpbU2E4kMS0d05k7yahQH1gmyT3zW5UuSSmOx11w7HEck1WEfZFpLOd1F1DSW5c9+FG/mwB5i795mgb/8Mdnhb+KoeOdvB0cYUxy86lgsBVZJTC2OnvGhTOHpxByv+YwzMDiJO677RnII7+4/6v6yWYdBtwIidbZo3/w8PHEVRy0m3DtkdzUmJncMXVQRJ20HlhOLJ/csK5MeKePHt0jDCpqWkvvEwJ5FEMHWQuBshulctPfvVOpWKWp77wdigjeQQKv8qDKlSqH82U98uRnsR3LLmGV+m6oaYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fTsHO+Chcz2+8EyfHX4vQn2lXKqk/uQR+y3OG9t7HXk=;
 b=f2f4Mld5fwcVew0N2fGbB7GK6rCUqfWbi5iD320XVEQEvDloG6HfcH3dOI0onTYKLMNEPbC63Pbwo1KuB6jaINLM2ShZ9W/5MwPj9gdHXe7JpaJ8kaxW0tA2zjN7rt3YHoton/jlvvsJ8swrXlc9kHHASzGLCEUcIRNMt7+7s0/I2qxBgQ8Ae9IJlZi2wVId8/37BT1jhQbbkQCver6x9SzYZkb0opU7wyCYW04V9QriQDMLppqqawNV3EicbcKneeE4c1HxJ/HvHREG/4J1nxXFL5R5Vc5wqxzT4hzi42maHCYlgMVr9PmvRvtxafrFETEq/hXyng5k1YItkynI9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fTsHO+Chcz2+8EyfHX4vQn2lXKqk/uQR+y3OG9t7HXk=;
 b=fdSgRkeG0bGAT9NtFGOkFwdwtw1Uu0MuvTvrdLQ06/VNlm4ETXLdozudhc+fpz4hEeFsB15ua+79Fu2ueJZN2DlYvnOXBnke5PeU6Aqf0FjYZ/hl9bf+/uV+0WgwkffLLuszozSA1H/7Rw8qwKJutSLS86lSEOhlNuakFMnr4EA=
Received: from DM6PR02CA0111.namprd02.prod.outlook.com (2603:10b6:5:1b4::13)
 by BL3PR12MB9049.namprd12.prod.outlook.com (2603:10b6:208:3b8::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:40:25 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:5:1b4:cafe::aa) by DM6PR02CA0111.outlook.office365.com
 (2603:10b6:5:1b4::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 14:40:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 14:40:25 +0000
Received: from mkmvskvorts01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 08:40:18 -0600
From: Victor Skvortsov <victor.skvortsov@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <lijo.lazar@amd.com>, <Yifan.Zha@amd.com>
CC: Victor Skvortsov <victor.skvortsov@amd.com>
Subject: [PATCH 5/5] drm/amd/pm: Set smu_v15 num_arg_regs to 1 for VFs
Date: Mon, 21 Dec 2026 09:39:45 -0500
Message-ID: <20261221143945.8453-5-victor.skvortsov@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221143945.8453-1-victor.skvortsov@amd.com>
References: <20261221143945.8453-1-victor.skvortsov@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|BL3PR12MB9049:EE_
X-MS-Office365-Filtering-Correlation-Id: 269cead3-83d6-4274-ea22-08df5f7059ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261026121527099003|261022075727099003|261022113327099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4JXNCH+QYg4NUZ8X7lVeMlbqew6v3jbvuroz3teWLq2S8fTtRcS06+hr+N/E9VKXBJeIeGIXooEUYBJL7hI/l+RtzxbDGKV3n5XrlG0Q938sGndwAH4nUKuZsmHz17Q56OiLKDxO8GODTPoog9II76bluHnfrzwixp0DXbVNNu80UPRRPV6c6a1jua7JYfPQAJMbWIeUN0iToC0p/9PKYlt51Qq98u8hKPuHdApQIpNPil8In9X0YE2/hw/WxW13fzrsM9Sg39WtRClJDKgQAO7z/4FJX6XxbbEF3mhV8IhdTY6DGMkD6F08+TxcgIvsALGaxNpp2iYi78MjgOUvOqH/8sx5yz6fzyZfNP3yVsXNZkSWmRGap8xqQoTqX9JMNgiYeF3ZLYDgW0lFx1DsGh2x8jCUoagIPgBD7iWNrSFzc9zCoflzhPCPgGnNHhLgzUsqaAHOIgbf3o6uxSxsd1xeQLImvI+wzUbbPTkDJwc/nJtCiM6dIU9Mt4dUdP6hK1aZXBn+HBYBe9IWT9w1L/OHfpMH0/XhNDAtFGvUZgwavvOqOE/ztu014l+J9vvKV/sj62Yn7zMFQdoeiKctgVTwCenbUkUlpzHgnPupF8kno5Bs0593HvxL8IpSur1UFGdottoDukhwUz0fkoehSu+n9JrXNLcdQaMO0b5o69AsZXdsAHiKecF6pOqcoDthqXsjDAE7g5H8abD/lItrZQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022113327099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dgu/90W+aToKcs7pwHY3hCvBlVJApPvy0DNFQUyFoxGuBnoxe3bIXE2NLLzb+EOqh8E59i8WpJuP7m3ukzS7XDTpO0lNBvqGhPccZxKPboG05w7fR3H2xxPta8xDFJt6Pf6ORu30fMHEti+sqDq01nMmo+7dfEXKNp4tcHwmcZ7JNpdiPEvMpE0QGXYyjy4inkSvkUFFFEUITn1e7ji2iFCRimjO6QcDOiF0j0wC8RK5aZZEf9+oIQxWME8Hs1nk5rH/MI5UM//pSuHQ+CzX15xvnmd5NyclfNrU8/yweMBH6UsD/bhW/anbTHGKVRvOaSM6SrHHCqJyp7nSJ4Y05+BnTlcDnwu5JC45Q7CuiJfORc9+shVw6slC4/WIisaF1BAPOoagvEYY+jR037jPpHiP1KgYdQaBUjrRqMzkpCu4rEvEQcVoJsu3vdLZCm4k
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:40:25.4919 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 269cead3-83d6-4274-ea22-08df5f7059ba
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB9049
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VFs are limited to MP1_SMN_C2PMSG_42 arg register.

Signed-off-by: Victor Skvortsov <victor.skvortsov@amd.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
index 330e9603e14e..0afce8d46663 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
@@ -2566,7 +2566,7 @@ static void smu_v15_0_8_init_msg_ctl(struct smu_context *smu,
 	ctl->config.arg_regs[1] = SOC15_REG_OFFSET(MP1, 0, regMP1_SMN_C2PMSG_43);
 	ctl->config.arg_regs[2] = SOC15_REG_OFFSET(MP1, 0, regMP1_SMN_C2PMSG_44);
 	ctl->config.arg_regs[3] = SOC15_REG_OFFSET(MP1, 0, regMP1_SMN_C2PMSG_45);
-	ctl->config.num_arg_regs = 4;
+	ctl->config.num_arg_regs = amdgpu_sriov_vf(adev) ? 1 : 4;
 	ctl->ops = &smu_msg_v1_ops;
 	ctl->default_timeout = adev->usec_timeout * 20;
 	ctl->message_map = message_map;
-- 
2.34.1

