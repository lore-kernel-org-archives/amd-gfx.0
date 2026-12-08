Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71178606A334
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 05:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LGO55PNq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1934010E816;
	Tue,  8 Dec 2026 05:04:47 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013005.outbound.protection.outlook.com
 [40.107.201.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03BC210E816
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 05:04:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EKHw6knLimOlAbGV9pmV+X4JbKI7Vv69WPrO8KZnQ7T3R0PP3wiS9VPiB9Sb4+6Qoa5RlKJyHnWysYhbBQDMNUCfySxjxfMsSx3ISsVfTRlE/IrW+tnpI74DU/mEKZcZN7JU73iiadNGpIRqPySxquQcbd7DgVgBo9sHLmAtUQ3/CKoVpDI9SzliUUxoeY2+CBHAwYzxee/IrZi0HOtxz3SuZwil4ofkfk0GuNLG6iznEVf0XU4rYp+pPqvWbXRHybrX7eRTos4rSTy3PZFk8aAsuuPqhd1ALKd5TYlouKlvle/VNhZXUpam7UgXvCQYd0BpvBeDYnhrwplItSjmUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X4fz5JnmWTE+y5p2hYoJtps6ET+A9EaRtecDFDjzBJc=;
 b=NVR6XdohDG1pfvhrecJm0DyBers7P5YxHsOula0Yg4ffHYzEImQMzam+7fCks67SnkrzlKsqD5leAMagupDPg0J73aKy4fVMzE9gR7GCzT3PQp592TrjW83njI3XEACuNXbkIcVsmH+X63Pav/TlXZ6+ioESPk/0I7oyUaPkXHOsW7hv7sW++eiF1vhxRFE79A+78L18lX+qSlBBEnwfjU8JJeykEM19eia9En5+g0yrp503VnYV5VKl+7mTJuuIqC+s6b1yC7hXlGnO3SBcBoTbYtfssiYkxordWVcPj/+d9ow1NOPedFhDsTA10BqNPcamwdJIs3TwKJCmEpm8qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X4fz5JnmWTE+y5p2hYoJtps6ET+A9EaRtecDFDjzBJc=;
 b=LGO55PNqR1hVR1633gr8wYRIlCgxOYEuIF0K5O8k+RNsr6U23w0Qie2t3hwaT3f6DXoaG9aAGltadOPcV+flY0lnKgQSU7udjLZwjkRS8sp/QowJPNycMwz9lTRVjy6/Bc5Q6jMrtSNbPl7Gp398B/Mm1R6kLeu8NgQMELH8KTk=
Received: from BN9PR03CA0198.namprd03.prod.outlook.com (2603:10b6:408:f9::23)
 by SA1PR12MB6945.namprd12.prod.outlook.com (2603:10b6:806:24c::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:04:32 +0000
Received: from BN7PEPF00000095.namprd03.prod.outlook.com
 (2603:10b6:408:f9:cafe::50) by BN9PR03CA0198.outlook.office365.com
 (2603:10b6:408:f9::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 05:04:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF00000095.mail.protection.outlook.com (10.167.245.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:04:32 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 23:04:31 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 23:04:31 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 23:04:24 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>, Felix Kuehling <felix.kuehling@amd.com>, "Benjamin
 Welton" <benjamin.welton@amd.com>, Perry Yuan <perry.yuan@amd.com>
Subject: [PATCH v2 2/2] drm/amdkfd: Fix overlapping MQD update flags
Date: Tue, 8 Dec 2026 13:03:46 +0800
Message-ID: <20261208050422.2297455-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208050422.2297455-1-Jesse.Zhang@amd.com>
References: <20261208050422.2297455-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000095:EE_|SA1PR12MB6945:EE_
X-MS-Office365-Filtering-Correlation-Id: bae0c52c-353f-4c19-14c8-08df54e8bf20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|261028144727099003|56012099006|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261021123027099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: ayd/VqrlgBiaS59677UG4skDla1l3A8MhEHRjccaW9RhwwrxKI92P8svwMJnVPB7wU1YDL9flMXJXuZAAonkUndHlXJpKkVz+mU/3TLtTbFV46rLXWaPmU44YLwGc5s0n5jvB0ODSq3E08on0dAQPHk+Kb26GOMrdi2tOKOYKtYfcM8bk/HJ0Vi/1sU2AqaK8GEfW+WcY52xFbHEJZMQLDE9buXu+4+AJaAlUzvvJvCWIOTKAZN4DjxiOC2OMDLz61HIUKU0xHMPVpRXwjgHg48Sj0EeH8p38Pn/FUAjt1Eb5MZ8TzTTEQL+r5flUoz/le7i2fXwJyKuG3CNes/MZ2mJXJcG7/657NOAlrVFV8k+MqQdA0f5U1ldZWM8JXA4K5UG/Cjv7jPh/vpWnbNjyz03WYMtZksbG1zG80AkiTzDrN4SBaERHMZh5DoTY9aoiDzaEgjIziGkEQruGMXBuM+x+hRzxHwz3ZRP938VNodxdimwIxlZI9me2t9E7KNIHRDzDHHLmjRQb8gzLvDGs7rXk3cInNUUS+bFezwjI/ERoIxbAi6YAr7L5dJh1eVMwGaX6bpiqPs2w15r3fclRJ9HQooxOgxDO7KwCRLoZmYLQlOLUp7dUyjH0gb1E/AtY44nBMzW8MRNn+XZPpouuSUzNjwR96E8ks00yZ6Q8eeL+a7h/FsPyJ6GZbcXjHf2sI/dq+/io+FkXaeijqjoIQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(261028144727099003)(56012099006)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(10067099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3cfcalNdCffbdSgXQ/fY0DFzqWO/jt3jAWTguQ6VhnEyVX4i/E3xQQNxGM24BCCegMfuSJbGz8qblHpb1fTBWPnEE7y8luR4mL2t8fdflGDpx2JYE/emiwepxyENeq1B3gBBc3z/zM3EEcIGq8gGzVUacbdua4qaXv+5Aa7oj837hneOygpanm9XSz1f4/vgoaGiHQ/RBQv671CyWi7WdcZKCiQ5jbtJxd+oXeJ9RhMJwIqUaZKzHbKUkx5gP5jBZKX7DA2XmltcPzzk17D0KRmzdtG8IxCCDfbhqjqHPIvRGzvcjmBrIb9i92TuQbGF2Wp/oUAWdkJIMtlJQOuU8ymlGN01tBQc7oxYdyceUVqiYOVOru0ld6QKHpAGqRYMHMCM6N+Q3unfK7PO7olYragZguQzbnC1r8/kvABwT0n7kAIwe0B/IF8S38uUMYzV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:04:32.5154 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bae0c52c-353f-4c19-14c8-08df54e8bf20
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000095.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6945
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The perfcount flags have values 5 and 6. On GFX11, these match the
debug workaround bits, so enabling or disabling counters overwrites
the CU mask of an existing queue. Give each MQD update flag its own
bit.

v2: Use distinct bits for the perfcount flags.

Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")
Cc: Felix Kuehling <felix.kuehling@amd.com>
Cc: Benjamin Welton <benjamin.welton@amd.com>
Cc: Perry Yuan <perry.yuan@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index df6e31185b6d..076492f37621 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -566,11 +566,11 @@ struct queue_properties {
 			    !(q).is_suspended)
 
 enum mqd_update_flag {
-	UPDATE_FLAG_DBG_WA_ENABLE = 1,
-	UPDATE_FLAG_DBG_WA_DISABLE = 2,
-	UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
-	UPDATE_FLAG_PERFCOUNT_ENABLE = 5,
-	UPDATE_FLAG_PERFCOUNT_DISABLE = 6,
+	UPDATE_FLAG_DBG_WA_ENABLE = BIT(0),
+	UPDATE_FLAG_DBG_WA_DISABLE = BIT(1),
+	UPDATE_FLAG_IS_GWS = BIT(2), /* quirk for gfx9 IP */
+	UPDATE_FLAG_PERFCOUNT_ENABLE = BIT(3),
+	UPDATE_FLAG_PERFCOUNT_DISABLE = BIT(4),
 };
 
 struct mqd_update_info {
-- 
2.50.1

