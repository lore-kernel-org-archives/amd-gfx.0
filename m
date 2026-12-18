Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F42606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FPizBiwd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B790710E75E;
	Fri, 18 Dec 2026 17:47:39 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012034.outbound.protection.outlook.com
 [40.93.195.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4966910E75E
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:47:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TYY+I0Fvyg2UPGNNEjBHl76hgO25mQfEdlZ8OdzwrwyzC166giBQgjCCQk2FxDjKRsNvNhg7CcSdJ7pTt2ns/6vcnDPOGJIZZwwdwe/q4IdMdLw6LDmvxHorjCGNCdns/Z6uL6DZ/8EnFahuJ8k+j3/kABsOlDqFlqOK2WNH9SKekaWSbrNy+sY4386M71Gri1SWav6jzG0iqmbJvsqMI2nAwDcpryYh/ETg7rcW3/H3IcUGpNSDyLBC5TTxHw8VI18qrdpASlW5aCQrUtygYGGjxuSqCJSvOpegS7cGtDStnPVeSzfmn8/oigFRo/zvYIDBhj7N0Gvu46EUyBJYiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=p37WryScO1ECXryGPdBZk58fvqg0yBSqktGpZULd2A9OBKQwm/h6uaJ58HcyOgNNXZ80eV7huKCEzVRVbBSehm4YVvIEWnbnCP6yoU/5BuHSOLnobM9GqTiP9PrdLz8lncbZjfEE/Eg6jWwmjRP++CQ/JjWQGWcNM1efM9ctRJye2v67gZkYVZG/NO3HqyEdJNF7BhNjswkYIhuiXbgnHBBvoly++sHt50YHFr6Q4468zcSsEtVnz1RaR4U4nIHi1+Bkjrv41MtyywbraY4SeXlRXhro8tkH6X8dWqgAT6OkFJyi0QrPSwWlvUVyVhhW4N1OweWb0UuDd+J/6wtZuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=igalia.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=FPizBiwd10SBgp/pLgVkv9368RDYuzjZWDIb1J+7JUYi13DjJfmZ1J91NYhxYAJNyuddp1eDkn5eaR9oPKrRlIMZHYwMx2W0HzOCM7M822CviehH0olxbA8suC9tobMYhRGGJE8cZlC3h9IKyHCUGm2q1P+4aaJqsnv5O2Bsdbo=
Received: from MW4PR04CA0330.namprd04.prod.outlook.com (2603:10b6:303:82::35)
 by SN7PR12MB6715.namprd12.prod.outlook.com (2603:10b6:806:271::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 17:47:26 +0000
Received: from CO1PEPF00018864.namprd03.prod.outlook.com
 (2603:10b6:303:82:cafe::69) by MW4PR04CA0330.outlook.office365.com
 (2603:10b6:303:82::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:47:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF00018864.mail.protection.outlook.com (10.167.249.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:47:25 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:47:24 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: John Harrison <John.Harrison@Igalia.com>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v2 1/2] drm/amd/display: Fix use-after-free in
 dm_test_vblank_control_worker_enable_increments
Date: Fri, 18 Dec 2026 12:46:58 -0500
Message-ID: <20261218174658.33133-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215205857.2548254-2-John.Harrison@Igalia.com>
References: <20261215205857.2548254-2-John.Harrison@Igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018864:EE_|SN7PR12MB6715:EE_
X-MS-Office365-Filtering-Correlation-Id: 3085f779-98d2-4d58-2ba8-08df5d2ef9ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 3bpfD7lTr6sM8i7g8gH8/+HCjIp9SCaE6sSn/BVlEU6ZBek4+b7HWMPiaGBNZwtoytTobK0FiqUuvBdN2nyplGAT0jonY0Dt7Y5UwjxQEyL/OL32yCkoFnI/fw1bgAhM3WYqCQGMf2bTJ8rqIWf8DT0GaYWyKXZkXFptBeUwQqCQFzssCElw5TVO9+yW3kXa/LIMTgczQsLx2qTtHHpSu1TXzEJslNhJ/h3xQmoJAS1S50ylj+zZsT1o/WT7CGqm/LTItRES54ePZpPvvmpGtdVlDf8y25yhVLsn8MMkH05eXHhiCJIxgw1l2d+ixN44/Rdw1oGKNRP8pfuJ1GQiIEGQUmORVDjmizO9X2PiuUWvUo1Xz4dqqu6g2yWS3y5qr1ExyBcbheey8tO0nngPilbgKOf6vH4yKXlbar3+L5JT6r/qOtSsSbP9ChPyf0nT/4yb3vRB/2tfwu23rZQgN5PYpCI6UvFu2eE7tbM+0juYyNnQc/98uDkz6tjK0rO6x4nwt4voQTf+zC2tASNDMM/kRg9kR31ni1czMaBA1KsSLJfXlF8zSO3sdVz5ULVl/456/n3tShWq7qTYF/ocbLnD0DzevBqD/g7n3ezpusUO9U3Iw9TKuHrLyLmzRMse2vt51JTzCtTRT8wcwa3bUTyreE2MzxDQDJKjduKxS7o++RvOHUwFy7ZA7QbEDM288NsX1ofbKgvuxwOxr3qCxQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CePSvPWc9iwbS7Qr84t4S5f+LCCrdIAOwXPaFMFLhXMzXeH298ByLPAW5/CCwD2sKLRZsN0xNlugHr30SfmKDXaFZGFuIshN3oRqS/TVPcnwx49JZjhtMsUXz2pGQmEBmuSWHi6CtFKODGYRXdMgtUD98uDXYcTXo/DNY5nwY+XD7oTmiNnDrVSe6tjFxeDpIJMI7cqx8JTs0qIwLttWI0TAaJ3d1xB7lNcZENozWr1xwP4O5OnQdUGAurpnFbJT70NhpBJTiqNnwjf9xB1RkHpsMnTiReQcqAeiYwaSUAlfhfJJxSWjS43MBIpmyiV93JKL2Wc1Tr73TNqUn8FAph7NifGKwUMaYDi+UURR2wyk7w2Ocu9KzqxBCM0WzWOxDHsLCXm1AXbvltnzVs6ThPlrTOdNq1pg1QkRvypj8Oqg5vZPDZUYGSgl6/bxftvS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:47:25.0194 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3085f779-98d2-4d58-2ba8-08df5d2ef9ea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018864.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6715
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
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
