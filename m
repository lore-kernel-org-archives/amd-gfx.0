Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F626606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 11:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=na7oFrXl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1395210E850;
	Mon,  7 Dec 2026 11:16:16 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8A3510F1F2
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 11:16:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HwYOm8P7CDS0JIlfMtV8kYhqKOsCIfQ1A7xQmFFq461WwjM/bd9aDX53iW3OzzeWhjEG5FQYi449Ra6u6HLyFCnPF1kR3O2H8C+gdCtx6VJ6URpmcWB8MI8QZGnPOuW+VGbkuSb4UdGS0jSqbv8qwyio4q5cje45PHmJy9CvIHOp+AFTyn/jPU5lBhSe8YCdB2KlW96Th6ygVe+DUGOFJ3X5LO+20QBDOaBXAz5muVBJsTgSjmCS/YikoEEEZij4L7j+xdX00yXBCH16IwIiYdYjbTNdiQbc4Y+uo2KP6pKUaaJ4Y5nb677FBHmeijEIdAPl6xtyFje+o0T3BQZbgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EodFFHIaYvx0fZIXBcmSn9uHWeOk/xOsWLL8k+HgqXo=;
 b=RfoAyZAiWIzWG5khxnHUX1qvBcPadjyOFA7Xo3gidsioZSIumDO65/f+iJTLrB7aRedrjP6h4D2THB+/p6zAqfjxbjqYFfWYx/ZU/jmwWeauiPK72+Dc2hQ8/zGiY9/gWnjDeZfWd+pyHOb9AuOa6hkNHVSA/pjYCVCU3oZ4195h6QIF/iisDAltxoVK5sustnF7L1SqD8gsuEiycvJ2DkVJpONqvlXHuI063adJAAklS4rlVKL04mdK7wbcptOhWLNy20PlL1oz5NYCFFyeaACJI+7kzqwWbTNTWJKtJ3Ee4QXcUnvu+YPhgnFf4IOp6FN17oV8apVkF37LBWyu9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EodFFHIaYvx0fZIXBcmSn9uHWeOk/xOsWLL8k+HgqXo=;
 b=na7oFrXl74dZ2NTTLWymG4PtcXE1fED5gdK7CU0hCD9AXWhZHXUw8yKZwNVnBiOBvWIjC8OmhP53s7kudmQDw1kq1DELp2pfVOKWSy6WK+YSCYBDIYg/aFHKbRexrQ+XKE7KBtqmrcRuURx8NmLXvHx9pOCLKsWxPRmUl1WuZi8=
