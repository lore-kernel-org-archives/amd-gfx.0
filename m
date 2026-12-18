Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05419606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5trWjDqb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 958AD113862;
	Fri, 18 Dec 2026 17:50:51 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012030.outbound.protection.outlook.com
 [40.107.200.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3B1F10F23F
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:50:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mCTs8rQneBAmiLnD+1HHBZdEY/fcVbcV++HWRSfV89dBlNx0evlAd7+BYM6KM/m4tLEMP+KTV46QJeqI6DbRjguIU/JgubJXUCYrsaLKjQ5mZZ5BKLx3Oolq47Gz8AyfKH/66lLN5P7R/V1FJnN4n8glV6ZHESGltc23H5hmtT3F0lBOfbXEnPspkS3XOKqQideaKDUnZfjymwPkTtks++TS7/gHO56Cin6njwcQtCPiPaMF65/NiW+7GYmxvDHa4SWyNih6AhMv0o28dq3NHOCFqJPHQkqDrs0OsemJfLSseFmS6Wq5rEvhBte9F5IpcJhLZ/Zz5eeo4drnBSqYEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=gYqGeXIs2ykEk1x+cYNk6k6iwRJopqd12w5tL8GHX30L0m6WGFqDut+SjqQ9mkGWY7j3A6oRshJrJwmuF6r0lr3btwdqqn83P7HNEOssP/H4Ll8nYXgiFernRbxrq9nWZOxDX1cI3ZjVX0giz0+6JBoU2bV05613sWtNG5o4g6vYEWTYFYm2Q+H9kBQZ1fIzwPUN5SdM0UMpE9k6yP5Hn8dOmtQMKvA6CGczJiD7lYylk7D8GZWIbUBIJ2Gv2WWrB+IN5jp8WG25+Pm2n+C1NQMhjQ4eQpS/a/K8+ddviSu6zSHqK7Y8jDFo5iyq7ZZsB2bphChjaHNMIB63eHNDrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=5trWjDqb00x2RmkzmIVuDgjcwcW0zb+tGV+YdQqfM2aHhTbnrREKJXTKDxefvaaSu1Z/+mWXZasZNDmmTU8c2F2GrcRh4uS11c+G6bZxYUhd8KMser5IixCZ9SGnzpm5W74qZdgMq6H8aVX4Uqd++3AICDjbNxg/TP+/0OoNUPM=
Received: from CH3P220CA0033.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:13b::26)
 by MW4PR12MB6681.namprd12.prod.outlook.com (2603:10b6:303:1e1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 17:50:39 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:13b:cafe::19) by CH3P220CA0033.outlook.office365.com
 (2603:10b6:610:13b::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:50:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:50:39 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:50:38 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: Julian Braha <julianbraha@gmail.com>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH] drm/amd/display: cleanup dead dcn10_dwb.c
Date: Fri, 18 Dec 2026 12:50:01 -0500
Message-ID: <20261218175001.33281-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210133822.555802-1-julianbraha@gmail.com>
References: <20261210133822.555802-1-julianbraha@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|MW4PR12MB6681:EE_
X-MS-Office365-Filtering-Correlation-Id: d3150d93-32c8-4056-4692-08df5d2f6d91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|22082099003|18002099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ercRn9NUKkVkIbkaBhiwCLcQtPfGzrGhfH2azuHyInkju58/5uJtNty95RJrk9bf/OSQx9dSlRLsVjZ8wW4gh9G+wlBgqeBuI6MBhXmomhbUj3XsXM9ZNk9N+T1FtVVCaXf/yr+CXFJ9s4wQIl9a8xukWuqltu00TkOb6i/eq8aNyNIaLybxsYyRzkL/Lhnym5dIp7kbMGihBVD3LNtEQehe98WnbTfiOxDwo25zf7G08GGnbPOzlCULzZEj+miA7DgJ6ekrWp3CNlHHhA2LdsaCDmzYrrH/GiGoRoCluLpycBIBIbZz71dLcDWnJBW6Xy9GmqxhidjR8xTKgB5CKIhQoqtjihFdlKP7m3KBeZtAlgh0kP259iJpFO1cB1bUvmBs5PgWPbXaj/o6amghciGabuEoqdZQieeF+T2fjj5xt1CzOQG4GnV3TJjd8+rKS7RQrTO0rmQVEJWUNecZVh5j0xbHg4HmXYpmX/Jx953UEcu+hiHmqod6RhkVZAdLOk/t3/g43YX3zvQlkxdXPnlPQ1V7k1ZYzfdKSOhN0z22yYqAzkDXqVL6O0o0h3g3PYbSZebY0wqxtOaXJ1HryKasMaSuF6Ijc1EL2dsZZWuempvhmvvguskCQCziG0uu7PKEK9E0/KtK/abFQBXlShLj7fSC/cqw6Klgi6PqCbWj0Mr85ssYdHJfe6OJOQxLIhX+WhSbaJETmBBy0HZPbw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 58QsNMKsRFQA+bcNy574zziairEF1VQAofMHK8N+i7ZATYIwOLP4aM0yRZTVikgMV4v80Fgn0PiTiVEDLkjZ3kC1u+vz8lXIvrqIyOHT6gcPKUFOEyP1vb8kj1S3tHa3nQmaZ1UvPOl1aIu7bZvaTujICbCPpcpa3npinE2ZMxsJpwPeXU1AAnaOyU7uovvofcFKs/Z8y8Ey3IT9tpveQ7LG9cji4Dy9ZaHb5sJf3nCLcPoxnNUzM31E/Jkq8q0FUWS45dZiuYoB/K83C4U+hUxiISysq9nGFNjp3T3D+rHV9zO7mGX33TNAf8yXyeX7sdpAIaWQFLVfGqdgyIUwI2BMv4n/JlAL0EArt6XLGdlBeY2FGZ1lVIMR4jTC05i8JD/cK9xIeLsQMjJEYanqT4oHbjB+XGsGw8nCwo4iY9Vp1ldat06saCKFvS3SjyFC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:50:39.1728 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d3150d93-32c8-4056-4692-08df5d2f6d91
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6681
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
