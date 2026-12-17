Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503E7606A323
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 17:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DzlyR7LC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFC891132A8;
	Thu, 17 Dec 2026 17:37:38 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011041.outbound.protection.outlook.com [52.101.52.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49A75113297
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 17:37:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WXcNegObAAjRqgdkyH21X3BxxRGA+5LHxAIYTkjIbuGOZ1/YFDHicZ1CkMDPH5Y5rhZsc+sHcYIOQHnLT82As8cf1GvJTxwqhxhG6Vi3L80CfDdyPrcYGVRXN3wonkDASz6byX2C2EvTIADycwTTIBoJdAEdmGgPixRVtFrs9o4nCMSNKwjoB6iS+lUm2WIJl5ZfTNYiDdvoG3CT0qyyq9TzgWMD1Vzbmz0LeEL9ymM96Y6IwheHmVgktMwvd7TiRSStlZjOYxgwhMxjk/R3nxAK41SnPYxAPV0RWmGugjiyGHAorQaffBLmwQl67LT9FPuwjSsdcRfEO7VFU0yKKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Uy8Gzjd1kRiHfiT+lEpFJzG9e/F2UyXQpa/UhCove0=;
 b=CO9FXvxO5c4zWb9jqfCFDVNMtZQsok65pivdJ+ZfTu1beJVPC+VsAHXoEKK/LKEBbtqFVMbBunkpuYCm/r16xFXlyURFQBoScKyRm5Vyiv2BzDOIFywseEHutJ0ZYPKA3rLxMy4RAhXcR0T2q1kHx6TVhoGmNzKUcT00BuXvITeMvuZAk60gG6C/HZGZgzeW/HQYnT/kL4NKNrCWopErIgJ/2RG284xK5Ghe4ZkepA94+DDrIqV0pkF3t7j78MucJLsADWvLbM4vrdJpu34YdpkdsiehhLJ6T11Dm8+7pylyQRegZ7ALMiNYYrpVmzgMcdcxlINNOiS9Q3iGV2GndA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Uy8Gzjd1kRiHfiT+lEpFJzG9e/F2UyXQpa/UhCove0=;
 b=DzlyR7LCkt/79ABUs1Agsu0ULy9LaZErNGFnGM6MVM8EcWkKRC96rr7r+5cVN0Dd75ZSHzGzIoeLVMcZGPJCKgcIS0SaodTUSUcBU02IDPoeyv6PBhGTYssmpVsWSQ22UIuPTqB6xycoRDdOz0NyMYGoT4Y8Ca4VJ3VqYIvFuEk=
Received: from CYZPR14CA0048.namprd14.prod.outlook.com (2603:10b6:930:a0::25)
 by BL3PR12MB6546.namprd12.prod.outlook.com (2603:10b6:208:38d::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 17:37:24 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:930:a0:cafe::93) by CYZPR14CA0048.outlook.office365.com
 (2603:10b6:930:a0::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:37:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000DD30A.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:37:23 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 11:37:22 -0600
From: Abishek Naathan <anaathan@amd.com>
To: Alex Deucher <alexdeucher@gmail.com>
CC: <amd-gfx@lists.freedesktop.org>, Alexander Deucher
 <alexander.deucher@amd.com>, Mario Limonciello <mario.limonciello@amd.com>,
 Maharshii Patel <Maharshii.Patel@amd.com>, Christian Koenig
 <christian.koenig@amd.com>
Subject: Re: [RFC PATCH 0/3] drm/amdgpu: use BACO for dGPUs in s2idle
Date: Thu, 17 Dec 2026 12:36:38 -0500
Message-ID: <20261217173708.521-1-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <CADnq5_PvAnQLEGezEngZj8L1s+V63mTbZOPzS_g8_KVte7MWtg@mail.gmail.com>
References: <CADnq5_PvAnQLEGezEngZj8L1s+V63mTbZOPzS_g8_KVte7MWtg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|BL3PR12MB6546:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d4d20fe-31c4-44a6-5eb0-08df5c6468e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|11063799006|18002099003|22082099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: hRZ+/sR9JWTNxTzivsTGBX8F156B7qA6wRIsFgiJHc6Syxe/Jqp5/TaUqKQDynKjy7aAlaw6OMGh+qU6miapWIeOvvZmTqcrxezvHyFFSDo2isIEvMJBMyofyH7a6FXod16WH+GnPuLA4IJrH8AlibgEX3pQ0YJQJ0ZUVPKm0cJHqF2tN9DBFa264cczHfTHkQFkvtTVd1tNq5vh3Qo8VdLgJGfobKtueypBoRXFkkCx9WwRRwsLkhh6Mr0dGRBEemqQ1v2B87W1ck6uNHcsyd8iteitw1mN7xqMcnD4ldeMrv89kimM3cLBq7hSCRGbf3FMR8omwOTLXo+DHSySRDkMg2znomb/K7CP5hSq6wGyWO3vAUH47ni5A4XfoB7kV3NcEgJoIeRQGIozAe3KSWO+JOh65x0kE07K7PmlSkOhiEUBr/8dm+x8gTe5x/D9/mrV4JuKWNQ2iOBSjPmfAuHgm+C5pHgQ0YzuGcdmPavLKm9bQig+vMQjASHVNnOL5RzSbpWB4gwqk0XXR+aixuBTPye0+up/BGZdOzfcgVauHMbcZVqhRstjuPJkRU+c/10/iZf1kSb67HtVQhDRwqLzu9I4JllQCQIVy3/5z7xZcqxQUZPe7hKaz9s9Z8JRtXUSjPlWdz9M/DQCvjDp3A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yM7eBaEENZnWOWOnqkvEp/F7NkEBUdOw67rHJ7vlyCZc9MUYF5yYU5Ts+faiwSd217m1FjpWO+tx+Rc+qsqxWeKPXqcybjXvegimlCVYXOcVSYwWvokFS/IAg0KV3XW3l1MYjHhkURm4dvkLa8SYyvuaWFYrWW0OWODhUsgDdxNzadghE02HEGZiWDifpaVJlE+rRWf+zDUPGGDWlmEs5HCkOBQA9njO36sQ8ofOl411OGZ5kcsOFr9Z4U427KByknqoiHO1R9nk7lViZ4Y3OYbUmE1M7P4SHAgVx3kfPFEkX/32hwlPmuIq7p9X9qm965bK2NeI1mD79gwha8CmcKO7qReSo3xdyqAFSaDHy8+NkwA+eG2eFgYUx+DLH4+TwEALANlDnngstUB6Z38elSW1RjAN8eGneDeXht/I94TAfKrclklIY7huiRRb3X3W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:37:23.5309 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d4d20fe-31c4-44a6-5eb0-08df5c6468e3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6546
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alex Deucher wrote:
> > Open question:
> > - is reusing in_runpm for this acceptable, or would you prefer a
> >   dedicated flag checked in the psp/smu paths?
>
> I would prefer to minimize the number of flags.  I'd also like to
> handle all of the BXCO variants rather than adding them one by one.  I
> messed around with this a few years ago.  These patches may be a good
> starting point to clean this up:
> https://gitlab.freedesktop.org/agd5f/linux/-/commit/14c22100e01720de1a50f7f67de8db967fa344ec
> https://gitlab.freedesktop.org/agd5f/linux/-/commit/52da2c2ec4da470a4b3548d7d73fecb7cb838670

Thanks Alex. For the next version I'll rebase on top of your two
commits and cover BACO/BAMACO/BOCO/PX through that path instead of a
BACO-only special case. I'll also keep reusing in_runpm and drop the
in_s2idle_baco flag, as per Mario's suggestion.

From earlier testing, those commits didn't take effect on the RX 9070
because amdgpu_dpm_is_baco_supported() returns 0 while in_s3 is set,
which conflicts with the s2idle path, since a dGPU in s2idle also has
in_s3 set.

I only have a BACO desktop right now. I'm looking for a system to test
the BOCO/PX path and to check hardware sleep.

Thanks,
Abishek
