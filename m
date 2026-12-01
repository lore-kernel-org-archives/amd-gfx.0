Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1564C606A334
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 07:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x/rcosWU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B080A10F354;
	Tue,  1 Dec 2026 07:45:21 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012002.outbound.protection.outlook.com
 [40.107.200.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EED7410F0FF
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 07:45:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nyvdXw32xrR64syvh3I8mF5N+WROczQeJ+Pzt/iuxqpxZ7PJ6EximlHsgURu0XDkK6Jjgtya/iPV7m0huFnWeoVXSD8ASK83gCMKQIyRJ/5ISfvkFwjwVbsF1Qp1jllrG11F9OnkJmWCm2gf5z9orinuhVVbcaHS3iXe87Hp4jdDl5rgxauGeAaG3j8Iba3y1bSJ+jrsDkdDERHytDljGwqxz6ZvCkf2VRAiwMd0YYIPCAE5a/vTao/AifoUmDjxYCYRGKmcsFfe/iHfwaN+TO2dkZwT7bvr9rPAy+01acxdor3CXSeV5j+f10pfprxMPJqOfdtBzRuRh6hkVE/HrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7JZu8c/4S0bhKk9Wt0xvEANHPOqi40fBKCJ+DwfhWBs=;
 b=f5P23tSV6qBeHPAzbg0JfxjWiSEMLfLPlFY/ayO5kV5arfaj4vhkaRTcHO8reZGEj+zoL+KKinXafq3uNio/oGo6FPP5sjjpbFq9+EvwMi0u9B6IwXjPmpJCSEC7sa7AO4dmx7boxmqCw2TYzecy9oF7/vO7Lw2KPrMuq3XIBLQ04q/OO9W6lBK4eutRzExSG6X7XC65ifrIPa9QWiKiSsdxsHZJZppg28Z26TilWoM3QWEb3GvxzQgbifjOHuLcXVXrLdy/i/yQAYvcfyQMgUAAajwou5LvNGyboxlYdjNSdvmD4dRMY+3m2BsiNSTEJNkwxLqlbADKLPT5wpN7/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7JZu8c/4S0bhKk9Wt0xvEANHPOqi40fBKCJ+DwfhWBs=;
 b=x/rcosWUaXZfVnBdP/UM4kcseQ9l3zhTZPxR7vc/Pz+OrHmx+1CZbA20tK0OgTTstxoc+kbeUtiVNNZDhjED9F+RbxTH2qhXN+CwKKM+Fz89qplZmiWskti5YmNmzc3kP4LOfAjMFYQXV6KmDY2wqay/jxCt7JhfvnG5sfy92EU=
Received: from PH8P220CA0048.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:2d9::25)
 by EAYPR12MB964616.namprd12.prod.outlook.com (2603:10b6:303:2ff::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:45:12 +0000
Received: from SJ1PEPF000023D0.namprd02.prod.outlook.com
 (2603:10b6:510:2d9:cafe::90) by PH8P220CA0048.outlook.office365.com
 (2603:10b6:510:2d9::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 07:45:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000023D0.mail.protection.outlook.com (10.167.244.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 07:45:12 +0000
Received: from marui-Super-Server.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 01:45:04 -0600
From: Heng Zhou <Heng.Zhou@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Lijo.Lazar@amd.com>, <Christian.Koenig@amd.com>, <Emily.Deng@amd.com>,
 <Victor.Zhao@amd.com>, <Felix.Kuehling@amd.com>, <phasta@kernel.org>,
 <HaiJun.Chang@amd.com>, <Heng.Zhou@amd.com>, <James.Zhu@amd.com>,
 <Tiantian.Zhang@amd.com>
Subject: Re: [PATCH] drm/amdkfd: rebuild CWSR trap buffers after hibernation
Date: Tue, 1 Dec 2026 15:44:50 +0800
Message-ID: <20261201074450.324480-1-Heng.Zhou@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123095605.162656-1-Heng.Zhou@amd.com>
References: <20261123095605.162656-1-Heng.Zhou@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000023D0:EE_|EAYPR12MB964616:EE_
X-MS-Office365-Filtering-Correlation-Id: b5e7d78e-85ce-4207-96cf-08df4f7f07e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|30052699003|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: 0wRaSiM1YCzOGqVe7p3FfA8XuOV1ub0hKRn2hVklrs+M5rrMddRrsnwmfqQtkgsAekepUsNb5CK+ANBHCKtchLixVWJUd/8A1ul+eJ9D0HRjlI377acAMLL/kpQko1xRgUVvobbi0zTsWhozxWAQ+pEuaU/ITONcnM2G/a2UzQjhw1Lc95i9JsjPUGqB69/Ixd2xl10A2p8dgfV5RriDTkBIisFT/7+WDQHnqLPTeQ4qPz0D78AvHNt1J0nBKT9XwiwAvWzE9ieumZwW8Gp//Fcv2GDIt2hNsY+LI8b08r9Cvu5he9zhemfml9CfCbGjrp6frstn/NFIfTVAhdFMcrP/PBevI7a9odYERHAo+Z3npVPqk/qcB1UBzPsw41kpoiCcfHbGuNmT04SEu9yYcgLAWPixDEbXx9tNiBDiKpvLw9orNMYK0s/4Fn9R6tpi55g9dFfJiJV7CV5jX3zOv+YPdNzRe4Rg5VXroIsitfdsaxqh42wjC4J00EMDvAu+rC+QbgF+96FXRNGXhV2kbfeu4MT9sWY9YbnQq9DCD+eImMz817yfXs0nDPoJxrlY+ML5C0WSJcVxBbVserHEzHpUTnOG0MK2vTp7SvvdmfOMBIDYb6q/lUL46RHxvXRCk4an5YzEfxOoII9DXHECSjFhU3PR79fyLi1ZJFC5+Ko2kJCSiZ6cExNtgmK6MlYZc1Cg8hkmCA3qAGro4xx21g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(30052699003)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XN7b2CMpmAElAfqKRDUqgCqkvy3OCuX5yBGzn1zxz+36Hk1ZpRc0tCE/0NlmvPanHIspw0RMYBu5bUoz5Bg2HNw9BS0t7gwR/rpbcS4MRVLsovLdzbOWJdtRSynefb3Yx2FQkTA6DObT1FvSCumPXD0jh6kTyrnFkNH9q36fK8pvR/lEZMqvnrbRp1NCCtKDKGBuYREJORtXvZHB6hW6TQbx9yf/2C7Q5N9uzfKSlYejkB6jYZ7GHKW3hk9+tmj/A3W0wXaQQ6dc26F772GnkIy+qpdPhhSZWemT0jfEE4hZ7cFqgLy2OiYLp5L9QzKQyyMgozAIHp0lqHNKKeTZGV7eYNv/jJVEKVDQimV72Qpvrdmc2OChcjpO0HMnx6u81QRdL5i3xNyBn6IPuLHQcIti0A2/MuAVdFQYtFYwtQiCKh61I8nBo0geQDSEOia9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:45:12.0463 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5e7d78e-85ce-4207-96cf-08df4f7f07e0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000023D0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB964616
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felix and all,

A quick follow-up on this patch. Could you take a look when you have a
chance? I'd especially appreciate feedback on whether rebuilding the
CWSR trap buffer before restoring the KFD process queues is the right
point in the S4 resume path.

In the S4 test with the patch, all 32 trap buffers matched their
pre-hibernation CRCs and TMA values after the rebuild. The HIP workload
continued without the SQ errors or queue preemption failures seen in
the baseline run.

Thanks,
Heng
