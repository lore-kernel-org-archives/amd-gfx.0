Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8A5606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zFxcKdnQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5894B1123EA;
	Wed, 16 Dec 2026 00:19:00 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012057.outbound.protection.outlook.com [52.101.53.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C58C51123E1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:18:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z1Vp3sblQ+KKnedP6qxL9ySOusouQ+KJnIkmpJwksiT9wV2kDxVcpAz2VU7OjXPcXOYSsMBxLEo8hvFRcsgmprFli91XmESs3cIa4mP42VF1YmOWKka/5u+j+tXg2FOrSGCnn+vHI52rpIaAd8er/Yd/n7utX5uu4/J2qjc5Bt4BeRL/UmVjzXZV1ZK3HN6J8jlbNj4b0Aq8EX6H3gD9q6sP/z6DEHJzQOPuMvAQRZLREQRK0kSGGvPOE0l0fDc/ld1AlXgPFq99NBEqbvjtoU+qb51OJmHb9UXJeJZ8+fN1L1ZNhtIkVXMy9JrpmCVGZY3uAdUvrNa85yZyyF6wuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hreohw2qIxDuf0Iq4elwbdDiu/2ej1s5MMciZ9IMCCI=;
 b=ppIXBk1JZfRHTWq6hcQccU0gVYgIAptug3smG+dfQIWDkmNEWIHtdmfkyRZFodg9cglzeQ6AASWVZBQxluqRwX4lnzBHBGZcffWpiGyRMIAot0olw+Z2z2sJZMZIPAt1EKsI9ojFz3xbNRpIwBg17hPK6oAfTGQ2wCCZT7vLCuiYKn5OKz86cl6W8xajoFHSzzDgQstGhXHNnrLBpM0dvnqzqRb3GgpCB82KsbRb/yhq0uk82PgrxV4RW+963bf50mjHf2jQCxstiv2Q68PUdIfEsmE4lYDxBiY/gRFwSNpaL0M7x85aRds4LG8BJjQ8AMjTZ4nfhzLZRygcJGeuBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hreohw2qIxDuf0Iq4elwbdDiu/2ej1s5MMciZ9IMCCI=;
 b=zFxcKdnQd29K5ZcohkJ6CFGUuuXPCaFN04WA2EOjESso4JVImAUf2BXuJEeFP1W8/I/Y/aG4WhcubqPU0Pa5QAdX4dR5TdJFphVxzH9bFMHekIYABcciXafSYDv/jhU98BmFTykXMv0NcXE/BH7/quAQczqgm8dog13ZdYfZ4DE=
Received: from BN9PR03CA0476.namprd03.prod.outlook.com (2603:10b6:408:139::31)
 by PH7PR12MB8122.namprd12.prod.outlook.com (2603:10b6:510:2b7::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 00:18:50 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:408:139:cafe::71) by BN9PR03CA0476.outlook.office365.com
 (2603:10b6:408:139::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 00:18:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 00:18:49 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 18:18:49 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v9 1/9] drm/amd/pm: add NVE slice power control
Date: Tue, 15 Dec 2026 19:18:34 -0500
Message-ID: <20261216001836.3240153-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271483@kernel.org>
References: <20261215212055.2966004-1-ruijing.dong@amd.com>
 <20261215212055.2966004-2-ruijing.dong@amd.com>
 <sashiko-outbox-271483@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|PH7PR12MB8122:EE_
X-MS-Office365-Filtering-Correlation-Id: 2135c9ee-8d1f-4fdf-685f-08df5b0a2870
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|4143699003|11063799006|261022075727099003|261022105027099003|261026140227099003|22082099003|18002099003|56012099006|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3BXLuZ5c8F5Ug8kdYRnYJfcFnJDZTR7Usv4u4i2lS1DXAZluxEfpvGcuEHrGYaw958B5s0tN2q/npvi/+nmYy1x5IQ4zYsUGyjhMPHYiW1fd0jaCSV9T3L/hfr7sQxTqhOJruNFIlbgVbVPsLDauheJ9swrmB37GdjzsKZWJ1zLW1Ii+N6MlLk5sgAHw65tGT5vf7Yf7wyG9U7oAllQHESmmhn4/NVaSEpPA4ZMCpvJZu46wyvdaYc+eX8pR1KA+DqGfoI+uSzv6w+iqfrAiIXflD6C1JobF+IFHtCLQwSKO4VmeM77rAvgO7g6IYefqopXP3lMYfJR+T4UH57umJDrrUh+kosE1daLhieYk7KuCosiJCmgpGZ3GH6FE8looH9ex1DVViS2OpbcJ9tF2oU+8rIG592a3rSMIOgPoGfuyYk6g9maFF3aIjXTFi+WAmV1AposXqXByUIC0Jeb36OORetiXwnNt/K5MNwtpxTqUK3rZLLSQ4K9XrsnBvm+etNdTmrFhtJZf9a7didxKgceaD+eKTMzImAXYH2sIZ/Hlt4j/6Qfxu/dsZS2hL2IkeESG9IaTHUaYVBXHSd+Gm7nFSGtteLlV5bI2UOkYNFR+Ug7QwoQx/lRYbuEwPrY2MnfMeRGXd6/7u8zcA3u9uZnyfuvju0GwSw+w3trnYpHsJ6zxAlht4k5QaSgerfvw
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(261022075727099003)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AI55PrUgU7fDKKp2s/1IYqE26yBMaNcjNdtHLA0W7cXdKmTgpCq9NvDyAgWPAJJ7UtHFmDpvIklxAFYW1YT7+ZBPl7oEn7o4USEfuv4e29cHRjbJZXP+w57dIQy4Lkp6k8tzMAneVYKJsD0DWimXeilvSt7yx9blDOeurlOboAWaAuBBfAPN0K4PFSOcZ028AMj9gHajNOTw3nmv5byOB9Z8f3M99uv1g/isY4OY+xU/vlr70w+juEQIA92X2DJr/cSXqIjdJIh1CQKrlkr1xoq4fPHkDl2ha31kjyOgm/F+pg/ysJGd8aoESKLhURYQGJrAQ7OJ5sPAjsef60vcM08FKUqdv+ubIZ1/jE4/B4vI8aOIFIehGcTwjb8MeTuFA+uv8lbX3DqzaAMqGFXHsVwi53Kpm1nOrHoLNuEZGXIcrT7IX5kyFaMfODYDEHIB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 00:18:49.5726 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2135c9ee-8d1f-4fdf-685f-08df5b0a2870
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8122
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 21:40:20 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] drm/amd/pm: unlocked smu->nve_slices accesses race with sysfs
>   during reset

It needs a sysfs write that passes the amdgpu_in_reset() check in
amdgpu_pm_dev_state_check() just before a full GPU reset starts, and
that then gets adev->pm.mutex just while smu_resume() rebuilds the NVE
clock table. At worst that one write reads a 0 MHz level, so it fails or
sets no limit. This will need some pm fixes altogether.

Thanks,
Ruijing