Received: from PH7P220CA0159.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::28)
 by LY0PR12MB782425.namprd12.prod.outlook.com (2603:10b6:404:22d::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:16:05 +0000
Received: from CY7PEPF000000EC.namprd04.prod.outlook.com
 (2603:10b6:510:33b:cafe::76) by PH7P220CA0159.outlook.office365.com
 (2603:10b6:510:33b::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 11:16:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000EC.mail.protection.outlook.com (10.167.247.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 11:16:04 +0000
Received: from satya-SPLINTER.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 05:16:01 -0600
From: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Lijo.Lazar@amd.com>, <Kevin.Wang@amd.com>, <Christian.Koenig@amd.com>,
 <Satyanarayana.Yandapalli@amd.com>
CC: <Priya.Hosur@amd.com>, <Pratik.Vishwakarma@amd.com>,
 <Veerabadhran.Gopalakrishnan@amd.com>
Subject: [PATCH v2 0/1] drm/amd/pm: report FCLK levels on SMU v13.0.5
Date: Mon, 7 Dec 2026 16:45:31 +0530
Message-ID: <cover.1796639944.git.Satyanarayana.Yandapalli@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EC:EE_|LY0PR12MB782425:EE_
X-MS-Office365-Filtering-Correlation-Id: 382e048a-ce09-428d-415c-08df54537ba9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: t96YRDkzHAg33414HHyd5fgvpheYpS17AVbnyR1x3FA9TQ8XmnmehH1s18XGWJPrPFYL5/Ee9g4avM17SZPKAWBozaXonmbgOkdJx46fVt7XaQS+bMnEuEXFu+Hmgo+P8vnWJtyez+sRRZPBUNgGXQ/1njQQUJ6v2IL2ChQlBOHcJsxNz2Wz1t2FPkhLVhGdzxhAnUCbXVH4UXYx9jzsTIf+iyYyf2KTdeM6un1zLDJqPUJWpRYJk2R9ibEym0d/4I+gcOBMY4ECc+YjYvbxUetI9sS+ZHz7hE++I0TlzBpuFapkcyHiNVMXXLDDw7EdYEQYsbLVJbaQVTq/XcH23/9BdoRll3vTfnAuGWljvNlycK9zMV67dHnhKY38Z0DmaLVnErbAj9yO876ot6BntTUguCJsoc3QmqaA/4M30gZwbkz9KGzln4oSXynDur53r0b5DsQ0dqGvF/+iTCGd59W7xP6jguS7yX14PzJicNXW42IeoyWoaUiaSB6C6PfTi3zF68abFWB/LH7982etAIXhF3+4ZMatrJj9k8JcOqHcBHKp8+f5SDIpYA20VshPc+f16Yx/Lw6oRormKzna2/tePnmrKhjyIevu9as3fWAnCnckftJExaJvVxVaxEV1K1bC8FgpnTY3dkaf8ntaOfGZcep2gYhcXEVA7Wp6ZEU=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dHKDRJKVfr4nJ1AqUtnU2eE5/MAM0qg0VeyTojknt7SwU3qso5DiiSTY/g9VEoKgSAEjCt6cvOt881zJJkniqEl2VKWg9lXYw+b33MnyD91g4c0Lr3Dq6rUdqCqirboM+A5dB7jckR8gE1NBl2/DkLToqXkZwYH0qL6YUFATgEvXR0tFB2Gfh+C1PVyWovobnVtKT/mACj02WA9hE2S14bK5mRSi7j9TpQkG3qbmV6hN3GyCMmI62RJygUXCCox3BBsdLVZJnuhhbtHAnsf8zZaGrzTeFqhr8Gb6KfGMhgLD9yPaCMUkYBnUnbdzK6cCRLlRcz8m5u5WE/bnBpYrBNWBG5XpwSNJxJy90nR67swvPud1smylrQ9rE6wz19kyQsfXWUSJ6U5nSRcCR+TtG45uty15lp9WQDf4StfSy1dwCp6w94A7ZqWC4P3u6CH7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:16:04.2767 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 382e048a-ce09-428d-415c-08df54537ba9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000EC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB782425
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SMU v13.0.5 does not expose current FCLK through SmuMetrics, but the
DF P-state table contains paired MEMCLK and FCLK values. This patch
uses that table to provide FCLK reporting through pp_dpm_fclk.

On the test system, the DF table contained:

  MEMCLK     FCLK
  2400 MHz   1800 MHz
  2400 MHz   1800 MHz
  1000 MHz    500 MHz

Testing at idle and under load showed inferred FCLK values of 500 MHz
and 1800 MHz for MEMCLK values of 1000 MHz and 2400 MHz, respectively.

v2:
  - Report FCLK levels instead of returning -EOPNOTSUPP.
  - Infer the current FCLK from the matching MEMCLK entry.
  - Leave the active level unmarked if the mapping is missing or ambiguous.

v1:
  - Return -EOPNOTSUPP for pp_dpm_fclk instead of an empty result,
    since current FCLK is not exposed through SmuMetrics.
  - Link: https://lore.kernel.org/all/cover.1795606828.git.Satyanarayana.Yandapalli@amd.com/

Satyanarayana Yandapalli (1):
  drm/amd/pm: report FCLK levels on SMU v13.0.5

 .../drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c  | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)

-- 
2.53.0

