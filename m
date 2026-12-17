Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E96606A33A
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 17:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IQoRovrT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95C581132B1;
	Thu, 17 Dec 2026 17:43:28 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012029.outbound.protection.outlook.com [52.101.53.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2ED881132B1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 17:43:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=neITmA63QGllz1SluA/6ylBC2OLVhicHRj8gVjG1XzZ5lqP4ePGfSVlIaKkhGgGGXe3+zIL2D5IBuY40Oo8S4RvR6jMLK9WvglaGVuQ233oGY3hdXVcG41AJ7txLhMhA1kk1xk0nmLLhi/TZG7n/IyzqfV84MtgAgphc+ksnDi7xXhejOM9ILJKyNmo2ECqhhrvKTNNEYAyfVd0IaUsNsp7+hM6BoUNNg7kmmtM3sHuCHuDEWknDCQSHow5bWGF5sH2Z1mrPOyyLWBfXWArOyhE5OHFcJGsr9dFUKL+fuKbTzQZefSsV/JZWLTA72v6Oy6h0pEdQAX648thsaiuYzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7r48ToDAJWqegJuHGKXdyCJ5+gvL7mbQ47ci3RMrVQQ=;
 b=Me+B/6jtXWdwGbrxYLDU2vri4puE03Ht0ke7DmqDGsyhzh7q+AE4/y4b5IPNeruismYnY6Yxhs7JwXFi17+vEwXU0CN0+xp6P7BXuj8KowS1TJmEumMUaz+ah0ygcIqHzICQCmOcMwmxJ7c3NZVLzhPXwKs52l6l288abHuqyQll8dDvl/ZEb5HwT09ilXZ+00ggLlFkLxAfRNK020VY9qpO8XKEhvd2U3tOJBnTrWa6xefeHrCE+Kk4P0aZq0RgVn0tmbSX2L5IJMBPtLI+JrrX6+DaJzpqQQwENdGCpbwUlbV0EEuuIw/F9oKaMORasKlPs4bQ6iLKC6DNmCK35w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7r48ToDAJWqegJuHGKXdyCJ5+gvL7mbQ47ci3RMrVQQ=;
 b=IQoRovrTsFqcoq+3kJYxWVC2JO5tJWHtUFuoCacry1OYQDR5SdCutx7z6PodvJJSoazK5QePnoUVx5iaxKJWpdW8OMsMcB4Y6IK8tqwngDr+XlK/KeFqyAOX6NqwVOyabE0wE1Ksxrbwyyzp5QgYR9o8/TZpQxogOOsw5/QscuY=
Received: from PH8PR15CA0011.namprd15.prod.outlook.com (2603:10b6:510:2d2::28)
 by DS0PR12MB9398.namprd12.prod.outlook.com (2603:10b6:8:1b3::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 17:43:19 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:510:2d2:cafe::4) by PH8PR15CA0011.outlook.office365.com
 (2603:10b6:510:2d2::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:43:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:43:18 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 11:43:17 -0600
From: Abishek Naathan <anaathan@amd.com>
To: Alex Deucher <alexdeucher@gmail.com>
CC: <amd-gfx@lists.freedesktop.org>, Alexander Deucher
 <alexander.deucher@amd.com>, Mario Limonciello <mario.limonciello@amd.com>,
 Maharshii Patel <Maharshii.Patel@amd.com>, Christian Koenig
 <christian.koenig@amd.com>
Subject: Re: [RFC PATCH 3/3] drm/amdgpu: exit s2idle BACO in resume_noirq
Date: Thu, 17 Dec 2026 12:43:07 -0500
Message-ID: <20261217174308.542-1-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <CADnq5_M+3O9VHj2qYtfvm-uKWuYTL7T1gNMPvB8A4+_MSfSWMg@mail.gmail.com>
References: <CADnq5_M+3O9VHj2qYtfvm-uKWuYTL7T1gNMPvB8A4+_MSfSWMg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|DS0PR12MB9398:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f792bf3-9990-4230-4863-08df5c653c69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Pa4RUrjm/GW0RACONAwuRvr+5yx6E6xIIamEvU99gfSK/foReor4d2yfwgB76jwjKeuaLcFzuzqWt/+r7igCXojeg9mw7EVCT3HNoVGtMl756/jUzOyCiPjpwLy3Es/KPbuyahEzC81wTjFt2Pyc4+bEtxnIz5X1rK9pQLd8mZmXlAnjSoiUtOcyR+1BpR4G2JCKNxD9GihqhvCmgEiWlrzwgPehrfYbzTuQ0dIZNUU20ETE/ZJJyZbOZufiF0kGO0dwSUsTPjWgj6lo5NJ5dYbJ6UuYgCyYwQ0rxu4KXgTsI9GzAFYJjyAsQ1yHFNd0rf42k7QuBZgPAEFSzqiTpyl+JM0AXrkEc4IsdjMoxCc/XnTVcTLSlvy4vlhWZDIVrflVBUIrntnI+ZUibxQJbLHSNizhe7C2ZvNSrleEelNoDiV3G0cvOY5Pn/RmC0bYOP0TiD8OyqC3sSy6DjuDSygvT+KE6rGmN1VhwgxuUUo6+h6Sh1JzwZst88lt3CL3Gw4USSsftQasXNpVfk316pC3VBuI5vNuYEJnj3gl7rjVmtTjUae+3TBb8QbFNT3qpCO3AtGTZs5Rh7chcIyLEy5IgCWw7v8seiiuXf30N/6IzBR+qQUr2eVpdCLMe+AOnU3MwDD9IGixua3vO9Xg52fv8/vOWpSyZP3Uz9bk9VcxLJjniZy37CX9+PDtHY6dc4eMTin5eml+US6j9aNMAg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: D5/Bj9msHoXIj9mNCCC9xGZI76zhz6v7kCE9AZP/4+BknFvY1CzfsCns1lwR8gUBY3eCCl5lThoAbCUfqB8fN8kfYKWkrhl+Ta2fmso/NY8z4Pi2wYeUkovzhKyiPDMyQyfKEqMeBedzLxv9RHVQW1YQ/VUNE7hHqwc7Wqt3Dr6yErlpFQuI+WTv5fkLh8xQOzFIz+esndm0Lol/XbYetnQAByMx1wJ+ecjI2cPbghf4Gls12YnpeBkwYXuyPVM4rOBYoDUY4DxVtlK2dsejlyR2o6dRTaQWZNDfkO5je6nNkAJ85joTP4pZM3+cuqbBD2+JX0bP0c/bKzYRkf+1AHPVXcegadKd3p972Dq25wqGkcgKCu/P1MdMw0pM3LQ20kxOY2zUU0xjEpTpbOvCmRmzd3aVIexMUQKeaXg3Ks/Nwtc3TzM7VVNmx+ExYmj3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:43:18.2528 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f792bf3-9990-4230-4863-08df5c653c69
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9398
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
> I would squash this into patch 2.

Sure thing, I'll squash it in the next version.

Thanks,
Abishek
