Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D5B606A685
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=znhLkWr1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7687D10F222;
	Fri, 18 Dec 2026 17:50:11 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012049.outbound.protection.outlook.com
 [40.107.200.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39D6D10F222
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:50:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dnRC4G70jF8aM01jcK3eboCaqUFD3Cbh5RdKmhsxKGg4LicqwUQfQSqQOjvBqskiGFokqxRu+aPJpbKomyj8Q/FuuVskeeAKIWWJnvuUInwsqr9jPI7rPEI2PMaK3tcoZE0NixTPVMZJ6oocMPtcYEBQlCRRtAW+wB/n50koGFQcX2T/9o0IYzeqhTB461fblTzfbM/TfOa2Log9i1fUKMboGUxJllHB9616yDu1N2a8W+toFNbyf1nejv/aFQ/WjkaaCT9CsdLt9qSJUKXCMaVUiyQy9K1609vFizxfr3s0cBy5NfV1axqqn79zCSmiYkqRGA4SLPipTSPTlKZ/rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=tyL+lScsvzjE1MCXHuXKKs81H0BJiCcScmj8Ji3xWixl5or5D347Hhku5cKTYIQwqce4Ghetd6NfYIFnUrR8rZL2l122F1p0aR3a2RBQ7Alv4P8A5WimQ3DcEmAEyG00exnJyStSLkBwqNjhox3tWnqdTmPi4Rxx8SBShvdlaAmjq3yQXDkce4QQT/InXhqb96cI7PwzrVdcrcEDg432r2/oJdxQzGz8cXVCTxDgVv1wuwWXzONBpWG93mDvA4GJFBmHng+BnrbRtX1EUyqIbzEABhssXSzqIBHAsWhjDSr+cRqtu/TaIJ5alz9ij+N4pZGX1c42I888Ng8KM9ZgrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=whu.edu.cn smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=znhLkWr13uF/DWVcHCQvrwwGkjoWXqQnzs+/HO8BQ33q60i4D9uejtC0bD/jdC664Pv0FbOcoBHjiJrnXzbYJ1odTtsZEhl78qhB58+oxtNBAyxRNMgAt3y4q3xHk/9T05Teue1kgTGz/3tO5FFa+X33DiQlGajatd0lfH35OU4=
Received: from DM6PR03CA0118.namprd03.prod.outlook.com (2603:10b6:5:100::20)
 by PH7PR12MB7018.namprd12.prod.outlook.com (2603:10b6:510:1b8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 17:49:57 +0000
Received: from DS1PEPF00053452.namprd04.prod.outlook.com
 (2603:10b6:5:100:cafe::59) by DM6PR03CA0118.outlook.office365.com
 (2603:10b6:5:100::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:49:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS1PEPF00053452.mail.protection.outlook.com (10.167.23.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:49:56 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:49:55 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: Yi Lu <amatri@whu.edu.cn>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v2] drm/amd/display: Free ILR write buffer on early returns
Date: Fri, 18 Dec 2026 12:49:22 -0500
Message-ID: <20261218174922.33257-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209101510.402-1-cod2643377464@163.com>
References: <20261209101510.402-1-cod2643377464@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053452:EE_|PH7PR12MB7018:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fdc43cf-2b75-4cc1-7d39-08df5d2f53f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 7xKQDMESjsDVd6gZOZMXJi/MDrGrKEZYVs3zYfiPAuSeDKNDiegwrVDyKTXNujYji0rM7hNCY0AGMBVrfYy4fyAY49ClSKRS43lGoZ3gpEoqO0rnlnE7HHeWt3GU6jBBtO2qmE1RLza0l0Bp4DDodFwJnMKlsNZwZu2LEBRMUXS6gBFVNGofUPhK66kXABs6YEcYI3XBsoNbCNPUb8Q5H6D6IfazYq6G5g+gkW0YtL9oOyw0CfISQcO5EDMJVcTonkQ2f4NRPPvngbKUkNPfOcvROk1E2AUYDzOXVi0DBQYpFRvrwZtGNVigOyTTM+u5ifHst42QcuyFAjwdJMV4hFcLo0WwSsfilZMymZZ6cEv1v84a6BifV9N/d7DuJe9ur5m7lkR+phaEp3GAj5MP+2nHPJNoiuImd44S82Wqc9xNCdSKW8d5y/KLcd3PpGkgsnRNELzbkFWU8fp9yTzaxzJVZMqybkTc3Sphakgi7Au3+chYOqzW8Va1vu7RtarHDGyUlYTmnMCwDGV7GNfOU9pManT0rdosQDkPv0iYg8qDgBsS5fsU9LLjPHxflyp4rE14SQPLGW+Kf6AfIGTrVcffu4MxI9BCzzAWitzaEZv0kLM56pFXLpX3PTjbrEW03s4WnTQIBYZS23eFNKHtmoCZ9k1y4NlR+ZCemjY8zmFAy+Fm6/p43SszZB0p811eR11zh1SJ3n6FXN6N2vDfKg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: y/MuxW1+9GxFiFqjbRVyGOUUxutciYsArMly6CV5RJszGbYuo10bGl0/pPMMkgPJBcNnYNbARTP7Ag3Qzw+YEG4Xf3lvxlOIZI4u0o9eV+Sgx4MwMMxG4wYoJgxkNwSPh2IwwA/dk2TQPo5n+JMyq4MuPYOsK8zHI8CKlf0aHFlj8NxrROb8VybRzCjh+5bbzcUjWCtzvpy3p0IbOBOScuI6sEdRQvCCjPbIx7MDAUYOVHQkB9Mu6nw2LxuqtytqdYu/0PawgJHBjUdMIvpJzIUdXooqEl0IrQdr9N2lLDC0QLsYBsST1KeJLwLnKoLIyzrrCY/iRkiFkAod7OoRSKzEx5dweMEGLgWxW+dWuxvAeZ/ZDOdlnhTjItMtUWEFoDcohG8A/Tx9jdbPdgzo7/eIXc1PhExwBIWrtkf2fAwB7l2mKxGfd9jgRhNAITsh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:49:56.1792 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fdc43cf-2b75-4cc1-7d39-08df5d2f53f4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053452.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7018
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
