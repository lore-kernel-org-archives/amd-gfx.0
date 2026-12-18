Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB0C606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TGa6vWFV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA99A10E8B2;
	Fri, 18 Dec 2026 17:49:31 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012059.outbound.protection.outlook.com [52.101.53.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2322A10E8B2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:49:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jncv4I6lodjFBJ3A9MzIfIY3GmGGGFXYYjG79o1IL8orr2CqgA+18NZtiT1lhp+tBigKSIaQh4WHJpjfWNkFq3P46mfat9cqoHO1jhuukpZXNWSXOwTVRFos0YHkthDwptSEpWoxQ0BrbmL45ugpAU4GkA+0bR7+TavmPFKExVdgQxoRDrdK9soHKIJdvkZYdGZFIfnCx/hiXyjLGghGbZNfY5TaSHAiW0lX4d+QbhD7vws7iwJb66b/ueKWcHnEM4/U/roAOrl3tcLPZDldbHJtY+p38B/nELtf6ZikIhmSQVo4TVuu0wk0Y2X6EkCVuwzLjqI2wVX1zkXZlnLmKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=MawYdN4A32PEGbO/lIGXbq6fydhZkyEifL349ImSOsMv22bjNrKmJxOu645hTH6a3ndpfY7r6jN5uhGN9Pbwd/MQf0soiwWdHhy+MSzuKqu5gDDyWYzFwFXSK6AX8PaSbDrU6bG4g1P+09YVm+aA8L7qnnAbEVGeUBQgJ6VGTXX2u2+D0N9OCMTii4xACt25OHpbOozIZnrq9ryUhQ1wYPuWs9QzQAPd6Zntce2JWJbHGZbi0E1054Esj/juNnivUOLn3BKhnadWco2MvfyMdDiUXTJAM8eDjqQ3D+GjuyKUwV3SKX2k+EaPLMqd/nbw465Aj45nAR8PJKXvRuu2cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.dev smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=TGa6vWFVz01wRTFv3oJQyzp++rx7pAl4vrDRgcrJK+Af4v9bWylcs+VlWtQF1IP4ItZ6DPcmDvTLqYss8jYGayo9PQKB7yPWG+iGtQns13CGceqAY2gefQ5MVkyK24ayJjFJd5TUp/MFQ/tCJyNNw2em1Y4NUS+29C8KGgey58I=
Received: from MW4PR03CA0302.namprd03.prod.outlook.com (2603:10b6:303:dd::7)
 by SA1PR12MB6680.namprd12.prod.outlook.com (2603:10b6:806:253::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 17:49:20 +0000
Received: from MWH0EPF000DD30F.namprd05.prod.outlook.com
 (2603:10b6:303:dd:cafe::4c) by MW4PR03CA0302.outlook.office365.com
 (2603:10b6:303:dd::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:49:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000DD30F.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:49:18 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:49:16 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: Matthew Schwartz <matthew.schwartz@linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH 2/2] drm/amd/display: Test VRR vtotal limits across a
 modeset
Date: Fri, 18 Dec 2026 12:49:07 -0500
Message-ID: <20261218174907.33233-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126053606.12286-3-matthew.schwartz@linux.dev>
References: <20261126053606.12286-3-matthew.schwartz@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30F:EE_|SA1PR12MB6680:EE_
X-MS-Office365-Filtering-Correlation-Id: ecbda61f-c462-49bb-edd6-08df5d2f3db4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|22082099003|18002099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 9O4xCd/eRU0mo6uvflOyH4eeATefgBLw6OpumtkV2cwb/jbdzx0/MTvrDYFOYS3QZ76FwdR/741vOIS5ds3lvpCNUd8Yz7XM8/PhoKF81uj2lWHiR5U4dQqQVoAObHT6wB6gFdvn7E6nWeZ/pQAyBWWVijE6xj5lcuBO/H1EPYULlv1jfClK0mDaCPKKCbuUUFGsuaizZiMi2pHEP0MapwBg2e3IRkOYZbdgj/E/Sgm+eViHwRyjgg1LmrYxLMcB0YJJE5zvoMtGGqJykJ0IcwOpHU4ea3+c9msvTDZ6mmlbUzartLmhNob9hsNxKjQeJPm8ChTlC9r6NNNPbRafF7DJmEBQioeWeUdRhgLO8kRwtmc033F9b+pRGnPB4Mbh3sIyM+UeQJaFVO2xkwmYuxoxxzAFscAUOn/5E9JUPcLNolCK1+iX7xXyhFPv4pMxWLb/02XkX1tyM4kgO+3pUYmamY2uc10yzoXOk/Bs+SwhC9xoG4HGGGeahdZkpvnhsE9ugxs7nOlz5eHyuKd7u+8GGkqnIqMaGFU4aUVIqoyZQD1SB4WR/eV5zSuAgnH8iGKa1jTUkRcZCD1Xsv3jiVa6no3q3iWkwN9YneCMl9HjEYM6c+pBGXV8CNKwVmLBY1dGrglJSWhEKV2zMGQoFazic3nt7nypRVcINzrgySdP1QieU0N0+r1NPtttMB6bgI+LXUEowZeZrWP8A62WDQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rRB71RcKhrSxtZGkejrkuLzAhOmKq7EolRZUc+/bKAl4p13wXyRIfnqGCgDkSGSsU5QjhmSmZ+UMnG5P1bfvXB/wDVd/g8k4/li20+D3kJy9nwO8UaXQLhTCCCcHgG8EWuZkHkOZ2twbNNgHnaFiws54UItJht7Rfjmf1h7F68Qnza/H+sh3fkZO3VLPxpEXrTde7JBEWXQsN23kFqkhCkA8xUZDA1qDw6HaDq97xX1Y5n9elmE7o+1pY4duW1ntZSfRKZ22wJ2yHncPnjQGViJdF8T73+OZgNPBN4V6P81bHGBPrDYICm76jBaYQDKgjklAVaf+0iXWX4OIL9Mix1l6D7U9mZENF4wiVSxg0nVmZJJ1aBwuXQhwzUZn1i8RWos0FYr9HgaByPsn+FHQdAdacNsoUGcItPtK5LEoBio8bhGj7bg+e6ff3I2WpW9D
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:49:18.7485 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ecbda61f-c462-49bb-edd6-08df5d2f3db4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6680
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
