Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B8E606A32D
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1gJkaMbb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0411112E1D;
	Fri,  4 Dec 2026 10:53:25 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013055.outbound.protection.outlook.com
 [40.107.201.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11379112E1D
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:53:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E7iuXCLQy4Pp2fklOfQrhPkQd4mggaJyX5H6G37dWfYFImw8PA5oN0bLawzAkekgIZUbHXH8D8BXy+9M8up1J/Z5YmNHwk4776zfQZWHRooEDeSxYBJqRrBMI1Pz1wjxT85sKJpe3pSev48/ZA9ekVcO+E4bvjB6T6i9vOAVIx1jGbb1q819kDwia6WFZHukhaugZH6OXBK4WDU7ExWVP74qYV/ktrMFAbnrgfkD5jbP4B2/qvsTvm8OdeHfyMJy1/qMT7Yq97MNHloCiBUX9mr1/btQ7SM5qrsZOkA/zPadyDZ2jqHXEUFnq8wtiH168u61yRIgUINCZ3ThbY3NQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QTpWo4dVgFF5J7BDCEkCrqwdyc/yeGIAXO+gHyEE/xc=;
 b=JCiHrqmRu43Lzeu6JBRC00ngAeVU/fLemEu8JjYco8q+ExU5hbYiA4DaDDYnlZT5ARSG7UTcGkcvS9t+2kLl/qa5VBHWv35dXj9yObdOAZ6bNX+3KcGM8mWUV8OpBb37iRvoHLE0C4FOv0F0L06Dss8fJuEuQ0Z1gferBBbBKqVkEH22HPIdWkGFNNq49Q0xf+q1FN2Jyym/Xo87CQ2y0hQSojA1IFi1c7lyUN0iawqis9F031wY87jlMaOTqVWWJ/hYvBsByO4F2gzp2Ggq+Jk+z+aJeLaF2n2uh6Exhxi5BqqFO11X+N+UtUv/m817Chyd8UZKj/SNQu2Uea1PTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QTpWo4dVgFF5J7BDCEkCrqwdyc/yeGIAXO+gHyEE/xc=;
 b=1gJkaMbbmLTIP+y2NxbQVDIWIax4xrzx1IZs5M1kr3PPK+Irh35rHMW/mP1SmQbSpMcvnweycdVj+jQUmUhBlIyu9sU2tcqaQjimNYO+ARxRKZNlIccLKamct55Yc31tX1RG1SPo1kF7T8Opo4rq4l1mirnpLljGKlDDB1fXzDc=
Received: from SJ2P221CA0005.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::17)
 by SA1PR12MB7151.namprd12.prod.outlook.com (2603:10b6:806:2b1::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:53:15 +0000
Received: from PH4PEPF0000B60D.namprd21.prod.outlook.com
 (2603:10b6:a03:5db:cafe::9a) by SJ2P221CA0005.outlook.office365.com
 (2603:10b6:a03:5db::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:53:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60D.mail.protection.outlook.com (10.167.243.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 10:53:15 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:14 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:14 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:53:13 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 07/34] drm/amd/sriov: skip display blocks on PF host
Date: Fri, 4 Dec 2026 18:53:07 +0800
Message-ID: <76c077d65af73e410f0fd1e44d79ab7e650c3f78.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60D:EE_|SA1PR12MB7151:EE_
X-MS-Office365-Filtering-Correlation-Id: 6709fede-0efd-44ca-bf4a-08df51f4cc58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: UVhLJY0xqo56ZHym5fL0tgDna1XIZQXMw7ngo4xp02gK2HkVxvGZzW27EzdU8fTbwPBVvw05R2VYMqmzNbvWmPtwcJdNipilNwqSaQY2+1ZNlQ7eJQp1vKeckH6CSlRT6Fc7pTUPnX1Z/ztMhs+sd9b23/3gGm3HQocWAMn+eZ8Db+0mzXo0z5NU0dc4/SfFt1eDrpyDN4eH4aqYDlpnAGSjPl5dk3RtoObmS+sULHOp+9XlfNHnLap6xlQdFCl7VS+ncszFNh/xyAi0ueK9oQ6+yIJ/B/UcRnUQFUjct//+vUyxJ993VuD1p/4AHVtjvxVXnWF88ERxGlPFjyKGKi5FukQ0pm613YldtAZ1jM2bkpr1xA8sfcXvvOu8ft5qOT1eoqhWvlkiEkyYncDmr+basuQdC2xqJ/bTTHQobc0kSQSQ6QseEvPHr4d1szTeDAfZyd0+4oV+iyl5eOkrsHxu9ap6KiwWh+YBLGJkrMV1647RDGe42eGNGY2eK+Bl85jBsEH6ZwWoeOkTdiTikQJtu5DSpENLmGo9Okcxd39b5uiZK0eT5oZdH9um7cQXMSxBCYDizHvAoxFS5OU4qib3IH4pVuy9XGz8HIL/z/NxzjufIQD8IQqh/SmUoKQmOXX41JO2qUudYv2w5gCLQtN4EwegdmC+Enxsr980x+JjJsCodmL3jwZ0eS8Z3xHqavEcFc55h+cFHb3Mvg7ULg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Yh32ZnEFCbKGgLb6exKh3OvcQ/tYl1yUZpmhav1j+/DnIq29eJlQ78UjifQV6p61rMXUT2BDVynIhwG4bBKWVWQvBPUYcv7ksmaEaETa7Ef3G8lx59m+7qNiVIZvgUI6gy8SnQuWdabSYSBo83k/hgHqvMR2Wrc5pNxF3GaRISJ8Tl0hj6gpIpL+if3rNEpG3VcYv0g21X5FDJgjuPrVJ4JVVglw9mpWH/RwBTQyYDLXGoInGm0j1fPMeNknqO6G4jb32fHPnirG5AhokTno2XboOVQ69MhVoZKJVgYvsfNK72RnWRlrzyPEZM/yGscFBUIV1u0Pc/0kIlsnwxRYPVj0rfTMDgsCmjNFKa6V2/PUZcU868Ct0eeXKXA1ZU89PlZFq54/xNozyK37sS/uk5A+ABzUqtW5LbsgmCJrE//ois4LFiYvwlAN3qYMcJ4q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:53:15.1411 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6709fede-0efd-44ca-bf4a-08df51f4cc58
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7151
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Skip display IP block registration on SR-IOV PF hosts.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index fceade734a64..7b90c5d9ab70 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -4116,9 +4116,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 			return r;
 	}
 
-	r = amdgpu_discovery_set_display_ip_blocks(adev);
-	if (r)
-		return r;
+	if (!amdgpu_sriov_pf(adev)) {
+		r = amdgpu_discovery_set_display_ip_blocks(adev);
+		if (r)
+			return r;
+	}
 
 	r = amdgpu_discovery_set_gc_ip_blocks(adev);
 	if (r)
-- 
2.34.1

