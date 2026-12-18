Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44909606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SnsEVfNr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1AAC10F23F;
	Fri, 18 Dec 2026 17:51:16 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012065.outbound.protection.outlook.com
 [40.107.200.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F254310F23F
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:51:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VhdOBD11pJzd8+hDMaNKM7d5Yi9dMYrEk+KsNuyv1Mr6PtafOv9zx1tA5vqJJwM2qhBjenrVXg7d9E0oRYfcD8mdu+RvCZ6DT36CFLwUnFBKXnvvT1xhm/JGUDMYahlFBjzlGSsyKBBna6e1qvWZkG+WL2KdlxV/h0oRqTVSlPwG9ciMHkGC9Hl1OZ6E/8TUnm7NBsZZqF8/nk7kaPlNOEILX+btS2s1ZvAtKSmvW8hn/ssWkAo32CQNMqsggNppEL/F9F3dn+w6ZIYWvv6oI60C0912KHQbkhIgRwdT0oeAYqbGmvg2i33xi8XcqAWFzpa3CfG2+JYvrJ6AymNtyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3iMx1hVB8BRUwhN3CO2LIJRMuRyp79/6zQmonmRbc7w=;
 b=RdABJ/wVJCFZlFdW7kv8cFxftB0fK6Wgwmm3r2WSL6HOvfXteRKal16jxJZ6m6KHrWtXvH81tUZXnLD17G8rZEZExDvz3zGZ7xuWJAv42ycm9ABW2mQd4MLw2ipNAL3o/kW9bp0AbvaOHu1Zc5JKCuFN6soqHaiUiupfOKTEnbXIPLmMxbvojXzNgHrQ5JxffrKcFm482J1zwW1GGda6SPXj8+lONVqriK+FdF2cki3cTpf05ylSI+Js/ZuErsfzL0OZ1mIkStXTK+OkIU45d39vQnAGace38huhyE2RQj1FVwym9fo4u7QAfHpApS7U5BL1cE2mPiB16Z3l9325IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3iMx1hVB8BRUwhN3CO2LIJRMuRyp79/6zQmonmRbc7w=;
 b=SnsEVfNrh9uAbbUMpauPlOL8VYh0gNkooIKCb1T29VzSpCWfjeaMzg4YjghqR3tqf/PpP8Bl+qpR/VX4gQT6QnDRJLGr8C0YDVIAVnYacdkaIw7vBKPJtkbmGOjVWP1g8FIVhnXC7/wVnECDctMb6yYSrVJI/6iN/G1aQ7D2t6E=
Received: from DM6PR08CA0079.namprd08.prod.outlook.com (2603:10b6:5:80::21) by
 BL1PR12MB5755.namprd12.prod.outlook.com (2603:10b6:208:392::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 17:51:04 +0000
Received: from DS1PEPF00053453.namprd04.prod.outlook.com
 (2603:10b6:5:80:cafe::8a) by DM6PR08CA0079.outlook.office365.com
 (2603:10b6:5:80::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:51:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS1PEPF00053453.mail.protection.outlook.com (10.167.23.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:51:04 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:51:03 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: Julian Braha <julianbraha@gmail.com>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v2] drm/amd/display: cleanup dead dcn10_dwb.c
Date: Fri, 18 Dec 2026 12:50:44 -0500
Message-ID: <20261218175044.33305-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214-my-patch-v2-v2-1-ec8d51724b06@gmail.com>
References: <20261214-my-patch-v2-v2-1-ec8d51724b06@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053453:EE_|BL1PR12MB5755:EE_
X-MS-Office365-Filtering-Correlation-Id: 21d7ca8b-0b85-4bf5-8349-08df5d2f7c67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: he6KbX4vVENtr8aScZ6+1INizQkJpZowjAS0vh9JSxGRXLglUXtGBz2gKcseF2Tn056NNQ3RI55Eb131r8Uka21VS3Re9JksT2l3kZVNOOX7RL0ufXc/CB408aQTQnIS+9U/iwCvJXgoDEWlplWQo8Ml116SQjYbgcETszjPIcFSqunv6PuFhhbrCLBky0R69jaf3ZkvP0GmEioaIJcyEoBjMRRTABs9zvsVvoANNcb0fbIzmg15PEE+z8wf/eOyhICAZ8WgL2y1epmscMR/gvuSeG3tqZtNjS7sah8tfZ2EKtr/gclc/lsbTTSCgU0+AsLWRv4UBISXFBBwQn5X0Q3S7GbZm8BdZyBl11eLGPPQyXiYPfa1DvXlL5FCXEbduWUxtdjwDVivj7Z9ussnndNvDHpiYihqgN5zCdtpGfVpi13cUPpfWDb90OBjbvgym1bscydQlJIi8gEDKiyqZ3qmMDDIBriHBeSZwOEDGI+aA1laxzEDOF9ktLKPn2pfRBoZwvS2NveaAi9I0eRg7AFRegAhTD93xqbTdPla0bvcPdVx2YGEhTRx6Z9B8j6T9isvL4ci0/AOIfDt63j0JpFfnsCt9zEILoFBbewmRheQd9TFF19Zsv1x/y/wV0oxgAVEItmx+dPjfEdxsC0Mk9b5aku9plKh+G18RhOBxR8VHjWJ+lmRq1rUmUdJXv5V51+9+YouUJmL8dcEtWcwxw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DBsCupAgIrsJoxIetFsD9kdMT62eUUz9hVZL5Lwfu8JVr+FhMngsmnNDs1rNAjd8g8RTwQFYsVV2r42X/13kBc6/wGZHkPA3D3/c2/LrBtBYOAxHKdl5Ybbw1+lrEAiEHcxWQvYf5atMxyqzicXaO5HShJN8+vHOS9xHV9bSSjKIZCLL4VSws2ZbLYDi1Vzux0PRKxPOdmA5UKNXa3o/22aTHSDycPGRuc33IV7pdA2Y4UpW3q6cDvLV/mnkOCAu+v/SOKdMPbr/orFun/JJXFRA27+9tgRwOZGUydQveLtOqlbfRO5X06SNuWYs3tsvdcOPSz07s3EYlpMiT4n5FsNWu/WvfDI8LkqxFnOSyid4cExK8dV7R+ye/g4blIR5o/A9wXDUGDzqhLh8anzQ5X18yYUkrb4OzlEZ4Qm/c3yagvkrxvx8eUnIrzVnz+fN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:51:04.0356 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21d7ca8b-0b85-4bf5-8349-08df5d2f7c67
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053453.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5755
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julian,

Thanks for the v2. We are including v1 in this week's DC promotion. The
additional changes in v2 (removing dcn10_dwb.h and its include in
dcn10_resource.c) are already covered by another patch in the promotion
candidate, "drm/amd/display: Remove unused dcn10_dwb.h".
