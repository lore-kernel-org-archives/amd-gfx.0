Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1C6606A329
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dyLotMvm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3260F10F291;
	Sun, 13 Dec 2026 21:44:08 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012028.outbound.protection.outlook.com [52.101.43.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F94310F291
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:44:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X04/s6I3bpQpUbMpdluzemfUPfrwKx/4E50OwdzngAx+AZAlBQMK5bDsupzTA8A3k6/D6rsZr3g5YCfCHoVMXfxoz8RcC6rE0HXUKqVdKVfzOXnx9F8/EUU2MP96P4mkPA6fpB1YH4MZeLWPM5rJheKe76x9j2nsr6t0e9HAfq2imSJ/Az3bEgAN3mJAriIEmP7z/f6QXJ96gLrreiG5D7YviIWSBUBQlfyP8FqKzMbfLaDEItY1XIDfaHIcjFwInJat0n/uVshC+zuEmWUlpQiEhaTiKoUdi0KbLLB0Zs6L9LtkKg18CewL4YaJoH6XwQSyaXKokGQB1EGgJak4XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5tEywRc2sD6l4MgczsVdF8R3E5ZmKmPxEJeg9e0pPn4=;
 b=C8tXBLhCjG8Pynmfby/GDbtofqYYrJwXu+oSsDpmvGKLX7jRSB/UFOqfkrj66ikncKcRek7mHU4iIX/VpoTG59a877LuCgiZOK6cKqlj73dgUkyVSQQLNdzeAisKkzYjRD6v3IQcqYrBnHvi0Pp/ZV9x73Zrq93/HGAOGCPV5yEhqFFqK0fWXXxsUeLfiB48SvIM0T94eDO02EXszTkPzNMfvL+TolJ2fWx9uLRqZOQUZXxlBPu2AJrNzEJwiNp63eN6cioy5j7VhcJSw1gRR8jVO1dTR1zP2QiF6RLCU3+IoLZa15r/goQ+GOyFmUwzFd0JXEn0mAQqZ13d69WlFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5tEywRc2sD6l4MgczsVdF8R3E5ZmKmPxEJeg9e0pPn4=;
 b=dyLotMvmwL1qmN5TfEWKoGePR6oub3ujhkndgFrcJQwjYPAtcq1KueCQb99DLoWyRUpM3iEGrhXZZesxl+gVVI9EljVyh9QvNL7YHM4kfd3KomT4IH1chvnjIf0lq9FP4IQ4AQZsOgkdW6PIGGt1GuGi3CagtVI23KH6x4WQuWE=
Received: from MW4PR03CA0173.namprd03.prod.outlook.com (2603:10b6:303:8d::28)
 by SJ2PR12MB7797.namprd12.prod.outlook.com (2603:10b6:a03:4c5::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sun, 13 Dec
 2026 21:43:52 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::12) by MW4PR03CA0173.outlook.office365.com
 (2603:10b6:303:8d::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 21:43:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30A.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 21:43:51 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 13 Dec
 2026 15:43:50 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v5 1/9] drm/amd/pm: add NVE slice power control
Date: Sun, 13 Dec 2026 16:43:32 -0500
Message-ID: <20261213214338.67562-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-267245@kernel.org>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-2-ruijing.dong@amd.com>
 <sashiko-outbox-267245@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|SJ2PR12MB7797:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d16a670-a8a3-4c4a-0c6e-08df59622d97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5g2XZo+nK/So1Sm17D1pTEYjZT55MZW+RFprqz+//kefcT534ZaCwkTFU0VTPqElkWLQPjbl0bkIdXqC6Z/kG/k5FrCQAySTy63+IZiEdQIpnXGFU3I15BBW/vs9hAhHvwtg4LpRZvZHzmiUCZVt6Es5d1EbHcd4wmcowJG3SZXJGQlo8tFUXpWZri53grpbO0Y4gwWkLwjofu2iGwRmhsSZjItit9BXOiuIJMil3Ld4iflJGIxbU/Sw/CR2+M5RajC1QCVOApYZ9imZIgTr9a/Mkdf71iFKE+12CQuJlnxYpIwvrWtoOzilVq1JpMdph0E1ifrYXEVT4u3i0TmdQin6cr70wUx8HE8A/N1bWh6y1PdgAT8iDKRc5wojFZB9Uy2kzh8FfKGzWtM0Aqq5Tnr9WXE0wwJ5wZA3NH4WbQJhRclJK2XK/xjQLDTii+NNxkQj/otqmKyjCThgtTmZAtfB38OGylTPh7TSvyMiyUNRQpkSX+2OSpiwpPCvZ0sR+ogQVvCFszREmkZNvnxES+ZzMM4Xq1h2dy0rZpI72Jtn3N8NFDHwQIexvbME7y1qyX5sL4V8bkmi5sOTLslv5qQOEbkwDXTKWU23qi6/F/8u7hm7jcw6UfonvDrecp/tGSeenoY5zaQM0lgGIsjxEL/EtQDyB59wWcPY5ynPLttrCadNHn+/RMKaNF+y0ZodVnAgPT4c0XXv3KSYVJo/Dw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YWrpt7DAfCe0vp4Mtin/ETk6D9iaNhLcV7xYXwYDb/dE27H3yeLrFkdUevYw//nNtlZpMVX7//4XRvHK6TC/jHnayXlWyt/KyWS0crZalqRzjm/lNUQpeIOy/0pI9eiwqMcdhsH/DJAJxMJ+Rqw5dusBblWLzG6pchhgVtUtCFluZ5C/Ikw19k/A1Nt3UrjC8uLU97TUiXTVIsPlh7Gqn4TSLVA1j3ukdgwuxIjEBS8v1ojwqWUbwTICNCdAF9le13OqoWmioSHDCyzlRfSUR6inj171gOtntdetrmdYguJkJEeqoASvTUmQI8jOsMc9r4ODg9xaw5haRj0MfJDUn8ReF1uDyQO5KiWO4Nsh6VH3GGd2GA9FTeu/YWU5nPg5ye9Fr2YTsuWqT4oq4bOLGHpaIjP/JE7Y7NH4VcoijrmRkbXcTGVwrv6WADA1bWRW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 21:43:51.5110 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d16a670-a8a3-4c4a-0c6e-08df59622d97
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7797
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 20:47:43 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
>   slice is off

Answered on v4: this needs root, manual mode and a PMFW with DPM_NVE
disabled, and the turn-on warning reports it.

> - [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs cached limits on
>   partial failure

Answered on v4: only after a PMFW message fails mid-way, and the write
then fails. PMFW resets the slice clocks at the next turn-on, and the
idle gate turns the slice off soon after the last job.

> - [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset
>   errors

Answered on v4: intended. The level change is already done here, so we
do not fail it for this step.

> - [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off

Answered on v4: this needs PMFW to fail the base slice turn-off at
teardown. The base slice is then still on with or without the undo; the
undo only turns ENC/DEC back on.

Thanks,
Ruijing
